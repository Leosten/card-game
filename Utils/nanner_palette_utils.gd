class_name NannerPaletteUtils

## Color constants extracted from the "Nanner" swatch
## (res://Art/Palette/nanner-2022-1x.png), in the same left-to-right
## order as the swatches in that image. Index 0 is the leftmost swatch.

const NANNER_00 := Color(0.9647059, 0.7686275, 0.7294118, 1.0) # #F6C4BA
const NANNER_01 := Color(0.8980392, 0.5215686, 0.5490196, 1.0) # #E5858C
const NANNER_02 := Color(0.7411765, 0.3176471, 0.427451, 1.0) # #BD516D
const NANNER_03 := Color(0.5019608, 0.2627451, 0.4196078, 1.0) # #80436B
const NANNER_04 := Color(0.2196078, 0.2078431, 0.3215686, 1.0) # #383552
const NANNER_05 := Color(0.345098, 0.2823529, 0.3686275, 1.0) # #58485E
const NANNER_06 := Color(0.5529412, 0.4823529, 0.5019608, 1.0) # #8D7B80
const NANNER_07 := Color(0.7294118, 0.6627451, 0.6509804, 1.0) # #BAA9A6
const NANNER_08 := Color(0.8588235, 0.8392157, 0.7921569, 1.0) # #DBD6CA
const NANNER_09 := Color(1, 0.9843137, 0.8705882, 1.0) # #FFFBDE
const NANNER_10 := Color(0.7254902, 0.9176471, 0.854902, 1.0) # #B9EADA
const NANNER_11 := Color(0.6901961, 0.8196078, 0.545098, 1.0) # #B0D18B
const NANNER_12 := Color(0.5058824, 0.7529412, 0.7764706, 1.0) # #81C0C6
const NANNER_13 := Color(0.4352941, 0.6156863, 0.5058824, 1.0) # #6F9D81
const NANNER_14 := Color(0.3254902, 0.4705882, 0.654902, 1.0) # #5378A7
const NANNER_15 := Color(0.2509804, 0.3960784, 0.4078431, 1.0) # #406568
const NANNER_16 := Color(0.2039216, 0.2941176, 0.4078431, 1.0) # #344B68
const NANNER_17 := Color(0.1568627, 0.1411765, 0.1803922, 1.0) # #28242E
const NANNER_18 := Color(0.3254902, 0.2313725, 0.2627451, 1.0) # #533B43
const NANNER_19 := Color(0.4588235, 0.3058824, 0.3058824, 1.0) # #754E4E
const NANNER_20 := Color(0.6039216, 0.3764706, 0.3137255, 1.0) # #9A6050
const NANNER_21 := Color(0.7686275, 0.4745098, 0.3411765, 1.0) # #C47957
const NANNER_22 := Color(0.7960784, 0.5764706, 0.4078431, 1.0) # #CB9368
const NANNER_23 := Color(0.8705882, 0.6980392, 0.4470588, 1.0) # #DEB272
const NANNER_24 := Color(0.8901961, 0.7843137, 0.5607843, 1.0) # #E3C88F
const NANNER_25 := Color(0.9294118, 0.8862745, 0.5843137, 1.0) # #EDE295
const NANNER_26 := Color(0.7294118, 0.4745098, 0.4, 1.0) # #BA7966
const NANNER_27 := Color(0.8666667, 0.6666667, 0.5647059, 1.0) # #DDAA90
const NANNER_28 := Color(0.9411765, 0.8588235, 0.7215686, 1.0) # #F0DBB8

const ALL_COLORS: Array[Color] = [
	NANNER_00, NANNER_01, NANNER_02, NANNER_03, NANNER_04, NANNER_05, NANNER_06,
	NANNER_07, NANNER_08, NANNER_09, NANNER_10, NANNER_11, NANNER_12, NANNER_13,
	NANNER_14, NANNER_15, NANNER_16, NANNER_17, NANNER_18, NANNER_19, NANNER_20,
	NANNER_21, NANNER_22, NANNER_23, NANNER_24, NANNER_25, NANNER_26, NANNER_27,
	NANNER_28,
]

# Returns the swatch at the given index (same left-to-right order as the
# source image), or white with a warning if the index is out of range.
static func get_color(index: int) -> Color:
	if index < 0 or index >= ALL_COLORS.size():
		push_warning("NannerPaletteUtils.get_color: index %d out of range" % index)
		return Color.WHITE
	return ALL_COLORS[index]
