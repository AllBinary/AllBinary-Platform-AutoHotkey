; Generated Code Do Not Modify
; package org.allbinary.layer

class BasicLayerProcessor extends JObject {
    f_logUtil := JNull
    f_list := JNull
    static f_NULL_LAYER_PROCESSOR := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicLayerProcessor")
            return
        BasicLayerProcessor.f_NULL_LAYER_PROCESSOR := BasicLayerProcessor().jinit_BasicLayerProcessor_0()
    }

    initFields_BasicLayerProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_BasicLayerProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_BasicLayerProcessor()
        return this
    }
    add_1(l_layerInterface) {
        if ((!this.f_list.contains_1(l_layerInterface))) {
            this.f_list.add_1(l_layerInterface)
        }
    }
    process_1(l_allBinaryLayerManager) {
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
    getList_0() {
        return this.f_list
    }
}


