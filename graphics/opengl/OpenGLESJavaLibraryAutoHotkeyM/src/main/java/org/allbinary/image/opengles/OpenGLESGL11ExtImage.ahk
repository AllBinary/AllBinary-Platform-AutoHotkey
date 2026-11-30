; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESGL11ExtImage extends OpenGLESImage {
    f_logUtil := JNull
    f_a := 0
    f_rectangle := JNull

    initFields_OpenGLESGL11ExtImage() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OpenGLESGL11ExtImage_3(l_image, l_bitmapFactory, l_textureFactory) {
        this.jinit_OpenGLESImage_3(l_image, l_bitmapFactory, l_textureFactory)
        this.initFields_OpenGLESGL11ExtImage()
        this.onDisplayChangeEvent_1(DisplayInfoSingleton.getInstance_0().f_displayChangeEvent)
        this.f_rectangle := [0, this.getHeight_0(), this.getWidth_0(), JR.i32(-(this.getHeight_0()))]
        return this
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "onResize")
            this.f_a := JR.i32(DisplayInfoSingleton.getInstance_0().getLastHeight_0() - this.getHeight_0())
        } catch Any as jcaughtN76033e {
            jcaughtN76033 := JR.caught(jcaughtN76033e)
            if (JR.instanceOf(jcaughtN76033, "Exception")) {
                l_e := jcaughtN76033
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onResize", l_e)
            } else {
                throw jcaughtN76033
            }
        }
    }
    set_1(l_gl) {
        this.onDisplayChangeEvent_1(DisplayInfoSingleton.getInstance_0().f_displayChangeEvent)
        l_gl11 := l_gl
        if (super.initTexture_1(l_gl11)) {
            this.f_textureFactory.load_6(l_gl11, GL10.f_GL_TEXTURE_2D, 0, this, 0, true)
            l_gl11.glTexParameteriv_4(GL10.f_GL_TEXTURE_2D, GL11Ext.f_GL_TEXTURE_CROP_RECT_OES, this.f_rectangle, 0)
            l_gl11.glDisable_1(GL10.f_GL_TEXTURE_2D)
            OpenGLLogUtil.getInstance_0().logError_2(l_gl11, this)
        }
    }
    draw_4(l_gl, l_x, l_y, l_z) {
        l_gl.glEnable_1(GL10.f_GL_TEXTURE_2D)
        l_gl.glBindTexture_2(GL10.f_GL_TEXTURE_2D, this.f_openGLESImageProperties.f_textureID)
        l_gl11Ext := l_gl
        l_gl11Ext.glDrawTexfOES_5(JR.f32(l_x), JR.f32((JR.i32(this.f_a - l_y))), JR.f32(l_z), JR.f32(this.getWidth_0()), JR.f32(this.getHeight_0()))
        l_gl.glDisable_1(GL10.f_GL_TEXTURE_2D)
    }
}


