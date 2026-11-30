; Generated Code Do Not Modify
; package org.allbinary.game.input

class AndroidAPI1KeyFactory extends AndroidKeyFactory {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidAPI1KeyFactory")
            return
        AndroidAPI1KeyFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_AndroidAPI1KeyFactory() {
    }
    static getInstance_0() {
        if ((JR.eq(AndroidAPI1KeyFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            AndroidAPI1KeyFactory.f_instance := AndroidAPI1KeyFactory().jinit_AndroidAPI1KeyFactory_0()
        }
        return AndroidAPI1KeyFactory.f_instance
    }
    jinit_AndroidAPI1KeyFactory_0() {
        this.jinit_AndroidKeyFactory_0()
        this.initFields_AndroidAPI1KeyFactory()
        return this
    }
}


