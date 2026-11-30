; Generated Code Do Not Modify
; package org.allbinary.game.input

class KeyFactoryInitializer extends Init {
    f_logUtil := JNull

    initFields_KeyFactoryInitializer() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_KeyFactoryInitializer_0() {
        this.jinit_Init_0()
        this.initFields_KeyFactoryInitializer()
        return this
    }
    init_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_INIT)
        SmallIntegerSingletonFactory.getInstance_0().initWithRange_2(0x2D0, 6)
    }
}


