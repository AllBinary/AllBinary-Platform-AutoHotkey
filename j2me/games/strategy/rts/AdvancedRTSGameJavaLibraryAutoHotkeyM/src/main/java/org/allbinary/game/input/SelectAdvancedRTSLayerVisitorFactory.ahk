; Generated Code Do Not Modify
; package org.allbinary.game.input

class SelectAdvancedRTSLayerVisitorFactory extends JObject {
    static jinterfaces := " SelectRTSLayerVisitorFactoryInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SelectAdvancedRTSLayerVisitorFactory")
            return
        SelectAdvancedRTSLayerVisitorFactory.f_instance := SelectAdvancedRTSLayerVisitorFactory().jinit_SelectAdvancedRTSLayerVisitorFactory_0()
    }

    initFields_SelectAdvancedRTSLayerVisitorFactory() {
    }
    static getInstance_0() {
        return SelectAdvancedRTSLayerVisitorFactory.f_instance
    }
    jinit_SelectAdvancedRTSLayerVisitorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SelectAdvancedRTSLayerVisitorFactory()
        return this
    }
    create_1(l_selectedRTSLayersPlayerGameInput) {
        return SelectAdvancedRTSLayerVisitor().jinit_SelectAdvancedRTSLayerVisitor_1(l_selectedRTSLayersPlayerGameInput)
    }
}


