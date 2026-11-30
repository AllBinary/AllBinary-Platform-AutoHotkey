; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class NullOpenGLTextureProcessor extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullOpenGLTextureProcessor")
            return
        NullOpenGLTextureProcessor.f_instance := OpenGLObject3dProcessor().jinit_OpenGLObject3dProcessor_0()
    }

    initFields_NullOpenGLTextureProcessor() {
    }

    jinit_NullOpenGLTextureProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_NullOpenGLTextureProcessor()
        return this
    }
    static getInstance_0() {
        return NullOpenGLTextureProcessor.f_instance
    }
}


