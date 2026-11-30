; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLImageCacheFactory extends JObject {
    static f_IMAGE_CACHE := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLImageCacheFactory")
            return
        OpenGLImageCacheFactory.f_IMAGE_CACHE := ImageCache.f_NULL_IMAGE_CACHE
    }

    initFields_OpenGLImageCacheFactory() {
    }

    jinit_OpenGLImageCacheFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLImageCacheFactory()
        return this
    }
    static getInstance_0() {
        return OpenGLImageCacheFactory.f_IMAGE_CACHE
    }
    static init_0() {
        if ((OpenGLImageCacheFactory.f_IMAGE_CACHE == JNull)) {
        }
    }
}


