; Generated Code Do Not Modify
; package org.allbinary.layer

class LayerProcessor extends JObject {
    static jinterfaces := " LayerProcessorInterface "
    f_commonStrings := JNull
    f_layerManager := JNull

    initFields_LayerProcessor() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_LayerProcessor_1(l_layerManager) {
        this.jinit_JObject_0()
        this.initFields_LayerProcessor()
        this.f_layerManager := l_layerManager
        return this
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    isProcessorLayer_1(l_layerInterface) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    getLayerManager_0() {
        return this.f_layerManager
    }
    process_1(l_allBinaryLayerManager) {
        l_layerManager := this.getLayerManager_0()
        l_size := l_layerManager.getSize_0()
        l_index := 0
        jforN69933 := true
        while ((jforN69933 ? (jforN69933 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.processAt_3(l_allBinaryLayerManager, l_layerManager.getLayerAt_1(l_index), l_index)
        }
    }
}


