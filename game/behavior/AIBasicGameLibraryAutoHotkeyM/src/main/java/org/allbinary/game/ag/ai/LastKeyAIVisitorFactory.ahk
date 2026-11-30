; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class LastKeyAIVisitorFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LastKeyAIVisitorFactory")
            return
        LastKeyAIVisitorFactory.f_instance := LastKeyAIVisitor().jinit_LastKeyAIVisitor_0()
    }

    initFields_LastKeyAIVisitorFactory() {
    }

    jinit_LastKeyAIVisitorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LastKeyAIVisitorFactory()
        return this
    }
    static getInstance_0() {
        return LastKeyAIVisitorFactory.f_instance
    }
}


