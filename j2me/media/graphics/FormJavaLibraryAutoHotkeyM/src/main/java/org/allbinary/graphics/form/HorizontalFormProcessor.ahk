; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class HorizontalFormProcessor extends Processor {
    f_scrollCurrentSelectionForm := JNull

    initFields_HorizontalFormProcessor() {
    }
    jinit_HorizontalFormProcessor_1(l_scrollCurrentSelectionForm) {
        this.jinit_Processor_0()
        this.initFields_HorizontalFormProcessor()
        this.f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
        return this
    }
    process_0() {
        this.f_scrollCurrentSelectionForm.processHorizontalForm_0()
        this.f_scrollCurrentSelectionForm.f_processor := Processor.getInstance_0()
    }
}


