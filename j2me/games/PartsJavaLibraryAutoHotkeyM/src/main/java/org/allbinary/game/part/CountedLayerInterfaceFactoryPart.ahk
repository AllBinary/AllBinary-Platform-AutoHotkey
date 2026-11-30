; Generated Code Do Not Modify
; package org.allbinary.game.part

class CountedLayerInterfaceFactoryPart extends JObject {
    static jinterfaces := " PartInterface UpdateMyFontInterface "
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_animationInterface := JNull
    f_total := 0
    f_totalString := JNull
    f_xOffset := 0
    f_countedPickedUpLayerInterfaceFactory := JNull
    f_primitiveLongUtil := JNull
    static f_NULL_COUNTED_LAYER_INTERFACE_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "CountedLayerInterfaceFactoryPart")
            return
        CountedLayerInterfaceFactoryPart.f_NULL_COUNTED_LAYER_INTERFACE_FACTORY := CountedLayerInterfaceFactoryPart().jinit_CountedLayerInterfaceFactoryPart_2(0, CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY)
    }

    initFields_CountedLayerInterfaceFactoryPart() {
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_animationInterface := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        this.f_totalString := NullUtil.getInstance_0().f_NULL_CHAR_ARRAY
        this.f_countedPickedUpLayerInterfaceFactory := CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY
    }
    jinit_CountedLayerInterfaceFactoryPart_2(l_total, l_countedPickedUpLayerInterfaceFactory) {
        this.jinit_JObject_0()
        this.initFields_CountedLayerInterfaceFactoryPart()
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(1000)
        this.init_2(l_total, l_countedPickedUpLayerInterfaceFactory)
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.setXOffset_1(JR.i32(l_font.charsWidth_3(this.f_totalString, 0, this.f_primitiveLongUtil.getCurrentTotalDigits_0()) + ((l_font.getSize_0() >> ((1) & 31)))))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    init_2(l_total, l_countedPickedUpLayerInterfaceFactory) {
        this.setCountedPickedUpLayerInterfaceFactory_1(l_countedPickedUpLayerInterfaceFactory)
        this.f_total := l_total
    }
    getInstance_4(l_hashtable, l_x, l_y, l_z) {
        if ((this.f_total > 0)) {
            this.setTotal_1(JR.i32(this.f_total - 1))
            return this.getCountedPickedUpLayerInterfaceFactory_0().getNextInstance_4(l_hashtable, l_x, l_y, l_z)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("No more left. Could use a listener to automatically remove"))
        }
    }
    getTotal_0() {
        return this.f_total
    }
    setTotal_1(l_total) {
        this.f_total := l_total
        this.f_totalString := this.f_primitiveLongUtil.getCharArray_1(l_total)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
    }
    paintThreed_1(l_graphics) {
    }
    getAnimationInterface_0() {
        return this.f_animationInterface
    }
    setAnimationInterface_1(l_animationInterface) {
        this.f_animationInterface := l_animationInterface
    }
    getXOffset_0() {
        return this.f_xOffset
    }
    setXOffset_1(l_totalStringWidth) {
        this.f_xOffset := l_totalStringWidth
    }
    getTotalString_0() {
        return this.f_totalString
    }
    getCountedPickedUpLayerInterfaceFactory_0() {
        return this.f_countedPickedUpLayerInterfaceFactory
    }
    setCountedPickedUpLayerInterfaceFactory_1(l_countedPickedUpLayerInterfaceFactory) {
        this.f_countedPickedUpLayerInterfaceFactory := l_countedPickedUpLayerInterfaceFactory
    }
}


