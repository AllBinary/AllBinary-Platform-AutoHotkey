; Generated Code Do Not Modify
; package org.allbinary.media.audio

class BaseSoundsFactory extends JObject {
    static jinterfaces := " SoundsFactoryInterface "
    f_initialized := false

    initFields_BaseSoundsFactory() {
    }

    jinit_BaseSoundsFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BaseSoundsFactory()
        return this
    }
    init_0() {
    }
    getSoundInterfaceArray_0() {
        return JR.newArray(0, JNull)
    }
    setInitialized_1(l_initialized) {
        this.f_initialized := l_initialized
    }
    isInitialized_0() {
        return this.f_initialized
    }
}


