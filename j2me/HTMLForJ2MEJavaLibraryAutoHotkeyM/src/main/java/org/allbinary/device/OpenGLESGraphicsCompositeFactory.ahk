; Generated Code Do Not Modify
; package org.allbinary.device

class OpenGLESGraphicsCompositeFactory extends JObject {
    f_openGLESGraphicsFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLESGraphicsCompositeFactory")
            return
        OpenGLESGraphicsCompositeFactory.f_instance := OpenGLESGraphicsCompositeFactory().jinit_OpenGLESGraphicsCompositeFactory_0()
    }

    initFields_OpenGLESGraphicsCompositeFactory() {
        this.f_openGLESGraphicsFactory := OpenGLESGraphicsFactory().jinit_OpenGLESGraphicsFactory_0()
    }

    jinit_OpenGLESGraphicsCompositeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLESGraphicsCompositeFactory()
        return this
    }
    static getInstance_0() {
        return OpenGLESGraphicsCompositeFactory.f_instance
    }
    set_1(l_openGLESGraphicsFactory) {
        this.f_openGLESGraphicsFactory := l_openGLESGraphicsFactory
    }
    get_0() {
        return this.f_openGLESGraphicsFactory
    }
}


