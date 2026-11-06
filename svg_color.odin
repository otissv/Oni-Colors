package oni_colors

import "core:math"
import "core:strconv"
import "core:strings"
import "core:unicode"

/*
Colour-space policy for interpolating SVG gradient stops.
*/
Color_Interpolation :: enum u8 {
	sRGB,
	Linear_RGB,
}

@(private)
svg_named_color_entry :: struct {
	name:  string,
	color: RGBA,
}

// SVG 1.1 / CSS Color Level 3 extended colour keywords (147 entries).
@(private)
SVG_NAMED_COLORS := [?]svg_named_color_entry{
	{"aliceblue", {240, 248, 255, 255}},
	{"antiquewhite", {250, 235, 215, 255}},
	{"aqua", {0, 255, 255, 255}},
	{"aquamarine", {127, 255, 212, 255}},
	{"azure", {240, 255, 255, 255}},
	{"beige", {245, 245, 220, 255}},
	{"bisque", {255, 228, 196, 255}},
	{"black", {0, 0, 0, 255}},
	{"blanchedalmond", {255, 235, 205, 255}},
	{"blue", {0, 0, 255, 255}},
	{"blueviolet", {138, 43, 226, 255}},
	{"brown", {165, 42, 42, 255}},
	{"burlywood", {222, 184, 135, 255}},
	{"cadetblue", {95, 158, 160, 255}},
	{"chartreuse", {127, 255, 0, 255}},
	{"chocolate", {210, 105, 30, 255}},
	{"coral", {255, 127, 80, 255}},
	{"cornflowerblue", {100, 149, 237, 255}},
	{"cornsilk", {255, 248, 220, 255}},
	{"crimson", {220, 20, 60, 255}},
	{"cyan", {0, 255, 255, 255}},
	{"darkblue", {0, 0, 139, 255}},
	{"darkcyan", {0, 139, 139, 255}},
	{"darkgoldenrod", {184, 134, 11, 255}},
	{"darkgray", {169, 169, 169, 255}},
	{"darkgreen", {0, 100, 0, 255}},
	{"darkgrey", {169, 169, 169, 255}},
	{"darkkhaki", {189, 183, 107, 255}},
	{"darkmagenta", {139, 0, 139, 255}},
	{"darkolivegreen", {85, 107, 47, 255}},
	{"darkorange", {255, 140, 0, 255}},
	{"darkorchid", {153, 50, 204, 255}},
	{"darkred", {139, 0, 0, 255}},
	{"darksalmon", {233, 150, 122, 255}},
	{"darkseagreen", {143, 188, 143, 255}},
	{"darkslateblue", {72, 61, 139, 255}},
	{"darkslategray", {47, 79, 79, 255}},
	{"darkslategrey", {47, 79, 79, 255}},
	{"darkturquoise", {0, 206, 209, 255}},
	{"darkviolet", {148, 0, 211, 255}},
	{"deeppink", {255, 20, 147, 255}},
	{"deepskyblue", {0, 191, 255, 255}},
	{"dimgray", {105, 105, 105, 255}},
	{"dimgrey", {105, 105, 105, 255}},
	{"dodgerblue", {30, 144, 255, 255}},
	{"firebrick", {178, 34, 34, 255}},
	{"floralwhite", {255, 250, 240, 255}},
	{"forestgreen", {34, 139, 34, 255}},
	{"fuchsia", {255, 0, 255, 255}},
	{"gainsboro", {220, 220, 220, 255}},
	{"ghostwhite", {248, 248, 255, 255}},
	{"gold", {255, 215, 0, 255}},
	{"goldenrod", {218, 165, 32, 255}},
	{"gray", {128, 128, 128, 255}},
	{"green", {0, 128, 0, 255}},
	{"greenyellow", {173, 255, 47, 255}},
	{"grey", {128, 128, 128, 255}},
	{"honeydew", {240, 255, 240, 255}},
	{"hotpink", {255, 105, 180, 255}},
	{"indianred", {205, 92, 92, 255}},
	{"indigo", {75, 0, 130, 255}},
	{"ivory", {255, 255, 240, 255}},
	{"khaki", {240, 230, 140, 255}},
	{"lavender", {230, 230, 250, 255}},
	{"lavenderblush", {255, 240, 245, 255}},
	{"lawngreen", {124, 252, 0, 255}},
	{"lemonchiffon", {255, 250, 205, 255}},
	{"lightblue", {173, 216, 230, 255}},
	{"lightcoral", {240, 128, 128, 255}},
	{"lightcyan", {224, 255, 255, 255}},
	{"lightgoldenrodyellow", {250, 250, 210, 255}},
	{"lightgray", {211, 211, 211, 255}},
	{"lightgreen", {144, 238, 144, 255}},
	{"lightgrey", {211, 211, 211, 255}},
	{"lightpink", {255, 182, 193, 255}},
	{"lightsalmon", {255, 160, 122, 255}},
	{"lightseagreen", {32, 178, 170, 255}},
	{"lightskyblue", {135, 206, 250, 255}},
	{"lightslategray", {119, 136, 153, 255}},
	{"lightslategrey", {119, 136, 153, 255}},
	{"lightsteelblue", {176, 196, 222, 255}},
	{"lightyellow", {255, 255, 224, 255}},
	{"lime", {0, 255, 0, 255}},
	{"limegreen", {50, 205, 50, 255}},
	{"linen", {250, 240, 230, 255}},
	{"magenta", {255, 0, 255, 255}},
	{"maroon", {128, 0, 0, 255}},
	{"mediumaquamarine", {102, 205, 170, 255}},
	{"mediumblue", {0, 0, 205, 255}},
	{"mediumorchid", {186, 85, 211, 255}},
	{"mediumpurple", {147, 112, 219, 255}},
	{"mediumseagreen", {60, 179, 113, 255}},
	{"mediumslateblue", {123, 104, 238, 255}},
	{"mediumspringgreen", {0, 250, 154, 255}},
	{"mediumturquoise", {72, 209, 204, 255}},
	{"mediumvioletred", {199, 21, 133, 255}},
	{"midnightblue", {25, 25, 112, 255}},
	{"mintcream", {245, 255, 250, 255}},
	{"mistyrose", {255, 228, 225, 255}},
	{"moccasin", {255, 228, 181, 255}},
	{"navajowhite", {255, 222, 173, 255}},
	{"navy", {0, 0, 128, 255}},
	{"oldlace", {253, 245, 230, 255}},
	{"olive", {128, 128, 0, 255}},
	{"olivedrab", {107, 142, 35, 255}},
	{"orange", {255, 165, 0, 255}},
	{"orangered", {255, 69, 0, 255}},
	{"orchid", {218, 112, 214, 255}},
	{"palegoldenrod", {238, 232, 170, 255}},
	{"palegreen", {152, 251, 152, 255}},
	{"paleturquoise", {175, 238, 238, 255}},
	{"palevioletred", {219, 112, 147, 255}},
	{"papayawhip", {255, 239, 213, 255}},
	{"peachpuff", {255, 218, 185, 255}},
	{"peru", {205, 133, 63, 255}},
	{"pink", {255, 192, 203, 255}},
	{"plum", {221, 160, 221, 255}},
	{"powderblue", {176, 224, 230, 255}},
	{"purple", {128, 0, 128, 255}},
	{"red", {255, 0, 0, 255}},
	{"rosybrown", {188, 143, 143, 255}},
	{"royalblue", {65, 105, 225, 255}},
	{"saddlebrown", {139, 69, 19, 255}},
	{"salmon", {250, 128, 114, 255}},
	{"sandybrown", {244, 164, 96, 255}},
	{"seagreen", {46, 139, 87, 255}},
	{"seashell", {255, 245, 238, 255}},
	{"sienna", {160, 82, 45, 255}},
	{"silver", {192, 192, 192, 255}},
	{"skyblue", {135, 206, 235, 255}},
	{"slateblue", {106, 90, 205, 255}},
	{"slategray", {112, 128, 144, 255}},
	{"slategrey", {112, 128, 144, 255}},
	{"snow", {255, 250, 250, 255}},
	{"springgreen", {0, 255, 127, 255}},
	{"steelblue", {70, 130, 180, 255}},
	{"tan", {210, 180, 140, 255}},
	{"teal", {0, 128, 128, 255}},
	{"thistle", {216, 191, 216, 255}},
	{"tomato", {255, 99, 71, 255}},
	{"turquoise", {64, 224, 208, 255}},
	{"violet", {238, 130, 238, 255}},
	{"wheat", {245, 222, 179, 255}},
	{"white", {255, 255, 255, 255}},
	{"whitesmoke", {245, 245, 245, 255}},
	{"yellow", {255, 255, 0, 255}},
	{"yellowgreen", {154, 205, 50, 255}},
}

