; Generated Code Do Not Modify
; package org.allbinary.image

class ImageCache extends ImageCacheBase {
    f_tsUtil := JNull
    f_concurrentImageLoadingProcessor := JNull
    f_commonStrings := JNull
    f_commonSeps := JNull
    f_resourceUtil := JNull
    f_gameGlobalsFactory := JNull
    f_gdResources := JNull
    f_loadNowList := JNull
    f_loadSoonList := JNull
    f_loadList := JNull
    f_loadAfterList := JNull
    f_lock := JNull
    f_firstTime := false
    f_totalLoaded := 0
    f_progressEnded := false
    f_hasAnyLazyAnimationFactories := false
    f_processor := JNull
    f_endProcessor := JNull
    f_LOAD_IMAGE_FOR_ANIMATION := JNull
    static f_NULL_IMAGE_CACHE := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCache")
            return
        ImageCache.f_NULL_IMAGE_CACHE := ImageCache().jinit_ImageCache_0()
    }

    initFields_ImageCache() {
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_concurrentImageLoadingProcessor := ConcurrentImageLoadingProcessor().jinit_ConcurrentImageLoadingProcessor_1(this)
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_resourceUtil := ResourceUtil.getInstance_0()
        this.f_gameGlobalsFactory := GameGlobalsFactory.getInstance_0()
        this.f_gdResources := GDResources.getInstance_0()
        this.f_loadNowList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_loadSoonList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_loadList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_loadAfterList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_lock := SynchObject().jinit_SynchObject_0()
        this.f_firstTime := true
        this.f_totalLoaded := 0
        this.f_progressEnded := false
        this.f_hasAnyLazyAnimationFactories := false
        this.f_processor := ImageCache_FirstProcessor().jinit_ImageCache_FirstProcessor_0()
        this.f_endProcessor := Processor.getInstance_0()
        this.f_LOAD_IMAGE_FOR_ANIMATION := "Load Image Animation"
    }
    jinit_ImageCache_0() {
        this.jinit_ImageCacheBase_0()
        this.initFields_ImageCache()
        return this
    }
    firstProcess_0() {
        l_logUtil := LogUtil.getInstance_0()
        l_isHTML := J2MEUtil.isHTML_0()
        if (l_isHTML) {
            this.f_processor := Processor.getInstance_0()
            this.f_endProcessor := ImageCache_HTMLEndProcessor().jinit_ImageCache_HTMLEndProcessor_0()
        } else {
            this.f_processor := ImageCache_NotHTMLProcessor().jinit_ImageCache_NotHTMLProcessor_0()
            this.f_endProcessor := ImageCache_NotHTMLEndProcessor().jinit_ImageCache_NotHTMLEndProcessor_0()
            try {
                this.runTask_0()
            } catch Any as jcaughtN93996e {
                jcaughtN93996 := JR.caught(jcaughtN93996e)
                if (JR.instanceOf(jcaughtN93996, "Exception")) {
                    l_e := jcaughtN93996
                l_logUtil.putF_3(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_END_METHOD_NAME)
                } else {
                    throw jcaughtN93996
                }
            }
        }
    }
    addListener_1(l_renderer) {
    }
    waitForLoadNow_0() {
        if (this.f_firstTime) {
            l_abToGBUtil := ABToGBUtil.getInstance_0()
            l_abCanvas := l_abToGBUtil.f_abCanvas
            while (((this.f_loadNowList.isEmpty_0() && (((!l_abCanvas.isInitialized_0()) || ((l_abCanvas.isInitialized_0() && this.f_hasAnyLazyAnimationFactories))))) && (!this.f_progressEnded))) {
                JThread.sleep_1(120)
            }
            this.f_firstTime := false
        }
    }
    loadImageForAnimation_0() {
        l_lazyImageRotationAnimation := JNull
        if (true) {
            if (this.f_loadNowList.isEmpty_0()) {
                this.f_endProcessor.process_0()
                if (this.f_loadSoonList.isEmpty_0()) {
                    if (this.f_loadAfterList.isEmpty_0()) {
                        if (this.f_firstTime) {
                        } else if (this.f_gameGlobalsFactory.f_newCanvas) {
                        } else {
                            this.loadNextImage_0()
                        }
                        return
                    } else {
                        l_lazyImageRotationAnimation := this.f_loadAfterList.get_1(0)
                        if (this.loadImageForLazyAnimation_1(l_lazyImageRotationAnimation)) {
                            this.f_loadAfterList.remove_1(l_lazyImageRotationAnimation)
                        }
                    }
                } else {
                    l_lazyImageRotationAnimation := this.f_loadSoonList.get_1(0)
                    if (this.loadImageForLazyAnimation_1(l_lazyImageRotationAnimation)) {
                        this.f_loadSoonList.remove_1(l_lazyImageRotationAnimation)
                    }
                }
                return
            }
            l_lazyImageRotationAnimation := this.f_loadNowList.get_1(0)
        }
        if (this.loadImageForLazyAnimation_1(l_lazyImageRotationAnimation)) {
            if (true) {
                this.f_loadNowList.remove_1(l_lazyImageRotationAnimation)
            }
            if ((l_lazyImageRotationAnimation.f_layoutIndex != 0)) {
                l_list := this.getAssociated_1(l_lazyImageRotationAnimation)
                if (true) {
                    l_size := l_list.size_0()
                    if ((l_size > 0)) {
                        this.f_loadSoonList.addAllList_1(l_list)
                    }
                }
            }
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            l_isHTML := J2MEUtil.isHTML_0()
            if ((this.f_loadNowList.isEmpty_0() && (((!l_isHTML) || this.f_firstTime)))) {
                l_progressCanvas.endFromInitialLazyLoadingComplete_0()
            } else {
                if ((Mod(this.f_totalLoaded, 10) == 0)) {
                    l_progressCanvas.addNormalPortion_2(1, this.f_LOAD_IMAGE_FOR_ANIMATION)
                }
            }
        }
    }
    loadImages_0() {
        while (((!this.f_loadList.isEmpty_0()) || (!this.f_loadNowList.isEmpty_0()))) {
            this.loadImageForAnimations_0()
            this.loadNextImage_0()
        }
    }
    loadImageForAnimations_0() {
        while ((!this.f_loadNowList.isEmpty_0())) {
            this.loadImageForAnimation_0()
        }
    }
    loadRemainingAnimations_0() {
        while (((!this.f_loadAfterList.isEmpty_0()) || (!this.f_loadNowList.isEmpty_0()))) {
            while ((!this.f_loadNowList.isEmpty_0())) {
                this.loadImageForAnimation_0()
            }
            l_lazyImageRotationAnimation := JNull
            if (true) {
                if ((!this.f_loadAfterList.isEmpty_0())) {
                    l_lazyImageRotationAnimation := this.f_loadAfterList.removeAt_1(0)
                }
            }
            if ((l_lazyImageRotationAnimation != JNull)) {
                this.loadImageForLazyAnimation_1(l_lazyImageRotationAnimation)
            }
        }
    }
    loadImageForLazyAnimation_1(l_lazyImageRotationAnimation) {
        l_image := l_lazyImageRotationAnimation.f_animationInterfaceFactoryInterface.getImage_0()
        if (this.loadImage_1(l_image)) {
            l_lazyImageRotationAnimation.setRealAnimation_0()
            return true
        }
        return false
    }
    loadNextImage_0() {
        l_image := JNull
        if (true) {
            if ((this.f_loadList.size_0() == 0)) {
                return
            }
            l_image := this.f_loadList.removeAt_1(0)
        }
        this.loadImage_1(l_image)
    }
    loadImage_1(l_image) {
        if (l_image.isReady_0()) {
            return true
        } else {
            if ((l_image.getImage_0() != JNull)) {
                if (l_image.setReady_0()) {
                    if (l_image.isReady_0()) {
                        this.f_totalLoaded++
                        return true
                    }
                }
            } else {
                l_key := l_image.getName_0()
                l_image2 := this.creatImage_1(l_key)
                if (l_image2.isReady_0()) {
                    this.init_2(l_image, l_image2)
                    return true
                } else {
                    l_image.setImage_1(l_image2.getImage_0())
                }
            }
        }
        return false
    }
    init_2(l_image, l_image2) {
        l_image.init_1(l_image2.getImage_0())
    }
    creatImage_1(l_key) {
        l_inputStream := this.f_resourceUtil.getResourceAsStream_1(l_key)
        l_image := ImageFactory.getInstance_0().createImageFromInputStream_1(l_inputStream)
        l_image.setName_1(l_key)
        return l_image
    }
    get_3(l_caller, l_width, l_height) {
        l_foundIndex := this.getIndexWH_2(l_width, l_height)
        l_image := this.getFromAvailable_3(l_foundIndex, l_width, l_height)
        if ((JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
            this.f_volume := (this.f_volume + JR.i32(l_width * l_height))
            if ((this.f_volume > 32000)) {
                this.f_tsUtil.gc_0()
                this.f_volume := 0
            }
            l_image := this.createImage_3(l_caller, l_width, l_height)
            if ((this.f_nextIndex > JR.i32(this.f_widths.Length - 1))) {
                if ((l_foundIndex == JR.i32(-(1)))) {
                    l_foundIndex := this.f_nextIndex
                    this.f_widths[this.f_nextIndex + 1] := l_width
                    this.f_heights[this.f_nextIndex + 1] := l_height
                    this.f_nextIndex++
                }
                this.f_listOfList[l_foundIndex + 1].add_1(l_image)
            }
        }
        return l_image
    }
    getWithKey_1(l_key) {
        l_image := this.getImage_1(l_key)
        if ((JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
            l_inputStream := JNull
            try {
                l_image := this.createImageFromInputStream_2(l_key, l_inputStream)
            } catch Any as jcaughtN98592e {
                jcaughtN98592 := JR.caught(jcaughtN98592e)
                if (JR.instanceOf(jcaughtN98592, "Exception")) {
                    l_e := jcaughtN98592
                this.f_logUtil.put_4("Exception: Trying Again After GC", this, this.f_commonStrings.f_GET, l_e)
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("InputStream: ").append_1(StringUtil.getInstance_0().toString_1(l_inputStream)).toString_0(), this, this.f_commonStrings.f_GET)
                this.f_tsUtil.gc_0()
                this.f_tsUtil.gc_0()
                this.f_logUtil.putF_3(Memory.getInfo_0(), this, this.f_commonStrings.f_GET)
                JThread.sleep_1(100)
                l_image := this.createImageFromInputStream_2(l_key, l_inputStream)
                } else {
                    throw jcaughtN98592
                }
            }
            this.f_hashtable.put_2(l_key, l_image)
        }
        return l_image
    }
    getIndex_1(l_key) {
        l_gdResources := GDResources.getInstance_0()
        l_resourceStringArray := l_gdResources.f_resourceStringArray
        l_size := l_resourceStringArray.Length
        l_index := 0
        jforN99358 := true
        while ((jforN99358 ? (jforN99358 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((JR.eq(l_resourceStringArray[l_index + 1], l_key))) {
                return l_index
            }
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("unable to find key: ").append_1(StringUtil.getInstance_0().toString_1(l_key)).toString_0(), this, this.f_commonStrings.f_RUN)
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    createImageFromInputStream_2(l_key, l_inputStream) {
        l_gdLazyResources := GDLazyResources.getInstance_0()
        l_resourceStringArray := l_gdLazyResources.f_requiredResourcesBeforeLoadingArray
        l_size := l_resourceStringArray.Length
        l_index := 0
        jforN99831 := true
        while ((jforN99831 ? (jforN99831 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((JR.eq(l_key, l_resourceStringArray[l_index + 1]))) {
                return this.creatImage_1(l_key)
            }
        }
        this.runTask_0()
        l_index := this.getIndex_1(l_key)
        l_width := l_gdLazyResources.f_imageResourceWidthArray[l_index + 1]
        l_height := l_gdLazyResources.f_imageResourceHeightArray[l_index + 1]
        l_image := this.createImageLater_3(l_key, l_width, l_height)
        if (true) {
            this.f_loadList.add_1(l_image)
        }
        return l_image
    }
    createImageLater_3(l_key, l_width, l_height) {
        return Image.createImageLater_3(l_key, l_width, l_height)
    }
    getAssociated_1(l_lazyImageRotationAnimation) {
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        if (true) {
            l_lazyImageRotationAnimation2 := JNull
            l_size := this.f_loadAfterList.size_0()
            l_index := 0
            jforN100727 := true
            while ((jforN100727 ? (jforN100727 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_lazyImageRotationAnimation2 := this.f_loadAfterList.get_1(l_index)
                if ((l_lazyImageRotationAnimation2.f_instanceId == l_lazyImageRotationAnimation.f_instanceId)) {
                    l_list.add_1(l_lazyImageRotationAnimation2)
                }
            }
            l_size2 := l_list.size_0()
            l_index := 0
            jforN100985 := true
            while ((jforN100985 ? (jforN100985 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
                this.f_loadAfterList.remove_1(l_list.get_1(l_index))
            }
        }
        return l_list
    }
    add_1(l_lazyImageRotationAnimation) {
        if (true) {
            this.f_loadAfterList.add_1(l_lazyImageRotationAnimation)
        }
    }
    insertFirst_1(l_lazyImageRotationAnimation) {
        if (this.f_loadNowList.contains_1(l_lazyImageRotationAnimation)) {
        } else {
            if (true) {
                this.f_loadNowList.add_1(l_lazyImageRotationAnimation)
                this.f_loadAfterList.remove_1(l_lazyImageRotationAnimation)
            }
        }
        this.runTask_0()
    }
    progressEnded_0() {
        this.f_progressEnded := true
    }
    runTask_0() {
        this.f_processor.process_0()
    }
    initProgress_0() {
        if (this.f_firstTime) {
            this.f_firstTime := false
        }
    }
    isLazy_0() {
        return true
    }
}

class ImageCache_NotHTMLProcessor extends Processor {

    initFields_ImageCache_NotHTMLProcessor() {
    }

    jinit_ImageCache_NotHTMLProcessor_0() {
        this.jinit_Processor_0()
        this.initFields_ImageCache_NotHTMLProcessor()
        return this
    }
        process_0() {
            this.f_concurrentImageLoadingProcessor.runTask_0()
        }
}

class ImageCache_NotHTMLEndProcessor extends Processor {

    initFields_ImageCache_NotHTMLEndProcessor() {
    }

    jinit_ImageCache_NotHTMLEndProcessor_0() {
        this.jinit_Processor_0()
        this.initFields_ImageCache_NotHTMLEndProcessor()
        return this
    }
        process_0() {
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            l_progressCanvas.endIfPaintedSinceStart_0()
        }
}

class ImageCache_HTMLEndProcessor extends Processor {

    initFields_ImageCache_HTMLEndProcessor() {
    }

    jinit_ImageCache_HTMLEndProcessor_0() {
        this.jinit_Processor_0()
        this.initFields_ImageCache_HTMLEndProcessor()
        return this
    }
        process_0() {
            l_size := this.f_gdResources.f_currentLayoutRequiredTotal
            if ((l_size == 0)) {
                l_progressCanvas := ProgressCanvasFactory.getInstance_0()
                l_progressCanvas.endIfPaintedSinceStart_0()
            } else if ((this.f_totalLoaded > JR.idiv(l_size, 12))) {
                l_progressCanvas := ProgressCanvasFactory.getInstance_0()
                l_progressCanvas.endIfPaintedSinceStart_0()
                this.f_endProcessor := ImageCache_NotHTMLEndProcessor().jinit_ImageCache_NotHTMLEndProcessor_0()
            }
        }
}

class ImageCache_FirstProcessor extends Processor {

    initFields_ImageCache_FirstProcessor() {
    }

    jinit_ImageCache_FirstProcessor_0() {
        this.jinit_Processor_0()
        this.initFields_ImageCache_FirstProcessor()
        return this
    }
        process_0() {
            this.firstProcess_0()
        }
}


