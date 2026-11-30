; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class FormPaintable extends Paintable {
    f_form := JNull

    initFields_FormPaintable() {
    }
    jinit_FormPaintable_1(l_form) {
        this.jinit_Paintable_0()
        this.initFields_FormPaintable()
        this.f_form := l_form
        return this
    }
    paint_1(l_graphics) {
        this.f_form.paint_1(l_graphics)
    }
    getForm_0() {
        return this.f_form
    }
}


