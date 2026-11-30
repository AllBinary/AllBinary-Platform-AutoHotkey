; Generated Code Do Not Modify
; package org.allbinary.platform.opengles

class PlatformTextureBaseFactory extends JObject {
    f_commonStrings := JNull
    static f_NULL_PLATFORM_TEXTURE_BASE_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "PlatformTextureBaseFactory")
            return
        PlatformTextureBaseFactory.f_NULL_PLATFORM_TEXTURE_BASE_FACTORY := PlatformTextureBaseFactory().jinit_PlatformTextureBaseFactory_0()
    }

    initFields_PlatformTextureBaseFactory() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_PlatformTextureBaseFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PlatformTextureBaseFactory()
        return this
    }
    load_6(l_gl, l_target, l_level, l_image, l_border, l_flip) {
    }
}


