// Invert colors (accessibility). Toggled by `hyprinput --toggle invert` or the
// hyprinput Accessibility page, through hyprshade like blue-light-3500, so
// switching it off hands the screen back to the hyprshade schedule.
// Alpha is kept so transparent surfaces stay transparent. Added 2026-12-16.

#version 300 es
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
out vec4 fragColor;

void main() {
    vec4 c = texture(tex, v_texcoord);
    fragColor = vec4(1.0 - c.rgb, c.a);
}
