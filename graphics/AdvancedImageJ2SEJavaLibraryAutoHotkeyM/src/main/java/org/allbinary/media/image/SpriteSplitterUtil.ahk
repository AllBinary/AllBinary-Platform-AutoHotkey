; Generated Code Do Not Modify
; package org.allbinary.media.image

class SpriteSplitterUtil extends JObject {
    f_logUtil := JNull
    f_commonSeps := JNull
    f_commonStrings := JNull
    f_ANIMATIONS_LABELS := JNull
    f_DIRECTIONAL_ANIMATIONS := JNull
    f_HORIZONTAL_ANIMATIONS := JNull
    f_HORIZONTAL_SPRITE := JNull
    f_ROW_NAME := JNull
    f__ROW := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SpriteSplitterUtil")
            return
        SpriteSplitterUtil.f_instance := SpriteSplitterUtil().jinit_SpriteSplitterUtil_0()
    }

    initFields_SpriteSplitterUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_ANIMATIONS_LABELS := ["Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:"]
        this.f_DIRECTIONAL_ANIMATIONS := "Directional DLRU"
        this.f_HORIZONTAL_ANIMATIONS := "Horizontal Animations"
        this.f_HORIZONTAL_SPRITE := "Horizontal A=R=Y F=C=X"
        this.f_ROW_NAME := ["idle", "walk", "attack", "defeat"]
        this.f__ROW := "_row"
    }

    jinit_SpriteSplitterUtil_0() {
        this.jinit_JObject_0()
        this.initFields_SpriteSplitterUtil()
        return this
    }
    static getInstance_0() {
        return SpriteSplitterUtil.f_instance
    }
    process_9(l_imageProcessorInput, l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, l_spriteType, l_visitor) {
        l_bufferedImage := JNull
        l_generatedBufferedImageArray := JNull
        l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
        l_index := 0
        jforN70175 := true
        while ((jforN70175 ? (jforN70175 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
            l_bufferedImage := l_bufferedImageArray[l_index + 1]
            this.f_logUtil.putF_3(l_spriteType, this, this.f_commonStrings.f_RUN)
            if ((JR.eq(l_spriteType, this.f_HORIZONTAL_SPRITE))) {
                l_cellHeight := JR.div(l_bufferedImage.getHeight_0(), l_totalAnimations)
                l_cellWidth := JR.div(l_bufferedImage.getWidth_0(), l_totalFrames)
                l_columns := l_totalFrames
                l_rows := l_totalAnimations
                l_generatedBufferedImageArray := JR.newArray2(l_rows, l_columns, JNull)
                this.f_logUtil.putF_3(((("Processing Individual Cells columns: " . JR.str(l_columns)) . " rows: ") . JR.str(l_rows)), this, this.f_commonStrings.f_RUN)
                this.f_logUtil.putF_3(((("Processing Individual Cells cellHeight: " . JR.str(l_cellHeight)) . " cellWidth: ") . JR.str(l_cellWidth)), this, this.f_commonStrings.f_RUN)
                l_imageUtil := ImageUtil.getInstance_0()
                l_nameEnding := JNull
                l_x := 0
                l_y := 0
                l_index2 := 0
                jforN73139 := true
                while ((jforN73139 ? (jforN73139 := false, true) : (l_index2++, true)) && ((l_index2 < l_rows))) {
                    l_y := JR.i32(l_cellHeight * l_index2)
                    l_index3 := 0
                    jforN73185 := true
                    while ((jforN73185 ? (jforN73185 := false, true) : (l_index3++, true)) && ((l_index3 < l_columns))) {
                        l_x := JR.i32(l_cellWidth * l_index3)
                        l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1] := l_bufferedImage.getSubimage_4(JR.i32(l_x + l_widthReduction), JR.i32(l_y + l_heightReduction), JR.i32(l_cellWidth - (JR.i32(l_widthReduction * 2))), JR.i32(l_cellHeight - (JR.i32(l_heightReduction * 2))))
                        if (((l_increaseWidth != 0) || (l_increaseHeight != 0))) {
                            l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1] := l_imageUtil.createBufferedImageAllowTranslate_5(l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1], JR.i32(l_cellWidth + l_increaseWidth), JR.i32(l_cellHeight + l_increaseHeight), false, true)
                        }
                        l_nameEnding := StringMaker().jinit_StringMaker_0().appendint_1(l_index2).append_1(this.f_commonSeps.f_UNDERSCORE).appendint_1(l_index3).toString_0()
                        l_visitor.visit_3(l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1], l_nameEnding, l_index)
                    }
                }
                this.f_logUtil.putF_3("Processing Rows from Cells", this, this.f_commonStrings.f_RUN)
                l_imageUnifierProperties := ImageUnifierProperties().jinit_ImageUnifierProperties_0()
                l_imageUnifierProperties.setRows_1(JInteger.valueOf_1(1))
                l_imageUnifierProperties.setColumns_1(JInteger.valueOf_1(l_columns))
                l_imageUnifierCell := ImageUnifierCell().jinit_ImageUnifierCell_2(JInteger.valueOf_1(JR.i32(l_cellWidth - (JR.i32(2 * l_widthReduction)))), JInteger.valueOf_1(JR.i32(l_cellHeight - (JR.i32(2 * l_heightReduction)))))
                l_imageUnifierProperties.setImageUnifierCell_1(l_imageUnifierCell)
                l_index2 := 0
                jforN74281 := true
                while ((jforN74281 ? (jforN74281 := false, true) : (l_index2++, true)) && ((l_index2 < l_rows))) {
                    l_y := JR.i32(l_cellHeight * l_index2)
                    l_tempBufferedImageArray := JR.newArray(l_columns, JNull)
                    l_index3 := 0
                    jforN74393 := true
                    while ((jforN74393 ? (jforN74393 := false, true) : (l_index3++, true)) && ((l_index3 < l_columns))) {
                        l_tempBufferedImageArray[l_index3 + 1] := l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1]
                        l_nameEnding := StringMaker().jinit_StringMaker_0().appendint_1(l_index2).append_1(this.f_commonSeps.f_UNDERSCORE).appendint_1(1).append_1(this.f__ROW).toString_0()
                    }
                    l_generatedBufferedImage := ImageUnifierUtil.getInstance_0().getImage_2(l_tempBufferedImageArray, l_imageUnifierProperties)
                    l_visitor.visit_3(l_generatedBufferedImage, l_nameEnding, l_index)
                }
            } else if ((JR.eq(l_spriteType, this.f_HORIZONTAL_ANIMATIONS))) {
            } else if ((JR.eq(l_spriteType, this.f_DIRECTIONAL_ANIMATIONS))) {
                l_totalFrames2 := 4
                l_cellHeight := JR.div(l_bufferedImage.getHeight_0(), l_totalFrames2)
                l_cellWidth := JR.div(l_bufferedImage.getWidth_0(), l_totalAnimations)
                l_columns := l_totalAnimations
                l_rows := l_totalFrames2
                l_generatedBufferedImageArray := JR.newArray2(l_rows, l_columns, JNull)
                this.f_logUtil.putF_3("Processing Individual Cells for each Direction", this, this.f_commonStrings.f_RUN)
                l_nameEnding := JNull
                l_x := 0
                l_y := 0
                l_index2 := 0
                jforN70779 := true
                while ((jforN70779 ? (jforN70779 := false, true) : (l_index2++, true)) && ((l_index2 < l_rows))) {
                    l_y := JR.i32(l_cellHeight * l_index2)
                    l_index3 := 0
                    jforN70825 := true
                    while ((jforN70825 ? (jforN70825 := false, true) : (l_index3++, true)) && ((l_index3 < l_columns))) {
                        l_x := JR.i32(l_cellWidth * l_index3)
                        l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1] := l_bufferedImage.getSubimage_4(JR.i32(l_x + l_widthReduction), JR.i32(l_y + l_heightReduction), JR.i32(l_cellWidth - (JR.i32(l_widthReduction * 2))), JR.i32(l_cellHeight - (JR.i32(l_heightReduction * 2))))
                        if (((l_increaseWidth != 0) || (l_increaseHeight != 0))) {
                            l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1] := ImageUtil.getInstance_0().createBufferedImageAllowTranslate_5(l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1], JR.i32(l_cellWidth + l_increaseWidth), JR.i32(l_cellHeight + l_increaseHeight), false, true)
                        }
                        l_nameEnding := StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_DIRECTION_NAME[l_index2 + 1]).append_1(this.f_commonSeps.f_UNDERSCORE).appendint_1(l_index3).toString_0()
                        l_visitor.visit_3(l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1], l_nameEnding, l_index)
                    }
                }
                l_imageUnifierProperties := ImageUnifierProperties().jinit_ImageUnifierProperties_0()
                l_imageUnifierProperties.setRows_1(JInteger.valueOf_1(1))
                l_imageUnifierProperties.setColumns_1(JInteger.valueOf_1(l_columns))
                l_imageUnifierCell := ImageUnifierCell().jinit_ImageUnifierCell_2((JInteger.valueOf_1(JR.i32(l_cellWidth - (JR.i32(2 * l_widthReduction)))) + l_increaseWidth), JInteger.valueOf_1(JR.i32(JR.i32(l_cellHeight - (JR.i32(2 * l_heightReduction))) + l_increaseHeight)))
                l_imageUnifierProperties.setImageUnifierCell_1(l_imageUnifierCell)
                this.f_logUtil.putF_3("Processing Rows from Cells for each Direction", this, this.f_commonStrings.f_RUN)
                l_index2 := 0
                jforN71978 := true
                while ((jforN71978 ? (jforN71978 := false, true) : (l_index2++, true)) && ((l_index2 < l_rows))) {
                    l_y := JR.i32(l_cellHeight * l_index2)
                    l_tempBufferedImageArray := JR.newArray(l_columns, JNull)
                    l_index3 := 0
                    jforN72090 := true
                    while ((jforN72090 ? (jforN72090 := false, true) : (l_index3++, true)) && ((l_index3 < l_columns))) {
                        l_tempBufferedImageArray[l_index3 + 1] := l_generatedBufferedImageArray[l_index2 + 1][l_index3 + 1]
                        l_nameEnding := StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_DIRECTION_NAME[l_index2 + 1]).append_1(this.f_commonSeps.f_UNDERSCORE).appendint_1(1).append_1(this.f__ROW).toString_0()
                    }
                    l_generatedBufferedImage := ImageUnifierUtil.getInstance_0().getImage_2(l_tempBufferedImageArray, l_imageUnifierProperties)
                    l_visitor.visit_3(l_generatedBufferedImage, l_nameEnding, l_index)
                }
            }
        }
    }
}


