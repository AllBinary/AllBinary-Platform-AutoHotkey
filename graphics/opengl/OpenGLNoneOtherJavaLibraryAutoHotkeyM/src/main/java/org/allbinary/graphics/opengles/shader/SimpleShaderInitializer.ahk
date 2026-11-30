; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class SimpleShaderInitializer extends ShaderInitializer {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "SimpleShaderInitializer")
            return
        SimpleShaderInitializer.f_instanceC := SimpleShaderInitializer().jinit_SimpleShaderInitializer_0()
    }

    initFields_SimpleShaderInitializer() {
    }

    jinit_SimpleShaderInitializer_0() {
        this.jinit_ShaderInitializer_0()
        this.initFields_SimpleShaderInitializer()
        return this
    }
    static getInstance_0() {
        return SimpleShaderInitializer.f_instanceC
    }
}


