; Generated Code Do Not Modify
; package org.allbinary.layer

class LayerInterfaceFactory extends JObject {
    f_logUtil := JNull
    f_list := JNull
    f_HASHTABLE_LABEL := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerInterfaceFactory")
            return
        LayerInterfaceFactory.f_SINGLETON := LayerInterfaceFactory().jinit_LayerInterfaceFactory_0()
    }

    initFields_LayerInterfaceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_list := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        this.f_HASHTABLE_LABEL := "Hashtable: "
    }

    jinit_LayerInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LayerInterfaceFactory()
        return this
    }
    static getInstance_0() {
        return LayerInterfaceFactory.f_SINGLETON
    }
    init_0() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    getNexInstance_4(l_hashtable, l_x, l_y, l_z) {
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_HASHTABLE_LABEL).append_1(StringUtil.getInstance_0().toString_1(l_hashtable)).toString_0(), this, l_commonStrings.f_GET_INSTANCE)
        l_typeInteger := l_hashtable.get_1(Layer.f_ID)
        l_layerInterfaceFactoryInterface := this.f_list.f_objectArray[JR.i32(l_typeInteger.intValue_0() - 1) + 1]
        return l_layerInterfaceFactoryInterface.getNextInstance_4(l_hashtable, l_x, l_y, l_z)
    }
    add_1(l_layerInterfaceFactoryInterface) {
        this.f_list.add_1(l_layerInterfaceFactoryInterface)
    }
}


