; Generated Code Do Not Modify
; package org.allbinary.game.ai

class BasicAI extends ArtificialIntelligence {
    static jinterfaces := " GameKeyEventSourceInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_gameKeyEventFactory := JNull
    f_ownerLayerInterface := JNull
    f_gameInput := JNull
    f_lastKey := 0
    static f_AI_VISITOR := JNull
    static f_ID := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicAI")
            return
        BasicAI.f_AI_VISITOR := SmallIntegerSingletonFactory.getInstance_0().getAt_1(2)
        BasicAI.f_ID := SmallIntegerSingletonFactory.getInstance_0().getAt_1(1)
    }

    initFields_BasicAI() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        this.f_lastKey := JR.i32(-(1))
    }
    jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput) {
        this.jinit_ArtificialIntelligence_0()
        this.initFields_BasicAI()
        this.f_ownerLayerInterface := l_ownerLayerInterface
        this.f_gameInput := l_gameInput
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    processKeyAI_1(l_key) {
        if ((l_key != JR.i32(-(1)))) {
            this.f_gameInput.add_1(this.f_gameKeyEventFactory.getInstanceForKey_2(this, l_key))
        }
    }
    setLastKey_1(l_lastKey) {
        this.f_lastKey := l_lastKey
    }
    getLastKey_0() {
        return this.f_lastKey
    }
    getOwnerLayerInterface_0() {
        return this.f_ownerLayerInterface
    }
    getGameInput_0() {
        return this.f_gameInput
    }
    getName_0() {
        return JR.getClass(this).getName_0()
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1(this.getName_0())
        l_stringBuffer.append_1(" LastKey: ")
        l_stringBuffer.append_1(CanvasUtil.getKeyName_1(this.getLastKey_0()))
        return l_stringBuffer.toString_0()
    }
    getSourceId_0() {
        return 1
    }
}


