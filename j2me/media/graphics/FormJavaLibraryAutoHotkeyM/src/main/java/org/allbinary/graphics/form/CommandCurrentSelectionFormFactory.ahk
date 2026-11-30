; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class CommandCurrentSelectionFormFactory extends JObject {

    initFields_CommandCurrentSelectionFormFactory() {
    }

    jinit_CommandCurrentSelectionFormFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CommandCurrentSelectionFormFactory()
        return this
    }
    static getInstance_8(l_title, l_items, l_rectangle, l_formType, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor) {
        if (Features.getInstance_0().isFeature_1(TouchFeatureFactory.getInstance_0().f_TOUCH_ENABLED)) {
            l_scrollSelectionForm := CommandCurrentSelectionForm().jinit_CommandCurrentSelectionForm_6(l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor)
            l_scrollSelectionForm.init_2(l_rectangle, l_formType)
            return l_scrollSelectionForm
        } else {
            return ScrollSelectionFormNoneFactory.getInstance_0()
        }
    }
}


