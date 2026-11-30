; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageCompleteUtil extends JObject {
    f_ISREADY := JNull
    f_COMPLETE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCompleteUtil")
            return
        ImageCompleteUtil.f_instance := ImageCompleteUtil().jinit_ImageCompleteUtil_0()
    }

    initFields_ImageCompleteUtil() {
        this.f_ISREADY := "isReady"
        this.f_COMPLETE := "Image loading complete for: "
    }

    jinit_ImageCompleteUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageCompleteUtil()
        return this
    }
    static getInstance_0() {
        return ImageCompleteUtil.f_instance
    }
    waitForImage_2(l_image, l_name) {
    }
    isReady_3(l_image, l_name, l_timeDelayHelper) {
        l_playnImage := l_image
        l_playnCoreImage := l_playnImage.getImage_0()
        if (((!l_playnCoreImage.isReady_0()) || ((l_playnCoreImage.width_0() + l_playnCoreImage.height_0()) <= 0))) {
            this.handleTimeout_1(l_name)
            return false
        }
        if ((!l_image.isReady_0())) {
            l_image.init_1(l_image.getImage_0())
            if ((!l_image.isReady_0())) {
                PreLogUtil.put_3(("Waiting for Not Ready Image: " . l_image.getName_0()), this, this.f_ISREADY)
            }
        }
        l_commonStrings := CommonStrings.getInstance_0()
        PreLogUtil.put_3((this.f_COMPLETE . l_image.getName_0()), this, l_commonStrings.f_SUCCESS)
        return true
    }
    handleTimeout_1(l_name) {
    }
    waitForAll_0() {
    }
}


