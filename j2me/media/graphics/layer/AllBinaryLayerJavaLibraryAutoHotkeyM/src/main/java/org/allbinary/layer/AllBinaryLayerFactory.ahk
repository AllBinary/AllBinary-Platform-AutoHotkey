; Generated Code Do Not Modify
; package org.allbinary.layer

class AllBinaryLayerFactory extends JObject {
    static jinterfaces := " AllBinaryLayerFactoryInterface "
    f_rectangle := JNull

    initFields_AllBinaryLayerFactory() {
    }
    jinit_AllBinaryLayerFactory_1(l_rectangle) {
        this.jinit_JObject_0()
        this.initFields_AllBinaryLayerFactory()
        this.f_rectangle := l_rectangle
        return this
    }
    getInstance_0() {
        return AllBinaryLayer().jinit_AllBinaryLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, this.f_rectangle, ViewPosition.getInstanceD_0())
    }
}


