; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic

class NextUnremoveableProcessor extends Processor {
    f_updateMeasurementProcessor := JNull

    initFields_NextUnremoveableProcessor() {
    }
    jinit_NextUnremoveableProcessor_1(l_updateMeasurementProcessor) {
        this.jinit_Processor_0()
        this.initFields_NextUnremoveableProcessor()
        this.f_updateMeasurementProcessor := l_updateMeasurementProcessor
        return this
    }
    process_0() {
        this.f_updateMeasurementProcessor.setNextUnremoveableProcess_0()
    }
}


