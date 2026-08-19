shader_type canvas_item;

void vertex() {
	VERTEX.x += VERTEX.y * VERTEX.x / -500.0;
}

void fragment() {
	// Place fragment code here.
}
