; Generated Code Do Not Modify
; package org.allbinary.emulator.device

class TrueTypeFontUtil extends TrueTypeFontUtilBase {
    f_logUtil := JNull
    f_preResourceImageUtil := JNull
    f_realFontSize := 0
    f_fontImage := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TrueTypeFontUtil")
            return
        TrueTypeFontUtil.f_instance := TrueTypeFontUtil().jinit_TrueTypeFontUtil_0()
    }

    initFields_TrueTypeFontUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
        this.f_realFontSize := 18
        this.f_fontImage := OpenGLESImage.f_NULL_OPENGL_IMAGE
    }
    static getInstance_0() {
        return TrueTypeFontUtil.f_instance
    }
    jinit_TrueTypeFontUtil_0() {
        this.jinit_TrueTypeFontUtilBase_1(1)
        this.initFields_TrueTypeFontUtil()
        return this
    }
    saveFontAtlasAsFile_0() {
        try {
            l_commonStrings := CommonStrings.getInstance_0()
            l_file := ResourceUtil.getInstance_0().getContext_0().getFilesDir_0()
            l_path := (JR.str(l_file.getAbsolutePath_0()) . CanvasStrings.getInstance_0().f_FONT_ATLAS)
            this.f_logUtil.putF_3(l_path, this, l_commonStrings.f_CONSTRUCTOR)
            l_fos := FileOutputStream().jinit_FileOutputStream_1(l_path)
            l_bitmap := (this.f_fontImage.f_openGLBitmap.getImage_0()).getBitmap_0()
            l_bitmap.compress_3(Bitmap.f_CompressFormat.f_PNG, 100, l_fos)
        } catch Any as jcaughtN82872e {
            jcaughtN82872 := JR.caught(jcaughtN82872e)
            if (JR.instanceOf(jcaughtN82872, "Exception")) {
                l_e := jcaughtN82872
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_EXCEPTION, l_e)
            } else {
                throw jcaughtN82872
            }
        }
    }
    getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor) {
        if ((JR.eq(this.f_fontImage, OpenGLESImage.f_NULL_OPENGL_IMAGE))) {
            l_cellsPerRow2 := (this.f_CELLS_PER_ROW * 2)
            l_cellsPerRow3 := (this.f_CELLS_PER_ROW * 3)
            l_cellsPerRow4 := (this.f_CELLS_PER_ROW * 4)
            l_cellsPerRow5 := (this.f_CELLS_PER_ROW * 5)
            l_cellsPerRow6 := (this.f_CELLS_PER_ROW * 6)
            l_cellsPerRow7 := (this.f_CELLS_PER_ROW * 7)
            l_typeface := Typeface.f_DEFAULT
            l_textureSize := this.getAsTextureSize_1((this.f_CELLS_PER_ROW * l_cellSize))
            l_bitmap := Bitmap.createBitmap_3(l_textureSize, l_textureSize, Bitmap.f_Config.f_ARGB_8888)
            l_canvas := Canvas().jinit_Canvas_1(l_bitmap)
            l_paint := Paint().jinit_Paint_0()
            l_paint.setTypeface_1(l_typeface)
            l_paint.setTextSize_1(JR.f32(this.f_realFontSize))
            l_paint.setAlpha_1(l_basicColor.f_alpha)
            l_paint.setColor_1(l_basicColor.intValue_0())
            l_biggestHeight := 0
            l_bounds := Rect().jinit_Rect_0()
            l_x := 0
            l_y := 0
            l_index := 0
            jforN84479 := true
            while ((jforN84479 ? (jforN84479 := false, true) : (l_index++, true)) && ((l_index < this.f_size))) {
                this.f_characterArray[1] := this.f_pattern.charAt_1(l_index)
                l_paint.getTextBounds_4(this.f_characterArray, 0, 1, l_bounds)
                this.f__characterWidth[l_index + 1] := l_bounds.f_right
                if (((l_bounds.f_bottom - l_bounds.f_top) > l_biggestHeight)) {
                    l_biggestHeight := (l_bounds.f_bottom - l_bounds.f_top)
                }
                l_x := ((JR.rem(l_index, this.f_CELLS_PER_ROW)) * l_cellSize)
                l_x := JR.i32(l_x + ((l_cellSize >> ((1) & 31))))
                l_x := JR.i32(l_x - ((this.f__characterWidth[l_index + 1] >> ((1) & 31))))
                l_y := 0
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
                l_canvas.drawText_6(this.f_characterArray, 0, 1, JR.f32(JR.f32(l_x) - 3.0), JR.f32(JR.f32(l_y) - 6.0), l_paint)
            }
            l_canvas.save_0()
            l_image := AndroidImmutableImage.create_1(l_bitmap)
            this.f_fontImage := this.f_preResourceImageUtil.encapsulate_1(l_image)
            return this.f_fontImage
        } else {
            return this.f_fontImage
        }
    }
    getFontWidths_2(l_filename, l_fontSize) {
        l_typeface := Typeface.f_DEFAULT
        l_paint := Paint().jinit_Paint_0()
        l_paint.setTypeface_1(l_typeface)
        l_paint.setTextSize_1(JR.f32(l_fontSize))
        l_paint.setARGB_4(255, 255, 255, 255)
        l_bounds := Rect().jinit_Rect_0()
        l_index := 0
        jforN86108 := true
        while ((jforN86108 ? (jforN86108 := false, true) : (l_index++, true)) && ((l_index < this.f_size))) {
            this.f_characterArray[1] := this.f_pattern.charAt_1(l_index)
            l_paint.getTextBounds_4(this.f_characterArray, 0, 1, l_bounds)
            if ((l_index < this.f_lastCapIndex)) {
                if ((JR.eq(this.f_characterArray[1], 49))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right + 3)
                } else if ((((((((JR.eq(this.f_characterArray[1], 74)) || (JR.eq(this.f_characterArray[1], 86))) || (JR.eq(this.f_characterArray[1], 50))) || (JR.eq(this.f_characterArray[1], 57))) || (JR.eq(this.f_characterArray[1], 73))) || (JR.eq(this.f_characterArray[1], 78))) || (JR.eq(this.f_characterArray[1], 85)))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right + 1)
                } else if (((((JR.eq(this.f_characterArray[1], 52)) || (JR.eq(this.f_characterArray[1], 67))) || (JR.eq(this.f_characterArray[1], 69))) || (JR.eq(this.f_characterArray[1], 79)))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right - 2)
                } else if (((((((JR.eq(this.f_characterArray[1], 66)) || (JR.eq(this.f_characterArray[1], 68))) || (JR.eq(this.f_characterArray[1], 71))) || (JR.eq(this.f_characterArray[1], 72))) || (JR.eq(this.f_characterArray[1], 84))) || (JR.eq(this.f_characterArray[1], 87)))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right - 3)
                } else if ((((JR.eq(this.f_characterArray[1], 65)) || (JR.eq(this.f_characterArray[1], 81))) || (JR.eq(this.f_characterArray[1], 82)))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right - 5)
                } else if ((JR.eq(this.f_characterArray[1], 77))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right - 6)
                } else if ((JR.eq(this.f_characterArray[1], 109))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right - 8)
                } else {
                    this.f__characterWidth[l_index + 1] := l_bounds.f_right
                }
            } else {
                if ((JR.eq(this.f_characterArray[1], 32))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right + 10)
                } else if (((((((JR.eq(this.f_characterArray[1], 108)) || (JR.eq(this.f_characterArray[1], 105))) || (JR.eq(this.f_characterArray[1], 106))) || (JR.eq(this.f_characterArray[1], 46))) || (JR.eq(this.f_characterArray[1], 33))) || (JR.eq(this.f_characterArray[1], 124)))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right + 6)
                } else if (((((JR.eq(this.f_characterArray[1], 102)) || (JR.eq(this.f_characterArray[1], 116))) || (JR.eq(this.f_characterArray[1], 117))) || (JR.eq(this.f_characterArray[1], 118)))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right + 1)
                } else if ((JR.eq(this.f_characterArray[1], 114))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right + 2)
                } else if (((((JR.eq(this.f_characterArray[1], 97)) || (JR.eq(this.f_characterArray[1], 98))) || (JR.eq(this.f_characterArray[1], 103))) || (JR.eq(this.f_characterArray[1], 117)))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right - 1)
                } else if (((JR.eq(this.f_characterArray[1], 111)) || (JR.eq(this.f_characterArray[1], 101)))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right - 2)
                } else if ((JR.eq(this.f_characterArray[1], 109))) {
                    this.f__characterWidth[l_index + 1] := (l_bounds.f_right - 7)
                } else {
                    this.f__characterWidth[l_index + 1] := l_bounds.f_right
                }
            }
        }
        this.f__characterWidth[1] := JR.i32(((l_fontSize >> ((1) & 31))) - 2)
        return this.f__characterWidth
    }
}


