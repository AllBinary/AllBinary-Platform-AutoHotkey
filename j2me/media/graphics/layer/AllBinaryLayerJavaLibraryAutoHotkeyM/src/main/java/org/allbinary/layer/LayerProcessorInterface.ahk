; Generated Code Do Not Modify
; package org.allbinary.layer

class LayerProcessorInterface extends JObject {
    static jinterfaces := " BasicLayerProcessorInterface "

    jinit_LayerProcessorInterface_0() {
        return this
    }
    getLayerManager_0() {
        throw JR.abstractMethod("getLayerManager")
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) {
        throw JR.abstractMethod("processAt")
    }
    isProcessorLayer_1(l_layerInterface) {
        throw JR.abstractMethod("isProcessorLayer")
    }
}


