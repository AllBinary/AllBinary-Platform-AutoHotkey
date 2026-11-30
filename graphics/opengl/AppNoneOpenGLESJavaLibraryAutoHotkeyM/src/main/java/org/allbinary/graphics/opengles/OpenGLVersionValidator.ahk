; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLVersionValidator extends JObject {
    f_EGL_CONTEXT_CLIENT_VERSION_VALUE := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLVersionValidator")
            return
        OpenGLVersionValidator.f_instance := OpenGLVersionValidator().jinit_OpenGLVersionValidator_0()
    }

    initFields_OpenGLVersionValidator() {
        this.f_EGL_CONTEXT_CLIENT_VERSION_VALUE := JR.i32(-(1))
    }

    jinit_OpenGLVersionValidator_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLVersionValidator()
        return this
    }
    static getInstance_0() {
        return OpenGLVersionValidator.f_instance
    }
    isGL31OrHigher_0() {
        return false
    }
    isAvailable_1(l_glVersionRequired) {
        return false
    }
    setShaderComposite_2(l_shaderComposite, l_anyType) {
    }
}


