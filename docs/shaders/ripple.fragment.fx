#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time; 

// Output
out vec4 FragColor;

void main() {

    // scale and translate the texture coordinate such that it is in the range [-1.0, 1.0]
    // multiply by 2, then subtract 1
    vec2 new_coordinate = vec2(2.0*model_uv.x - 1.0, 2.0*model_uv.y - 1.0);

    // calculate radius = magnitude of texture coordinate
    float radius = length(new_coordinate);

    // calculate a texture coordinate offset 
    // = texture_coordinate * (sin(radius * 30.0 - time * 5.0) + 0.5) / 60.0
    vec2 texture_coordinate_offset = vec2(new_coordinate.x * (sin(radius*30.0 - time*5.0) + 0.5)/60.0,
                    new_coordinate.y * (sin(radius*30.0 - time*5.0) + 0.5) / 60.0); 

    // calculate final texture coordinate = original_texture_coordinate + texture_coordinate_offset
    vec2 final_coordinate = model_uv + texture_coordinate_offset;

    // Color
    FragColor = texture(image, final_coordinate);
}
