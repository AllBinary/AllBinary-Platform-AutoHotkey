; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class Shader extends JObject {
    f_shaderName := JNull
    f_shaderStringList := JNull
    f_shaderAsString := JNull
    f_shaderHandle := 0

    initFields_Shader() {
        this.f_shaderName := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_shaderStringList := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        this.f_shaderAsString := StringUtil.getInstance_0().f_EMPTY_STRING
    }

    jinit_Shader_0() {
        this.jinit_JObject_0()
        this.initFields_Shader()
        return this
    }
}


