; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ScrollCurrentSelectionForm extends ScrollSelectionForm {
    static jinterfaces := " UpdateMyFontInterface "
    f_moveForSmallScreen := false
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_processor := JNull
    f_preItemIndexDx := JNull
    f_dx := 0
    f_dy := 0
    f_maxWidth := 0

    initFields_ScrollCurrentSelectionForm() {
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_processor := Processor.getInstance_0()
        this.f_preItemIndexDx := ItemIndexDx.getInstance_0()
        this.f_maxWidth := 0
    }
    jinit_ScrollCurrentSelectionForm_8(l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ScrollSelectionForm_7(l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_ScrollCurrentSelectionForm()
        this.f_moveForSmallScreen := l_moveForSmallScreen
        return this
    }
    init_2(l_rectangle, l_formType) {
        super.init_2(l_rectangle, l_formType)
        l_formTypeFactory := FormTypeFactory.getInstance_0()
        if ((JR.eq(l_formType, l_formTypeFactory.f_TEMP_HORIZONTAL_FORM))) {
            this.f_processor := TempHorizontalFormProcessor().jinit_TempHorizontalFormProcessor_1(this)
            this.f_preItemIndexDx := TempHorizontalItemIndexDx().jinit_TempHorizontalItemIndexDx_1(this)
        } else if ((JR.eq(l_formType, l_formTypeFactory.f_HORIZONTAL_FORM))) {
            this.f_processor := HorizontalFormProcessor().jinit_HorizontalFormProcessor_1(this)
            this.f_preItemIndexDx := HorizontalItemIndexDx().jinit_HorizontalItemIndexDx_1(this)
        } else if ((JR.eq(l_formType, l_formTypeFactory.f_VERTICAL_CENTER_FORM))) {
            this.f_processor := VerticalFormProcessor().jinit_VerticalFormProcessor_1(this)
            this.f_preItemIndexDx := VerticalItemIndexDx().jinit_VerticalItemIndexDx_1(this)
        } else if ((JR.eq(l_formType, l_formTypeFactory.f_NULL_FORM_TYPE))) {
        } else {
            this.f_logUtil.putF_3(l_formTypeFactory.f_UNK, this, this.f_commonStrings.f_INIT)
        }
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    updateMeasurement_1(l_graphics) {
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    processTempHorizontalForm_0() {
        this.f_dx := ((this.f_x - 30) + ((this.f_rectangle.getWidth_0() >> ((1) & 31))))
        this.f_dy := this.f_y
    }
    processHorizontalForm_0() {
        l_size := this.size_0()
        l_totalWidth := 0
        l_item := JNull
        l_index := 0
        jforN75092 := true
        while ((jforN75092 ? (jforN75092 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := this.get_1(l_index)
            l_totalWidth := JR.i32(l_totalWidth + (l_item.getMinimumWidth_0() + this.f_border))
        }
        this.f_dx := ((this.f_x + ((this.f_rectangle.getWidth_0() >> ((1) & 31)))) - ((l_totalWidth >> ((1) & 31))))
        this.f_dy := (this.f_y + ((this.f_rectangle.getHeight_0() >> ((1) & 31))))
        if (this.f_moveForSmallScreen) {
            l_maxTitleHeight := 175
            if ((this.f_dy < l_maxTitleHeight)) {
                this.f_dy := l_maxTitleHeight
            }
        }
    }
    processVerticalForm_0() {
        l_totalHeight := 0
        l_size := this.size_0()
        l_item2 := JNull
        l_index := 0
        jforN75650 := true
        while ((jforN75650 ? (jforN75650 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item2 := this.get_1(l_index)
            if ((this.f_maxWidth < l_item2.getMinimumWidth_0())) {
                this.f_maxWidth := l_item2.getMinimumWidth_0()
            }
            l_totalHeight := JR.i32(l_totalHeight + (l_item2.getMinimumHeight_0() + this.f_border))
        }
        this.f_dx := (JR.idiv((JR.i32(this.f_rectangle.getWidth_0() - this.f_maxWidth)), 2))
        if ((this.size_0() > 0)) {
            this.f_dy := (this.f_y + (JR.idiv((JR.i32(this.f_rectangle.getHeight_0() - l_totalHeight)), 2)))
            if (this.f_moveForSmallScreen) {
                l_maxTitleHeight := 175
                if ((this.f_dy < l_maxTitleHeight)) {
                    this.f_dy := l_maxTitleHeight
                }
            }
        } else {
            this.f_dy := this.f_y
        }
    }
    getXTempHorizontalForm_4(l_index, l_item, l_dx, l_dy) {
        return this.getDiffX_1(l_item)
    }
    getXHorizontalForm_4(l_index, l_item, l_dx, l_dy) {
        return 0
    }
    getXVerticalForm_4(l_index, l_item, l_dx, l_dy) {
        return (this.getDiffX_1(l_item) + this.f_halfBorder)
    }
    getDiffX_1(l_item) {
        return (((JR.i32(this.f_maxWidth - l_item.getMinimumWidth_0())) >> ((1) & 31)))
    }
    getDx_0() {
        return this.f_dx
    }
    getDy_0() {
        return this.f_dy
    }
    paint_1(l_graphics) {
        try {
            this.f_processor.process_0()
            l_delta := 0
            l_deltaX := this.getDx_0()
            l_deltaY := this.getDy_0()
            l_size := this.size_0()
            l_formTypeFactory := FormTypeFactory.getInstance_0()
            l_item := JNull
            l_index := 0
            jforN77113 := true
            while ((jforN77113 ? (jforN77113 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_item := this.get_1(l_index)
                l_diffX := this.f_preItemIndexDx.getDx_4(l_index, l_item, this.f_dx, this.f_dy)
                if ((l_index == this.getSelectedIndex_0())) {
                    l_delta := this.paintItem_5(l_graphics, l_index, l_item, JR.i32(l_deltaX + l_diffX), l_deltaY)
                    this.f_paintable.paint_4(l_graphics, l_index, JR.i32(l_deltaX + l_diffX), l_deltaY)
                } else {
                    l_delta := this.paintUnselectedItem_5(l_graphics, l_index, l_item, JR.i32(l_deltaX + l_diffX), l_deltaY)
                    this.f_paintable.paint_4(l_graphics, l_index, JR.i32(l_deltaX + l_diffX), l_deltaY)
                }
                if ((JR.eq(this.f_formType, l_formTypeFactory.f_TEMP_HORIZONTAL_FORM))) {
                } else if ((JR.eq(this.f_formType, l_formTypeFactory.f_HORIZONTAL_FORM))) {
                    l_deltaX := l_delta
                } else if ((JR.eq(this.f_formType, l_formTypeFactory.f_VERTICAL_CENTER_FORM))) {
                    l_deltaY := l_delta
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(l_formTypeFactory.f_UNK))
                }
            }
        } catch Any as jcaughtN76869e {
            jcaughtN76869 := JR.caught(jcaughtN76869e)
            if (JR.instanceOf(jcaughtN76869, "Exception")) {
                l_e := jcaughtN76869
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_PAINT, l_e)
            } else {
                throw jcaughtN76869
            }
        }
    }
}


