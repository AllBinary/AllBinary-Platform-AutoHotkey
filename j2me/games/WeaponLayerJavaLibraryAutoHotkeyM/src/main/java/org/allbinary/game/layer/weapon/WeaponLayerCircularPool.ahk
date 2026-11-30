; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon

class WeaponLayerCircularPool extends AllBinaryLayerCircularPool {

    initFields_WeaponLayerCircularPool() {
    }
    jinit_WeaponLayerCircularPool_0() {
        this.jinit_AllBinaryLayerCircularPool_0()
        this.initFields_WeaponLayerCircularPool()
        return this
    }
    getInstanceWeaponLayer_8(l_sourceLayerInterface, l_x, l_y, l_z, l_angle, l_otherAngle, l_weaponProperties, l_scoreable) {
        l_weaponLayer := super.getNextInstance_0()
        l_weaponLayer.initXYZ_3(l_x, l_y, l_z)
        l_weaponLayer.init_5(l_sourceLayerInterface, l_angle, l_otherAngle, l_weaponProperties, l_scoreable)
        return l_weaponLayer
    }
}


