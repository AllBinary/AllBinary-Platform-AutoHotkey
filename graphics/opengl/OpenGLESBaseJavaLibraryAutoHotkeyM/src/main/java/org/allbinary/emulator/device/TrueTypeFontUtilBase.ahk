; Generated Code Do Not Modify
; package org.allbinary.emulator.device

class TrueTypeFontUtilBase extends JObject {
    f_shortPattern := JNull
    f_patternAsBytes := JNull
    f_pattern := JNull
    f_charArray := JNull
    f__characterWidth := JNull
    f_characterArray := JNull
    f_size := 0
    f_lastCapIndex := 0
    f_currentFont := JNull
    f_scale := 0
    f_CELLS_PER_ROW := 0
    f_fontSize := 0
    f_baseCharWidth := 0
    f_cellSize := 0
    f_textureSize := 0
    f_actualCellsPerRow := 0

    initFields_TrueTypeFontUtilBase() {
        this.f_patternAsBytes := [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(84))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(84))), 34, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(93))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(93))), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(82))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(82))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(87))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(87)))]
        this.f_pattern := JString.newString_1(this.f_patternAsBytes)
        this.f_charArray := [0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6f, 0x50, 0x56, 0x6b, 0x51, 0x52, 0x5a, 0x6a, 0x5c, 0x60, 0x5b, 0x62, 0x72, 0x63, 0x4b, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xa, 0x6c, 0x69, 0x74, 0x64, 0x75, 0x4c, 0x70, 0xb, 0xc, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2a, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2b, 0x2c, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7b, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0]
        this.f__characterWidth := JR.newArray(this.f_pattern.length_0(), 0)
        this.f_characterArray := JR.newArray(1, 0)
        this.f_size := this.f_pattern.length_0()
        this.f_lastCapIndex := this.f_pattern.indexOf_1(JR.charString(90))
        this.f_currentFont := Font.getDefaultFont_0()
    }
    jinit_TrueTypeFontUtilBase_1(l_scale) {
        this.jinit_JObject_0()
        this.initFields_TrueTypeFontUtilBase()
        l_shortPattern := StringUtil.getInstance_0().f_EMPTY_STRING
        if (AvianUtil.isAvian_0()) {
            l_shortPatterAsByteArray := [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(84))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(84))), 34, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(93))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(93))), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(82))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(82))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(87))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(87)))]
            l_shortPattern := JString.newString_1(l_shortPatterAsByteArray)
        } else {
            l_shortPatterAsByteArray := [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(84))), 34, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(93))), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(82))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(87)))]
            l_shortPattern := JString.newString_1(l_shortPatterAsByteArray)
        }
        this.f_shortPattern := l_shortPattern
        this.f_scale := l_scale
        this.f_CELLS_PER_ROW := 16
        this.f_fontSize := JR.i32((JR.i32(20 + 6)) * this.f_scale)
        this.f_baseCharWidth := JR.i32(this.f_fontSize + (JR.i32(6 * this.f_scale)))
        this.f_cellSize := JR.i32(this.f_fontSize + (JR.i32(6 * this.f_scale)))
        this.f_textureSize := this.getAsTextureSize_1(JR.i32(this.f_CELLS_PER_ROW * this.f_cellSize))
        this.f_actualCellsPerRow := JR.idiv(this.f_textureSize, this.f_cellSize)
        return this
    }
    getAsTextureSize_1(l_textureSize) {
        if ((l_textureSize <= 64)) {
            l_textureSize := 64
        } else if ((l_textureSize <= 128)) {
            l_textureSize := 128
        } else if ((l_textureSize <= 256)) {
            l_textureSize := 256
        } else if ((l_textureSize <= 512)) {
            l_textureSize := 512
        } else if ((l_textureSize <= 1024)) {
            l_textureSize := 1024
        }
        return l_textureSize
    }
    getCellSize_1(l_cellSize) {
        if ((l_cellSize <= 16)) {
            l_cellSize := 16
        } else if ((l_cellSize <= 32)) {
            l_cellSize := 32
        } else if ((l_cellSize <= 64)) {
            l_cellSize := 64
        } else if ((l_cellSize <= 128)) {
            l_cellSize := 128
        } else if ((l_cellSize <= 256)) {
            l_cellSize := 256
        }
        return l_cellSize
    }
    getYOffset_0() {
        return (JR.i32((JR.i32(this.f_scale - 1)) * this.f_cellSize))
    }
}


