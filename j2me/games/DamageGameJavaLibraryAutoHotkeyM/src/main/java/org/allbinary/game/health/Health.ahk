; Generated Code Do Not Modify
; package org.allbinary.game.health

class Health extends JObject {
    static jinterfaces := " HealthInterface "
    f_health := 0
    f_maxHealth := 0
    f_healthListenerInterface := JNull
    static f_NULL_HEALTH := JNull
    static f_NAME := "Health Resource"
    static f_HEALTH_LABEL := "Health: "
    static f_MAX_HEALTH_LABEL := " Max: "

    static __New() {
        if (this.Prototype.__Class != "Health")
            return
        Health.f_NULL_HEALTH := Health().jinit_Health_1(0)
    }

    initFields_Health() {
        this.f_healthListenerInterface := NullHealthListener.f_NULL_HEALTH_LISTENER
    }
    jinit_Health_1(l_maxHealth) {
        this.jinit_JObject_0()
        this.initFields_Health()
        this.setMaxHealth_1(l_maxHealth)
        this.setHealth_1(l_maxHealth)
        return this
    }
    heal_1(l_ahealth) {
        l_newHealth := JR.i32(this.getHealth_0() + l_ahealth)
        if ((l_newHealth > this.getMaxHealth_0())) {
            this.setHealth_1(this.getMaxHealth_0())
        } else {
            this.setHealth_1(l_newHealth)
        }
    }
    healMax_0() {
        this.setHealth_1(this.getMaxHealth_0())
    }
    isDamaged_0() {
        if ((this.getHealth_0() != this.getMaxHealth_0())) {
            return true
        } else {
            return false
        }
    }
    damage_1(l_ahealth) {
        if ((l_ahealth < 0)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("******* Trying to heal when damaging. Damage: ")
            l_stringBuffer.appendint_1(l_ahealth)
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
            l_stringBuffer.append_1(this.toString_0())
            ForcedLogUtil.log_2(l_stringBuffer.toString_0(), this)
            return
        }
        l_health := JR.i32(this.getHealth_0() - l_ahealth)
        this.setHealth_1(l_health)
    }
    isAlive_0() {
        if ((this.getHealth_0() <= 0)) {
            return false
        } else {
            return true
        }
    }
    getMaxHealth_0() {
        return this.f_maxHealth
    }
    setMaxHealth_1(l_maxHealth) {
        this.f_maxHealth := l_maxHealth
    }
    setHealth_1(l_health) {
        if ((l_health > this.getMaxHealth_0())) {
            this.f_health := this.getMaxHealth_0()
        } else if ((l_health < 0)) {
            this.f_health := 0
        } else {
            this.f_health := l_health
        }
        if ((this.f_healthListenerInterface != JNull)) {
            this.f_healthListenerInterface.onHealthChange_0()
        }
    }
    getHealth_0() {
        return this.f_health
    }
    addListener_1(l_healthGraphic) {
        this.f_healthListenerInterface := l_healthGraphic
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(Health.f_HEALTH_LABEL)
        l_stringBuffer.appendint_1(this.f_health)
        l_stringBuffer.append_1(Health.f_MAX_HEALTH_LABEL)
        l_stringBuffer.appendint_1(this.f_maxHealth)
        return l_stringBuffer.toString_0()
    }
}


