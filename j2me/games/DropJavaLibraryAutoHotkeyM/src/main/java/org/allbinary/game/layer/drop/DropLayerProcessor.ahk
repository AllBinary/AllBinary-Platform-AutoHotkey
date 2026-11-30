; Generated Code Do Not Modify
; package org.allbinary.game.layer.drop

class DropLayerProcessor extends BasicLayerProcessor {
    static f_LAYER_PROCESSOR := JNull

    static __New() {
        if (this.Prototype.__Class != "DropLayerProcessor")
            return
        DropLayerProcessor.f_LAYER_PROCESSOR := DropLayerProcessor().jinit_DropLayerProcessor_0()
    }

    initFields_DropLayerProcessor() {
    }
    jinit_DropLayerProcessor_0() {
        this.jinit_BasicLayerProcessor_0()
        this.initFields_DropLayerProcessor()
        return this
    }
    static getInstance_0() {
        return DropLayerProcessor.f_LAYER_PROCESSOR
    }
    process_1(l_allBinaryLayerManager) {
        l_list := this.getList_0()
        l_size := l_list.size_0()
        l_layerInterface := JNull
        l_dropLayerInterface := JNull
        l_index := 0
        jforN70137 := true
        while ((jforN70137 ? (jforN70137 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_layerInterface := l_list.f_objectArray[l_index + 1]
            l_dropLayerInterface := l_layerInterface
            l_layerInterface := l_dropLayerInterface.getDroppedLayer_0()
            l_allBinaryLayerManager.append_1(l_layerInterface)
        }
        l_list.clear_0()
    }
}


