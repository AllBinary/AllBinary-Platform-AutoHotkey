; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLStrings extends JObject {
    f_GL_ERROR_LABEL := JNull
    f_SET := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLStrings")
            return
        OpenGLStrings.f_instance := OpenGLStrings().jinit_OpenGLStrings_0()
    }

    initFields_OpenGLStrings() {
        this.f_GL_ERROR_LABEL := "GLError: "
        this.f_SET := "set(GL10)"
    }

    jinit_OpenGLStrings_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLStrings()
        return this
    }
    static getInstance_0() {
        return OpenGLStrings.f_instance
    }
}


