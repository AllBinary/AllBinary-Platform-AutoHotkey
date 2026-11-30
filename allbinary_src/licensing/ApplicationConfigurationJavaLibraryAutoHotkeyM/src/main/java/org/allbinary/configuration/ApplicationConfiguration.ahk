; Generated Code Do Not Modify
; package org.allbinary.configuration

class ApplicationConfiguration extends JObject {
    f_logUtil := JNull
    f_fullscreen := false
    f_showTitleBar := false
    f_progressBarView := false
    f_FILE := JNull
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
        this.f_FILE := "ReloadConfiguration.dat"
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
            if (FileFactory.getInstance_0().isFile_1(this.f_FILE)) {
                this.read_0()
            } else {
                this.write_0()
            }
        } catch Any as jcaughtN71960e {
            jcaughtN71960 := JR.caught(jcaughtN71960e)
            if (JR.instanceOf(jcaughtN71960, "Exception")) {
                l_e := jcaughtN71960
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN71960
            }
        }
        return this
    }
    read_0() {
        l_fileInputStreamFactory := FileStreamFactory.getInstance_0()
        l_fileInputStream := l_fileInputStreamFactory.getFileInputStreamInstance_2(StringUtil.getInstance_0().f_EMPTY_STRING, this.f_FILE)
        l_dataInputStream := AbDataInputStream().jinit_AbDataInputStream_1(l_fileInputStream)
        l_fullScreen := l_dataInputStream.readInt_0()
        if ((l_fullScreen == 0)) {
            this.setFullscreen_1(false)
        } else if ((l_fullScreen == 1)) {
            this.setFullscreen_1(true)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Invalid FullScreen ActivityConfiguration"))
        }
        l_progressBarView := l_dataInputStream.readInt_0()
        if ((l_progressBarView == 0)) {
            this.setProgressBarView_1(false)
        } else if ((l_progressBarView == 1)) {
            this.setProgressBarView_1(true)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Invalid ProgressBarView ActivityConfiguration"))
        }
        l_showTitleBar := l_dataInputStream.readInt_0()
        if ((l_showTitleBar == 0)) {
            this.setShowTitleBar_1(false)
        } else if ((l_showTitleBar == 1)) {
            this.setShowTitleBar_1(true)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Invalid ShowTitleBar ActivityConfiguration"))
        }
        this.f_logUtil.putF_3(("Read Configuration: " . this.toString_0()), this, "read")
    }
    write_0() {
        l_closeable := NullCloseable.f_NULL_CLOSEABLE
        try {
            this.f_logUtil.putF_3(("Write Configuration: " . this.toString_0()), this, "write")
            l_fileInputStreamFactory := FileStreamFactory.getInstance_0()
            l_fileOutputStream := l_fileInputStreamFactory.getFileOutputStreamInstance_2(StringUtil.getInstance_0().f_EMPTY_STRING, this.f_FILE)
            l_dataOutputStream := AbDataOutputStream().jinit_AbDataOutputStream_1(l_fileOutputStream)
            l_closeable := l_dataOutputStream
            if (this.isFullscreen_0()) {
                l_dataOutputStream.writeInt_1(1)
            } else {
                l_dataOutputStream.writeInt_1(0)
            }
            if (this.isProgressBarView_0()) {
                l_dataOutputStream.writeInt_1(1)
            } else {
                l_dataOutputStream.writeInt_1(0)
            }
            if (this.isShowTitleBar_0()) {
                l_dataOutputStream.writeInt_1(1)
            } else {
                l_dataOutputStream.writeInt_1(0)
            }
            l_dataOutputStream.flush_0()
        } catch Any as jcaughtN73083e {
            jcaughtN73083 := JR.caught(jcaughtN73083e)
            if (JR.instanceOf(jcaughtN73083, "Exception")) {
                l_e := jcaughtN73083
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73083
            }
        } finally {
            StreamUtil.getInstance_0().close_1(l_closeable)
        }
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


