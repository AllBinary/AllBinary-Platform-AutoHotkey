; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class MotionRectanglesWorker extends BasicEventHandler {
    static jinterfaces := " ImageComparisonResultsListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageComparisonInfoVector := JNull
    f_motionRectangleConstraintsInterface := JNull
    f_index := 0
    f_running := false

    initFields_MotionRectanglesWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageComparisonInfoVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_MotionRectanglesWorker_1(l_motionRectangleConstraintsInterface) {
        this.jinit_BasicEventHandler_0()
        this.initFields_MotionRectanglesWorker()
        this.f_motionRectangleConstraintsInterface := l_motionRectangleConstraintsInterface
        return this
    }
    onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent) {
        this.f_imageComparisonInfoVector.add_1(l_imageComparisonResultsEvent)
        this.run_0()
    }
    onEvent_1(l_allBinaryEventObject) {
        this.onImageComparisonResultsEvent_1(l_allBinaryEventObject)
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
            l_imageComparisonResultsEvent := this.f_imageComparisonInfoVector.get_1(0)
            l_imageComparisonInfo := l_imageComparisonResultsEvent.getImageComparisonResult_0()
            this.f_logUtil.putF_3(l_imageComparisonInfo.toString_0(), this, this.f_commonStrings.f_RUN)
            l_allMotionRectangles := AllMotionRectangles().jinit_AllMotionRectangles_1(l_imageComparisonInfo)
            AllMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(MotionRectanglesResultsFrameCacheable().jinit_MotionRectanglesResultsFrameCacheable_2(l_allMotionRectangles, l_imageComparisonInfo.getFrameTwo_0()))
            l_consolidatedMotionRectangles := ConsolidateMotionRectangles().jinit_ConsolidateMotionRectangles_1(l_allMotionRectangles)
            ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(MotionRectanglesResultsFrameCacheable().jinit_MotionRectanglesResultsFrameCacheable_2(l_consolidatedMotionRectangles, l_imageComparisonInfo.getFrameTwo_0()))
            l_constrainedMotionRectangles := ConstrainedMotionRectangles().jinit_ConstrainedMotionRectangles_2(this.f_motionRectangleConstraintsInterface, l_consolidatedMotionRectangles)
            l_constrainedMotionRectangles.applyMotionRectangleConstraints_1(l_consolidatedMotionRectangles)
            ConstrainedMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(MotionRectanglesResultsFrameCacheable().jinit_MotionRectanglesResultsFrameCacheable_2(l_constrainedMotionRectangles, l_imageComparisonInfo.getFrameTwo_0()))
            this.fireEvent_1(MotionRectanglesResultsEvent().jinit_MotionRectanglesResultsEvent_3(this, l_imageComparisonInfo.getFrameTwo_0(), l_constrainedMotionRectangles))
            this.f_imageComparisonInfoVector.remove_1(l_imageComparisonResultsEvent)
            this.f_index++
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
            this.setRunning_1(false)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN70579e {
            jcaughtN70579 := JR.caught(jcaughtN70579e)
            if (JR.instanceOf(jcaughtN70579, "Exception")) {
                l_e := jcaughtN70579
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN70579
            }
        }
    }
}


