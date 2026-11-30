; Generated Code Do Not Modify
; package org.allbinary.input.media.image.capture

class SaveCapturedImageWorker extends BasicEventHandler {
    static jinterfaces := " CapturedImageWorkerResultsListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_running := false
    f_capturedImageWorkerResultsEventVector := JNull

    initFields_SaveCapturedImageWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_capturedImageWorkerResultsEventVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_SaveCapturedImageWorker_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_SaveCapturedImageWorker()
        return this
    }
    isRunning_0() {
        return this.f_running
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    onCaptureEvent_1(l_capturedImageEvent) {
        this.f_capturedImageWorkerResultsEventVector.add_1(l_capturedImageEvent)
        this.run_0()
    }
    onEvent_1(l_allBinaryEventObject) {
        this.onCaptureEvent_1(l_allBinaryEventObject)
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_RUN)
            this.setRunning_1(true)
            l_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1000)
            l_timeHelper.setStartTimeTNT_0()
            l_capturedImageWorkerResultsEvent := (this.f_capturedImageWorkerResultsEventVector.get_1(0))
            l_screenBufferedImage := l_capturedImageWorkerResultsEvent.getBufferedImage_0()
            CapturedImageInputOutput().jinit_CapturedImageInputOutput_0().save_2(l_screenBufferedImage, l_capturedImageWorkerResultsEvent.getFrame_0())
            this.f_capturedImageWorkerResultsEventVector.remove_1(l_capturedImageWorkerResultsEvent)
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
            this.setRunning_1(false)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN69821e {
            jcaughtN69821 := JR.caught(jcaughtN69821e)
            if (JR.instanceOf(jcaughtN69821, "Exception")) {
                l_e := jcaughtN69821
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN69821
            }
        }
    }
}


