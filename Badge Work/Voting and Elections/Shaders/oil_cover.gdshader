shader_type canvas_item;

// Controls how covered the sprite is (0.0 = clean, 1.0 = fully covered)
uniform float coverage : hint_range(0.0, 1.0) = 0.5;
// Assign a NoiseTexture2D (e.g., FastNoiseLite) in the Inspector
uniform sampler2D noise_tex : repeat_enable;

uniform vec4 oil_base_color : source_color = vec4(0.04, 0.04, 0.06, 1.0);
uniform float iridescence_strength : hint_range(0.0, 1.0) = 0.35;
uniform float gloss_threshold : hint_range(0.5, 0.99) = 0.82;
uniform float drip_speed : hint_range(0.0, 1.0) = 0.05;

// Generates a rainbow sheen based on a 0.0-1.0 value
vec3 rainbow_iridescence(float t) {
    vec3 a = vec3(0.5, 0.5, 0.5);
    vec3 b = vec3(0.5, 0.5, 0.5);
    vec3 c = vec3(1.0, 1.0, 1.0);
    vec3 d = vec3(0.00, 0.33, 0.67);
    return a + b * cos(6.28318 * (c * t + d));
}

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);
    
    // Animate UVs slowly downward to simulate thick oil dripping
    vec2 animated_uv = UV + vec2(0.0, -TIME * drip_speed);
    float noise_val = texture(noise_tex, animated_uv).r;
    
    // Create an organic mask combining top-down fill and noise
    float fill_pattern = mix(noise_val, 1.0 - UV.y, 0.4);
    float oil_mask = smoothstep(1.0 - coverage - 0.05, 1.0 - coverage + 0.05, fill_pattern);
    
    // Combine dark base with rainbow sheen
    vec3 sheen = rainbow_iridescence(noise_val * 3.0 + UV.x + UV.y);
    vec3 oil_surface = mix(oil_base_color.rgb, sheen, iridescence_strength);
    
    // Add sharp white glossy highlights on the "peaks" of the noise
    float specular = smoothstep(gloss_threshold, gloss_threshold + 0.03, noise_val);
    oil_surface += vec3(specular * 0.85);
    
    // Blend the original sprite with the oil coating, preserving original alpha
    vec3 final_rgb = mix(tex_color.rgb, oil_surface, oil_mask * oil_base_color.a);
    COLOR = vec4(final_rgb, tex_color.a);
}
