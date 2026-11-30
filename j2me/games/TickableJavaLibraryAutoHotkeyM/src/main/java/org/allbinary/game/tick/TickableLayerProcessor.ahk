; Generated Code Do Not Modify
; package org.allbinary.game.tick

class TickableLayerProcessor extends LayerProcessor {

    initFields_TickableLayerProcessor() {
    }
    jinit_TickableLayerProcessor_0() {
        this.jinit_LayerProcessor_1(TickableLayerManager().jinit_TickableLayerManager_0())
        this.initFields_TickableLayerProcessor()
        return this
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) {
        l_tickableInterface := l_layerInterface
        l_tickableInterface.processTick_1(l_allBinaryLayerManager)
    }
    isProcessorLayer_1(l_layerInterface) {
        if (l_layerInterface.implmentsTickableInterface_0()) {
            return true
        } else {
            return false
        }
    }
}


