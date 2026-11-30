; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSLayerEvent extends AllBinaryEventObject {
    f_rtsLayer := JNull

    initFields_RTSLayerEvent() {
        this.f_rtsLayer := NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER
    }
    jinit_RTSLayerEvent_1(l_rtsLayer) {
        this.jinit_AllBinaryEventObject_1(l_rtsLayer)
        this.initFields_RTSLayerEvent()
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("RTSLayerEvent: `n")
        l_stringBuffer.append_1("RTSLayer: ")
        l_stringBuffer.append_1(this.getRtsLayer_0().toString_0())
        return l_stringBuffer.toString_0()
    }
    getRtsLayer_0() {
        return this.f_rtsLayer
    }
    setRtsLayer_1(l_rtsLayer) {
        this.f_rtsLayer := l_rtsLayer
    }
}


