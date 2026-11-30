; Generated Code Do Not Modify
; package org.allbinary.game.layer.capital.event

class CapitalEventHandlerFactory extends JObject {
    static f_capitalEventHandlerArray := JNull

    static __New() {
        if (this.Prototype.__Class != "CapitalEventHandlerFactory")
            return
        CapitalEventHandlerFactory.f_capitalEventHandlerArray := JR.newArray(10, JNull)
        l_index := JR.i32(CapitalEventHandlerFactory.f_capitalEventHandlerArray.Length - 1)
        jforN67648 := true
        while ((jforN67648 ? (jforN67648 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            CapitalEventHandlerFactory.f_capitalEventHandlerArray[l_index + 1] := CapitalEventHandler().jinit_CapitalEventHandler_0()
        }
    }

    initFields_CapitalEventHandlerFactory() {
    }

    jinit_CapitalEventHandlerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CapitalEventHandlerFactory()
        return this
    }
    
    static getInstance_1(l_groupInterface) {
        l_groupId := l_groupInterface.getGroupId_0()
        return CapitalEventHandlerFactory.f_capitalEventHandlerArray[l_groupId + 1]
    }
    static removeAll_0() {
        l_index := JR.i32(CapitalEventHandlerFactory.f_capitalEventHandlerArray.Length - 1)
        jforN67949 := true
        while ((jforN67949 ? (jforN67949 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            CapitalEventHandlerFactory.f_capitalEventHandlerArray[l_index + 1].removeAllListeners_0()
        }
    }
}


