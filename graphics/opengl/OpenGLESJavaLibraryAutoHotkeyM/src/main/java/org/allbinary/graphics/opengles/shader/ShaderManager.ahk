; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class ShaderManager extends JObject {
    f_commonStrings := JNull
    f_LOAD_SHADER := JNull
    f___VERSION__ := JNull
    f_GL_VERTEX_SHADER := 0
    f_GL_FRAGMENT_SHADER := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ShaderManager")
            return
        ShaderManager.f_instance := ShaderManager().jinit_ShaderManager_2(JR.i32(-(1)), JR.i32(-(1)))
    }

    initFields_ShaderManager() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_LOAD_SHADER := "loadShader"
        this.f___VERSION__ := "__VERSION__"
    }
    static getInstance_0() {
        return ShaderManager.f_instance
    }
    jinit_ShaderManager_2(l_GL_VERTEX_SHADER, l_GL_FRAGMENT_SHADER) {
        this.jinit_JObject_0()
        this.initFields_ShaderManager()
        this.f_GL_VERTEX_SHADER := l_GL_VERTEX_SHADER
        this.f_GL_FRAGMENT_SHADER := l_GL_FRAGMENT_SHADER
        return this
    }
    load_4(l_gl, l_resource, l_shaderAsStringArray, l_shaderType) {
        return JR.i32(-(1))
    }
    loadShader_4(l_gl, l_resource, l_stringList, l_shaderType) {
        return JR.i32(-(1))
    }
}


