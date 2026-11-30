; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class AllAnalogControllerVisitor extends AnalogControllerVisitor {

    initFields_AllAnalogControllerVisitor() {
    }

    jinit_AllAnalogControllerVisitor_0() {
        this.jinit_AnalogControllerVisitor_0()
        this.initFields_AllAnalogControllerVisitor()
        return this
    }
    process_2(l_allbinaryLayerManager, l_analogLocationInputProcessor) {
        l_analogLocationInputList := AnalogLocationInputFactory.getInstance_0().getList_0()
        l_analogLocationInput := JNull
        l_index := JR.i32(l_analogLocationInputList.size_0() - 1)
        jforN68349 := true
        while ((jforN68349 ? (jforN68349 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_analogLocationInput := l_analogLocationInputList.get_1(l_index)
            l_analogLocationInputProcessor.process_2(l_allbinaryLayerManager, l_analogLocationInput)
        }
    }
}


