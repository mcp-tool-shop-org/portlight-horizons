shader_type canvas_item;

uniform sampler2D fog_tex : filter_linear, repeat_disable;
uniform float time_sec = 0.0;
uniform float night_factor = 0.0;
uniform float fog_enabled = 1.0;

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

void fragment() {
	if (fog_enabled < 0.5) {
		discard;
	}
	vec2 uv = UV;
	float explored = texture(fog_tex, uv).r;

	// Airy billowing cumulus sea-clouds + antique vellum parchment frontier
	vec2 p = uv * vec2(58.0, 44.0);
	float wisp = vnoise(p + vec2(time_sec * 0.035, -time_sec * 0.018)) * 0.62 + vnoise(p * 2.4) * 0.38;
	float fog_amt = 1.0 - smoothstep(0.18, 0.78, explored + (wisp - 0.5) * 0.28);

	if (fog_amt <= 0.01) {
		discard;
	}

	// Warm sunlit sea-cloud rim transitioning smoothly into antique parchment chart
	float paper = vnoise(uv * vec2(160.0, 120.0)) * 0.55 + vnoise(uv * vec2(36.0, 27.0)) * 0.45;
	vec3 cloud_rim_day = vec3(0.92, 0.89, 0.82);
	vec3 vellum_day = mix(vec3(0.76, 0.69, 0.56), vec3(0.84, 0.78, 0.66), paper);
	vec3 cloud_rim_night = vec3(0.30, 0.35, 0.46);
	vec3 vellum_night = mix(vec3(0.20, 0.23, 0.31), vec3(0.27, 0.30, 0.38), paper);

	vec3 base_day = mix(cloud_rim_day, vellum_day, smoothstep(0.25, 0.85, fog_amt));
	vec3 base_night = mix(cloud_rim_night, vellum_night, smoothstep(0.25, 0.85, fog_amt));
	vec3 vellum = mix(base_day, base_night, night_factor * 0.80);

	// Delicate antique rhumb-line ink arcs deep inside uncharted vellum
	vec2 g = abs(fract(uv * vec2(12.0, 9.0) - 0.5) - 0.5);
	float ink_line = 1.0 - smoothstep(0.0, 0.006, min(g.x, g.y));
	float diag = abs(fract(uv.x * 10.0 + uv.y * 7.5) - 0.5);
	float rhumb = 1.0 - smoothstep(0.0, 0.005, diag);
	vec3 ink_col = mix(vec3(0.46, 0.38, 0.27), vec3(0.16, 0.19, 0.26), night_factor * 0.75);
	vellum = mix(vellum, ink_col, (ink_line * 0.14 + rhumb * 0.08) * smoothstep(0.55, 0.92, fog_amt));

	COLOR = vec4(vellum, fog_amt * 0.94);
}
