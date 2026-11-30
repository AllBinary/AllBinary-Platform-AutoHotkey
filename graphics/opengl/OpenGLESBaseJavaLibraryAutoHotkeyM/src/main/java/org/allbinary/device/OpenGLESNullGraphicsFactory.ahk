; Generated Code Do Not Modify
; package org.allbinary.device

class OpenGLESNullGraphicsFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLESNullGraphicsFactory")
            return
        OpenGLESNullGraphicsFactory.f_instance := OpenGLESGraphics().jinit_OpenGLESGraphics_0()
    }

    initFields_OpenGLESNullGraphicsFactory() {
    }

    jinit_OpenGLESNullGraphicsFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLESNullGraphicsFactory()
        return this
    }
    static getInstance_0() {
        return OpenGLESNullGraphicsFactory.f_instance
    }
}


