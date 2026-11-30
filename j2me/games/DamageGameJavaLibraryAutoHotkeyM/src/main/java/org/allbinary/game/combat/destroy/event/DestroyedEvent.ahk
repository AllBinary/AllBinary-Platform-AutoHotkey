; Generated Code Do Not Modify
; package org.allbinary.game.combat.destroy.event

class DestroyedEvent extends AllBinaryEventObject {
    f_allBinaryGameCanvas := JNull
    f_allBinaryLayerInterface := JNull

    initFields_DestroyedEvent() {
        this.f_allBinaryGameCanvas := NullGameCanvas.getInstance_0()
        this.f_allBinaryLayerInterface := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
    }
    jinit_DestroyedEvent_1(l_combatGameCanvas) {
        this.jinit_AllBinaryEventObject_1(DestroyedEventHandler.getInstance_0())
        this.initFields_DestroyedEvent()
        this.setAllBinaryGameCanvas_1(l_combatGameCanvas)
        return this
    }
    getAllBinaryGameCanvas_0() {
        return this.f_allBinaryGameCanvas
    }
    getLayerInterface_0() {
        return this.f_allBinaryLayerInterface
    }
    setAllBinaryGameCanvas_1(l_allBinaryGameCanvas) {
        this.f_allBinaryGameCanvas := l_allBinaryGameCanvas
    }
    setLayerInterfaceForCircularStaticPool_1(l_allBinaryLayerInterface) {
        this.f_allBinaryLayerInterface := l_allBinaryLayerInterface
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("DestroyedEvent: `n")
        l_stringBuffer.append_1("AllBinaryLayerInterface: ")
        l_stringBuffer.append_1(this.f_allBinaryLayerInterface.toString_0())
        l_stringBuffer.append_1("`nAllBinaryGameCanvas: ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.getAllBinaryGameCanvas_0()))
        return l_stringBuffer.toString_0()
    }
}


