; Generated Code Do Not Modify
; package org.allbinary.game.combat.destroy.event

class DestroyEventFactory extends JObject {
    static jinterfaces := " AllBinaryEventObjectFactoryInterface "
    f_combatGameCanvas := JNull

    initFields_DestroyEventFactory() {
    }
    jinit_DestroyEventFactory_1(l_combatGameCanvas) {
        this.jinit_JObject_0()
        this.initFields_DestroyEventFactory()
        this.f_combatGameCanvas := l_combatGameCanvas
        return this
    }
    getInstance_0() {
        return DestroyedEvent().jinit_DestroyedEvent_1(this.f_combatGameCanvas)
    }
}


