; Generated Code Do Not Modify
; package javax.microedition.lcdui

class PreLoadPlatformImage extends PlatformImage {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PreLoadPlatformImage")
            return
        PreLoadPlatformImage.f_instance := PreLoadPlatformImage().jinit_PreLoadPlatformImage_0()
    }

    initFields_PreLoadPlatformImage() {
    }

    jinit_PreLoadPlatformImage_0() {
        this.jinit_PlatformImage_0()
        this.initFields_PreLoadPlatformImage()
        return this
    }
    static getInstance_0() {
        return PreLoadPlatformImage.f_instance
    }
}


