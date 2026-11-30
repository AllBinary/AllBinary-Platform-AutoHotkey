; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class ShaderManagerFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ShaderManagerFactory")
            return
        ShaderManagerFactory.f_instance := ShaderManagerFactory().jinit_ShaderManagerFactory_0()
    }

    initFields_ShaderManagerFactory() {
    }

    jinit_ShaderManagerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ShaderManagerFactory()
        return this
    }
    static getInstance_0() {
        return ShaderManagerFactory.f_instance
    }
    create_0() {
        return ShaderManager.getInstance_0()
    }
}


