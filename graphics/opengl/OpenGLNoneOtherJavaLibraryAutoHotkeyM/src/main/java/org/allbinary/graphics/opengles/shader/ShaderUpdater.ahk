; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class ShaderUpdater extends JObject {
    f_commonStrings := JNull
    f_rendererStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ShaderUpdater")
            return
        ShaderUpdater.f_instance := ShaderUpdater().jinit_ShaderUpdater_0()
    }

    initFields_ShaderUpdater() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_rendererStrings := RendererStrings.getInstance_0()
    }

    jinit_ShaderUpdater_0() {
        this.jinit_JObject_0()
        this.initFields_ShaderUpdater()
        return this
    }
    static getInstance_0() {
        return ShaderUpdater.f_instance
    }
    onSurfaceCreated_2(l_gl, l_eglConfig) {
    }
}


