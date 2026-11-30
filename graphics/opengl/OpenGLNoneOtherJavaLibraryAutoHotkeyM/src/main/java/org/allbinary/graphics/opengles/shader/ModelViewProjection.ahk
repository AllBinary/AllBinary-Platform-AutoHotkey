; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class ModelViewProjection extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ModelViewProjection")
            return
        ModelViewProjection.f_instance := ModelViewProjection().jinit_ModelViewProjection_0()
    }

    initFields_ModelViewProjection() {
    }

    jinit_ModelViewProjection_0() {
        this.jinit_JObject_0()
        this.initFields_ModelViewProjection()
        return this
    }
    static getInstance_0() {
        return ModelViewProjection.f_instance
    }
    get_0() {
        return NullUtil.getInstance_0().f_NULL_FLOAT_ARRAY
    }
}


