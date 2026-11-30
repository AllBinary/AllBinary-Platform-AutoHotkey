; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLImageCache extends ImageCache {
    f_imageCache := JNull
    f_preResourceImageUtil := JNull
    f_gl := JNull
    f_lock := JNull
    f_list := JNull
    f_renderer := JNull

    initFields_OpenGLImageCache() {
        this.f_imageCache := ImageCacheFactory.getInstance_0()
        this.f_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
        this.f_gl := NullGL10.f_NULL_GL10
        this.f_lock := SynchObject().jinit_SynchObject_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_renderer := AllBinaryRendererBase3().jinit_AllBinaryRendererBase3_0()
    }
    jinit_OpenGLImageCache_0() {
        this.jinit_ImageCache_0()
        this.initFields_OpenGLImageCache()
        return this
    }
    addListener_1(l_renderer) {
        this.f_renderer := l_renderer
    }
    update_1(l_gl) {
        this.f_gl := l_gl
        if (true) {
            l_index := JR.i32(this.f_list.size_0() - 1)
            jforN77477 := true
            while ((jforN77477 ? (jforN77477 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_openGLESImage := (this.f_list.f_objectArray[l_index + 1])
                if ((!JR.eq(l_openGLESImage, OpenGLESImage.f_NULL_OPENGL_IMAGE))) {
                    l_openGLESImage.set_1(l_gl)
                }
            }
        }
    }
    createImage_3(l_caller, l_width, l_height) {
        l_textureSize := l_width
        if ((l_height > l_width)) {
            l_textureSize := l_height
        }
        while (((Mod(l_textureSize, 4)) != 0)) {
            l_textureSize++
        }
        l_width := l_textureSize
        l_height := l_textureSize
        l_image2 := this.f_imageCache.get_3(l_caller, l_width, l_height)
        l_image := this.f_preResourceImageUtil.encapsulate_1(l_image2)
        if (true) {
            if ((!JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
                this.f_list.add_1(l_image)
            }
        }
        return l_image
    }
    createImageFromInputStream_2(l_key, l_inputStream) {
        l_cachedImage := this.f_imageCache.getWithKey_1(l_key)
        l_image := this.f_preResourceImageUtil.encapsulate_1(l_cachedImage)
        if (true) {
            if ((!JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
                this.f_list.add_1(l_image)
            }
        }
        return l_image
    }
    getGlP_0() {
        return this.f_gl
    }
    init_1(l_image) {
        try {
            if (true) {
                if (this.f_list.contains_1(l_image)) {
                    throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
                }
                this.f_list.add_1(l_image)
            }
            this.f_renderer.add_1(l_image)
        } catch Any as jcaughtN78750e {
            jcaughtN78750 := JR.caught(jcaughtN78750e)
            if (JR.instanceOf(jcaughtN78750, "Exception")) {
                l_e := jcaughtN78750
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN78750
            }
        }
    }
}


