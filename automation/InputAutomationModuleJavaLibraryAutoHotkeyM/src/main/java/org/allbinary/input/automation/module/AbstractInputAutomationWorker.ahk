; Generated Code Do Not Modify
; package org.allbinary.input.automation.module

class AbstractInputAutomationWorker extends JObject {
    static jinterfaces := " RunnableInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_index := 0
    f_running := false
    f_inputAutomationActionInterface := JNull
    f_captureWorkerInterface := JNull
    f_imageComparisonWorker := JNull
    f_motionRectanglesWorker := JNull
    f_captureThread := JNull

    initFields_AbstractInputAutomationWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AbstractInputAutomationWorker_1(l_inputAutomationActionInterface) {
        this.jinit_JObject_0()
        this.initFields_AbstractInputAutomationWorker()
        return this
    }
    setThread_1(l_thread) {
    }
    isRunning_0() {
        return this.f_running
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    isAnyDataWorkerRunning_0() {
        if (((this.f_captureThread != JNull) && ((((this.f_captureThread.isAlive_0() || this.getCaptureWorker_0().isRunning_0()) || this.getMotionRectanglesWorker_0().isRunning_0()) || this.getImageComparisonWorker_0().isRunning_0())))) {
            return true
        }
        return false
    }
    startDataWorkers_0() {
        if ((!this.isAnyDataWorkerRunning_0())) {
            this.f_captureThread := JThread().jinit_JThread_1(this.getCaptureWorker_0())
            this.f_logUtil.putF_3(("Starting CaptureWorkers - Need more images - Thread State: " . this.f_captureThread.getState_0().toString_0()), this, "startCaptureWorkers")
            this.f_captureThread.start_0()
        }
    }
    waitForDataWorkers_0() {
        while (this.isAnyDataWorkerRunning_0()) {
            this.f_logUtil.putF_3("Waiting", this, this.f_commonStrings.f_RUN)
            JThread.sleep_1(250)
        }
    }
    stopDataWorkers_0() {
        this.getCaptureWorker_0().setRunning_1(false)
    }
    process_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_RUN)
            this.setRunning_1(true)
            l_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1000)
            while (this.isRunning_0()) {
                l_timeHelper.setStartTimeTNT_0()
                this.process_0()
                this.f_index++
                this.f_logUtil.putF_3((((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())) . " Index: ") . JR.str(this.f_index)), this, this.f_commonStrings.f_RUN)
            }
            this.stopDataWorkers_0()
            this.waitForDataWorkers_0()
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN71221e {
            jcaughtN71221 := JR.caught(jcaughtN71221e)
            if (JR.instanceOf(jcaughtN71221, "Exception")) {
                l_e := jcaughtN71221
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN71221
            }
        }
    }
    getInputAutomationActionInterface_0() {
        return this.f_inputAutomationActionInterface
    }
    setInputAutomationActionInterface_1(l_inputAutomationActionInterface) {
        this.f_inputAutomationActionInterface := l_inputAutomationActionInterface
    }
    getCaptureWorker_0() {
        return this.f_captureWorkerInterface
    }
    setCaptureWorker_1(l_captureWorkerInterface) {
        this.f_captureWorkerInterface := l_captureWorkerInterface
    }
    getImageComparisonWorker_0() {
        return this.f_imageComparisonWorker
    }
    setImageComparisonWorker_1(l_imageComparisonWorker) {
        this.f_imageComparisonWorker := l_imageComparisonWorker
    }
    getMotionRectanglesWorker_0() {
        return this.f_motionRectanglesWorker
    }
    setMotionRectanglesWorker_1(l_motionRectanglesWorker) {
        this.f_motionRectanglesWorker := l_motionRectanglesWorker
    }
}


