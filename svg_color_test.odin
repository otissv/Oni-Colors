#+test
package oni_colors

import "core:testing"

@(test)
svg_color_parse_hex_and_transparent :: proc(t: ^testing.T) {
	c, ok := svg_color_parse("#f00")
	testing.expect(t, ok)
	expect_rgba(t, c, {255, 0, 0, 255})

	c, ok = svg_color_parse("#00ff0080")
	testing.expect(t, ok)
	expect_rgba(t, c, {0, 255, 0, 128})

	c, ok = svg_color_parse("transparent")
	testing.expect(t, ok)
	expect_rgba(t, c, {0, 0, 0, 0})

	c, ok = svg_color_parse(" TRANSPARENT ")
	testing.expect(t, ok)
	expect_rgba(t, c, {0, 0, 0, 0})
}

@(test)
svg_color_parse_named_colours :: proc(t: ^testing.T) {
	c, ok := svg_color_parse("rebeccapurple")
	testing.expect(t, !ok)

	c, ok = svg_color_parse("crimson")
	testing.expect(t, ok)
	expect_rgba(t, c, {220, 20, 60, 255})

	c, ok = svg_color_parse("DarkSlateGray")
	testing.expect(t, ok)
	expect_rgba(t, c, {47, 79, 79, 255})

	c, ok = svg_color_parse("grey")
	testing.expect(t, ok)
	expect_rgba(t, c, {128, 128, 128, 255})
}

@(test)
svg_color_parse_rgb_rgba_functions :: proc(t: ^testing.T) {
	c, ok := svg_color_parse("rgb(255, 128, 0)")
	testing.expect(t, ok)
	expect_rgba(t, c, {255, 128, 0, 255})

	c, ok = svg_color_parse("rgba(0, 255, 0, 0.5)")
	testing.expect(t, ok)
	expect_rgba(t, c, {0, 255, 0, 128})

	c, ok = svg_color_parse("rgb(100%, 0%, 50%)")
	testing.expect(t, ok)
	expect_rgba(t, c, {255, 0, 128, 255})

	c, ok = svg_color_parse("rgba(0, 0, 255, 50%)")
	testing.expect(t, ok)
	expect_rgba(t, c, {0, 0, 255, 128})

	_, ok = svg_color_parse("rgb(256, 0, 0)")
	testing.expect(t, !ok)

	_, ok = svg_color_parse("rgb(0, 0)")
	testing.expect(t, !ok)

	_, ok = svg_color_parse("rgb(255,,0)")
	testing.expect(t, !ok)

	_, ok = svg_color_parse("rgba(255,0,,0.5)")
	testing.expect(t, !ok)

	_, ok = svg_color_parse("rgb(255,0,0,)")
	testing.expect(t, !ok)
}

@(test)
svg_color_parse_hsl_hsla_functions :: proc(t: ^testing.T) {
	c, ok := svg_color_parse("hsl(0, 100%, 50%)")
	testing.expect(t, ok)
	expect_rgba(t, c, {255, 0, 0, 255})

	c, ok = svg_color_parse("hsla(120, 100%, 50%, 0.25)")
	testing.expect(t, ok)
	expect_rgba(t, c, {0, 255, 0, 64})

	c, ok = svg_color_parse("hsl(240,100%,50%)")
	testing.expect(t, ok)
	expect_rgba(t, c, {0, 0, 255, 255})

	_, ok = svg_color_parse("hsl(0, 100, 50%)")
	testing.expect(t, !ok)
}

@(test)
svg_color_parse_rejects_paint_keywords_and_junk :: proc(t: ^testing.T) {
	_, ok := svg_color_parse("none")
	testing.expect(t, !ok)

	_, ok = svg_color_parse("currentColor")
	testing.expect(t, !ok)

	_, ok = svg_color_parse("")
	testing.expect(t, !ok)

	_, ok = svg_color_parse("url(#g)")
	testing.expect(t, !ok)
}

@(test)
rgba_lerp_srgb_and_linear_differ :: proc(t: ^testing.T) {
	a := RGBA{0, 0, 0, 255}
	b := RGBA{255, 255, 255, 255}
	s := rgba_lerp(a, b, 0.5, .sRGB)
	l := rgba_lerp(a, b, 0.5, .Linear_RGB)
	testing.expect(t, s != l)
	expect_rgba(t, s, {128, 128, 128, 255})
	testing.expect(t, l.r > 180)
	testing.expect(t, l.a == 255)
}

@(test)
rgba_lerp_respects_stop_opacity :: proc(t: ^testing.T) {
	a := RGBA{255, 0, 0, 0}
	b := RGBA{0, 0, 255, 255}
	mid := rgba_lerp(a, b, 0.5, .sRGB)
	expect_rgba(t, mid, {128, 0, 128, 128})
}
