shader_type canvas_item;

uniform sampler2D world_data_tex : filter_linear, repeat_disable;
uniform float time_sec = 0.0;
uniform vec2 wind_dir = vec2(0.85, 0.52);
uniform float wind_strength = 0.65;
uniform vec3 sun_dir = vec3(-0.62, -0.52, 0.58);
uniform vec3 sun_tint = vec3(1.0, 0.96, 0.88);
uniform vec3 ambient_tint = vec3(0.48, 0.54, 0.60);
uniform float night_factor = 0.0;
uniform float storm_intensity = 0.0;
uniform float lightning_flash = 0.0;
uniform vec2 ship_uv = vec2(0.40, 0.22);
uniform vec2 map_texel = vec2(0.001953125, 0.002604167);

float hash21(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}

float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);
	return mix(
		mix(hash21(i), hash21(i + vec2(1.0, 0.0)), u.x),
		mix(hash21(i + vec2(0.0, 1.0)), hash21(i + vec2(1.0, 1.0)), u.x),
		u.y
	);
}

float fbm4(vec2 p) {
	float v = 0.0;
	float a = 0.5;
	for (int i = 0; i < 4; i++) {
		v += a * vnoise(p);
		p = p * 2.03 + vec2(17.3, 9.1);
		a *= 0.5;
	}
	return v;
}

vec3 biome_land_color(float biome, float elev_above, float moist, float detail) {
	// Salt Road disciplined material ramps per region (warm sunlit early-modern palette)
	vec3 na_low = mix(vec3(0.33, 0.44, 0.34), vec3(0.45, 0.50, 0.39), moist);
	vec3 na_hi  = vec3(0.48, 0.51, 0.50);

	vec3 med_low = mix(vec3(0.56, 0.58, 0.36), vec3(0.41, 0.52, 0.32), moist);
	vec3 med_hi  = vec3(0.71, 0.61, 0.44);

	vec3 wa_low = mix(vec3(0.78, 0.64, 0.41), vec3(0.58, 0.51, 0.32), moist);
	vec3 wa_hi  = vec3(0.66, 0.44, 0.30);

	vec3 ei_low = mix(vec3(0.25, 0.50, 0.32), vec3(0.41, 0.59, 0.34), moist);
	vec3 ei_hi  = vec3(0.48, 0.52, 0.38);

	vec3 ss_low = mix(vec3(0.29, 0.52, 0.36), vec3(0.36, 0.33, 0.32), clamp(elev_above * 1.8, 0.0, 1.0));
	vec3 ss_hi  = vec3(0.31, 0.28, 0.27);

	float b = clamp(biome * 4.0, 0.0, 4.0);
	vec3 low_c;
	vec3 hi_c;
	if (b < 1.0) {
		low_c = mix(na_low, med_low, b);
		hi_c  = mix(na_hi, med_hi, b);
	} else if (b < 2.0) {
		low_c = mix(med_low, wa_low, b - 1.0);
		hi_c  = mix(med_hi, wa_hi, b - 1.0);
	} else if (b < 3.0) {
		low_c = mix(wa_low, ei_low, b - 2.0);
		hi_c  = mix(wa_hi, ei_hi, b - 2.0);
	} else {
		low_c = mix(ei_low, ss_low, b - 3.0);
		hi_c  = mix(ei_hi, ss_hi, b - 3.0);
	}

	vec3 sand = mix(vec3(0.86, 0.79, 0.61), vec3(0.72, 0.70, 0.60), clamp(1.0 - b, 0.0, 1.0));
	vec3 peak = mix(vec3(0.78, 0.75, 0.69), vec3(0.40, 0.34, 0.32), smoothstep(3.2, 4.0, b));

	// Subtle stepped SNES/painterly elevation strata (clean bands, no mushy blur)
	vec3 col = mix(sand, low_c, smoothstep(0.014, 0.068, elev_above));
	col = mix(col, hi_c, smoothstep(0.16, 0.34, elev_above));
	col = mix(col, peak, smoothstep(0.36, 0.52, elev_above));

	col *= 0.93 + 0.14 * detail;
	return col;
}

