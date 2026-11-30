; Generated Code Do Not Modify
; package org.allbinary.game.part

class MakeCountedPartsSingletonArrayFactory extends JObject {
    f_logUtil := JNull
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MakeCountedPartsSingletonArrayFactory")
            return
        MakeCountedPartsSingletonArrayFactory.f_instance := MakeCountedPartsSingletonArrayFactory().jinit_MakeCountedPartsSingletonArrayFactory_0()
    }

    initFields_MakeCountedPartsSingletonArrayFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_list := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    }

    jinit_MakeCountedPartsSingletonArrayFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MakeCountedPartsSingletonArrayFactory()
        return this
    }
    static getInstance_0() {
        return MakeCountedPartsSingletonArrayFactory.f_instance
    }
    getUpdated_1(l_partInterfaceArray) {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_index := 0
        jforN69599 := true
        while ((jforN69599 ? (jforN69599 := false, true) : (l_index++, true)) && ((l_index < l_partInterfaceArray.Length))) {
            this.f_list.add_1(l_partInterfaceArray[l_index + 1])
        }
        l_countedBasicArrayList := CountedPickedUpLayerInterfaceFactoryPool.getInstance_0().getList_0()
        l_layerInterfaceFactoryInterface := JNull
        l_size := l_countedBasicArrayList.size_0()
        l_index := 0
        jforN69851 := true
        while ((jforN69851 ? (jforN69851 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_layerInterfaceFactoryInterface := l_countedBasicArrayList.f_objectArray[l_index + 1]
            this.f_list.add_1(CountedLayerInterfaceFactoryPart().jinit_CountedLayerInterfaceFactoryPart_2(0, l_layerInterfaceFactoryInterface))
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Total Parts: ")
        l_stringBuffer.appendint_1(this.f_list.size_0())
        l_stringBuffer.append_1(" Counted: ")
        l_stringBuffer.appendint_1(l_countedBasicArrayList.size_0())
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_commonStrings.f_GET_INSTANCE)
        l_newPartInterfaceArray := JR.newArray(this.f_list.size_0(), JNull)
        l_newSize := l_newPartInterfaceArray.Length
        l_index := 0
        jforN70454 := true
        while ((jforN70454 ? (jforN70454 := false, true) : (l_index++, true)) && ((l_index < l_newSize))) {
            l_newPartInterfaceArray[l_index + 1] := this.f_list.get_1(l_index)
        }
        return l_newPartInterfaceArray
    }
}


