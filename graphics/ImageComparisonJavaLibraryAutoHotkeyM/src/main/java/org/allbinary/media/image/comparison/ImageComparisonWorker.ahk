; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ImageComparisonWorker extends BasicEventHandler {
    static jinterfaces := " CapturedImageWorkerResultsListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_bufferedImageVector := JNull
    f_imageComparatorConstraintsInterface := JNull
    f_imageComparator := JNull
    f_running := false
    f_index2 := 0

    initFields_ImageComparisonWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_bufferedImageVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_ImageComparisonWorker_1(l_imageComparatorConstraintsInterface) {
        this.jinit_BasicEventHandler_0()
        this.initFields_ImageComparisonWorker()
        this.f_imageComparatorConstraintsInterface := l_imageComparatorConstraintsInterface
        this.f_imageComparator := ImageComparator().jinit_ImageComparator_1(l_imageComparatorConstraintsInterface)
        return this
    }
    isRunning_0() {
        return this.f_running
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    onCaptureEvent_1(l_capturedImageWorkerResultsEvent) {
        this.f_bufferedImageVector.add_1(l_capturedImageWorkerResultsEvent)
        if ((this.f_bufferedImageVector.size_0() > 1)) {
            this.run_0()
        }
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
            if (this.f_imageComparatorConstraintsInterface.isFrameAllowed_1(this.f_index2)) {
                l_capturedImageWorkerResultsEvent := JR.newArray(2, JNull)
                l_capturedImageWorkerResultsEvent[1] := this.f_bufferedImageVector.get_1(0)
                l_capturedImageWorkerResultsEvent[2] := this.f_bufferedImageVector.get_1(1)
                if ((this.f_imageComparatorConstraintsInterface.isImageValid_1(l_capturedImageWorkerResultsEvent[1].getBufferedImage_0()) && this.f_imageComparatorConstraintsInterface.isImageValid_1(l_capturedImageWorkerResultsEvent[2].getBufferedImage_0()))) {
                    l_imageComparisonResult := this.f_imageComparator.compare_5(l_capturedImageWorkerResultsEvent[1].getBufferedImage_0(), l_capturedImageWorkerResultsEvent[2].getBufferedImage_0(), l_capturedImageWorkerResultsEvent[1].getFrame_0(), l_capturedImageWorkerResultsEvent[2].getFrame_0(), 0)
                    l_frame := l_capturedImageWorkerResultsEvent[2].getFrame_0()
                    l_imageComparisonResultFrameCacheable := ImageComparisonResultFrameCacheable().jinit_ImageComparisonResultFrameCacheable_2(l_imageComparisonResult, l_frame)
                    ImageComparisonResultCacheSingleton.getInstance_0().add_1(l_imageComparisonResultFrameCacheable)
                    this.fireEvent_1(ImageComparisonResultsEvent().jinit_ImageComparisonResultsEvent_2(this, l_imageComparisonResult))
                    this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Image Comparison Result: ").append_1(l_imageComparisonResult.toString_0()).append_1(" for frame: ").appendlong_1(l_frame).toString_0(), this, this.f_commonStrings.f_RUN)
                } else {
                    this.f_logUtil.putF_3("An Image Was Not Valid: Image Worker Event Processing terminated", this, this.f_commonStrings.f_RUN)
                }
            }
            this.f_bufferedImageVector.remove_1(0)
            this.f_index2++
            l_message := StringMaker().jinit_StringMaker_0().append_1("Frame: ").appendint_1(this.f_index2).append_1(CommonLabels.getInstance_0().f_ELAPSED).appendlong_1(l_timeHelper.getElapsedTNT_0()).toString_0()
            this.f_logUtil.putF_3(l_message, this, this.f_commonStrings.f_RUN)
            this.setRunning_1(false)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN70508e {
            jcaughtN70508 := JR.caught(jcaughtN70508e)
            if (JR.instanceOf(jcaughtN70508, "Exception")) {
                l_e := jcaughtN70508
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN70508
            }
        }
    }
}


