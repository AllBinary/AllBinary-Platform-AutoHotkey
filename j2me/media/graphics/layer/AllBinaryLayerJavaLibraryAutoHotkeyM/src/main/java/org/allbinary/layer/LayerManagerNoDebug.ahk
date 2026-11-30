; Generated Code Do Not Modify
; package org.allbinary.layer

class LayerManagerNoDebug extends LayerManagerLoggingBase {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerManagerNoDebug")
            return
        LayerManagerNoDebug.f_instance := LayerManagerNoDebug().jinit_LayerManagerNoDebug_0()
    }

    initFields_LayerManagerNoDebug() {
    }

    jinit_LayerManagerNoDebug_0() {
        this.jinit_LayerManagerLoggingBase_0()
        this.initFields_LayerManagerNoDebug()
        return this
    }
    static getInstance_0() {
        return LayerManagerNoDebug.f_instance
    }
}


