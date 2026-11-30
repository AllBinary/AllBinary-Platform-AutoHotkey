; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class PaintableForm extends ABCustomForm {
    f_canvasStrings := JNull
    f_rectangle := JNull
    f_x := 0
    f_y := 0
    f_formType := JNull
    static f_NULL_PAINTABLE_FORM := JNull

    static __New() {
        if (this.Prototype.__Class != "PaintableForm")
            return
        PaintableForm.f_NULL_PAINTABLE_FORM := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_PaintableForm() {
        this.f_canvasStrings := CanvasStrings.getInstance_0()
        this.f_rectangle := RectangleFactory.f_SINGLETON
        this.f_formType := FormTypeFactory.getInstance_0().f_NULL_FORM_TYPE
    }
    static getNullPaintableForm_0() {
        if ((JR.eq(PaintableForm.f_NULL_PAINTABLE_FORM, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            PaintableForm.f_NULL_PAINTABLE_FORM := PaintableForm().jinit_PaintableForm_4(StringUtil.getInstance_0().f_EMPTY_STRING, JR.newArray(0, JNull), BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE)
        }
        return PaintableForm.f_NULL_PAINTABLE_FORM
    }
    jinit_PaintableForm_4(l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ABCustomForm_4(l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_PaintableForm()
        this.setSelectedIndex_1(0)
        return this
    }
    init_2(l_rectangle, l_formType) {
        this.f_rectangle := l_rectangle
        l_point := this.f_rectangle.getPoint_0()
        this.f_x := l_point.getX_0()
        this.f_y := l_point.getY_0()
        this.f_formType := l_formType
    }
    getWidth_0() {
        return this.f_rectangle.getWidth_0()
    }
}


