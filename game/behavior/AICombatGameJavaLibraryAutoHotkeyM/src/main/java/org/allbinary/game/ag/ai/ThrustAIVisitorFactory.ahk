; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class ThrustAIVisitorFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThrustAIVisitorFactory")
            return
        ThrustAIVisitorFactory.f_instance := ThrustAIVisitor().jinit_ThrustAIVisitor_0()
    }

    initFields_ThrustAIVisitorFactory() {
    }

    jinit_ThrustAIVisitorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ThrustAIVisitorFactory()
        return this
    }
    static getInstance_0() {
        return ThrustAIVisitorFactory.f_instance
    }
}


