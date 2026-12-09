shader_type canvas_item;

uniform sampler2D noise: filter_nearest, repeat_enable;
uniform sampler2D tex: source_color, filter_nearest, repeat_enable;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	
	float c = texture(noise, UV * 4.0).r;
	
	COLOR = texture(tex, UV * 64.0 + c);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
