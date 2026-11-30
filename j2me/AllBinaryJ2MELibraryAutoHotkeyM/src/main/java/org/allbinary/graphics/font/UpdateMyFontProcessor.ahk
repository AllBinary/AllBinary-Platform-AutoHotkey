; Generated Code Do Not Modify
; package org.allbinary.graphics.font

class UpdateMyFontProcessor extends MyFontProcessor {
    f_updateMeasurementProcessor := JNull

    initFields_UpdateMyFontProcessor() {
    }
    jinit_UpdateMyFontProcessor_1(l_keyValueDrawCharArray) {
        this.jinit_MyFontProcessor_0()
        this.initFields_UpdateMyFontProcessor()
        this.f_updateMeasurementProcessor := l_keyValueDrawCharArray
        return this
    }
    process_1(l_graphics) {
        this.f_updateMeasurementProcessor.updateMeasurement_1(l_graphics)
    }
}


