shader_type canvas_item;

uniform float coverage : hint_range(0.0, 1.0) = 1.0;
uniform vec4 oil_tint : source_color = vec4(0.08, 0.08, 0.1, 1.0);
uniform float iridescence_strength : hint_range(0.0, 1.0) = 0.35;
uniform float gloss_strength : hint_range(0.0, 2.0) = 0.85;
uniform float gloss_threshold : hint_range(0.0, 1.0) = 0.72;
uniform sampler2D noise_tex : repeat_enable;
uniform float drip_speed = 0.05;

// Normalized region rectangle: vec4(x, y, width, height) in 0.0 - 1.0 space
uniform vec4 region_uv_rect = vec4(0.0, 0.0, 1.0, 1.0);

vec3 oil_rainbow(float t) {
	return 0.5 + 0.5 * cos(6.28318 * (t + vec3(0.0, 0.33, 0.67)));
}

void fragment() {
	// Keep original UV for sampling the actual sprite texture
	vec4 base_tex = texture(TEXTURE, UV);
	
	// Remap UV so it goes 0.0 -> 1.0 strictly inside your atlas sub-region
	vec2 local_uv = (UV - region_uv_rect.xy) / region_uv_rect.zw;
	
	// Correct noise aspect ratio so drips don't stretch on non-square sprites
	float aspect = region_uv_rect.z / region_uv_rect.w;
	vec2 scaled_uv = vec2(local_uv.x * aspect, local_uv.y);
	
	// Sample scrolling noise using the local sprite coordinates
	vec2 moving_uv = scaled_uv * 2.5 - vec2(0.0, TIME * drip_speed);
	float noise_val = texture(noise_tex, moving_uv).r;
	
	// Drip mask now starts at the top of the sub-sprite (local_uv.y = 0) and ends at the bottom (1.0)
	float drip_mask = step(1.0 - coverage, (1.0 - local_uv.y) * 0.6 + noise_val * 0.5);
	
	vec3 darkened = mix(base_tex.rgb, base_tex.rgb * oil_tint.rgb * 3.0, 0.75);
	vec3 sheen = oil_rainbow(noise_val * 2.0 + local_uv.x + local_uv.y);
	vec3 oiled_color = mix(darkened, sheen, iridescence_strength * noise_val);
	
	float highlight = smoothstep(gloss_threshold, gloss_threshold + 0.08, noise_val);
	oiled_color += vec3(highlight * gloss_strength);
	
	vec3 final_rgb = mix(base_tex.rgb, oiled_color, drip_mask);
	COLOR = vec4(final_rgb, base_tex.a);
}
