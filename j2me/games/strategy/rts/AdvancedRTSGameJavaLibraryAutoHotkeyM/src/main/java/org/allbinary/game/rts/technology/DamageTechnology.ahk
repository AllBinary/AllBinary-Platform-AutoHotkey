; Generated Code Do Not Modify
; package org.allbinary.game.rts.technology

class DamageTechnology extends JObject {
    static jinterfaces := " RTSInterface "
    f_level := 0
    f_maxLevel := 0

    initFields_DamageTechnology() {
    }
    jinit_DamageTechnology_1(l_maxLevel) {
        this.jinit_JObject_0()
        this.initFields_DamageTechnology()
        this.f_maxLevel := l_maxLevel
        return this
    }
    isCompleted_0() {
        return false
    }
    getPercentComplete_0() {
        return 0
    }
    getLevel_0() {
        return this.f_level
    }
    getMaxLevel_0() {
        return this.f_maxLevel
    }
    getCost_0() {
        return 0
    }
    downgrade_0() {
    }
    getDowngradeCost_0() {
        return 0
    }
    isDowngradeable_0() {
        return false
    }
    getUpgradeCost_0() {
        return JR.i32((JR.i32(this.getLevel_0() * this.getLevel_0())) * 1000)
    }
    isUpgradeable_0() {
        if ((this.getLevel_0() < this.getMaxLevel_0())) {
            return true
        } else {
            return false
        }
    }
    upgrade_0() {
        this.f_level++
        l_unitTechnologySingletonFactory := UnitTechnologySingletonFactory.getInstance_0()
        l_unitTechnologySingletonFactory.setDamage_1(JR.i32(l_unitTechnologySingletonFactory.getDamage_0() + (JR.i32(this.getLevel_0() * 100))))
    }
    isSelfUpgradeable_0() {
        return false
    }
}


