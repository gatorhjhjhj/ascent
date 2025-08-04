shader_type canvas_item;

uniform float fade_start : hint_range(0.0, 1.0) = 0.0;
uniform float fade_end : hint_range(0.0, 1.0) = 1.0;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);

    // Flip the direction by using (1.0 - UV.y)
    float alpha_factor = smoothstep(fade_end, fade_start, 1.0 - UV.y);

    tex_color.a *= alpha_factor;

    COLOR = tex_color;
}
