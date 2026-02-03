shader_type canvas_item;

uniform vec2 graph_x_bounds = vec2(-2.0, 1.0);
uniform vec2 graph_y_bounds = vec2(-1.0, 1.0);
uniform uint max_iterations = uint(50);

vec2 uv_coords_to_complex(vec2 uv_coords) {
	// use coords to lerp between x and y bounds
	float x = mix(graph_x_bounds.x, graph_x_bounds.y, uv_coords.x);
	float y = mix(graph_y_bounds.x, graph_y_bounds.y, uv_coords.y);
	return vec2(x, y);
}

uint diverges(vec2 c) {
    vec2 z = vec2(0.0, 0.0);
    for (uint i = uint(0); i < max_iterations; i++) {
		// z^2 + c
        float x = z.x * z.x - z.y * z.y + c.x;
        float y = 2.0 * z.x * z.y + c.y;
        z = vec2(x, y);
        // escape check |z|^2 > 4
        if (dot(z, z) > 4.0) {
            return uint(i);
        }
    }
    return uint(max_iterations);
}

vec3 palette(float t) {
    vec3 a = vec3(0.5);
    vec3 b = vec3(0.5);
    vec3 c = vec3(1.0);
    vec3 d = vec3(0.0, 0.33, 0.67);

    return a + b * cos(6.28318 * (c * t + d));
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec2 c = uv_coords_to_complex(UV);
	uint d = diverges(c);
	
	float t = float(d) / float(max_iterations);
	
    if (d == max_iterations) {
        COLOR = vec4(0.0, 0.0, 0.0, 1.0);	
    } else {
		 vec3 col = palette(t);
    	COLOR = vec4(col, 1.0);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
