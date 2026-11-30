; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class SaveMotionRectanglesResultsWorker extends JObject {
    static jinterfaces := " MotionRectanglesResultsListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_running := false
    f_motionRectanglesVector := JNull

    initFields_SaveMotionRectanglesResultsWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_SaveMotionRectanglesResultsWorker_0() {
        this.jinit_JObject_0()
        this.initFields_SaveMotionRectanglesResultsWorker()
        this.f_motionRectanglesVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    getMotionRectanglesVector_0() {
        return this.f_motionRectanglesVector
    }
    onMotionRectanglesImageComparisonResultsEvent_1(l_motionRectanglesResultsEvent) {
        this.getMotionRectanglesVector_0().add_1(l_motionRectanglesResultsEvent)
        this.run_0()
    }
    onEvent_1(l_allBinaryEventObject) {
        this.onMotionRectanglesImageComparisonResultsEvent_1(l_allBinaryEventObject)
    }
    isRunning_0() {
        return this.f_running
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_RUN)
            this.setRunning_1(true)
            l_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1000)
            l_timeHelper.setStartTimeTNT_0()
            l_motionRectanglesResultsEvent := this.getMotionRectanglesVector_0().get_1(0)
            l_motionRectangles := l_motionRectanglesResultsEvent.getMotionRectangles_0()
            MotionRectanglesImageInputOutput().jinit_MotionRectanglesImageInputOutput_0().save_2(l_motionRectangles, l_motionRectanglesResultsEvent.getFrame_0())
            this.getMotionRectanglesVector_0().remove_1(l_motionRectangles)
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN69840e {
            jcaughtN69840 := JR.caught(jcaughtN69840e)
            if (JR.instanceOf(jcaughtN69840, "Exception")) {
                l_e := jcaughtN69840
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN69840
            }
        }
    }
}


