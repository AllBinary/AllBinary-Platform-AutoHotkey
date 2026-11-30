; Generated Code Do Not Modify
; package org.allbinary.game.combat.damage

class DamageUtil extends JObject {
    f_logUtil := JNull
    f_COLLIDE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DamageUtil")
            return
        DamageUtil.f_instance := DamageUtil().jinit_DamageUtil_0()
    }

    initFields_DamageUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_COLLIDE := "collide"
    }
    static getInstance_0() {
        return DamageUtil.f_instance
    }
    jinit_DamageUtil_0() {
        this.jinit_JObject_0()
        this.initFields_DamageUtil()
        return this
    }
    process_2(l_damageableInterface, l_damageableInterface2) {
        l_damageableInterface.damage_2(l_damageableInterface2.getDamage_1(0), 0)
    }
    debugDamage_2(l_collidableInterfaceCompositeInterface1, l_collidableInterfaceCompositeInterface) {
        l_collidableDestroyableDamageableLayer := l_collidableInterfaceCompositeInterface
        l_damage := l_collidableDestroyableDamageableLayer.getDamage_1(0)
        if ((l_damage > 20000)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Collision ")
            l_stringBuffer.append_1(l_collidableInterfaceCompositeInterface1.toString_0())
            l_stringBuffer.append_1(" with: ")
            l_stringBuffer.append_1(l_collidableInterfaceCompositeInterface.toString_0())
            l_stringBuffer.append_1(" damage: ")
            l_stringBuffer.appendint_1(l_damage)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), l_collidableInterfaceCompositeInterface1, this.f_COLLIDE)
        }
    }
}


