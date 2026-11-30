; Generated Code Do Not Modify
; package org.allbinary.game.combat.destroy

class DestroyedLayerProcessor extends BasicLayerProcessor {
    static f_DESTROYED_LAYER_PROCESSOR := JNull

    static __New() {
        if (this.Prototype.__Class != "DestroyedLayerProcessor")
            return
        DestroyedLayerProcessor.f_DESTROYED_LAYER_PROCESSOR := BasicLayerProcessor.f_NULL_LAYER_PROCESSOR
    }

    initFields_DestroyedLayerProcessor() {
    }
    jinit_DestroyedLayerProcessor_0() {
        this.jinit_BasicLayerProcessor_0()
        this.initFields_DestroyedLayerProcessor()
        return this
    }
    static init_0() {
        DestroyedLayerProcessor.f_DESTROYED_LAYER_PROCESSOR := DestroyedLayerProcessor().jinit_DestroyedLayerProcessor_0()
    }
    static getInstance_0() {
        return DestroyedLayerProcessor.f_DESTROYED_LAYER_PROCESSOR
    }
    process_1(l_allBinaryLayerManager) {
        l_list := this.getList_0()
        l_size := l_list.size_0()
        l_destroyedEventHandler := DestroyedEventHandler.getInstance_0()
        l_destroyEventCircularStaticPool := DestroyEventCircularStaticPool.getInstance_0()
        l_destroyedEvent := JNull
        l_layerInterface := JNull
        l_index := 0
        jforN74053 := true
        while ((jforN74053 ? (jforN74053 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_layerInterfaceCanBeNull := l_list.f_objectArray[l_index + 1]
            if ((l_layerInterfaceCanBeNull != JNull)) {
                l_layerInterface := l_layerInterfaceCanBeNull
                l_allBinaryLayerManager.remove_1(l_layerInterface)
                l_destroyedEvent := l_destroyEventCircularStaticPool.getInstanceForLayer_1(l_layerInterface)
                l_destroyedEventHandler.fireEvent_1(l_destroyedEvent)
            } else {
                l_commonStrings := CommonStrings.getInstance_0()
            }
        }
        l_list.clear_0()
    }
}


