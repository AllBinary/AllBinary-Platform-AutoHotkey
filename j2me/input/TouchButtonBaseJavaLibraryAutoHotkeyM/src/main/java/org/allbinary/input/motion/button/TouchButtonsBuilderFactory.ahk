; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonsBuilderFactory extends JObject {
    static f_NO_TOUCH_BUTTON_BUILDER_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonsBuilderFactory")
            return
        TouchButtonsBuilderFactory.f_NO_TOUCH_BUTTON_BUILDER_FACTORY := TouchButtonsBuilderFactory().jinit_TouchButtonsBuilderFactory_0()
    }

    initFields_TouchButtonsBuilderFactory() {
    }

    jinit_TouchButtonsBuilderFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchButtonsBuilderFactory()
        return this
    }
    getInstance_0() {
        return NoButtonsTouchInputFactory.getInstance_0()
    }
}


