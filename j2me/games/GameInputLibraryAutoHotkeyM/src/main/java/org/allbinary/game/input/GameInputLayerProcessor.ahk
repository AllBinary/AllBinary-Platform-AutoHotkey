; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameInputLayerProcessor extends LayerProcessor {

    initFields_GameInputLayerProcessor() {
    }
    jinit_GameInputLayerProcessor_0() {
        this.jinit_LayerProcessor_1(GameInputLayerManager().jinit_GameInputLayerManager_0())
        this.initFields_GameInputLayerProcessor()
        return this
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) {
        l_gameInputInterface := l_layerInterface
        l_gameInputInterface.processInput_1(l_allBinaryLayerManager)
    }
    isProcessorLayer_1(l_layerInterface) {
        if (l_layerInterface.implmentsGameInputInterface_0()) {
            return true
        } else {
            return false
        }
    }
}


