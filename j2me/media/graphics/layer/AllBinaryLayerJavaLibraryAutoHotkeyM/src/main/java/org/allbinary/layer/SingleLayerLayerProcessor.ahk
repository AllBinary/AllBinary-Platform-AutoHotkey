; Generated Code Do Not Modify
; package org.allbinary.layer

class SingleLayerLayerProcessor extends LayerProcessor {

    initFields_SingleLayerLayerProcessor() {
    }
    jinit_SingleLayerLayerProcessor_0() {
        this.jinit_LayerProcessor_1(SingleLayerLayerManager().jinit_SingleLayerLayerManager_0())
        this.initFields_SingleLayerLayerProcessor()
        return this
    }
    process_1(l_allBinaryLayerManager) {
        l_layerManager := this.getLayerManager_0()
        this.processAt_3(l_allBinaryLayerManager, l_layerManager.getLayerAt_1(0), 0)
    }
}


