; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.weapon.mine

class MineWeaponResources extends BasicGameResources {
    f_DROP_TEXT_RESOURCE := JNull
    f_DROP_RESOURCE := JNull
    f_DROP_ICON_RESOURCE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MineWeaponResources")
            return
        MineWeaponResources.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_MineWeaponResources() {
        this.f_DROP_TEXT_RESOURCE := "/mine_drop_text_20_by_20.png"
        this.f_DROP_RESOURCE := "/mine_drop_20_by_20.png"
        this.f_DROP_ICON_RESOURCE := "/mine_drop_icon_20_by_20.png"
    }
    static getInstance_0() {
        if ((JR.eq(MineWeaponResources.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            MineWeaponResources.f_instance := MineWeaponResources().jinit_MineWeaponResources_0()
        }
        return MineWeaponResources.f_instance
    }
    jinit_MineWeaponResources_0() {
        this.jinit_BasicGameResources_0()
        this.initFields_MineWeaponResources()
        l_ROOT := "/mine"
        l_SMALL := "_20_by_20.png"
        l_MEDIUM := l_SMALL
        l_SIZE_FOUR := l_SMALL
        l_SIZE_FIVE := l_SMALL
        l_SIZE_SIX := l_SMALL
        l_SIZE := [l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX]
        super.init_2(l_ROOT, l_SIZE)
        return this
    }
}


