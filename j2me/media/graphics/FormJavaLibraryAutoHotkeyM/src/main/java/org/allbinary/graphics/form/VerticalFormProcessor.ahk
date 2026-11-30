; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class VerticalFormProcessor extends Processor {
    f_scrollCurrentSelectionForm := JNull

    initFields_VerticalFormProcessor() {
    }
    jinit_VerticalFormProcessor_1(l_scrollCurrentSelectionForm) {
        this.jinit_Processor_0()
        this.initFields_VerticalFormProcessor()
        this.f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
        return this
    }
    process_0() {
        this.f_scrollCurrentSelectionForm.processVerticalForm_0()
        this.f_scrollCurrentSelectionForm.f_processor := Processor.getInstance_0()
    }
}


