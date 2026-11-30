; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class CommandTextItem extends ABTextItem {
    f_command := JNull

    initFields_CommandTextItem() {
    }
    jinit_CommandTextItem_5(l_command, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ABTextItem_5(l_command.getLabel_0(), l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_CommandTextItem()
        this.f_command := l_command
        return this
    }
    isFocusable_0() {
        return true
    }
    getCommand_0() {
        return this.f_command
    }
}


