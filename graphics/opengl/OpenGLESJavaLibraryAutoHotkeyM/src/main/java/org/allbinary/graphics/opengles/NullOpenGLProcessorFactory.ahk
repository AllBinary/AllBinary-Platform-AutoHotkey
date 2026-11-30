; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class NullOpenGLProcessorFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullOpenGLProcessorFactory")
            return
        NullOpenGLProcessorFactory.f_instance := OpenGLProcessor().jinit_OpenGLProcessor_0()
    }

    initFields_NullOpenGLProcessorFactory() {
    }

    jinit_NullOpenGLProcessorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullOpenGLProcessorFactory()
        return this
    }
    static getInstance_0() {
        return NullOpenGLProcessorFactory.f_instance
    }
}


