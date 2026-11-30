; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable

class CanvasStrings extends JObject {
    f_CONSTRUCTOR := JNull
    f_PAUSE := JNull
    f_UN_PAUSE := JNull
    f_SET_FULL_SCREEN_MODE := JNull
    f_SIZE_CHANGED := JNull
    f_SCALED_IMAGES := JNull
    f_PAINT := JNull
    f_ON_DISPLAY_CHANGE_EVENT := JNull
    f_UPDATE_MEASUREMENT := JNull
    f_FD_WIDTH := JNull
    f_FD_HEIGHT := JNull
    f_EMPTY_CHILD_NAME_LIST := JNull
    f_ABOUT := JNull
    f_OPTIONS := JNull
    f_FONT_ATLAS := JNull
    f_OBJ_MODEL := JNull
    f_MD2_MODEL := JNull
    f__PNG := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CanvasStrings")
            return
        CanvasStrings.f_instance := CanvasStrings().jinit_CanvasStrings_0()
    }

    initFields_CanvasStrings() {
        this.f_CONSTRUCTOR := "MyCanvas::MyCanvas"
        this.f_PAUSE := "MyCanvas::pause"
        this.f_UN_PAUSE := "MyCanvas::unPause"
        this.f_SET_FULL_SCREEN_MODE := "setFullScreenMode"
        this.f_SIZE_CHANGED := "sizeChanged"
        this.f_SCALED_IMAGES := "scaledImages"
        this.f_PAINT := "paint"
        this.f_ON_DISPLAY_CHANGE_EVENT := "onDisplayChangeEvent"
        this.f_UPDATE_MEASUREMENT := "updateMeasurement"
        this.f_FD_WIDTH := " font/display width: "
        this.f_FD_HEIGHT := " font/display height: "
        this.f_EMPTY_CHILD_NAME_LIST := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        this.f_ABOUT := "About"
        this.f_OPTIONS := "Options"
        this.f_FONT_ATLAS := "/font.png"
        this.f_OBJ_MODEL := "_obj"
        this.f_MD2_MODEL := "_md2"
        this.f__PNG := ".png"
    }

    jinit_CanvasStrings_0() {
        this.jinit_JObject_0()
        this.initFields_CanvasStrings()
        return this
    }
    static getInstance_0() {
        return CanvasStrings.f_instance
    }
}


