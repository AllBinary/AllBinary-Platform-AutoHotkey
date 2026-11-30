; Generated Code Do Not Modify
; package org.allbinary.game.input

class SelectRTSLayerVisitorFactory extends JObject {
    static jinterfaces := " SelectRTSLayerVisitorFactoryInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SelectRTSLayerVisitorFactory")
            return
        SelectRTSLayerVisitorFactory.f_instance := SelectRTSLayerVisitorFactory().jinit_SelectRTSLayerVisitorFactory_0()
    }

    initFields_SelectRTSLayerVisitorFactory() {
    }
    static getInstance_0() {
        return SelectRTSLayerVisitorFactory.f_instance
    }
    jinit_SelectRTSLayerVisitorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SelectRTSLayerVisitorFactory()
        return this
    }
    create_1(l_selectedRTSLayersPlayerGameInput) {
        return SelectRTSLayerVisitor().jinit_SelectRTSLayerVisitor_0()
    }
}


