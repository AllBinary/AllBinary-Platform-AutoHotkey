; Generated Code Do Not Modify
; package org.allbinary.input.automation.module

class TestInputAutomationWorker extends JObject {
    f_captureWorker := JNull
    f_imageComparisonWorker := JNull
    f_motionRectanglesWorker := JNull
    f_changedPixelsImageComparisonResultsWorker := JNull
    f_saveMotionRectanglesAsImagesWorker := JNull
    f_moveMouseToFirstMotionRectanglesResultsWorker := JNull

    initFields_TestInputAutomationWorker() {
    }
    jinit_TestInputAutomationWorker_0() {
        this.jinit_JObject_0()
        this.initFields_TestInputAutomationWorker()
        this.f_captureWorker := ScreenCaptureImagesWorker().jinit_ScreenCaptureImagesWorker_0()
        this.f_changedPixelsImageComparisonResultsWorker := SaveImageComparisonWorker().jinit_SaveImageComparisonWorker_0()
        this.f_saveMotionRectanglesAsImagesWorker := SaveMotionRectanglesResultsWorker().jinit_SaveMotionRectanglesResultsWorker_0()
        this.f_moveMouseToFirstMotionRectanglesResultsWorker := TestInputForMotionRectanglesResultsWorker().jinit_TestInputForMotionRectanglesResultsWorker_0()
        this.f_motionRectanglesWorker.addListenerInterface_1(this.f_saveMotionRectanglesAsImagesWorker)
        this.f_motionRectanglesWorker.addListenerInterface_1(this.f_moveMouseToFirstMotionRectanglesResultsWorker)
        this.f_imageComparisonWorker.addListenerInterface_1(this.f_changedPixelsImageComparisonResultsWorker)
        this.f_imageComparisonWorker.addListenerInterface_1(this.f_motionRectanglesWorker)
        this.f_captureWorker.addListenerInterface_1(this.f_imageComparisonWorker)
        return this
    }
}


