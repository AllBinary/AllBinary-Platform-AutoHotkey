; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class ProgressCanvasFactory extends JObject {
    static f_PROGRESS_FORM_SCREEN := JNull

    static __New() {
        if (this.Prototype.__Class != "ProgressCanvasFactory")
            return
        ProgressCanvasFactory.f_PROGRESS_FORM_SCREEN := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_ProgressCanvasFactory() {
    }

    jinit_ProgressCanvasFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ProgressCanvasFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(ProgressCanvasFactory.f_PROGRESS_FORM_SCREEN, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            ProgressCanvasFactory.f_PROGRESS_FORM_SCREEN := AndroidBasicTitleProgressBar().jinit_AndroidBasicTitleProgressBar_3(StringUtil.getInstance_0().f_EMPTY_STRING, BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE)
        }
        return ProgressCanvasFactory.f_PROGRESS_FORM_SCREEN
    }
    static getLazyInstance_0() {
        return NullPaintable.getInstance_0()
    }
}


