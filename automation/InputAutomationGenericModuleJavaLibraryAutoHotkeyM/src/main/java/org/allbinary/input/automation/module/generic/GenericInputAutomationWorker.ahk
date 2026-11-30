; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic

class GenericInputAutomationWorker extends AbstractInputAutomationWorker {
    f_logUtil := JNull
    f_PROCESS_DATA_WORKER_RESULTS := JNull
    f_lastFrame := JNull
    f_frame := JNull
    f_genericProfile := JNull

    initFields_GenericInputAutomationWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_PROCESS_DATA_WORKER_RESULTS := "processDataWorkerResults"
        this.f_lastFrame := JR.i32(-(1))
    }
    jinit_GenericInputAutomationWorker_4(l_inputAutomationActionInterface, l_genericProfile, l_motionRectangleConstraintsInterface, l_imageComparatorConstraintsInterface) {
        this.jinit_AbstractInputAutomationWorker_1(l_inputAutomationActionInterface)
        this.initFields_GenericInputAutomationWorker()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.setCaptureWorker_1(GenericProfileCaptureWorkerFactory.getInstance_1(l_genericProfile))
        this.setInputAutomationActionInterface_1(l_inputAutomationActionInterface)
        this.setImageComparisonWorker_1(ImageComparisonWorker().jinit_ImageComparisonWorker_1(l_imageComparatorConstraintsInterface))
        this.setMotionRectanglesWorker_1(MotionRectanglesWorker().jinit_MotionRectanglesWorker_1(l_motionRectangleConstraintsInterface))
        this.setGenericProfile_1(l_genericProfile)
        l_vector := this.getGenericProfile_0().getGenericProfileDataWorkerTypeVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN70832 := true
        while ((jforN70832 ? (jforN70832 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_genericProfileDataWorkerType := l_vector.get_1(l_index)
            this.f_logUtil.putF_3(("Adding Listener: " . JR.str(l_genericProfileDataWorkerType)), this, this.f_commonStrings.f_CONSTRUCTOR)
            if ((JR.eq(l_genericProfileDataWorkerType, GenericProfileDataWorkerType.f_COMPARISON))) {
                this.getCaptureWorker_0().addListenerInterface_1(this.getImageComparisonWorker_0())
            } else if ((JR.eq(l_genericProfileDataWorkerType, GenericProfileDataWorkerType.f_MOTION))) {
                this.getImageComparisonWorker_0().addListenerInterface_1(this.getMotionRectanglesWorker_0())
            }
        }
        return this
    }
    processDataWorkerResults_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_PROCESS_DATA_WORKER_RESULTS)
        this.waitForDataWorkers_0()
        l_cacheInterface := CapturedBufferedImagesCacheSingleton.getInstance_0()
        l_keyArray := l_cacheInterface.keySet_0().toArray_0()
        if ((l_keyArray.Length > 0)) {
            this.f_logUtil.putF_3("Image Available", this, this.f_PROCESS_DATA_WORKER_RESULTS)
            this.setFrame_1(l_keyArray[JR.i32(l_keyArray.Length - 1) + 1])
            if ((this.getFrame_0() > this.f_lastFrame)) {
                this.f_logUtil.putF_3(("Processing new frame: " . JR.str(this.getFrame_0())), this, this.f_PROCESS_DATA_WORKER_RESULTS)
                l_hashMap := this.getGenericProfile_0().getGenericProfileActions_0().getHashMap_0()
                l_set := l_hashMap.keySet_0()
                this.f_logUtil.putF_3((("Processing " . JR.str(l_set.size_0())) . "Actions"), this, this.f_PROCESS_DATA_WORKER_RESULTS)
                l_actionNameArray := l_set.toArray_0()
                l_size := l_actionNameArray.Length
                l_index := 0
                jforN72100 := true
                while ((jforN72100 ? (jforN72100 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_actionNameString := l_actionNameArray[l_index + 1]
                    this.f_logUtil.putF_3(("Processing Action: " . l_actionNameString), this, this.f_PROCESS_DATA_WORKER_RESULTS)
                    l_genericProfileAction := l_hashMap.get_1(l_actionNameString)
                    l_genericProfileActionScript := l_genericProfileAction.getGenericProfileActionScript_0()
                    l_vector := l_genericProfileActionScript.getProfileActionConditionInterfaceVector_0()
                    CaptureWorkerUtil.processProfileActionConditions_2(l_vector, this.getFrame_0())
                }
                this.f_lastFrame := this.getFrame_0()
            }
        } else {
            this.f_logUtil.putF_3("Image Not Available", this, this.f_PROCESS_DATA_WORKER_RESULTS)
        }
    }
    process_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_PROCESS)
        this.startDataWorkers_0()
        this.processDataWorkerResults_0()
    }
    getGenericProfile_0() {
        return this.f_genericProfile
    }
    setGenericProfile_1(l_genericProfile) {
        this.f_genericProfile := l_genericProfile
    }
    getFrame_0() {
        return this.f_frame
    }
    setFrame_1(l_frame) {
        this.f_frame := l_frame
    }
}


