; Generated Code Do Not Modify
; package org.allbinary.logic.java.bool

class BooleanFactory extends JObject {
    f_TRUE := JNull
    f_FALSE := JNull
    f_TRUE_STRING := JNull
    f_FALSE_STRING := JNull
    f_YES := JNull
    f_NO := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BooleanFactory")
            return
        BooleanFactory.f_instance := BooleanFactory().jinit_BooleanFactory_0()
    }

    initFields_BooleanFactory() {
        this.f_TRUE := true
        this.f_FALSE := false
        this.f_TRUE_STRING := this.f_TRUE.toString_0()
        this.f_FALSE_STRING := this.f_FALSE.toString_0()
        this.f_YES := "yes"
        this.f_NO := "no"
    }

    jinit_BooleanFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BooleanFactory()
        return this
    }
    static getInstance_0() {
        return BooleanFactory.f_instance
    }
    toStringb_1(l_bool) {
        if (l_bool) {
            return this.f_TRUE_STRING
        } else {
            return this.f_FALSE_STRING
        }
    }
}


