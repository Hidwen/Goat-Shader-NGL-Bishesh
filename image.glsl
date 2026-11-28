// Shadergator first shader practice
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec3 paint = vec3(0.2, 0.6, 0.9);
    fragColor = vec4(ut, 1.0);
}
