; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class EnableFacesShaderOpenGLProcessor extends ObjectThreedOpenGLProcessor {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "EnableFacesShaderOpenGLProcessor")
            return
        EnableFacesShaderOpenGLProcessor.f_instance := EnableFacesShaderOpenGLProcessor().jinit_EnableFacesShaderOpenGLProcessor_0()
    }

    initFields_EnableFacesShaderOpenGLProcessor() {
    }
    static getInstance_0() {
        return EnableFacesShaderOpenGLProcessor.f_instance
    }
    jinit_EnableFacesShaderOpenGLProcessor_0() {
        this.jinit_ObjectThreedOpenGLProcessor_0()
        this.initFields_EnableFacesShaderOpenGLProcessor()
        return this
    }
    process_2(l_gl, l_anyType) {
    }
}


