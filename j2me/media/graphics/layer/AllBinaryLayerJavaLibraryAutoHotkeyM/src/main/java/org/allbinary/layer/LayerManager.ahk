; Generated Code Do Not Modify
; package org.allbinary.layer

class LayerManager extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_systemWrapper := JNull
    f_tsUtil := JNull
    f_layerManagerLogging := JNull
    f_list := JNull
    f_anyType := JNull

    initFields_LayerManager() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_systemWrapper := ABSystemWrapper.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_anyType := SynchObject().jinit_SynchObject_0()
    }
    jinit_LayerManager_1(l_layerManagerLogging) {
        this.jinit_JObject_0()
        this.initFields_LayerManager()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_layerManagerLogging := l_layerManagerLogging
        return this
    }
    contains_1(l_layerInterface) {
        return this.f_list.contains_1(l_layerInterface)
    }
    update_1(l_layerInterface) {
        l_had := this.f_list.remove_1(l_layerInterface)
        if (l_had) {
            l_nextLayerInterface := JNull
            l_size := this.f_list.size_0()
            l_index := 0
            jforN71519 := true
            while ((jforN71519 ? (jforN71519 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_nextLayerInterface := this.f_list.get_1(l_index)
                if ((l_layerInterface.getZP_0() > l_nextLayerInterface.getZP_0())) {
                    this.f_list.addAt_2(l_index, l_layerInterface)
                    return
                }
            }
            this.f_list.add_1(l_layerInterface)
        }
    }
    insert_1(l_layerInterface) {
        l_nextLayerInterface := JNull
        l_size := this.f_list.size_0()
        l_index := 0
        jforN71922 := true
        while ((jforN71922 ? (jforN71922 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextLayerInterface := this.f_list.get_1(l_index)
            if ((l_layerInterface.getZP_0() > l_nextLayerInterface.getZP_0())) {
                this.appendAt_2(l_layerInterface, l_index)
                return
            }
        }
        this.append_1(l_layerInterface)
    }
    append_1(l_layerInterface) {
        this.f_layerManagerLogging.append_1(l_layerInterface)
        this.f_list.add_1(l_layerInterface)
    }
    appendAt_2(l_layerInterface, l_index) {
        this.f_layerManagerLogging.appendAt_2(l_layerInterface, l_index)
        this.f_list.addAt_2(l_index, l_layerInterface)
    }
    remove_1(l_layerInterface) {
        if (true) {
            this.f_layerManagerLogging.remove_1(l_layerInterface)
            l_result := this.f_list.remove_1(l_layerInterface)
            this.f_layerManagerLogging.removeResult_3(this, l_layerInterface, l_result)
        }
    }
    getLayerAt_1(l_index) {
        return this.f_list.f_objectArray[l_index + 1]
    }
    getSize_0() {
        return this.f_list.size_0()
    }
    cleanup_0() {
        if (true) {
            this.f_list.clear_0()
            this.f_layerManagerLogging.clear_0()
            this.f_tsUtil.gc_0()
            this.f_tsUtil.gc_0()
        }
    }
    paint_3(l_g, l_x, l_y) {
        if (true) {
            l_comp := JNull
            l_index := this.f_list.size_0()
            while ((((--l_index) >= 0))) {
                l_comp := this.f_list.f_objectArray[l_index + 1]
                if (((l_comp != JNull) && l_comp.isVisible_0())) {
                    l_comp.paint_1(l_g)
                }
            }
        }
    }
}


