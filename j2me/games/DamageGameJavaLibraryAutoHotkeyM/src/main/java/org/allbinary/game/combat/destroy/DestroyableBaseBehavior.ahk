; Generated Code Do Not Modify
; package org.allbinary.game.combat.destroy

class DestroyableBaseBehavior extends JObject {
    static jinterfaces := " DestroyableInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DestroyableBaseBehavior")
            return
        DestroyableBaseBehavior.f_instance := DestroyableBaseBehavior().jinit_DestroyableBaseBehavior_0()
    }

    initFields_DestroyableBaseBehavior() {
    }

    jinit_DestroyableBaseBehavior_0() {
        this.jinit_JObject_0()
        this.initFields_DestroyableBaseBehavior()
        return this
    }
    static getInstance_0() {
        return DestroyableBaseBehavior.f_instance
    }
    getName_0() {
        return JR.getClass(this).getName_0()
    }
    isDestroyed_0() {
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
    setDestroyed_1(l_destroyed) {
    }
}


