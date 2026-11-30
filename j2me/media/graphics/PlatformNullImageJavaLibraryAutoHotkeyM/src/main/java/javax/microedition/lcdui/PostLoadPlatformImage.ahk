; Generated Code Do Not Modify
; package javax.microedition.lcdui

class PostLoadPlatformImage extends PlatformImage {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PostLoadPlatformImage")
            return
        PostLoadPlatformImage.f_instance := PostLoadPlatformImage().jinit_PostLoadPlatformImage_0()
    }

    initFields_PostLoadPlatformImage() {
    }

    jinit_PostLoadPlatformImage_0() {
        this.jinit_PlatformImage_0()
        this.initFields_PostLoadPlatformImage()
        return this
    }
    static getInstance_0() {
        return PostLoadPlatformImage.f_instance
    }
}


