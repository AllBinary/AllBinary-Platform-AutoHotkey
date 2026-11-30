; Generated Code Do Not Modify
; package org.allbinary.game.tracking

class TrackingEvent extends AllBinaryEventObject {
    f_layerInterface := JNull

    initFields_TrackingEvent() {
        this.f_layerInterface := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
    }
    jinit_TrackingEvent_1(l_allBinaryLayerInterface) {
        this.jinit_AllBinaryEventObject_1(l_allBinaryLayerInterface)
        this.initFields_TrackingEvent()
        if ((!JR.eq(l_allBinaryLayerInterface, TrackingEventHandler.getInstance_0()))) {
            this.setLayerInterface_1(l_allBinaryLayerInterface)
        }
        return this
    }
    init_1(l_anyType) {
        this.setSource_1(l_anyType)
    }
    getLayerInterface_0() {
        return this.f_layerInterface
    }
    setLayerInterface_1(l_layerInterface) {
        this.f_layerInterface := l_layerInterface
    }
    setLayerInterfaceForCircularStaticPool_1(l_layerInterface) {
        this.f_layerInterface := l_layerInterface
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("TrackingEvent: `n")
        l_stringBuffer.append_1("LayerInterface: ")
        l_stringBuffer.append_1(this.f_layerInterface.toString_0())
        return l_stringBuffer.toString_0()
    }
}


