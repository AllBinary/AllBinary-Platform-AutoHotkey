; Generated Code Do Not Modify
; package org.allbinary.game.displayable

class AlwaysRepaintBehavior extends RepaintBehavior {
    f_NAME := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "AlwaysRepaintBehavior")
            return
        AlwaysRepaintBehavior.f_instanceC := AlwaysRepaintBehavior().jinit_AlwaysRepaintBehavior_0()
    }

    initFields_AlwaysRepaintBehavior() {
        this.f_NAME := "AlwaysRepaintBehavior"
    }

    jinit_AlwaysRepaintBehavior_0() {
        this.jinit_RepaintBehavior_0()
        this.initFields_AlwaysRepaintBehavior()
        return this
    }
    static getInstance_0() {
        return AlwaysRepaintBehavior.f_instanceC
    }
    repaint_1(l_canvas) {
        l_features := Features.getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        if (l_features.isFeature_1(l_openGLFeatureFactory.f_OPENGL)) {
            DisplayInfoSingleton.getInstance_0().process_0()
        } else {
            l_thread := JThread().jinit_JThread_2(RepaintRunnable().jinit_RepaintRunnable_1(l_canvas), this.f_NAME)
            l_thread.start_0()
        }
    }
    onChangeRepaint_1(l_canvas) {
    }
}


