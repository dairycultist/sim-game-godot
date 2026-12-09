shader_type canvas_item;

uniform sampler2D noise: filter_nearest, repeat_enable;
uniform sampler2D tex: source_color, filter_nearest, repeat_enable;

void fragment() {
	
	float c = texture(noise, UV * 4.0).r;
	
	COLOR = texture(tex, UV * 64.0 + c) * (c * 0.03 + 0.97);
}
