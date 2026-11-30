; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLImageSpecificFactory extends JObject {
    f_updating := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLImageSpecificFactory")
            return
        OpenGLImageSpecificFactory.f_instance := OpenGLImageSpecificFactory().jinit_OpenGLImageSpecificFactory_0()
    }

    initFields_OpenGLImageSpecificFactory() {
        this.f_updating := false
    }

    jinit_OpenGLImageSpecificFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLImageSpecificFactory()
        return this
    }
    static getInstance_0() {
        return OpenGLImageSpecificFactory.f_instance
    }
}


