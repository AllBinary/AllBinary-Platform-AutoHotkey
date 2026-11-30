; Generated Code Do Not Modify
; package org.allbinary.configuration

class ApplicationConfiguration extends JObject {
    f_logUtil := JNull
    f_fullscreen := false
    f_showTitleBar := false
    f_progressBarView := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ApplicationConfiguration")
            return
        ApplicationConfiguration.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_ApplicationConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_fullscreen := true
        this.f_showTitleBar := false
        this.f_progressBarView := false
    }
    static getInstance_0() {
        if ((JR.eq(ApplicationConfiguration.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            ApplicationConfiguration.f_instance := ApplicationConfiguration().jinit_ApplicationConfiguration_0()
        }
        return ApplicationConfiguration.f_instance
    }
    jinit_ApplicationConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_ApplicationConfiguration()
        try {
            this.read_0()
        } catch Any as jcaughtN68727e {
            jcaughtN68727 := JR.caught(jcaughtN68727e)
            if (JR.instanceOf(jcaughtN68727, "Exception")) {
                l_e := jcaughtN68727
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN68727
            }
        }
        return this
    }
    read_0() {
        this.setFullscreen_1(true)
        this.setProgressBarView_1(false)
        this.setShowTitleBar_1(false)
        this.f_logUtil.putF_3(("Read Configuration: " . this.toString_0()), this, "read")
    }
    write_0() {
    }
    update_1(l_gameFeature) {
        if ((JR.eq(l_gameFeature, MainFeatureFactory.getInstance_0().f_FULL_SCREEN))) {
            l_features := Features.getInstance_0()
            if (l_features.isFeature_1(l_gameFeature)) {
                if ((!this.isFullscreen_0())) {
                    this.setFullscreen_1(true)
                    this.write_0()
                }
            } else {
                if (this.isFullscreen_0()) {
                    this.setFullscreen_1(false)
                    this.write_0()
                }
            }
        }
    }
    setFullscreen_1(l_fullscreen) {
        this.f_fullscreen := l_fullscreen
    }
    isFullscreen_0() {
        return this.f_fullscreen
    }
    setShowTitleBar_1(l_showTitleBar) {
        this.f_showTitleBar := l_showTitleBar
    }
    isShowTitleBar_0() {
        return this.f_showTitleBar
    }
    setProgressBarView_1(l_progressBarView) {
        this.f_progressBarView := l_progressBarView
    }
    isProgressBarView_0() {
        return this.f_progressBarView
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("isFullscreen: ")
        l_stringBuffer.appendboolean_1(this.isFullscreen_0())
        l_stringBuffer.append_1(" isProgressBarView: ")
        l_stringBuffer.appendboolean_1(this.isProgressBarView_0())
        l_stringBuffer.append_1(" isShowTitleBar: ")
        l_stringBuffer.appendboolean_1(this.isShowTitleBar_0())
        return l_stringBuffer.toString_0()
    }
}


