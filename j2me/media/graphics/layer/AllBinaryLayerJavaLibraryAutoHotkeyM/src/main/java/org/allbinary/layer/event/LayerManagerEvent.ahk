; Generated Code Do Not Modify
; package org.allbinary.layer.event

class LayerManagerEvent extends AllBinaryEventObject {
    f_layerInterface := JNull
    f_crud := JNull

    initFields_LayerManagerEvent() {
        this.f_layerInterface := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
    }
    jinit_LayerManagerEvent_2(l_layerManager, l_crud) {
        this.jinit_AllBinaryEventObject_1(l_layerManager)
        this.initFields_LayerManagerEvent()
        this.f_crud := l_crud
        return this
    }
    getLayerInterface_0() {
        return this.f_layerInterface
    }
    setLayerInterface_1(l_layerInterface) {
        this.f_layerInterface := l_layerInterface
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("LayerManagerEvent: `n")
        l_stringBuffer.append_1("LayerInterface: ")
        l_stringBuffer.append_1(this.getLayerInterface_0().toString_0())
        l_stringBuffer.append_1("`nCRUD: ")
        l_stringBuffer.append_1(this.f_crud)
        return l_stringBuffer.toString_0()
    }
}


