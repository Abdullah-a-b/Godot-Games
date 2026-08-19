shader_type canvas_item;

uniform float slant_amount : 
	hint_range(0.0, 1.0, 0.1);

void vertex() {
	VERTEX.x -= VERTEX.y * slant_amount * UV.x;
}

void fragment() {
	// Place fragment code here.
}
