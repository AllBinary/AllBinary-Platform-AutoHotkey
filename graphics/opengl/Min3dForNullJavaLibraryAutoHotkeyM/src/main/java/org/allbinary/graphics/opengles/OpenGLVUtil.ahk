; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLVUtil extends OpenGLVUtilBase {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLVUtil")
            return
        OpenGLVUtil.f_instance := OpenGLVUtil().jinit_OpenGLVUtil_0()
    }

    initFields_OpenGLVUtil() {
    }

    jinit_OpenGLVUtil_0() {
        this.jinit_OpenGLVUtilBase_0()
        this.initFields_OpenGLVUtil()
        return this
    }
    static getInstance_0() {
        return OpenGLVUtil.f_instance
    }
}


