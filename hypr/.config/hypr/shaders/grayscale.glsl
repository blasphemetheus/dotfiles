// Grayscale (accessibility / focus aid). Toggled by
// `hyprinput --toggle grayscale` or the hyprinput Accessibility page, through
// hyprshade (see invert.glsl). Rec. 709 luma weights. Added 2026-12-16.

#version 300 es
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
out vec4 fragColor;

void main() {
    vec4 c = texture(tex, v_texcoord);
    float y = dot(c.rgb, vec3(0.2126, 0.7152, 0.0722));
    fragColor = vec4(vec3(y), c.a);
}
