#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Color
    vec3 base_color = texture(image, model_uv).rgb; 
    float luminance = base_color.x*0.299 + base_color.y*0.587 + base_color.z*0.114;
    FragColor = vec4(luminance, luminance, luminance, 1.0); 
}
