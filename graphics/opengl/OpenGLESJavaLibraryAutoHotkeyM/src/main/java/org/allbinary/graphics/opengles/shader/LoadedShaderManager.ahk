; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class LoadedShaderManager extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LoadedShaderManager")
            return
        LoadedShaderManager.f_instance := ShaderManager().jinit_ShaderManager_2(JR.i32(-(1)), JR.i32(-(1)))
    }

    initFields_LoadedShaderManager() {
    }

    jinit_LoadedShaderManager_0() {
        this.jinit_JObject_0()
        this.initFields_LoadedShaderManager()
        return this
    }
    static getInstance_0() {
        return LoadedShaderManager.f_instance
    }
}


