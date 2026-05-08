shader_type canvas_item;

uniform float glow_intensity: hint_range(0.0, 2.0) = 1.0;
uniform float pulse_speed: hint_range(0.0, 5.0) = 2.0;
uniform vec3 glow_color: hint_color = vec3(1.0, 0.9, 0.0);

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	float pulse = sin(TIME * pulse_speed) * 0.5 + 0.5;
	vec3 glow = glow_color * glow_intensity * pulse;
	COLOR = vec4(color.rgb + glow, color.a);
}
