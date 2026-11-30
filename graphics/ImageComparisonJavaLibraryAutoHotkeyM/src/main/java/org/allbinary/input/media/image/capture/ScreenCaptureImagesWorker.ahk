; Generated Code Do Not Modify
; package org.allbinary.input.media.image.capture

class ScreenCaptureImagesWorker extends BasicEventHandler {
    static jinterfaces := " CaptureWorkerInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_running := false
    f_screenScavangerRobot := JNull
    static f_index := 0

    initFields_ScreenCaptureImagesWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ScreenCaptureImagesWorker_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_ScreenCaptureImagesWorker()
        this.f_screenScavangerRobot := ScreenScavangerRobot().jinit_ScreenScavangerRobot_0()
        ScreenCaptureImagesWorker.f_index := ProcessingFrameIndexFactory.next_0()
        return this
    }
    isRunning_0() {
        return this.f_running
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    setThread_1(l_thread) {
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_RUN)
            this.setRunning_1(true)
            l_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1000)
            while (this.isRunning_0()) {
                l_timeHelper.setStartTimeTNT_0()
                l_bufferedImage := this.f_screenScavangerRobot.getScreenAsBufferedImages_0()[1]
                l_frame := ScreenCaptureImagesWorker.f_index
                ScreenCaptureImagesWorker.f_index++
                CapturedBufferedImagesCacheSingleton.getInstance_0().add_1(BufferedImageFrameCacheable().jinit_BufferedImageFrameCacheable_2(l_bufferedImage, l_frame))
                l_capturedImageEvent := CapturedImageWorkerResultsEvent().jinit_CapturedImageWorkerResultsEvent_3(this, l_frame, l_bufferedImage)
                this.fireEvent_1(l_capturedImageEvent)
                this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
                this.setRunning_1(false)
            }
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN70439e {
            jcaughtN70439 := JR.caught(jcaughtN70439e)
            if (JR.instanceOf(jcaughtN70439, "Exception")) {
                l_e := jcaughtN70439
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN70439
            }
        }
    }
}


