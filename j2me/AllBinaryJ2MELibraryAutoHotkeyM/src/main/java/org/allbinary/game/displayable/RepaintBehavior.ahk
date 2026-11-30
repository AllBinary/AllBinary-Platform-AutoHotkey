; Generated Code Do Not Modify
; package org.allbinary.game.displayable

class RepaintBehavior extends JObject {
    f_logUtil := JNull
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RepaintBehavior")
            return
        RepaintBehavior.f_instance := RepaintBehavior().jinit_RepaintBehavior_0()
    }

    initFields_RepaintBehavior() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_NAME := "RepaintBehavior"
    }

    jinit_RepaintBehavior_0() {
        this.jinit_JObject_0()
        this.initFields_RepaintBehavior()
        return this
    }
    static getInstance_0() {
        return RepaintBehavior.f_instance
    }
    repaint_1(l_canvas) {
    }
    onChangeRepaint_1(l_canvas) {
        l_features := Features.getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        if (l_features.isFeature_1(l_openGLFeatureFactory.f_OPENGL)) {
            DisplayInfoSingleton.getInstance_0().process_0()
        } else {
            l_thread := JThread().jinit_JThread_2(RepaintRunnable().jinit_RepaintRunnable_1(l_canvas), this.f_NAME)
            l_thread.start_0()
        }
    }
}


