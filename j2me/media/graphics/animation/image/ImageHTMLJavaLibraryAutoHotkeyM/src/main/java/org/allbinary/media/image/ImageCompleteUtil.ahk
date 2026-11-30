; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageCompleteUtil extends JObject {
    f_timeDelayHelper := JNull
    f_allTimeDelayHelper := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCompleteUtil")
            return
        ImageCompleteUtil.f_instance := ImageCompleteUtil().jinit_ImageCompleteUtil_0()
    }

    initFields_ImageCompleteUtil() {
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(18000)
        this.f_allTimeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(120000)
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
        this.f_timeDelayHelper.setStartTime_0()
        this.waitForATime_3(l_image, l_name, this.f_timeDelayHelper)
    }
    isReady_3(l_image, l_name, l_timeDelayHelper) {
        l_playnImage := l_image
        if (((!l_playnImage.getImage_0().isReady_0()) && (JR.eq((l_playnImage.getImage_0().width_0() + l_playnImage.getImage_0().height_0()), 0)))) {
            if (l_timeDelayHelper.isTime_0()) {
                throw JR.throwable(Exception().jinit_Exception_1(("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " . l_name)))
            }
            return false
        }
        return true
    }
    waitForATime_3(l_image, l_name, l_timeDelayHelper) {
        l_playnImage := l_image
        while (((!l_playnImage.getImage_0().isReady_0()) && (JR.eq((l_playnImage.getImage_0().width_0() + l_playnImage.getImage_0().height_0()), 0)))) {
            if (l_timeDelayHelper.isTime_0()) {
                throw JR.throwable(Exception().jinit_Exception_1(("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " . l_name)))
            }
        }
    }
    waitForAll_0() {
        this.f_allTimeDelayHelper.setStartTime_0()
        l_hashtable := GameFeatureImageCacheFactory.getInstance_0().getHashtable_0()
        l_objectArray := HashtableUtil.getInstance_0().getKeysAsArray_1(l_hashtable)
        l_size := l_objectArray.Length
        PreLogUtil.put_3(("Total: " . JR.str(l_size)), this, "waitForAll")
        l_index := 0
        jforN72899 := true
        while ((jforN72899 ? (jforN72899 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.waitForATime_3(l_hashtable.get_1(l_objectArray[l_index + 1]), l_objectArray[l_index + 1], this.f_allTimeDelayHelper)
        }
    }
}


