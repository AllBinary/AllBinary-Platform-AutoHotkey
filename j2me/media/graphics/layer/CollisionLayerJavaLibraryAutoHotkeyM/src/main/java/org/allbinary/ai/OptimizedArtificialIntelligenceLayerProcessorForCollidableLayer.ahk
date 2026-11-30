; Generated Code Do Not Modify
; package org.allbinary.ai

class OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer extends LayerProcessor {

    initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer() {
    }
    jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0() {
        this.jinit_LayerProcessor_1(OptimizedArtificialIntelligenceLayerManager().jinit_OptimizedArtificialIntelligenceLayerManager_0())
        this.initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer()
        return this
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) {
        l_artificialIntelligenceCompositeInterface := l_layerInterface
        l_artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface_0().processAI_1(l_allBinaryLayerManager)
    }
    isProcessorLayer_1(l_layerInterface) {
        if (l_layerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
            return true
        } else {
            return false
        }
    }
}


