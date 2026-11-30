; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.game.test

class TestInputAutomationCaptureWorker extends AbstractInputAutomationWorker {
    f_logUtil := JNull
    f_genericProfileActions := JNull
    f_MESSAGE := JNull
    f_PROCESS_DATA_WORKER_RESULTS := JNull
    f_IMAGE_AVAILABLE_SO_PROCESSING := JNull
    f_IMAGE_NOT_AVAILABLE := JNull

    initFields_TestInputAutomationCaptureWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_MESSAGE := "GenericInputAutomationCaptureWorker"
        this.f_PROCESS_DATA_WORKER_RESULTS := "processDataWorkerResults"
        this.f_IMAGE_AVAILABLE_SO_PROCESSING := "Image Available so processing"
        this.f_IMAGE_NOT_AVAILABLE := "Image Not Available"
    }
    jinit_TestInputAutomationCaptureWorker_4(l_inputAutomationActionInterface, l_genericProfileActions, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface) {
        this.jinit_AbstractInputAutomationWorker_1(l_inputAutomationActionInterface)
        this.initFields_TestInputAutomationCaptureWorker()
        this.f_logUtil.putF_3(this.f_MESSAGE, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.setGenericProfileActions_1(l_genericProfileActions)
        return this
    }
    processDataWorkerResults_0() {
        l_cacheInterface := CapturedBufferedImagesCacheSingleton.getInstance_0()
        if ((l_cacheInterface.keySet_0().size_0() > 0)) {
            this.f_logUtil.putF_3(this.f_IMAGE_AVAILABLE_SO_PROCESSING, this, this.f_PROCESS_DATA_WORKER_RESULTS)
            l_anyType := l_cacheInterface.keySet_0().toArray_0()[1]
            l_hashMap := this.getGenericProfileActions_0().getHashMap_0()
            l_set := l_hashMap.keySet_0()
            l_actionNameArray := l_set.toArray_0()
            l_size := l_actionNameArray.Length
            l_index := 0
            jforN71992 := true
            while ((jforN71992 ? (jforN71992 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_actionNameString := l_actionNameArray[l_index + 1]
                l_genericProfileAction := l_hashMap.get_1(l_actionNameString)
                l_genericProfileActionScript := l_genericProfileAction.getGenericProfileActionScript_0()
                l_vector := l_genericProfileActionScript.getProfileActionConditionInterfaceVector_0()
            }
            l_cacheInterface.get_1(l_anyType)
        } else {
            this.f_logUtil.putF_3(this.f_IMAGE_NOT_AVAILABLE, this, this.f_PROCESS_DATA_WORKER_RESULTS)
        }
    }
    process_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_PROCESS)
        this.startDataWorkers_0()
        this.processDataWorkerResults_0()
    }
    getGenericProfileActions_0() {
        return this.f_genericProfileActions
    }
    setGenericProfileActions_1(l_genericProfileActions) {
        this.f_genericProfileActions := l_genericProfileActions
    }
}


