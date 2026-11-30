; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class TempHorizontalFormProcessor extends Processor {
    f_scrollCurrentSelectionForm := JNull

    initFields_TempHorizontalFormProcessor() {
    }
    jinit_TempHorizontalFormProcessor_1(l_scrollCurrentSelectionForm) {
        this.jinit_Processor_0()
        this.initFields_TempHorizontalFormProcessor()
        this.f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
        return this
    }
    process_0() {
        this.f_scrollCurrentSelectionForm.processTempHorizontalForm_0()
        this.f_scrollCurrentSelectionForm.f_processor := Processor.getInstance_0()
    }
}


