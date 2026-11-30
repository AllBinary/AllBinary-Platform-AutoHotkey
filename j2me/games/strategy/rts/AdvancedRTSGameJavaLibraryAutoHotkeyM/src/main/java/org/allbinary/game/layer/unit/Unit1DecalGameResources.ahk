; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class Unit1DecalGameResources extends BasicGameResources {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "Unit1DecalGameResources")
            return
        Unit1DecalGameResources.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_Unit1DecalGameResources() {
    }
    static getInstance_0() {
        if ((JR.eq(Unit1DecalGameResources.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            Unit1DecalGameResources.f_instance := Unit1DecalGameResources().jinit_Unit1DecalGameResources_0()
        }
        return Unit1DecalGameResources.f_instance
    }
    jinit_Unit1DecalGameResources_0() {
        this.jinit_BasicGameResources_0()
        this.initFields_Unit1DecalGameResources()
        l_ROOT := "/unit_decal"
        l_SMALL := "_20_by_20.png"
        l_MEDIUM := l_SMALL
        l_SIZE_FOUR := l_SMALL
        l_SIZE_FIVE := l_SMALL
        l_SIZE_SIX := l_SMALL
        l_SIZE := [l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX]
        super.init_2(l_ROOT, l_SIZE)
        return this
    }
    append_2(l_ROOT, l_sizeString) {
        super.append_2(l_ROOT, l_sizeString)
    }
    getString_0() {
        if (AndroidUtil.isAndroid_0()) {
            return GameGraphicsResourceUtil.getInstance_0().getStringForFeature_1(GraphicsFeatureFactory.getInstance_0().f_SPRITE_QUARTER_ROTATION_GRAPHICS)
        } else {
            return super.getString_0()
        }
    }
}


