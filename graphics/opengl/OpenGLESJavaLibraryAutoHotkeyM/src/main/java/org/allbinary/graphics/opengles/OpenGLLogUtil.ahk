; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLLogUtil extends JObject {
    f_MAX_TEXTURE := JNull
    f_LOG_ERROR := JNull
    f_IMAGE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLLogUtil")
            return
        OpenGLLogUtil.f_instance := OpenGLLogUtil().jinit_OpenGLLogUtil_0()
    }

    initFields_OpenGLLogUtil() {
        this.f_MAX_TEXTURE := " Max Texture Size: "
        this.f_LOG_ERROR := "logError"
        this.f_IMAGE := " Image: "
    }

    jinit_OpenGLLogUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLLogUtil()
        return this
    }
    static getInstance_0() {
        return OpenGLLogUtil.f_instance
    }
    logError_1(l_gl) {
        l_error := l_gl.glGetError_0()
        if ((l_error != GL10.f_GL_NO_ERROR)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(OpenGLStrings.getInstance_0().f_GL_ERROR_LABEL)
            l_stringBuffer.appendint_1(l_error)
            if ((l_error == 1281)) {
                l_stringBuffer.append_1(this.f_MAX_TEXTURE)
                l_maxTextureSize := JR.newArray(1, 0)
                l_gl.glGetIntegerv_3(GL10.f_GL_MAX_TEXTURE_SIZE, l_maxTextureSize, 0)
                l_stringBuffer.appendint_1(l_maxTextureSize[1])
            }
            if ((l_error == 1280)) {
                PreLogUtil.put_3(l_stringBuffer.toString_0(), this, OpenGLStrings.getInstance_0().f_SET)
            } else {
                ForcedLogUtil.log_2(l_stringBuffer.toString_0(), this)
            }
        }
    }
    logError_2(l_gl, l_image) {
        l_error := l_gl.glGetError_0()
        if ((l_error != GL10.f_GL_NO_ERROR)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(OpenGLStrings.getInstance_0().f_GL_ERROR_LABEL)
            l_stringBuffer.appendint_1(l_error)
            if ((l_error == 1281)) {
                l_stringBuffer.append_1(this.f_MAX_TEXTURE)
                l_maxTextureSize := JR.newArray(1, 0)
                l_gl.glGetIntegerv_3(GL10.f_GL_MAX_TEXTURE_SIZE, l_maxTextureSize, 0)
                l_stringBuffer.appendint_1(l_maxTextureSize[1])
            }
            l_stringBuffer.append_1(this.f_IMAGE)
            l_stringBuffer.append_1(l_image.toString_0())
            PreLogUtil.put_3(l_stringBuffer.toString_0(), this, this.f_LOG_ERROR)
        }
    }
}


