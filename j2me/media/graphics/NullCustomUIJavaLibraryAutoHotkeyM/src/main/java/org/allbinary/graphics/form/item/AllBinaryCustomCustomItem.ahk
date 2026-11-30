; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class AllBinaryCustomCustomItem extends ABCustomItem {
    static jinterfaces := " UpdateMyFontInterface "
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull

    initFields_AllBinaryCustomCustomItem() {
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    jinit_AllBinaryCustomCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ABCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_AllBinaryCustomCustomItem()
        return this
    }
    updateMeasurement_1(l_graphics) {
    }
}


