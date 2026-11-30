; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media

class MediaDataFactory extends JObject {
    f_AVI := JNull
    f_BMP := JNull
    f_CEL := JNull
    f_FITS := JNull
    f_FLI := JNull
    f_GBR := JNull
    f_GIF := JNull
    f_GIH := JNull
    f_JPG := JNull
    f_PIX := JNull
    f_PNG := JNull
    f_PNM := JNull
    f_PSD := JNull
    f_PSP := JNull
    f_PS := JNull
    f_SGI := JNull
    f_SWF := JNull
    f_TGA := JNull
    f_TIFF := JNull
    f_WMF := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MediaDataFactory")
            return
        MediaDataFactory.f_instance := MediaDataFactory().jinit_MediaDataFactory_0()
    }

    initFields_MediaDataFactory() {
        this.f_AVI := MediaData().jinit_MediaData_1("avi")
        this.f_BMP := MediaData().jinit_MediaData_1("bmp")
        this.f_CEL := MediaData().jinit_MediaData_1("cel")
        this.f_FITS := MediaData().jinit_MediaData_1("fits")
        this.f_FLI := MediaData().jinit_MediaData_1("fli")
        this.f_GBR := MediaData().jinit_MediaData_1("gbr")
        this.f_GIF := MediaData().jinit_MediaData_1("gif")
        this.f_GIH := MediaData().jinit_MediaData_1("gih")
        this.f_JPG := MediaData().jinit_MediaData_1("jpg")
        this.f_PIX := MediaData().jinit_MediaData_1("pix")
        this.f_PNG := MediaData().jinit_MediaData_1("png")
        this.f_PNM := MediaData().jinit_MediaData_1("pnm")
        this.f_PSD := MediaData().jinit_MediaData_1("psd")
        this.f_PSP := MediaData().jinit_MediaData_1("psp")
        this.f_PS := MediaData().jinit_MediaData_1("ps")
        this.f_SGI := MediaData().jinit_MediaData_1("SGI")
        this.f_SWF := MediaData().jinit_MediaData_1("swf")
        this.f_TGA := MediaData().jinit_MediaData_1("tga")
        this.f_TIFF := MediaData().jinit_MediaData_1("tiff")
        this.f_WMF := MediaData().jinit_MediaData_1("wmf")
    }

    jinit_MediaDataFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MediaDataFactory()
        return this
    }
    static getInstance_0() {
        return MediaDataFactory.f_instance
    }
}


