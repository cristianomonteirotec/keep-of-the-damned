shader_type spatial;
render_mode unshaded;

uniform vec4 ghost_color : source_color = vec4(0.2, 0.9, 0.5, 1.0);

varying float world_height;

void vertex() {
	world_height = (MODEL_MATRIX * vec4(VERTEX, 1.0)).y;
}

void fragment() {
	float wave = sin(world_height * 8.0 - TIME * 3.0) * 0.5 + 0.5;
	float rim = pow(1.0 - abs(dot(normalize(NORMAL), VIEW)), 2.0);

	ALBEDO = ghost_color.rgb;
	ALPHA = 0.22 + wave * 0.16 + rim * 0.25;
}
