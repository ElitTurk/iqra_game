shader_type canvas_item;

uniform float corruption_intensity: hint_range(0.0, 2.0) = 1.0;
uniform float corruption_speed: hint_range(0.0, 5.0) = 2.0;
uniform vec3 corruption_color: hint_color = vec3(0.2, 0.0, 0.3);

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	float distortion = sin(TIME * corruption_speed + UV.y * 10.0) * 0.1;
	vec3 corruption = corruption_color * corruption_intensity * (0.5 + distortion);
	COLOR = vec4(color.rgb * (1.0 - corruption_intensity * 0.5) + corruption, color.a);
}
