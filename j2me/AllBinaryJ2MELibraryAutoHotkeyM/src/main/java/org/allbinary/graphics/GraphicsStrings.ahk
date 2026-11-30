; Generated Code Do Not Modify
; package org.allbinary.graphics

class GraphicsStrings extends JObject {
    f_ANIMATION := JNull
    f_ANGLE := JNull
    f_MOVEMENT_ANGLE := JNull
    f_ROTATION := JNull
    f_OPACITY := JNull
    f_HTML := JNull
    f_WIDTH := JNull
    f_HEIGHT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GraphicsStrings")
            return
        GraphicsStrings.f_instance := GraphicsStrings().jinit_GraphicsStrings_0()
    }

    initFields_GraphicsStrings() {
        this.f_ANIMATION := "animation"
        this.f_ANGLE := "angle"
        this.f_MOVEMENT_ANGLE := "movement_angle"
        this.f_ROTATION := "rotation"
        this.f_OPACITY := "opacity"
        this.f_HTML := "HTML"
        this.f_WIDTH := "width"
        this.f_HEIGHT := "height"
    }

    jinit_GraphicsStrings_0() {
        this.jinit_JObject_0()
        this.initFields_GraphicsStrings()
        return this
    }
    static getInstance_0() {
        return GraphicsStrings.f_instance
    }
}


