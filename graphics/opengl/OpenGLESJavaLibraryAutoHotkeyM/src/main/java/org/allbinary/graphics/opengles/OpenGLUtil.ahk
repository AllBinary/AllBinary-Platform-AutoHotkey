; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_renderStrings := JNull
    f_canvasStrings := JNull
    f_displayInfoSingleton := JNull
    f_preResourceImageUtil := JNull
    f_lockObject := JNull
    f_anyType := JNull
    f_list := JNull
    f_runnableList := JNull
    f_created := false
    f_surfaceCreatedAndInitialized := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLUtil")
            return
        OpenGLUtil.f_instance := OpenGLUtil().jinit_OpenGLUtil_0()
    }

    initFields_OpenGLUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_renderStrings := RendererStrings.getInstance_0()
        this.f_canvasStrings := CanvasStrings.getInstance_0()
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
        this.f_lockObject := SynchObject().jinit_SynchObject_0()
        this.f_anyType := SynchObject().jinit_SynchObject_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_runnableList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_created := false
        this.f_surfaceCreatedAndInitialized := false
    }

    jinit_OpenGLUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLUtil()
        return this
    }
    static getInstance_0() {
        return OpenGLUtil.f_instance
    }
    onSurfaceCreated_1(l_gl) {
        try {
            if ((!this.f_created)) {
                this.f_created := true
                PreLogUtil.put_3((CommonLabels.getInstance_0().f_START_LABEL . OpenGLCapabilities.getInstance_0().toString_0()), this, this.f_renderStrings.f_ON_SURFACE_CREATED)
            }
        } catch Any as jcaughtN87239e {
            jcaughtN87239 := JR.caught(jcaughtN87239e)
            if (JR.instanceOf(jcaughtN87239, "Exception")) {
                l_e := jcaughtN87239
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_renderStrings.f_ON_SURFACE_CREATED, l_e)
            } else {
                throw jcaughtN87239
            }
        }
    }
    onSurfaceCreated_2(l_gl, l_loadTextures) {
        try {
            l_loadTextures.load_1(l_gl)
            OpenGLLogUtil.getInstance_0().logError_1(l_gl)
        } catch Any as jcaughtN87558e {
            jcaughtN87558 := JR.caught(jcaughtN87558e)
            if (JR.instanceOf(jcaughtN87558, "Exception")) {
                l_e := jcaughtN87558
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_renderStrings.f_ON_SURFACE_CREATED, l_e)
            } else {
                throw jcaughtN87558
            }
        }
    }
    onSurfaceChanged_2(l_gl, l_graphics) {
        if ((!this.f_surfaceCreatedAndInitialized)) {
            l_graphics.init_0()
            this.f_surfaceCreatedAndInitialized := true
        }
        l_graphics.update_0()
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_progressCanvas.update_1(l_graphics)
        (OpenGLImageCacheFactory.getInstance_0()).update_1(l_gl)
        this.processRunnables_0()
        this.set_1(l_gl)
    }
    addImage_1(l_image) {
        l_encapsulateImage := this.f_preResourceImageUtil.encapsulate_1(l_image)
        if ((!JR.eq(l_encapsulateImage, l_image))) {
            if (true) {
                this.f_list.add_1(l_encapsulateImage)
            }
            return l_encapsulateImage
        }
        return l_image
    }
    clear_0() {
        if (true) {
            this.f_list.clear_0()
        }
    }
    addRunnable_1(l_runnable) {
        if (true) {
            if ((!this.f_runnableList.contains_1(l_runnable))) {
                this.f_runnableList.add_1(l_runnable)
                this.f_displayInfoSingleton.add_1(this.f_canvasStrings.f_SCALED_IMAGES)
            }
        }
    }
    processRunnables_0() {
        if (true) {
            l_runnable := JNull
            l_size := this.f_runnableList.size_0()
            l_index := 0
            jforN88829 := true
            while ((jforN88829 ? (jforN88829 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_runnable := this.f_runnableList.get_1(l_index)
                l_runnable.run_0()
            }
            this.f_runnableList.clear_0()
        }
    }
    set_1(l_gl) {
        l_size := this.f_list.size_0()
        l_image := JNull
        l_index2 := 0
        jforN89129 := true
        while ((jforN89129 ? (jforN89129 := false, true) : (l_index2++, true)) && ((l_index2 < l_size))) {
            l_image := this.f_list.get_1(l_index2)
            l_image.set_1(l_gl)
        }
    }
}