/*
Parses an SVG/CSS colour string into sRGB RGBA.

Accepts hex, SVG named colours, `transparent`, `rgb()`/`rgba()`, and
`hsl()`/`hsla()`. Paint keywords `none` and `currentColor` are rejected.
*/
svg_color_parse :: proc(text: string) -> (RGBA, bool) {
	s := strings.trim_space(text)
	if len(s) == 0 {
		return {}, false
	}

	if s[0] == '#' {
		return hex_parse(s)
	}

	lower := strings.to_lower(s, context.temp_allocator)
	if lower == "transparent" {
		return {0, 0, 0, 0}, true
	}

	if strings.has_prefix(lower, "rgb") {
		return svg_parse_rgb_function(lower)
	}

	if strings.has_prefix(lower, "hsl") {
		return svg_parse_hsl_function(lower)
	}

	for entry in SVG_NAMED_COLORS {
		if entry.name == lower {
			return entry.color, true
		}
	}

	return {}, false
}

/*
Linearly interpolates two sRGB colours in the requested colour space.
Offsets outside 0..1 are clamped. Alpha is always interpolated in straight space.
*/
rgba_lerp :: proc(a, b: RGBA, t: f32, space: Color_Interpolation = .sRGB) -> RGBA {
	u := color_clamp01(t)
	alpha := (1 - u) * (f32(a.a) / 255) + u * (f32(b.a) / 255)

	switch space {
	case .sRGB:
		return {
			color_u8_from01((1 - u) * (f32(a.r) / 255) + u * (f32(b.r) / 255)),
			color_u8_from01((1 - u) * (f32(a.g) / 255) + u * (f32(b.g) / 255)),
			color_u8_from01((1 - u) * (f32(a.b) / 255) + u * (f32(b.b) / 255)),
			color_u8_from01(alpha),
		}
	case .Linear_RGB:
		ar := color_srgb_to_linear(f32(a.r) / 255)
		ag := color_srgb_to_linear(f32(a.g) / 255)
		ab := color_srgb_to_linear(f32(a.b) / 255)
		br := color_srgb_to_linear(f32(b.r) / 255)
		bg := color_srgb_to_linear(f32(b.g) / 255)
		bb := color_srgb_to_linear(f32(b.b) / 255)
		return {
			color_u8_from01(color_linear_to_srgb((1 - u) * ar + u * br)),
			color_u8_from01(color_linear_to_srgb((1 - u) * ag + u * bg)),
			color_u8_from01(color_linear_to_srgb((1 - u) * ab + u * bb)),
			color_u8_from01(alpha),
		}
	}

	return a
}

