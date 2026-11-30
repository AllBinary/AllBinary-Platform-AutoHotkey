; Generated Code Do Not Modify
; package org.allbinary.game.ai

class ArtificialIntelligenceInterfaceFactoryInterfaceFactory extends JObject {
    f_list := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "ArtificialIntelligenceInterfaceFactoryInterfaceFactory")
            return
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory.f_SINGLETON := ArtificialIntelligenceInterfaceFactoryInterfaceFactory().jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0()
    }

    initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory() {
        this.f_list := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    }

    jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
        return this
    }
    clear_0() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return ArtificialIntelligenceInterfaceFactoryInterfaceFactory.f_SINGLETON
    }
    getInstanceFromCollection_1(l_hashtable) {
        l_typeInteger := l_hashtable.get_1(BasicAI.f_ID)
        l_type := l_typeInteger.intValue_0()
        l_artificialIntelligenceInterfaceFactoryInterface := this.f_list.f_objectArray[JR.i32(l_type - 1) + 1]
        return l_artificialIntelligenceInterfaceFactoryInterface
    }
    add_1(l_artificialIntelligenceInterfaceFactoryInterface) {
        this.f_list.add_1(l_artificialIntelligenceInterfaceFactoryInterface)
    }
}


