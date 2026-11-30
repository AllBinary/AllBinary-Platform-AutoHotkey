; Generated Code Do Not Modify
; package org.allbinary.media.image.search

class ImageComparisonSearchWorker extends BasicEventHandler {
    static jinterfaces := " ImageComparisonResultsListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageComparisonInfoVector := JNull
    f_index := 0
    f_running := false
    f_imageSearchConstraintsInterface := JNull

    initFields_ImageComparisonSearchWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ImageComparisonSearchWorker_1(l_imageSearchConstraintsInterface) {
        this.jinit_BasicEventHandler_0()
        this.initFields_ImageComparisonSearchWorker()
        this.f_imageComparisonInfoVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_imageSearchConstraintsInterface := l_imageSearchConstraintsInterface
        return this
    }
    onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent) {
        this.f_imageComparisonInfoVector.add_1(l_imageComparisonResultsEvent.getImageComparisonResult_0())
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
            l_imageComparisonInfo := this.f_imageComparisonInfoVector.get_1(0)
            this.f_logUtil.putF_3(l_imageComparisonInfo.toString_0(), this, this.f_commonStrings.f_RUN)
            l_latestBufferedImage := l_imageComparisonInfo.getBufferedImages_0()[2]
            this.f_imageComparisonInfoVector.remove_1(l_imageComparisonInfo)
            this.f_index++
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
            this.setRunning_1(false)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN70164e {
            jcaughtN70164 := JR.caught(jcaughtN70164e)
            if (JR.instanceOf(jcaughtN70164, "Exception")) {
                l_e := jcaughtN70164
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN70164
            }
        }
    }
}


