// Shadergator first shader practice
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;

    vec2 center = vec2(0.5 + 0.2 * sin(iTime), 0.5 + 0.1 * cos(iTime * 2.0));
    vec2 point = (uv - center) * vec2(iResolution.x / iResolution.y, 1.0);

    vec3 paint = vec3(0.9, 0.6,0.9) + 0.1* sin(iTime + vec3(0.0,2.0,4.0));

    vec3 ballTop = vec3(1.0,0.8,0.4);
    vec3 ballBottom = vec3(0.95,0.25,0.45);
    vec3 col = mix(ballBottom, ballTop, uv.y);

    float size = 0.25+ 0.02 * sin(iTime*3.0);
    float dist = length(point);
    float circle = 1.0 - smoothstep(size - 0.01, size, dist);

    vec3 navy = vec3(0.03,0.02,0.15);
    vec3 violet = vec3(0.25,0.08,0.40);
    vec3 teal = vec3(0.05, 0.35, 0.45);
    //vec3 col = mix(navy,violet,smoothstep(0.0,0.5,uv.y));
    col = mix(col,teal,smoothstep(0.5,1.0,uv.y)*0.7);

    //float size = 0.25 + 0.02 * sin(iTime*3.0);
    //float dist = length(point);
    //float circle = 1.0 - smoothstep(size -0.01, size,dist);

    float glow = exp(-dist*5.0)*0.5;
    col += vec3(0.8,0.4,0.9)*glow;

    float ring = sin(dist * 40.0 - iTime * 4.0);
    ring = smoothstep(0.7,1.0,ring) * exp(-dist * 4.0) *0.3;
    col += vec3(0.6,0.5,1.0)*ring;

    

    //paint += 0.05* sin(iTime + vec3(0.0,2.0,4.0));

    vec2 lightSpot = point - vec2(-0.07,0.07);
    float shine = exp(-length(lightSpot)*12.0);
    vec3 ballColor = mix(paint, vec3(1.0), shine * 0.6);

    col = mix(col, ballColor, circle);
    
    vec2 moonSpot = vec2(cos(iTime * 2.0), sin(iTime * 2.0))*0.04;
    float littleMoon = 1.0 - smoothstep()


    fragColor = vec4(col, 1.0);

    

}
