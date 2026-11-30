; Generated Code Do Not Modify
; package org.allbinary.image

class ImageCacheFactory extends JObject {
    static f_IMAGE_CACHE := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCacheFactory")
            return
        ImageCacheFactory.f_IMAGE_CACHE := ImageCache().jinit_ImageCache_0()
    }

    initFields_ImageCacheFactory() {
    }

    jinit_ImageCacheFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ImageCacheFactory()
        return this
    }
    static getInstance_0() {
        return ImageCacheFactory.f_IMAGE_CACHE
    }
    static init_0() {
    }
}


