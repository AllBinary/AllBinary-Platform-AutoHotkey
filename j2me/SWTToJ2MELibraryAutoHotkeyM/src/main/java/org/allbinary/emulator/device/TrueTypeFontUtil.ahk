; Generated Code Do Not Modify
; package org.allbinary.emulator.device

class TrueTypeFontUtil extends TrueTypeFontUtilBase {
    f_preResourceImageUtil := JNull
    f_widthFloatArray := JNull
    f_fontImage := JNull
    f_widthScale := 0.0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TrueTypeFontUtil")
            return
        TrueTypeFontUtil.f_instance := TrueTypeFontUtil().jinit_TrueTypeFontUtil_0()
    }

    initFields_TrueTypeFontUtil() {
        this.f_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
        this.f_fontImage := OpenGLESImage.f_NULL_OPENGL_IMAGE
    }
    static getInstance_0() {
        return TrueTypeFontUtil.f_instance
    }
    jinit_TrueTypeFontUtil_0() {
        this.jinit_TrueTypeFontUtilBase_1(2)
        this.initFields_TrueTypeFontUtil()
        if (AvianUtil.isAvian_0()) {
            this.f_widthFloatArray := [JR.f32(1504.0), JR.f32(967.0), JR.f32(527.0), JR.f32(961.0), JR.f32(957.0), JR.f32(1087.0), JR.f32(920.0), JR.f32(954.0), JR.f32(973.0), JR.f32(961.0), JR.f32(955.0), JR.f32(1296.0), JR.f32(1013.0), JR.f32(1106.0), JR.f32(1167.0), JR.f32(815.0), JR.f32(815.0), JR.f32(1216.0), JR.f32(1110.0), JR.f32(170.0), JR.f32(520.0), JR.f32(1056.0), JR.f32(815.0), JR.f32(1448.0), JR.f32(1142.0), JR.f32(1345.0), JR.f32(927.0), JR.f32(1345.0), JR.f32(1030.0), JR.f32(920.0), JR.f32(1096.0), JR.f32(1119.0), JR.f32(1219.0), JR.f32(1841.0), JR.f32(1166.0), JR.f32(1147.0), JR.f32(1005.0), JR.f32(879.0), JR.f32(965.0), JR.f32(792.0), JR.f32(964.0), JR.f32(927.0), JR.f32(753.0), JR.f32(1034.0), JR.f32(916.0), JR.f32(196.0), JR.f32(469.0), JR.f32(877.0), JR.f32(166.0), JR.f32(1563.0), JR.f32(916.0), JR.f32(1007.0), JR.f32(965.0), JR.f32(964.0), JR.f32(631.0), JR.f32(777.0), JR.f32(649.0), JR.f32(917.0), JR.f32(1026.0), JR.f32(1548.0), JR.f32(993.0), JR.f32(1028.0), JR.f32(795.0), JR.f32(241.0), JR.f32(798.0), JR.f32(241.0), JR.f32(905.0), JR.f32(1477.0), JR.f32(393.0), JR.f32(961.0), JR.f32(961.0), JR.f32(961.0), JR.f32(961.0), JR.f32(555.0), JR.f32(1029.0), JR.f32(1010.0), JR.f32(1378.0), JR.f32(952.0), JR.f32(952.0), JR.f32(952.0), JR.f32(952.0), JR.f32(463.0), JR.f32(463.0), JR.f32(926.0), JR.f32(961.0), JR.f32(491.0), JR.f32(930.0), JR.f32(457.0), JR.f32(457.0), JR.f32(644.0), JR.f32(643.0), JR.f32(326.0), JR.f32(186.0), JR.f32(1219.0), JR.f32(241.0), JR.f32(1599.0), JR.f32(961.0), JR.f32(302.0), JR.f32(711.0), JR.f32(961.0), JR.f32(961.0), JR.f32(710.0), JR.f32(141.0), JR.f32(1504.0), JR.f32(1504.0), JR.f32(1504.0), JR.f32(1504.0), JR.f32(1504.0), JR.f32(1504.0), JR.f32(1504.0), JR.f32(1504.0)]
        } else {
            this.f_widthFloatArray := [JR.f32(1504.0), JR.f32(967.0), JR.f32(527.0), JR.f32(961.0), JR.f32(957.0), JR.f32(1087.0), JR.f32(920.0), JR.f32(954.0), JR.f32(973.0), JR.f32(961.0), JR.f32(955.0), JR.f32(1296.0), JR.f32(1013.0), JR.f32(1106.0), JR.f32(1167.0), JR.f32(815.0), JR.f32(815.0), JR.f32(1216.0), JR.f32(1110.0), JR.f32(170.0), JR.f32(520.0), JR.f32(1056.0), JR.f32(815.0), JR.f32(1448.0), JR.f32(1142.0), JR.f32(1345.0), JR.f32(927.0), JR.f32(1345.0), JR.f32(1030.0), JR.f32(920.0), JR.f32(1096.0), JR.f32(1119.0), JR.f32(1219.0), JR.f32(1841.0), JR.f32(1166.0), JR.f32(1147.0), JR.f32(1005.0), JR.f32(879.0), JR.f32(965.0), JR.f32(792.0), JR.f32(964.0), JR.f32(927.0), JR.f32(753.0), JR.f32(1034.0), JR.f32(916.0), JR.f32(196.0), JR.f32(469.0), JR.f32(877.0), JR.f32(166.0), JR.f32(1563.0), JR.f32(916.0), JR.f32(1007.0), JR.f32(965.0), JR.f32(964.0), JR.f32(631.0), JR.f32(777.0), JR.f32(649.0), JR.f32(917.0), JR.f32(1026.0), JR.f32(1548.0), JR.f32(993.0), JR.f32(1028.0), JR.f32(795.0), JR.f32(241.0), JR.f32(798.0), JR.f32(241.0), JR.f32(905.0), JR.f32(1477.0), JR.f32(393.0), JR.f32(961.0), JR.f32(555.0), JR.f32(1029.0), JR.f32(1010.0), JR.f32(1378.0), JR.f32(952.0), JR.f32(463.0), JR.f32(463.0), JR.f32(926.0), JR.f32(961.0), JR.f32(491.0), JR.f32(930.0), JR.f32(457.0), JR.f32(457.0), JR.f32(644.0), JR.f32(643.0), JR.f32(326.0), JR.f32(186.0), JR.f32(1219.0), JR.f32(241.0), JR.f32(1599.0), JR.f32(961.0), JR.f32(302.0), JR.f32(711.0), JR.f32(961.0), JR.f32(961.0), JR.f32(710.0), JR.f32(141.0), JR.f32(1504.0), JR.f32(1504.0)]
        }
        this.f_widthScale := (((JR.eq(this.f_scale, 2))) ? JR.f32(1.2) : JR.f32(1.0))
        return this
    }
    getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor) {
        try {
            if ((JR.eq(this.f_fontImage, OpenGLESImage.f_NULL_OPENGL_IMAGE))) {
                l_canvasStrings := CanvasStrings.getInstance_0()
                l_openGLCapabilities := OpenGLCapabilities.getInstance_0()
                if ((l_openGLCapabilities.isTextureSizeValid_1(1024) && (JR.eq(this.f_scale, 2)))) {
                    l_FONT_ATLAS_1024 := "/font_1024.png"
                    l_image := Image.createImageFromInputStream_1(ResourceUtil.getInstance_0().getResourceAsStream_1(l_FONT_ATLAS_1024))
                    l_image.setName_1(l_canvasStrings.f_FONT_ATLAS)
                    this.f_fontImage := this.f_preResourceImageUtil.encapsulate_1(l_image)
                } else if (l_openGLCapabilities.isTextureSizeValid_1(512)) {
                    l_FONT_ATLAS_512 := "/font_512.png"
                    l_image := Image.createImageFromInputStream_1(ResourceUtil.getInstance_0().getResourceAsStream_1(l_FONT_ATLAS_512))
                    l_image.setName_1(l_canvasStrings.f_FONT_ATLAS)
                    this.f_fontImage := this.f_preResourceImageUtil.encapsulate_1(l_image)
                } else {
                    l_FONT_ATLAS_512 := "/font_512.png"
                    l_image := Image.createImageFromInputStream_1(ResourceUtil.getInstance_0().getResourceAsStream_1(l_FONT_ATLAS_512))
                    l_image.setName_1(l_canvasStrings.f_FONT_ATLAS)
                    this.f_fontImage := this.f_preResourceImageUtil.encapsulate_1(l_image)
                }
                return this.f_fontImage
            } else {
                return this.f_fontImage
            }
        } catch Any as jcaughtN80071e {
            jcaughtN80071 := JR.caught(jcaughtN80071e)
            if (JR.instanceOf(jcaughtN80071, "Exception")) {
                l_e := jcaughtN80071
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_EXCEPTION, l_e)
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            } else {
                throw jcaughtN80071
            }
        }
    }
    saveFontAtlasAsFile_0() {
        l_image := this.getFontBitmap_3(JNull, this.f_cellSize, BasicColorFactory.getInstance_0().f_WHITE)
        l_imageLoader := ImageLoader().jinit_ImageLoader_0()
        l_width := l_image.getWidth_0()
        l_height := l_image.getHeight_0()
        l_pixels := JR.newArray(JR.i32(l_width * l_height), 0)
        l_image.getRGB_7(l_pixels, 0, l_width, 0, 0, l_width, l_height)
        l_imageData := ImageData().jinit_ImageData_4(l_width, l_height, 32, PaletteData().jinit_PaletteData_3(0xFF0000, 0xFF00, 0xFF))
        l_index := 0
        jforN81795 := true
        while ((jforN81795 ? (jforN81795 := false, true) : (l_index++, true)) && ((l_index < l_pixels.Length))) {
            l_pixels[l_index + 1] := (l_pixels[l_index + 1] & 0xFFFFFF)
        }
        l_row := 0
        jforN81910 := true
        while ((jforN81910 ? (jforN81910 := false, true) : (l_row++, true)) && ((l_row < l_height))) {
            l_imageData.setPixels_5(0, l_row, l_width, l_pixels, JR.i32(l_row * l_width))
        }
        l_imageData.f_transparentPixel := l_imageData.getPixel_2(0, 0)
        l_imageLoader.f_data := [l_imageData]
        l_imageLoader.save_2((CommonSeps.getInstance_0().f_PERIOD . CanvasStrings.getInstance_0().f_FONT_ATLAS), SWT.f_IMAGE_PNG)
    }
    getFontBitmap_3(l_filename, l_cellSize, l_basicColor) {
        l_cellsPerRow2 := (this.f_CELLS_PER_ROW * 2)
        l_cellsPerRow3 := (this.f_CELLS_PER_ROW * 3)
        l_cellsPerRow4 := (this.f_CELLS_PER_ROW * 4)
        l_cellsPerRow5 := (this.f_CELLS_PER_ROW * 5)
        l_cellsPerRow6 := (this.f_CELLS_PER_ROW * 6)
        l_cellsPerRow7 := (this.f_CELLS_PER_ROW * 7)
        l_image := Image.createImageWH_2(this.f_textureSize, this.f_textureSize)
        l_graphics := l_image.getGraphics_0()
        l_graphics.setColor_1(l_basicColor.intValue_0())
        l_biggestHeight := 0
        l_bounds := Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().createXY_2(0, 0), l_cellSize, l_cellSize)
        l_x := 0
        l_y := 0
        l_index := 0
        jforN82931 := true
        while ((jforN82931 ? (jforN82931 := false, true) : (l_index++, true)) && ((l_index < this.f_size))) {
            this.f_characterArray[1] := this.f_pattern.charAt_1(l_index)
            this.f__characterWidth[l_index + 1] := l_bounds.getMaxX_0()
            if ((JR.i32(l_bounds.getMaxY_0() - l_bounds.getPoint_0().getX_0()) > l_biggestHeight)) {
                l_biggestHeight := JR.i32(l_bounds.getMaxY_0() - l_bounds.getPoint_0().getX_0())
            }
            l_x := ((JR.rem(l_index, this.f_CELLS_PER_ROW)) * l_cellSize)
            l_x := JR.i32(l_x + ((l_cellSize >> ((1) & 31))))
            l_x := JR.i32(l_x - ((this.f__characterWidth[l_index + 1] >> ((1) & 31))))
            l_y := JR.i32(-(((l_cellSize >> ((1) & 31)))))
            if ((l_index >= this.f_CELLS_PER_ROW)) {
                l_y := JR.i32(l_y + l_cellSize)
            }
            if ((l_index >= l_cellsPerRow2)) {
                l_y := JR.i32(l_y + l_cellSize)
            }
            if ((l_index >= l_cellsPerRow3)) {
                l_y := JR.i32(l_y + l_cellSize)
            }
            if ((l_index >= l_cellsPerRow4)) {
                l_y := JR.i32(l_y + l_cellSize)
            }
            if ((l_index >= l_cellsPerRow5)) {
                l_y := JR.i32(l_y + l_cellSize)
            }
            if ((l_index >= l_cellsPerRow6)) {
                l_y := JR.i32(l_y + l_cellSize)
            }
            if ((l_index >= l_cellsPerRow7)) {
                l_y := JR.i32(l_y + l_cellSize)
            }
            l_y := JR.i32(l_y + l_cellSize)
            l_y := JR.i32(l_y - ((l_cellSize >> ((2) & 31))))
            l_graphics.drawChar_4(this.f_characterArray[1], l_x, l_y, 0)
        }
        return l_image
    }
    getFontWidths_2(l_filename, l_fontSize) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_index := 0
        jforN84080 := true
        while ((jforN84080 ? (jforN84080 := false, true) : (l_index++, true)) && ((l_index < this.f_size))) {
            this.f_characterArray[1] := this.f_pattern.charAt_1(l_index)
            if ((JR.eq(this.f_characterArray[1], 32))) {
                this.f__characterWidth[l_index + 1] := (JR.idiv(l_fontSize, 4))
            } else {
                l_shortPatternIndex := this.f_shortPattern.indexOf_1(this.f_characterArray[1])
                l_w := JR.i32(JR.d2i((JR.f32(JR.fdiv(this.f_widthFloatArray[l_shortPatternIndex + 1], 75.0)))) + 19)
                this.f__characterWidth[l_index + 1] := l_w
                if (((JR.eq(this.f_characterArray[1], 46)) || (JR.eq(this.f_characterArray[1], 49)))) {
                    this.f__characterWidth[l_index + 1] := (this.f__characterWidth[l_index + 1] + 4)
                }
                if (((this.f_characterArray[1] >= 97) && (this.f_characterArray[1] < 107))) {
                    this.f__characterWidth[l_index + 1] := (this.f__characterWidth[l_index + 1] - 2)
                }
                if (((this.f_characterArray[1] >= 107) && (this.f_characterArray[1] < 118))) {
                    this.f__characterWidth[l_index + 1] := (this.f__characterWidth[l_index + 1] - 4)
                }
                if (((this.f_characterArray[1] >= 118) && (this.f_characterArray[1] < 122))) {
                    this.f__characterWidth[l_index + 1] := (this.f__characterWidth[l_index + 1] - 8)
                }
                if ((JR.eq(this.f_characterArray[1], 68))) {
                    this.f__characterWidth[l_index + 1] := (this.f__characterWidth[l_index + 1] - 4)
                }
                if (((this.f_characterArray[1] >= 65) && (this.f_characterArray[1] <= 90))) {
                    this.f__characterWidth[l_index + 1] := (this.f__characterWidth[l_index + 1] - 2)
                }
            }
            this.f__characterWidth[l_index + 1] := JR.d2i(((this.f__characterWidth[l_index + 1] * this.f_widthScale)))
        }
        return this.f__characterWidth
    }
}


