; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class ShaderInitializer extends JObject {
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ShaderInitializer")
            return
        ShaderInitializer.f_instance := ShaderInitializer().jinit_ShaderInitializer_0()
    }

    initFields_ShaderInitializer() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_ShaderInitializer_0() {
        this.jinit_JObject_0()
        this.initFields_ShaderInitializer()
        return this
    }
    static getInstance_0() {
        return ShaderInitializer.f_instance
    }
    init_3(l_gl, l_shader, l_attributeArray) {
        return JR.i32(-(1))
    }
}


