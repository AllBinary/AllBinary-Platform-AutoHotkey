; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class PreGameScrollSelectionForm extends ScrollCurrentSelectionForm {

    initFields_PreGameScrollSelectionForm() {
    }
    jinit_PreGameScrollSelectionForm_5(l_title, l_items, l_formPaintableFactory, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ScrollCurrentSelectionForm_8(l_title, l_items, l_formPaintableFactory, 0, 3, false, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_PreGameScrollSelectionForm()
        return this
    }
    init_1(l_rectangle) {
        super.init_2(l_rectangle, FormTypeFactory.getInstance_0().f_TEMP_HORIZONTAL_FORM)
    }
}


