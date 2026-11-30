; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic

class SavedCaptureImagesWorker extends BasicEventHandler {
    static jinterfaces := " CaptureWorkerInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_running := false
    f_screenScavangerRobot := JNull
    f_savedCaptureGenericProfileDataWorkerType := JNull
    static f_index := 0

    initFields_SavedCaptureImagesWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_SavedCaptureImagesWorker_1(l_savedCaptureGenericProfileDataWorkerType) {
        this.jinit_BasicEventHandler_0()
        this.initFields_SavedCaptureImagesWorker()
        this.f_savedCaptureGenericProfileDataWorkerType := l_savedCaptureGenericProfileDataWorkerType
        this.f_screenScavangerRobot := ScreenScavangerRobot().jinit_ScreenScavangerRobot_0()
        SavedCaptureImagesWorker.f_index := ProcessingFrameIndexFactory.next_0()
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
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_RUN)
            this.setRunning_1(true)
            l_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1000)
            while (this.isRunning_0()) {
                l_timeHelper.setStartTimeTNT_0()
                l_frame := SavedCaptureImagesWorker.f_index
                l_filePathStringBuffer := StringMaker().jinit_StringMaker_0()
                l_filePathStringBuffer.append_1(this.f_savedCaptureGenericProfileDataWorkerType.getPath_0())
                l_filePathStringBuffer.append_1(LongUtil.fillIn_1(l_frame.toString_0()))
                l_filePathStringBuffer.append_1(MediaDataFactory.getInstance_0().f_JPG.getExtension_0())
                l_filePath := l_filePathStringBuffer.toString_0()
                this.f_logUtil.putF_3(("Loading Image File Path: " . l_filePath), this, this.f_commonStrings.f_RUN)
                l_file := JFile().jinit_JFile_1(l_filePath)
                if (l_file.isFile_0()) {
                    l_bufferedImage := ImageIO.read_1(l_file)
                    SavedCaptureImagesWorker.f_index++
                    CapturedBufferedImagesCacheSingleton.getInstance_0().add_1(BufferedImageFrameCacheable().jinit_BufferedImageFrameCacheable_2(l_bufferedImage, l_frame))
                    l_capturedImageEvent := CapturedImageWorkerResultsEvent().jinit_CapturedImageWorkerResultsEvent_3(this, l_frame, l_bufferedImage)
                    this.fireEvent_1(l_capturedImageEvent)
                } else {
                    this.f_logUtil.putF_3(("Could Not Load File: " . l_filePath), this, this.f_commonStrings.f_RUN)
                }
                this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
                this.setRunning_1(false)
            }
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN71973e {
            jcaughtN71973 := JR.caught(jcaughtN71973e)
            if (JR.instanceOf(jcaughtN71973, "Exception")) {
                l_e := jcaughtN71973
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN71973
            }
        }
    }
}


