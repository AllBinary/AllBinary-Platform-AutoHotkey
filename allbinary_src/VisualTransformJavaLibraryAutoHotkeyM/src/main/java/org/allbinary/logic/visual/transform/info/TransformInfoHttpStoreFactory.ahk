; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoHttpStoreFactory extends JObject {
    static jinterfaces := " TransformInfoFactoryInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoHttpStoreFactory")
            return
        TransformInfoHttpStoreFactory.f_instance := TransformInfoHttpStoreFactory().jinit_TransformInfoHttpStoreFactory_0()
    }

    initFields_TransformInfoHttpStoreFactory() {
    }
    static getInstance_0() {
        return TransformInfoHttpStoreFactory.f_instance
    }
    jinit_TransformInfoHttpStoreFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoHttpStoreFactory()
        return this
    }
    getInstance_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext) {
        return TransformInfoHttpStore().jinit_TransformInfoHttpStore_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext)
    }
}