void fragment() {
	vec2 uv = UV;
	vec2 wp = uv * vec2(1024.0, 768.0);

	// Subtle domain warp for organic, hand-drawn coastline curves across the huge 24576x18432 world
	vec2 warp = vec2(fbm4(wp * 0.09 + vec2(3.1, 1.7)) - 0.5, fbm4(wp * 0.09 + vec2(9.4, 5.2)) - 0.5) * 0.0018;
	vec4 d = texture(world_data_tex, clamp(uv + warp, vec2(0.001), vec2(0.999)));

	float micro = (fbm4(wp * 0.24) - 0.5) * 0.020;
	float elev = d.r + micro;
	float biome = d.g;
	float moist = d.a;
	float detail = fbm4(wp * 1.15);

	vec3 color;
	if (elev < 0.50) {
		// ---- LUMINOUS NEW HORIZONS OCEAN ----
		float depth = clamp((0.50 - elev) / 0.42, 0.0, 1.0);

		// Rich Age-of-Sail sunlit sea ramp: deep indigo-cerulean -> lively azure-teal -> glowing coastal shoal
		vec3 abyss    = vec3(0.085, 0.215, 0.325);
		vec3 deep_sea = vec3(0.115, 0.295, 0.425);
		vec3 mid_sea  = vec3(0.155, 0.395, 0.515);
		vec3 shallow  = vec3(0.240, 0.565, 0.615);
		vec3 reef     = mix(vec3(0.36, 0.69, 0.68), vec3(0.46, 0.78, 0.72), smoothstep(0.65, 1.0, biome));

		color = mix(shallow, mid_sea, smoothstep(0.02, 0.24, depth));
		color = mix(color, deep_sea, smoothstep(0.22, 0.62, depth));
		color = mix(color, abyss, smoothstep(0.58, 1.0, depth));
		color = mix(color, reef, smoothstep(0.10, 0.0, depth) * 0.55);

		// Organic, painterly sunlit ocean swells & delicate glinting ripples (zero repeating stripes!)
		vec2 drift = wind_dir * time_sec * (0.42 + wind_strength * 0.55);
		float swell_a = fbm4(wp * 0.15 - drift * 0.22);
		float swell_b = fbm4(wp * 0.34 - drift * 0.45 + vec2(14.7, 8.3));
		color *= 0.92 + 0.16 * swell_a;

		// Fine painterly horizontal wavelets modulated by organic swell noise
		vec2 r_uv = wp * vec2(0.55, 1.85) - drift * vec2(0.75, 1.05);
		float ripple = sin(r_uv.y * 2.1 + swell_b * 7.5 + sin(r_uv.x * 0.9 + time_sec * 0.9) * 1.6);
		float wavelet = smoothstep(0.82, 0.97, ripple * 0.5 + 0.5) * smoothstep(0.42, 0.72, swell_b);
		// Fine sunlit water sparkles
		float sparkle = smoothstep(0.72, 0.88, vnoise(wp * 1.45 - drift * 0.85)) * smoothstep(0.50, 0.78, swell_a);

		vec3 crest_col = mix(vec3(0.84, 0.95, 0.99) * sun_tint, vec3(0.54, 0.66, 0.84), night_factor);
		float crest_amt = clamp(wavelet * (0.24 + 0.12 * wind_strength) + sparkle * 0.14, 0.0, 0.42);
		color = mix(color, crest_col, crest_amt * (1.0 - night_factor * 0.52));

		// Animated layered coastal surf rings rolling gently onto every beach
		float coast_band = smoothstep(0.11, 0.0, depth);
		float surf_wave = sin(depth * 115.0 + time_sec * 2.5 + detail * 4.0);
		float surf_ring = smoothstep(0.55, 0.90, surf_wave) * coast_band * smoothstep(0.0, 0.022, depth);
		float shore_foam = smoothstep(0.022, 0.002, depth);
		vec3 foam_col = mix(vec3(0.92, 0.96, 0.95), vec3(0.52, 0.60, 0.70), night_factor);
		color = mix(color, foam_col, clamp(shore_foam * 0.82 + surf_ring * 0.38, 0.0, 0.90));

		// Very subtle antique compass/latitude lines in open ocean
		vec2 grid = abs(fract(uv * vec2(16.0, 12.0) - 0.5) - 0.5) / vec2(0.005, 0.005);
		float line_a = 1.0 - clamp(min(grid.x, grid.y), 0.0, 1.0);
		color = mix(color, color + vec3(0.05, 0.07, 0.08), line_a * smoothstep(0.18, 0.45, depth) * 0.22);

		// Smooth day -> dusk -> moonlit night + dark stormy sea tint
		vec3 day_light = mix(vec3(0.95, 0.98, 1.0), sun_tint * 0.98, 0.45);
		vec3 night_light = vec3(0.32, 0.40, 0.58);
		vec3 sea_light = mix(day_light, night_light, night_factor * 0.82);
		sea_light = mix(sea_light, vec3(0.38, 0.46, 0.54), storm_intensity * 0.62);
		color *= sea_light;
		// Extra churning whitecaps when storm kicks up
		float chop = smoothstep(0.68, 0.88, swell_b) * storm_intensity * 0.35;
		color = mix(color, vec3(0.82, 0.88, 0.92), chop);
	} else {
		// ---- 2.5D PAINTERLY HILLSHADED LANDMASS ----
		float elev_above = (elev - 0.50) * 2.0;

		float e_l = texture(world_data_tex, uv + warp - vec2(map_texel.x * 2.0, 0.0)).r;
		float e_r = texture(world_data_tex, uv + warp + vec2(map_texel.x * 2.0, 0.0)).r;
		float e_u = texture(world_data_tex, uv + warp - vec2(0.0, map_texel.y * 2.0)).r;
		float e_d = texture(world_data_tex, uv + warp + vec2(0.0, map_texel.y * 2.0)).r;
		vec3 nrm = normalize(vec3((e_l - e_r) * 9.5, (e_u - e_d) * 9.5, 1.0));

		vec3 base_land = biome_land_color(biome, elev_above, moist, detail);

		// Painterly clustered tree canopies on green lowlands & hills
		float tree_zone = smoothstep(0.05, 0.13, elev_above) * smoothstep(0.36, 0.19, elev_above) * smoothstep(0.28, 0.72, moist);
		float canopy_a = smoothstep(0.48, 0.72, vnoise(wp * 1.9));
		float canopy_b = smoothstep(0.56, 0.80, vnoise(wp * 3.6 + vec2(4.2, 7.1)));
		base_land = mix(base_land, base_land * vec3(0.72, 0.86, 0.70), tree_zone * canopy_a * 0.52);
		base_land = mix(base_land, base_land * vec3(0.86, 0.94, 0.82), tree_zone * canopy_b * 0.25);

		// Subtle topographic hillshade (balanced so hills never blow out into bright orange blobs!)
		float ndotl = clamp(dot(nrm, normalize(sun_dir)), 0.0, 1.0);
		vec3 lit = ambient_tint * 0.86 + sun_tint * (0.34 + 0.56 * ndotl);
		color = base_land * clamp(lit, vec3(0.25), vec3(1.12));

		// Crisp sepia-ink coastline contour right along shore
		float ink_edge = smoothstep(0.018, 0.0, elev_above);
		color = mix(color, vec3(0.24, 0.20, 0.16) * lit, ink_edge * 0.52);

		// Night cooling
		color = mix(color, color * vec3(0.42, 0.48, 0.66), night_factor * 0.78);
	}

	// Smooth warm bow lantern glow on the water at dusk/night or deep inside a dark storm
	float lantern_amt = max(night_factor, storm_intensity * 0.65);
	if (lantern_amt > 0.05) {
		vec2 delta = (uv - ship_uv) * vec2(1.333, 1.0);
		float dist = length(delta);
		float glow = exp(-dist * 140.0) * lantern_amt * 0.50;
		color += vec3(1.0, 0.76, 0.38) * glow;
	}

	// Brief sky lightning flash during storms
	if (lightning_flash > 0.01) {
		color += vec3(0.62, 0.72, 0.88) * lightning_flash * 0.45;
	}

	COLOR = vec4(color, 1.0);
}
