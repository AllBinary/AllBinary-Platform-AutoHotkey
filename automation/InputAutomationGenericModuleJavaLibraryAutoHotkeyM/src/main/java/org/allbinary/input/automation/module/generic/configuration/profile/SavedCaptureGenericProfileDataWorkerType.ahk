; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile

class SavedCaptureGenericProfileDataWorkerType extends GenericProfileDataWorkerType {
    f_path := JNull
    f_lastFrame := 0
    static f_SAVED_CAPTURE := JNull

    static __New() {
        if (this.Prototype.__Class != "SavedCaptureGenericProfileDataWorkerType")
            return
        SavedCaptureGenericProfileDataWorkerType.f_SAVED_CAPTURE := SavedCaptureGenericProfileDataWorkerType().jinit_SavedCaptureGenericProfileDataWorkerType_3(("Saved " . InputImageType.f_CAPTURE.getName_0()), "c:\share\captures\2\", 100)
    }

    initFields_SavedCaptureGenericProfileDataWorkerType() {
    }
    jinit_SavedCaptureGenericProfileDataWorkerType_3(l_name, l_path, l_lastFrame) {
        this.jinit_GenericProfileDataWorkerType_1(l_name)
        this.initFields_SavedCaptureGenericProfileDataWorkerType()
        this.setPath_1(l_path)
        this.setLastFrame_1(l_lastFrame)
        return this
    }
    getPath_0() {
        return this.f_path
    }
    setPath_1(l_path) {
        this.f_path := l_path
    }
    getLastFrame_0() {
        return this.f_lastFrame
    }
    setLastFrame_1(l_lastFrame) {
        this.f_lastFrame := l_lastFrame
    }
}


