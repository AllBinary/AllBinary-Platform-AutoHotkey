; Generated Code Do Not Modify
; package org.allbinary.graphics

class RendererStateFactory extends JObject {
    f_loaded := false
    f_surfaceChanged := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RendererStateFactory")
            return
        RendererStateFactory.f_instance := RendererStateFactory().jinit_RendererStateFactory_0()
    }

    initFields_RendererStateFactory() {
        this.f_loaded := false
        this.f_surfaceChanged := false
    }

    jinit_RendererStateFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RendererStateFactory()
        return this
    }
    static getInstance_0() {
        return RendererStateFactory.f_instance
    }
    setLoaded_1(l_loaded) {
        this.f_loaded := l_loaded
    }
    isLoaded_0() {
        return this.f_loaded
    }
    setSurfaceChanged_1(l_initialized) {
        this.f_surfaceChanged := l_initialized
    }
    isSurfaceChanged_0() {
        return this.f_surfaceChanged
    }
}


