shader_type spatial;
render_mode unshaded;

uniform vec4 range_color : source_color = vec4(0.2, 0.8, 0.4, 1.0);

void fragment() {
	float dist = distance(UV, vec2(0.5));

	float circle = 1.0 - smoothstep(0.49, 0.5, dist);
	float outline = smoothstep(0.46, 0.48, dist);

	ALBEDO = range_color.rgb;
	ALPHA = circle * mix(0.12, 0.8, outline);
}
