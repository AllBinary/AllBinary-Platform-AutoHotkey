; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class ShaderStrings extends JObject {
    f_NO_PROGRAM_HANDLE := JNull
    f_UNIFORM_BLOCK_HANDLE := JNull
    f_UNIFORM_HANDLE := JNull
    f_UNIFORM_ATTRIBUTE_HANDLE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ShaderStrings")
            return
        ShaderStrings.f_instance := ShaderStrings().jinit_ShaderStrings_0()
    }

    initFields_ShaderStrings() {
        this.f_NO_PROGRAM_HANDLE := "No program handle"
        this.f_UNIFORM_BLOCK_HANDLE := "Uniform Block Handle: "
        this.f_UNIFORM_HANDLE := "Uniform Handle: "
        this.f_UNIFORM_ATTRIBUTE_HANDLE := "Uniform Attribute Handle: "
    }

    jinit_ShaderStrings_0() {
        this.jinit_JObject_0()
        this.initFields_ShaderStrings()
        return this
    }
    static getInstance_0() {
        return ShaderStrings.f_instance
    }
}


