; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageWaitCompleteUtil extends ImageCompleteUtil {
    f_logUtil := JNull
    f_timeDelayHelper := JNull
    f_allTimeDelayHelper := JNull

    initFields_ImageWaitCompleteUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(18000)
        this.f_allTimeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(120000)
    }
    jinit_ImageWaitCompleteUtil_0() {
        this.jinit_ImageCompleteUtil_0()
        this.initFields_ImageWaitCompleteUtil()
        return this
    }
    waitForImage_2(l_image, l_name) {
        this.f_timeDelayHelper.setStartTimeTNT_0()
        this.waitForATime_3(l_image, l_name, this.f_timeDelayHelper)
    }
    handleTimeout_1(l_name) {
        if (this.f_timeDelayHelper.isTimeTNT_0()) {
            throw JR.throwable(Exception().jinit_Exception_1(("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " . l_name)))
        }
    }
    waitForATime_3(l_image, l_name, l_timeDelayHelper) {
        l_playnImage := l_image
        l_playnCoreImage := l_playnImage.getImage_0()
        while (((!l_playnCoreImage.isReady_0()) || ((l_playnCoreImage.width_0() + l_playnCoreImage.height_0()) <= 0))) {
            if (l_timeDelayHelper.isTimeTNT_0()) {
                throw JR.throwable(Exception().jinit_Exception_1(("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " . l_name)))
            }
        }
        if ((!l_image.isReady_0())) {
            l_image.init_1(l_image.getImage_0())
        }
    }
    waitForAll_0() {
        this.f_allTimeDelayHelper.setStartTimeTNT_0()
        l_hashtable := GameFeatureImageCacheFactory.getInstance_0().getHashtableP_0()
        l_objectArray := HashtableUtil.getInstance_0().getKeysAsArray_1(l_hashtable)
        l_size := l_objectArray.Length
        PreLogUtil.put_3(("Image Total: " . JR.str(l_size)), this, "waitForAll")
        l_index := 0
        jforN73914 := true
        while ((jforN73914 ? (jforN73914 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.waitForATime_3(l_hashtable.get_1(l_objectArray[l_index + 1]), l_objectArray[l_index + 1], this.f_allTimeDelayHelper)
        }
    }
}