@(private)
svg_parse_rgb_function :: proc(lower: string) -> (RGBA, bool) {
	has_alpha := strings.has_prefix(lower, "rgba")
	prefix_len := has_alpha ? 4 : 3
	inner, ok := svg_function_args(lower, prefix_len)
	if !ok {
		return {}, false
	}

	parts, parts_ok := svg_split_args(inner)
	if !parts_ok {
		return {}, false
	}

	defer delete(parts)
	needed := has_alpha ? 4 : 3
	if len(parts) != needed {
		return {}, false
	}

	r, r_ok := svg_parse_channel(parts[0], false)
	g, g_ok := svg_parse_channel(parts[1], false)
	b, b_ok := svg_parse_channel(parts[2], false)
	if !r_ok || !g_ok || !b_ok {
		return {}, false
	}

	a: u8 = 255
	if has_alpha {
		af, a_ok := svg_parse_alpha(parts[3])
		if !a_ok {
			return {}, false
		}
		a = color_u8_from01(af)
	}

	return {r, g, b, a}, true
}

@(private)
svg_parse_hsl_function :: proc(lower: string) -> (RGBA, bool) {
	has_alpha := strings.has_prefix(lower, "hsla")
	prefix_len := has_alpha ? 4 : 3
	inner, ok := svg_function_args(lower, prefix_len)
	if !ok {
		return {}, false
	}

	parts, parts_ok := svg_split_args(inner)
	if !parts_ok {
		return {}, false
	}

	defer delete(parts)
	needed := has_alpha ? 4 : 3
	if len(parts) != needed {
		return {}, false
	}

	h, h_ok := svg_parse_number(parts[0])
	s, s_ok := svg_parse_percent(parts[1])
	l, l_ok := svg_parse_percent(parts[2])
	if !h_ok || !s_ok || !l_ok {
		return {}, false
	}

	alpha: f32 = 1
	if has_alpha {
		af, a_ok := svg_parse_alpha(parts[3])
		if !a_ok {
			return {}, false
		}

		alpha = af
	}

	return hsla_to_rgba({f32(h), s, l, alpha}), true
}

