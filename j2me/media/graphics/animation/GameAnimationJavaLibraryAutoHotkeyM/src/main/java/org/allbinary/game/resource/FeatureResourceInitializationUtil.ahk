; Generated Code Do Not Modify
; package org.allbinary.game.resource

class FeatureResourceInitializationUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FeatureResourceInitializationUtil")
            return
        FeatureResourceInitializationUtil.f_instance := FeatureResourceInitializationUtil().jinit_FeatureResourceInitializationUtil_0()
    }

    initFields_FeatureResourceInitializationUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_FeatureResourceInitializationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FeatureResourceInitializationUtil()
        return this
    }
    static getInstance_0() {
        return FeatureResourceInitializationUtil.f_instance
    }
    init_1(l_level) {
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_INIT)
        l_featuredResourceFactory := FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0()
        l_featuredResourceFactory.init_1(l_level)
        FeaturedResourceRelativeRelationshipFactory.getInstance_0().init_1(l_level)
    }
}


