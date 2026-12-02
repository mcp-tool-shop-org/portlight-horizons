shader_type canvas_item;

uniform float time_sec = 0.0;
uniform vec2 wind_dir = vec2(0.7, 0.7);
uniform float wind_strength = 0.5;

float hash12(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}

float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);
	return mix(
		mix(hash12(i), hash12(i + vec2(1.0, 0.0)), u.x),
		mix(hash12(i + vec2(0.0, 1.0)), hash12(i + vec2(1.0, 1.0)), u.x),
		u.y
	);
}

void fragment() {
	vec2 uv = UV;
	vec2 w = normalize(wind_dir + vec2(0.0001, 0.0));
	vec2 wp = vec2(-w.y, w.x);

	vec2 world_p = uv * vec2(16.0, 9.0);
	float flow = time_sec * (0.45 + wind_strength * 0.65);

	float n1 = vnoise(world_p * 1.4 - w * flow);
	float n2 = vnoise(world_p * 3.1 - w * flow * 1.45 + wp * 2.1);
	float swell = sin(dot(world_p, w) * 3.6 - flow * 3.2 + n1 * 2.6) * 0.5 + 0.5;
	float chop = sin(dot(world_p, w * 0.8 + wp * 0.6) * 7.2 - flow * 4.4 + n2 * 2.2) * 0.5 + 0.5;
	float wave = swell * 0.62 + chop * 0.38;

	// Painterly Salt Road ocean gradient (deep slate-navy trough -> sunlit teal-azure crest -> whitecap foam)
	vec3 trough = vec3(0.055, 0.145, 0.235);
	vec3 mid_sea = vec3(0.095, 0.255, 0.365);
	vec3 crest = vec3(0.185, 0.425, 0.515);
	vec3 foam = vec3(0.84, 0.91, 0.92);

	vec3 col = mix(trough, mid_sea, smoothstep(0.18, 0.65, wave));
	col = mix(col, crest, smoothstep(0.58, 0.88, wave) * 0.72);
	float cap = smoothstep(0.83, 0.96, wave * 0.65 + n2 * 0.45);
	col = mix(col, foam, cap * (0.38 + wind_strength * 0.28));

	// Subtle sunlit gouache brush grain & soft vignette
	float grain = (vnoise(uv * vec2(220.0, 120.0)) - 0.5) * 0.032;
	float vig = 1.0 - smoothstep(0.45, 0.98, length(uv - vec2(0.5)) * 1.25) * 0.22;
	col = (col + vec3(grain)) * vig;

	COLOR = vec4(col, 1.0);
}
