; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.renderer

class RendererStrings extends JObject {
    f_ON_SURFACE_CREATED := JNull
    f_ON_SURFACE_CHANGED := JNull
    f_ON_DRAW_FRAME := JNull
    f_ON_DRAW_FRAME_THREED := JNull
    f_ON_DRAW_FRAME_2D := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RendererStrings")
            return
        RendererStrings.f_instance := RendererStrings().jinit_RendererStrings_0()
    }

    initFields_RendererStrings() {
        this.f_ON_SURFACE_CREATED := "onSurfaceCreated"
        this.f_ON_SURFACE_CHANGED := "onSurfaceChanged"
        this.f_ON_DRAW_FRAME := "onDrawFrame"
        this.f_ON_DRAW_FRAME_THREED := "onDrawFrameThreed"
        this.f_ON_DRAW_FRAME_2D := "onDrawFrame2d"
    }

    jinit_RendererStrings_0() {
        this.jinit_JObject_0()
        this.initFields_RendererStrings()
        return this
    }
    static getInstance_0() {
        return RendererStrings.f_instance
    }
}


