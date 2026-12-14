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
    float r_value = round(base_color.x * 4.0) / 4.0; 
    float g_value = round(base_color.y * 4.0) / 4.0;
    float b_value = round(base_color.z * 4.0) / 4.0;  
    FragColor = vec4(r_value, g_value, b_value, 1.0);
}
