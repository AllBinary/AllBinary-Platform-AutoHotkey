; Generated Code Do Not Modify
; package org.allbinary.game.part.weapon

class BasicWeaponPartCircularPool extends JObject {
    f_basicWeaponPart := JNull
    static f_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicWeaponPartCircularPool")
            return
        BasicWeaponPartCircularPool.f_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL := BasicWeaponPartCircularPool().jinit_BasicWeaponPartCircularPool_0()
    }

    initFields_BasicWeaponPartCircularPool() {
        this.f_basicWeaponPart := BasicWeaponPart.f_NULL_BASIC_WEAPON_PART
    }

    jinit_BasicWeaponPartCircularPool_0() {
        this.jinit_JObject_0()
        this.initFields_BasicWeaponPartCircularPool()
        return this
    }
    init_1(l_basicWeaponPartFactoryInterface) {
        this.f_basicWeaponPart := l_basicWeaponPartFactoryInterface.getInstance_0()
    }
    getInstance_4(l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) {
        this.f_basicWeaponPart.init_4(l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
        return this.f_basicWeaponPart
    }
}


