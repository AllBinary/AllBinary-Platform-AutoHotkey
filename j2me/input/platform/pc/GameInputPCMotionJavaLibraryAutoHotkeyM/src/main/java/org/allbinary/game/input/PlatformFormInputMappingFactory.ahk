; Generated Code Do Not Modify
; package org.allbinary.game.input

class PlatformFormInputMappingFactory extends JObject {
    f_logUtil := JNull
    f_inputToGameKeyMapping := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PlatformFormInputMappingFactory")
            return
        PlatformFormInputMappingFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_PlatformFormInputMappingFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_inputToGameKeyMapping := InputToGameKeyMapping.getNullInstance_0()
    }

    jinit_PlatformFormInputMappingFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PlatformFormInputMappingFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(PlatformFormInputMappingFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            PlatformFormInputMappingFactory.f_instance := PlatformFormInputMappingFactory().jinit_PlatformFormInputMappingFactory_0()
        }
        return PlatformFormInputMappingFactory.f_instance
    }
    getOrCreate_0() {
        try {
            if ((JR.eq(this.f_inputToGameKeyMapping, InputToGameKeyMapping.getNullInstance_0()))) {
                l_pcKeyFactory := PCKeyFactory.getInstance_0()
                l_inputToGameKeyMapping := InputToGameKeyMapping().jinit_InputToGameKeyMapping_0()
                l_gameKeyFactory := GameKeyFactory.getInstance_0()
                l_basicTouchInputFactory := BasicTouchInputFactory.getInstance_0()
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_UP, l_pcKeyFactory.f_DPAD_UP)
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_DOWN, l_pcKeyFactory.f_DPAD_DOWN)
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_LEFT, l_pcKeyFactory.f_DPAD_LEFT)
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_RIGHT, l_pcKeyFactory.f_DPAD_RIGHT)
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM1, l_pcKeyFactory.f_ENTER)
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_UP, l_basicTouchInputFactory.f_UP)
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_LEFT, l_basicTouchInputFactory.f_LEFT)
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_RIGHT, l_basicTouchInputFactory.f_RIGHT)
                l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_DOWN, l_basicTouchInputFactory.f_DOWN)
                this.f_inputToGameKeyMapping := l_inputToGameKeyMapping
            }
        } catch Any as jcaughtN70460e {
            jcaughtN70460 := JR.caught(jcaughtN70460e)
            if (JR.instanceOf(jcaughtN70460, "Exception")) {
                l_e := jcaughtN70460
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            } else {
                throw jcaughtN70460
            }
        }
        return this.f_inputToGameKeyMapping
    }
}


