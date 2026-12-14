#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    vec3 base_color = texture(image, model_uv).rgb;
    FragColor = vec4(1.0-base_color.x, 1.0-base_color.y, 1.0-base_color.z, 1.0);
}
