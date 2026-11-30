; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLCapabilities extends JObject {
    f_CUSTOM_GL_SURFACE_VIEW := false
    f_VERSION_1_0 := JNull
    f_VERSION_1_1 := JNull
    f_VERSION_2_0 := JNull
    f_VERSION_3_0 := JNull
    f_VERSION_3_1 := JNull
    f_VERSION_3_2 := JNull
    f_VERSION_HIGHER_THAN_EXISTS := JNull
    f_glVersion := JNull
    f_shaderVersion := 0
    f_glInstanceVersion := JNull
    f_maxTextureSize := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLCapabilities")
            return
        OpenGLCapabilities.f_instance := OpenGLCapabilities().jinit_OpenGLCapabilities_0()
    }

    initFields_OpenGLCapabilities() {
        this.f_CUSTOM_GL_SURFACE_VIEW := true
        this.f_VERSION_1_0 := "1.0"
        this.f_VERSION_1_1 := "1.1"
        this.f_VERSION_2_0 := "2.0"
        this.f_VERSION_3_0 := "3.0"
        this.f_VERSION_3_1 := "3.1"
        this.f_VERSION_3_2 := "3.2"
        this.f_VERSION_HIGHER_THAN_EXISTS := "999.999"
        this.f_glVersion := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_shaderVersion := 0
        this.f_glInstanceVersion := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_maxTextureSize := 64
    }
    static getInstance_0() {
        return OpenGLCapabilities.f_instance
    }
    jinit_OpenGLCapabilities_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLCapabilities()
        return this
    }
    isInitialized_0() {
        return true
    }
    initCapabilities_1(l_gl) {
    }
    isGlExtensionDrawTexture_0() {
        return false
    }
    getGlVersion_0() {
        return this.f_glVersion
    }
    isVertexBufferObjectSupport_0() {
        return false
    }
    isTextureSizeValid_1(l_widthAndHeight) {
        return true
    }
}


