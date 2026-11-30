; Generated Code Do Not Modify
; package org.platform.opengl

class OpenGLGLU extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLGLU")
            return
        OpenGLGLU.f_instance := OpenGLGLU().jinit_OpenGLGLU_0()
    }

    initFields_OpenGLGLU() {
    }

    jinit_OpenGLGLU_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLGLU()
        return this
    }
    static getInstance_0() {
        return OpenGLGLU.f_instance
    }
    gluLookAt_10(l_gl, l_eyeX, l_eyeY, l_eyeZ, l_centerX, l_centerY, l_centerZ, l_upX, l_upY, l_upZ) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    gluProject_12(l_gl, l_objX, l_objY, l_objZ, l_model, l_modelOffset, l_project, l_projectOffset, l_view, l_viewOffset, l_win, l_winOffset) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    gluUnProject_12(l_gl, l_winX, l_winY, l_winZ, l_model, l_modelOffset, l_project, l_projectOffset, l_view, l_viewOffset, l_obj, l_objOffset) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    glFrustumf_7(l_gl, l_lt, l_rt, l_btm, l_top, l_zNear, l_zFar) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


