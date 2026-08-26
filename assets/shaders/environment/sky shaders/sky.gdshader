shader_type spatial;

uniform sampler2D noise_texture;
uniform vec4 sky_color : source_color;
uniform vec4 cloud_color : source_color;
uniform float scroll_speed = 0.2;
uniform float cloud_scale = 2.0;
uniform float cloud_threshold = 0.5;
uniform float cloud_softness = 0.15;
uniform vec2 scroll_direction = vec2(0.0, 1.0);

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 uv = UV * cloud_scale + vec2(0.0, -TIME * scroll_speed);
	float noise = texture(noise_texture, uv).r;
	
	vec2 uv2 = UV * cloud_scale * 2.0 - vec2(0.0, -TIME * scroll_speed);
	float noise2 = texture(noise_texture, uv2).r;
	
	float combined_noise = (noise * 0.7 + noise2 * 0.2);
	float clouds = smoothstep(cloud_threshold - cloud_softness, cloud_threshold + cloud_softness, combined_noise);
	
	ALBEDO = mix(sky_color.rgb, cloud_color.rgb, clouds);
	
	//vec2 scrolling_uv = UV + scroll_direction * TIME * scroll_speed;
	//ALBEDO = texture(noise_texture, scrolling_uv).rgb;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
