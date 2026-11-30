; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class SaveImageComparisonWorker extends JObject {
    static jinterfaces := " ImageComparisonResultsListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_running := false
    f_imageComparisonInfoVector := JNull

    initFields_SaveImageComparisonWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageComparisonInfoVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_SaveImageComparisonWorker_0() {
        this.jinit_JObject_0()
        this.initFields_SaveImageComparisonWorker()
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
            ComparisonImageInputOutput().jinit_ComparisonImageInputOutput_0().save_2(l_imageComparisonInfo, l_imageComparisonInfo.getFrameTwo_0())
            this.f_imageComparisonInfoVector.remove_1(l_imageComparisonInfo)
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN69712e {
            jcaughtN69712 := JR.caught(jcaughtN69712e)
            if (JR.instanceOf(jcaughtN69712, "Exception")) {
                l_e := jcaughtN69712
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN69712
            }
        }
    }
}


