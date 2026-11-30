; Generated Code Do Not Modify
; package org.allbinary.layer

class AllBinaryLayerManager extends LayerManager {
    f_layerManagerEventHandler := JNull
    f_createLayerManagerEvent := JNull
    f_deleteLayerManagerEvent := JNull
    f_basicLayerProcessorArray := JNull

    initFields_AllBinaryLayerManager() {
        this.f_layerManagerEventHandler := LayerManagerEventHandler.getInstance_0()
        this.f_createLayerManagerEvent := LayerManagerEvent().jinit_LayerManagerEvent_2(this, this.f_layerManagerEventHandler.f_CREATE)
        this.f_deleteLayerManagerEvent := LayerManagerEvent().jinit_LayerManagerEvent_2(this, this.f_layerManagerEventHandler.f_DELETE)
        this.f_basicLayerProcessorArray := JR.newArray(0, JNull)
    }
    jinit_AllBinaryLayerManager_0() {
        this.jinit_LayerManager_1(LayerManagerNoDebug.getInstance_0())
        this.initFields_AllBinaryLayerManager()
        return this
    }
    getLayerProcessorArray_0() {
        return this.f_basicLayerProcessorArray
    }
    setLayerProcessorArray_1(l_layerProcessorArray) {
        this.f_basicLayerProcessorArray := l_layerProcessorArray
    }
    log_0() {
        l_size := this.f_basicLayerProcessorArray.Length
        l_index := 0
        jforN70015 := true
        while ((jforN70015 ? (jforN70015 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_layerProcessorInterface := this.f_basicLayerProcessorArray[l_index + 1]
        }
    }
    append_1(l_layerInterface) {
        if ((!this.contains_1(l_layerInterface))) {
            this.appendProcessors_1(l_layerInterface)
            super.append_1(l_layerInterface)
        }
    }
    appendAt_2(l_layerInterface, l_index) {
        if ((!this.contains_1(l_layerInterface))) {
            this.appendProcessors_1(l_layerInterface)
            super.appendAt_2(l_layerInterface, l_index)
        }
    }
    appendProcessors_1(l_layerInterface) {
        this.f_createLayerManagerEvent.setLayerInterface_1(l_layerInterface)
        this.f_layerManagerEventHandler.fireEvent_1(this.f_createLayerManagerEvent)
        l_layerProcessorInterface := JNull
        l_index := this.f_basicLayerProcessorArray.Length
        while ((((--l_index) >= 0))) {
            l_layerProcessorInterface := this.f_basicLayerProcessorArray[l_index + 1]
            if (l_layerProcessorInterface.isProcessorLayer_1(l_layerInterface)) {
                l_layerProcessorInterface.getLayerManager_0().append_1(l_layerInterface)
            }
        }
    }
    remove_1(l_layerInterface) {
        this.f_deleteLayerManagerEvent.setLayerInterface_1(l_layerInterface)
        this.f_layerManagerEventHandler.fireDeleteEvent_1(this.f_deleteLayerManagerEvent)
        l_layerProcessorInterface := JNull
        l_index := this.f_basicLayerProcessorArray.Length
        while ((((--l_index) >= 0))) {
            l_layerProcessorInterface := this.f_basicLayerProcessorArray[l_index + 1]
            l_layerProcessorInterface.getLayerManager_0().remove_1(l_layerInterface)
        }
        super.remove_1(l_layerInterface)
    }
    process_0() {
        l_layerProcessorInterface := JNull
        l_size := this.f_basicLayerProcessorArray.Length
        l_index := 0
        jforN71329 := true
        while ((jforN71329 ? (jforN71329 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_layerProcessorInterface := this.f_basicLayerProcessorArray[l_index + 1]
            l_layerProcessorInterface.process_1(this)
        }
    }
    cleanup_0() {
        l_layerProcessorInterface := JNull
        l_size := this.f_basicLayerProcessorArray.Length
        l_index := 0
        jforN71587 := true
        while ((jforN71587 ? (jforN71587 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_layerProcessorInterface := this.f_basicLayerProcessorArray[l_index + 1]
            l_layerProcessorInterface.getLayerManager_0().cleanup_0()
        }
        super.cleanup_0()
    }
}


