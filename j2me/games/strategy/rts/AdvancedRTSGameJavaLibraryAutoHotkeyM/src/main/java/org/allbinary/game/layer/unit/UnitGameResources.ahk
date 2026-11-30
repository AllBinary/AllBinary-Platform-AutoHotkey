; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class UnitGameResources extends BasicGameResources {
    f_NAME := JNull
    f_RESOURCE_ICON_ANIMATION := JNull
    f_RESOURCE_ICON_BUILD := JNull
    f_RESOURCE_ICON := JNull
    f_ICON_SIZE := JNull
    static f_ICON := "_icon"
    static f_BUILD := "_build"
    static f_DESTROY := "_destroy"
    static f_ICON_BUILD := JNull

    static __New() {
        if (this.Prototype.__Class != "UnitGameResources")
            return
        UnitGameResources.f_ICON_BUILD := ("_icon" . UnitGameResources.f_BUILD)
    }

    initFields_UnitGameResources() {
        this.f_NAME := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_RESOURCE_ICON_ANIMATION := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_RESOURCE_ICON_BUILD := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_RESOURCE_ICON := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_ICON_SIZE := "_64_by_64.png"
    }
    jinit_UnitGameResources_0() {
        this.jinit_BasicGameResources_0()
        this.initFields_UnitGameResources()
        return this
    }
    append_2(l_ROOT, l_sizeString) {
        super.append_2(l_ROOT, l_sizeString)
        l_string := GameGraphicsResourceUtil.getInstance_0().getName_0()
        BasicGameResources.f_stringBuffer.delete_2(0, BasicGameResources.f_stringBuffer.length_0())
        BasicGameResources.f_stringBuffer.append_1(l_ROOT)
        BasicGameResources.f_stringBuffer.append_1(UnitGameResources.f_DESTROY)
        BasicGameResources.f_stringBuffer.append_1(l_string)
        BasicGameResources.f_stringBuffer.append_1(l_sizeString)
        this.f_RESOURCE_DESTROY := BasicGameResources.f_stringBuffer.toString_0()
        BasicGameResources.f_stringBuffer.delete_2(0, BasicGameResources.f_stringBuffer.length_0())
        BasicGameResources.f_stringBuffer.append_1(UnitGameResources.f_ICON)
        BasicGameResources.f_stringBuffer.append_1(l_ROOT)
        this.f_RESOURCE_ICON_ANIMATION := BasicGameResources.f_stringBuffer.toString_0()
        BasicGameResources.f_stringBuffer.delete_2(0, BasicGameResources.f_stringBuffer.length_0())
        BasicGameResources.f_stringBuffer.append_1(l_ROOT)
        BasicGameResources.f_stringBuffer.append_1(UnitGameResources.f_ICON)
        BasicGameResources.f_stringBuffer.append_1(l_string)
        BasicGameResources.f_stringBuffer.append_1(this.f_ICON_SIZE)
        this.f_RESOURCE_ICON := BasicGameResources.f_stringBuffer.toString_0()
        BasicGameResources.f_stringBuffer.delete_2(0, BasicGameResources.f_stringBuffer.length_0())
        BasicGameResources.f_stringBuffer.append_1(l_ROOT)
        BasicGameResources.f_stringBuffer.append_1(UnitGameResources.f_ICON_BUILD)
        BasicGameResources.f_stringBuffer.append_1(l_string)
        BasicGameResources.f_stringBuffer.append_1(this.f_ICON_SIZE)
        this.f_RESOURCE_ICON_BUILD := BasicGameResources.f_stringBuffer.toString_0()
    }
    getString_0() {
        if (AndroidUtil.isAndroid_0()) {
            return GameGraphicsResourceUtil.getInstance_0().getStringForFeature_1(GraphicsFeatureFactory.getInstance_0().f_SPRITE_QUARTER_ROTATION_GRAPHICS)
        } else {
            return super.getString_0()
        }
    }
}


