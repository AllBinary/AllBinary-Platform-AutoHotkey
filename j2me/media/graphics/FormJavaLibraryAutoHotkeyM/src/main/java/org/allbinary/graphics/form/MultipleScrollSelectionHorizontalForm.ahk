; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class MultipleScrollSelectionHorizontalForm extends ScrollSelectionForm {
    static jinterfaces := " UpdateMyFontInterface "
    f_rectPaintable := JNull
    f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable := JNull
    f_backgroundColor := 0
    f_myFontProcessor := JNull
    f_logged := false
    f_fontHeight := 0

    initFields_MultipleScrollSelectionHorizontalForm() {
        this.f_rectPaintable := NullPaintable.getInstance_0()
        this.f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable := ItemIndexPaintable.getInstance_0()
        this.f_backgroundColor := BasicColorFactory.getInstance_0().f_TRANSPARENT_GREY.intValue_0()
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_logged := false
        this.f_fontHeight := 0
    }
    static createForm_7(l_title, l_items, l_rectangle, l_formType, l_border, l_backgroundBasicColor, l_foregroundBasicColor) {
        l_scrollSelectionForm := MultipleScrollSelectionHorizontalForm().jinit_MultipleScrollSelectionHorizontalForm_6(l_title, l_items, ItemPaintableFactory.getInstance_0(), l_border, l_backgroundBasicColor, l_foregroundBasicColor)
        l_scrollSelectionForm.init_2(l_rectangle, l_formType)
        return l_scrollSelectionForm
    }
    jinit_MultipleScrollSelectionHorizontalForm_6(l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ScrollSelectionForm_7(l_title, l_items, l_formPaintableFactory, l_border, 3, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_MultipleScrollSelectionHorizontalForm()
        if ((J2MEUtil.isJ2ME_0() || J2MEUtil.isHTML_0())) {
        } else {
            this.f_rectPaintable := MultipleScrollSelectionFormRectPaintable().jinit_MultipleScrollSelectionFormRectPaintable_1(this)
        }
        return this
    }
    fillRect_1(l_graphics) {
        l_graphics.setColor_1(this.f_backgroundColor)
        l_graphics.fillRect_4(this.f_x, this.f_y, this.f_rectangle.getWidth_0(), this.f_rectangle.getHeight_0())
    }
    init_2(l_rectangle, l_formType) {
        super.init_2(l_rectangle, l_formType)
        l_formTypeFactory := FormTypeFactory.getInstance_0()
        if ((JR.eq(l_formType, l_formTypeFactory.f_HORIZONTAL_FORM))) {
            this.f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable := MultipleScrollSelectionFormHorizontalPaintable().jinit_MultipleScrollSelectionFormHorizontalPaintable_1(this)
        } else if ((JR.eq(l_formType, l_formTypeFactory.f_VERTICAL_CENTER_FORM))) {
            this.f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable := MultipleScrollSelectionFormVerticalPaintable().jinit_MultipleScrollSelectionFormVerticalPaintable_1(this)
        } else if ((JR.eq(l_formType, l_formTypeFactory.f_NULL_FORM_TYPE))) {
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(l_formTypeFactory.f_UNK))
        }
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := l_font.getHeight_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paintHorizontal_5(l_graphics, l_index, l_item, l_dx, l_dy) {
        l_dx2 := (this.paintItem_5(l_graphics, l_index, l_item, l_dx, l_dy) + this.f_border)
        this.f_paintable.paint_4(l_graphics, l_index, l_dx, l_dy)
        l_dx := l_dx2
        return l_dx
    }
    paintVertical_5(l_graphics, l_index, l_item, l_dx, l_dy) {
        this.paintItem_5(l_graphics, l_index, l_item, l_dx, l_dy)
        this.f_paintable.paint_4(l_graphics, l_index, l_dx, l_dy)
        return l_dx
    }
    getStartIndex_0() {
        return this.getSelectedIndex_0()
    }
    paint_1(l_graphics) {
        try {
            this.f_myFontProcessor.process_1(l_graphics)
            l_start := this.getStartIndex_0()
            l_size := this.size_0()
            l_dx := this.f_x
            l_dy := this.f_y
            this.f_rectPaintable.paint_1(l_graphics)
            l_graphics.drawString_4(this.getTitle_0(), this.f_x, (this.f_y - this.f_fontHeight), 0)
            l_item := JNull
            l_index := l_start
            jforN77549 := true
            while ((jforN77549 ? (jforN77549 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_item := this.get_1(l_index)
                if ((l_dx >= this.f_rectangle.getMaxX_0())) {
                    if (this.f_logged) {
                    } else {
                        this.f_logged := true
                        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("painting beyond maxx: ").appendint_1(this.f_rectangle.getMaxX_0()).toString_0(), this, this.f_canvasStrings.f_PAINT)
                    }
                }
                l_dx := this.f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable.paint_5(l_graphics, l_index, l_item, l_dx, l_dy)
            }
        } catch Any as jcaughtN77213e {
            jcaughtN77213 := JR.caught(jcaughtN77213e)
            if (JR.instanceOf(jcaughtN77213, "Exception")) {
                l_e := jcaughtN77213
            PreLogUtil.put_3(this.f_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_PAINT)
            } else {
                throw jcaughtN77213
            }
        }
    }
}


