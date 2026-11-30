; Generated Code Do Not Modify
; package org.allbinary.game.input

class PlatformInputMappingFactory extends JObject {
    f_logUtil := JNull
    f_inputToGameKeyMapping := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PlatformInputMappingFactory")
            return
        PlatformInputMappingFactory.f_instance := PlatformInputMappingFactory().jinit_PlatformInputMappingFactory_0()
    }

    initFields_PlatformInputMappingFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_inputToGameKeyMapping := PersistentInputMapping.getNullInstance_0()
    }

    jinit_PlatformInputMappingFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PlatformInputMappingFactory()
        return this
    }
    static getInstance_0() {
        return PlatformInputMappingFactory.f_instance
    }
    getPersistentInputMappingInstance_0() {
        try {
            if ((JR.eq(this.f_inputToGameKeyMapping, PersistentInputMapping.getNullInstance_0()))) {
                this.f_inputToGameKeyMapping := MotionLaptopGameInputMapping().jinit_MotionLaptopGameInputMapping_0()
            }
        } catch Any as jcaughtN68222e {
            jcaughtN68222 := JR.caught(jcaughtN68222e)
            if (JR.instanceOf(jcaughtN68222, "Exception")) {
                l_e := jcaughtN68222
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            } else {
                throw jcaughtN68222
            }
        }
        return this.f_inputToGameKeyMapping
    }
}


