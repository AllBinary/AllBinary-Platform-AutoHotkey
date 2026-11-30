; Generated Code Do Not Modify
; package org.allbinary.game.combat

class CombatBaseBehavior extends JObject {
    f_damageableBaseBehavior := JNull
    f_destroyableBaseBehavior := JNull
    f_readyForExplosion := false
    static f_NULL_COMBAT_BEHAVIOR := JNull

    static __New() {
        if (this.Prototype.__Class != "CombatBaseBehavior")
            return
        CombatBaseBehavior.f_NULL_COMBAT_BEHAVIOR := CombatBaseBehavior().jinit_CombatBaseBehavior_2(DamageableBaseBehavior.getInstance_0(), DestroyableBaseBehavior.getInstance_0())
    }

    initFields_CombatBaseBehavior() {
    }
    jinit_CombatBaseBehavior_2(l_damageableBaseBehavior, l_destroyableBaseBehavior) {
        this.jinit_JObject_0()
        this.initFields_CombatBaseBehavior()
        this.f_damageableBaseBehavior := l_damageableBaseBehavior
        this.f_destroyableBaseBehavior := l_destroyableBaseBehavior
        return this
    }
    getDamageableBaseBehavior_0() {
        return this.f_damageableBaseBehavior
    }
    getDestroyableBaseBehavior_0() {
        return this.f_destroyableBaseBehavior
    }
    isReadyForExplosion_0() {
        return this.f_readyForExplosion
    }
    setReadyForExplosion_1(l_readyForExplosion) {
        this.f_readyForExplosion := l_readyForExplosion
    }
}


