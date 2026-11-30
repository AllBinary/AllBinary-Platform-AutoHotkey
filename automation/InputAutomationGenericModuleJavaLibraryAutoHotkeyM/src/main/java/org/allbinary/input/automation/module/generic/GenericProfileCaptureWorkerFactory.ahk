; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic

class GenericProfileCaptureWorkerFactory extends JObject {

    initFields_GenericProfileCaptureWorkerFactory() {
    }
    jinit_GenericProfileCaptureWorkerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GenericProfileCaptureWorkerFactory()
        return this
    }
    static getInstance_1(l_genericProfile) {
        l_vector := l_genericProfile.getGenericProfileDataWorkerTypeVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN68053 := true
        while ((jforN68053 ? (jforN68053 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_genericProfileDataWorkerType := l_vector.get_1(l_index)
            if ((JR.eq(l_genericProfileDataWorkerType, GenericProfileDataWorkerType.f_SCREEN_CAPTURE))) {
                return ScreenCaptureImagesWorker().jinit_ScreenCaptureImagesWorker_0()
            } else if ((JR.eq(l_genericProfileDataWorkerType, GenericProfileDataWorkerType.f_SAVED_CAPTURE))) {
                return SavedCaptureImagesWorker().jinit_SavedCaptureImagesWorker_1(l_genericProfileDataWorkerType)
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1("No CaptureWorkerInterface specified in GenericProfile"))
    }
}


