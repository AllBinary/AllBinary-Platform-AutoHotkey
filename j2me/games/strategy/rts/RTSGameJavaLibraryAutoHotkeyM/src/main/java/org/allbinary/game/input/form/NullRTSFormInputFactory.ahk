; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class NullRTSFormInputFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NullRTSFormInputFactory")
            return
        NullRTSFormInputFactory.f_SINGLETON := RTSFormInput().jinit_RTSFormInput_1(BasicGroupFactory.getInstance_0().f_NONE_ARRAY)
    }

    initFields_NullRTSFormInputFactory() {
    }

    jinit_NullRTSFormInputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullRTSFormInputFactory()
        return this
    }
    static getInstance_0() {
        return NullRTSFormInputFactory.f_SINGLETON
    }
}