@(private)
svg_function_args :: proc(lower: string, prefix_len: int) -> (string, bool) {
	if len(lower) < prefix_len + 2 || lower[prefix_len] != '(' || lower[len(lower) - 1] != ')' {
		return {}, false
	}

	return strings.trim_space(lower[prefix_len + 1:len(lower) - 1]), true
}

@(private)
svg_split_args :: proc(inner: string) -> ([dynamic]string, bool) {
	parts: [dynamic]string
	start := 0
	for i in 0 ..= len(inner) {
		at_end := i == len(inner)
		if !at_end && inner[i] != ',' {
			continue
		}

		part := strings.trim_space(inner[start:i])
		if len(part) == 0 {
			delete(parts)
			return nil, false
		}

		append(&parts, part)
		start = i + 1
	}

	return parts, true
}

@(private)
svg_parse_channel :: proc(text: string, allow_number_as_percent: bool) -> (u8, bool) {
	_ = allow_number_as_percent
	s := strings.trim_space(text)
	if strings.has_suffix(s, "%") {
		value, ok := svg_parse_percent(s)
		if !ok {
			return 0, false
		}

		return color_u8_from01(value), true
	}

	value, ok := svg_parse_number(s)
	if !ok || value < 0 || value > 255 {
		return 0, false
	}

	return u8(math.round(value)), true
}

@(private)
svg_parse_percent :: proc(text: string) -> (f32, bool) {
	s := strings.trim_space(text)
	if !strings.has_suffix(s, "%") {
		return 0, false
	}

	value, ok := svg_parse_number(s[:len(s) - 1])
	if !ok {
		return 0, false
	}

	return color_clamp01(f32(value / 100)), true
}

@(private)
svg_parse_alpha :: proc(text: string) -> (f32, bool) {
	s := strings.trim_space(text)
	if strings.has_suffix(s, "%") {
		return svg_parse_percent(s)
	}

	value, ok := svg_parse_number(s)
	if !ok {
		return 0, false
	}

	return color_clamp01(f32(value)), true
}

@(private)
svg_parse_number :: proc(text: string) -> (f64, bool) {
	s := strings.trim_space(text)
	if len(s) == 0 {
		return 0, false
	}

	for ch in s {
		if unicode.is_letter(ch) {
			return 0, false
		}
	}

	value, ok := strconv.parse_f64(s)
	if !ok || math.is_nan(value) || math.is_inf(value) {
		return 0, false
	}

	return value, true
}
