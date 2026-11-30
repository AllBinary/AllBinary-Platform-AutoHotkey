; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class AndroidBasicTitleProgressBar extends ProgressCanvas {
    static jinterfaces := " DisplayChangeEventListener "
    f_showTitleProgressBarRunnable := JNull
    f_dismissTitleProgressBarRunnable := JNull
    f_titleProgressDialogPortionSetProgressRunnable := JNull
    f_titleProgressDialogSetProgressRunnable := JNull
    f_midletActivity := JNull
    f_portion := 0
    f_IMAGE_5 := JNull
    f_image_0 := JNull
    f_animation := JNull
    static f_RESOURCE := "ProgressImage"
    static f_background := 0

    initFields_AndroidBasicTitleProgressBar() {
        this.f_showTitleProgressBarRunnable := NullRunnable.getInstance_0()
        this.f_dismissTitleProgressBarRunnable := NullRunnable.getInstance_0()
        this.f_titleProgressDialogPortionSetProgressRunnable := NullRunnable.getInstance_0()
        this.f_titleProgressDialogSetProgressRunnable := NullRunnable.getInstance_0()
        this.f_midletActivity := AndroidUtil.f_NULL_ACTIVITY
        this.f_portion := 0
        this.f_IMAGE_5 := JR.newArray(4, JNull)
        this.f_image_0 := NullImage.f_NULL_IMAGE
        this.f_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    }
    jinit_AndroidBasicTitleProgressBar_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_AndroidBasicTitleProgressBar()
        this.init_0()
        DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this)
        l_size := this.f_IMAGE_5.Length
        l_index := 0
        jforN86439 := true
        while ((jforN86439 ? (jforN86439 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_IMAGE_5[l_index + 1] := NullImage.f_NULL_IMAGE
        }
        return this
    }
    init_0() {
        try {
            if ((AndroidBasicTitleProgressBar.f_background != 0)) {
                ResourceUtil.getInstance_0().addResource_2(AndroidBasicTitleProgressBar.f_RESOURCE, AndroidBasicTitleProgressBar.f_background)
                GameFeatureImageCacheFactory.init_0()
                this.f_image_0 := ImageCacheFactory.getInstance_0().getWithKey_1(AndroidBasicTitleProgressBar.f_RESOURCE)
            }
        } catch Any as jcaughtN86635e {
            jcaughtN86635 := JR.caught(jcaughtN86635e)
            if (JR.instanceOf(jcaughtN86635, "Exception")) {
                l_e := jcaughtN86635
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN86635
            }
        }
    }
    initActivity_1(l_activity) {
        try {
            if ((!JR.eq(this.f_midletActivity, l_activity))) {
                this.f_midletActivity := l_activity
                this.f_showTitleProgressBarRunnable := ShowTitleProgressBarRunnable().jinit_ShowTitleProgressBarRunnable_2(this.f_midletActivity, this)
                this.f_dismissTitleProgressBarRunnable := DismissTitleProgressBarRunnable().jinit_DismissTitleProgressBarRunnable_2(this.f_midletActivity, this)
                this.f_titleProgressDialogSetProgressRunnable := TitleProgressBarSetProgressRunnable().jinit_TitleProgressBarSetProgressRunnable_2(this.f_midletActivity, this)
                this.f_titleProgressDialogPortionSetProgressRunnable := TitleProgressBarPortionSetProgressRunnable().jinit_TitleProgressBarPortionSetProgressRunnable_2(this.f_midletActivity, this)
                this.loadProgressImages_0()
            }
            this.updateCurrent_0()
        } catch Any as jcaughtN86975e {
            jcaughtN86975 := JR.caught(jcaughtN86975e)
            if (JR.instanceOf(jcaughtN86975, "Exception")) {
                l_e := jcaughtN86975
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN86975
            }
        }
    }
    updateCurrent_0() {
        try {
            if ((!this.isBackground_0())) {
                this.f_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
            } else if ((AndroidBasicTitleProgressBar.f_background != 0)) {
                l_displayInfo := DisplayInfoSingleton.getInstance_0()
                l_currentImage := JNull
                if (l_displayInfo.isPortrait_0()) {
                    l_currentImage := this.getImage_1(0)
                } else {
                    l_currentImage := this.getImage_1(2)
                }
                if ((l_currentImage == JNull)) {
                    this.f_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
                } else {
                    this.f_animation := ImageAnimation().jinit_ImageAnimation_2(l_currentImage, AnimationBehavior.getInstance_0())
                }
            }
        } catch Any as jcaughtN87427e {
            jcaughtN87427 := JR.caught(jcaughtN87427e)
            if (JR.instanceOf(jcaughtN87427, "Exception")) {
                l_e := jcaughtN87427
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN87427
            }
        }
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        try {
            this.loadProgressImages_0()
            this.updateCurrent_0()
        } catch Any as jcaughtN88109e {
            jcaughtN88109 := JR.caught(jcaughtN88109e)
            if (JR.instanceOf(jcaughtN88109, "Exception")) {
                l_e := jcaughtN88109
            this.f_logUtil.putF_3((this.f_commonStrings.f_EXCEPTION_LABEL . ExceptionUtil.getInstance_0().getStackTrace_1(l_e)), this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT)
            this.f_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
            } else {
                throw jcaughtN88109
            }
        }
    }
    loadProgressImages_0() {
        try {
            l_displayInfo := DisplayInfoSingleton.getInstance_0()
            l_lastWidth := l_displayInfo.getLastWidth_0()
            l_lastHeight := l_displayInfo.getLastHeight_0()
            if (l_displayInfo.isPortraitWH_2(l_lastWidth, l_lastHeight)) {
                this.setImages_3(0, l_lastWidth, l_lastHeight)
            } else {
                this.setImages_3(2, l_lastWidth, l_lastHeight)
            }
        } catch Any as jcaughtN88396e {
            jcaughtN88396 := JR.caught(jcaughtN88396e)
            if (JR.instanceOf(jcaughtN88396, "IllegalArgumentException")) {
                l_e := jcaughtN88396
            this.f_logUtil.putF_3(("IllegalArgumentException " . ExceptionUtil.getInstance_0().getStackTrace_1(l_e)), this, "loadProgressImages")
            this.f_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
            } else if (JR.instanceOf(jcaughtN88396, "Exception")) {
                l_e := jcaughtN88396
            this.f_logUtil.putF_3((this.f_commonStrings.f_EXCEPTION_LABEL . ExceptionUtil.getInstance_0().getStackTrace_1(l_e)), this, "loadProgressImages")
            this.f_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
            } else {
                throw jcaughtN88396
            }
        }
    }
    isInitialized_0() {
        if ((!JR.eq(this.f_midletActivity, AndroidUtil.f_NULL_ACTIVITY))) {
            return true
        } else {
            return false
        }
    }
    start_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_START_METHOD_NAME)
            super.start_0()
            this.f_midletActivity.runOnUiThread_1(this.f_showTitleProgressBarRunnable)
        } catch Any as jcaughtN89110e {
            jcaughtN89110 := JR.caught(jcaughtN89110e)
            if (JR.instanceOf(jcaughtN89110, "Exception")) {
                l_e := jcaughtN89110
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_START_METHOD_NAME, l_e)
            } else {
                throw jcaughtN89110
            }
        }
    }
    end_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_END_METHOD_NAME)
            this.f_midletActivity.runOnUiThread_1(this.f_dismissTitleProgressBarRunnable)
            super.end_0()
        } catch Any as jcaughtN89383e {
            jcaughtN89383 := JR.caught(jcaughtN89383e)
            if (JR.instanceOf(jcaughtN89383, "Exception")) {
                l_e := jcaughtN89383
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_END_METHOD_NAME, l_e)
            } else {
                throw jcaughtN89383
            }
        }
    }
    addEarlyPortion_3(l_value, l_text, l_index) {
        try {
            this.f_portion := l_value
            super.addEarlyPortion_3(l_value, l_text, l_index)
            if ((!JR.eq(this.f_midletActivity, AndroidUtil.f_NULL_ACTIVITY))) {
                this.f_midletActivity.runOnUiThread_1(this.f_titleProgressDialogPortionSetProgressRunnable)
            }
        } catch Any as jcaughtN89656e {
            jcaughtN89656 := JR.caught(jcaughtN89656e)
            if (JR.instanceOf(jcaughtN89656, "Exception")) {
                l_e := jcaughtN89656
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_ADD_PORTION, l_e)
            } else {
                throw jcaughtN89656
            }
        }
    }
    addPortion_3(l_value, l_text, l_index) {
        try {
            this.f_portion := l_value
            super.addPortion_3(l_value, l_text, l_index)
            this.f_midletActivity.runOnUiThread_1(this.f_titleProgressDialogPortionSetProgressRunnable)
        } catch Any as jcaughtN90002e {
            jcaughtN90002 := JR.caught(jcaughtN90002e)
            if (JR.instanceOf(jcaughtN90002, "Exception")) {
                l_e := jcaughtN90002
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_ADD_PORTION, l_e)
            } else {
                throw jcaughtN90002
            }
        }
    }
    addNormalPortion_2(l_value, l_text) {
        try {
            this.f_portion := l_value
            super.addNormalPortion_2(l_value, l_text)
            this.f_midletActivity.runOnUiThread_1(this.f_titleProgressDialogPortionSetProgressRunnable)
        } catch Any as jcaughtN90305e {
            jcaughtN90305 := JR.caught(jcaughtN90305e)
            if (JR.instanceOf(jcaughtN90305, "Exception")) {
                l_e := jcaughtN90305
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_ADD_PORTION, l_e)
            } else {
                throw jcaughtN90305
            }
        }
    }
    setValue_1(l_value) {
        try {
            super.setValue_1(l_value)
            this.f_midletActivity.runOnUiThread_1(this.f_titleProgressDialogSetProgressRunnable)
        } catch Any as jcaughtN90587e {
            jcaughtN90587 := JR.caught(jcaughtN90587e)
            if (JR.instanceOf(jcaughtN90587, "Exception")) {
                l_e := jcaughtN90587
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setValue", l_e)
            } else {
                throw jcaughtN90587
            }
        }
    }
    waitUntilDisplayed_0() {
    }
    setImages_3(l_index, l_lastWidth, l_lastHeight) {
        l_image := this.f_image_0
        if ((!JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
            if (Features.getInstance_0().isFeature_1(MainFeatureFactory.getInstance_0().f_FULL_SCREEN)) {
                if ((JR.eq(this.f_IMAGE_5[l_index + 1], NullImage.f_NULL_IMAGE))) {
                    this.f_IMAGE_5[l_index + 1] := ImageScaleUtil.getInstance_0().createImage2_7(ImageCacheFactory.getInstance_0(), l_image, JR.f32(l_lastWidth), JR.f32(l_image.getWidth_0()), JR.f32(JR.f32(l_lastHeight) - 20.0), JR.f32(l_image.getHeight_0()), false)
                }
            } else {
                l_nextIndex := JR.i32(l_index + 1)
                if ((JR.eq(this.f_IMAGE_5[l_nextIndex + 1], NullImage.f_NULL_IMAGE))) {
                    this.f_IMAGE_5[l_nextIndex + 1] := ImageScaleUtil.getInstance_0().createImage2_7(ImageCacheFactory.getInstance_0(), l_image, JR.f32(l_lastWidth), JR.f32(l_image.getWidth_0()), JR.f32(JR.f32(l_lastHeight) - 28.0), JR.f32(l_image.getHeight_0()), false)
                }
            }
        }
    }
    initOpenGL_1(l_graphics) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_INIT)
        this.f_image_0 := GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(AndroidBasicTitleProgressBar.f_RESOURCE)
        l_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
        l_size := this.f_IMAGE_5.Length
        l_index := 0
        jforN91781 := true
        while ((jforN91781 ? (jforN91781 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((!JR.eq(this.f_IMAGE_5[l_index + 1], NullImage.f_NULL_IMAGE))) {
                this.f_IMAGE_5[l_index + 1] := l_preResourceImageUtil.encapsulate_1(this.f_IMAGE_5[l_index + 1])
            }
        }
        this.updateCurrent_0()
    }
    update_1(l_graphics) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_UPDATE)
        this.initOpenGL_1(l_graphics)
        this.f_image_0 := GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(AndroidBasicTitleProgressBar.f_RESOURCE)
        l_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
        l_size := this.f_IMAGE_5.Length
        l_index := 0
        jforN92297 := true
        while ((jforN92297 ? (jforN92297 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((!JR.eq(this.f_IMAGE_5[l_index + 1], NullImage.f_NULL_IMAGE))) {
                l_preResourceImageUtil.update_2(l_graphics, this.f_IMAGE_5[l_index + 1])
            }
        }
    }
    getImage_1(l_index) {
        l_image := NullImage.f_NULL_IMAGE
        if (Features.getInstance_0().isFeature_1(MainFeatureFactory.getInstance_0().f_FULL_SCREEN)) {
            l_image := this.f_IMAGE_5[l_index + 1]
        } else {
            l_image := this.f_IMAGE_5[JR.i32(l_index + 1) + 1]
        }
        return l_image
    }
    paint2_1(l_graphics) {
        try {
            this.f_animation.paintXY_3(l_graphics, 0, 20)
            super.paint2_1(l_graphics)
        } catch Any as jcaughtN92819e {
            jcaughtN92819 := JR.caught(jcaughtN92819e)
            if (JR.instanceOf(jcaughtN92819, "Exception")) {
                l_e := jcaughtN92819
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_PAINT, l_e)
            } else {
                throw jcaughtN92819
            }
        }
    }
    static setBackgroundResource_1(l_background) {
        AndroidBasicTitleProgressBar.f_background := l_background
    }
    setBackground_1(l_background) {
        super.setBackground_1(l_background)
        this.updateCurrent_0()
    }
    setPortion_1(l_portion) {
        this.f_portion := l_portion
    }
    getPortion_0() {
        return this.f_portion
    }
}


