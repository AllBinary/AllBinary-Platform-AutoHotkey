; Generated Code Do Not Modify
; package org.allbinary.game.layer

class LevelLayersFinder extends JObject {
    f_enumerationUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LevelLayersFinder")
            return
        LevelLayersFinder.f_instance := LevelLayersFinder().jinit_LevelLayersFinder_0()
    }

    initFields_LevelLayersFinder() {
        this.f_enumerationUtil := EnumerationUtil.getInstance_0()
    }

    jinit_LevelLayersFinder_0() {
        this.jinit_JObject_0()
        this.initFields_LevelLayersFinder()
        return this
    }
    static getInstance_0() {
        return LevelLayersFinder.f_instance
    }
    get_1(l_hashtable) {
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_enumeration := l_hashtable.keys_0()
        l_layerHashtableCanBeNull := JNull
        l_integerCanBeNull := JNull
        l_cachedIntegerCanBeNull := JNull
        while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
            l_layerHashtableCanBeNull := l_hashtable.get_1(this.f_enumerationUtil.nextElement_1(l_enumeration))
            l_integerCanBeNull := l_layerHashtableCanBeNull.get_1(Layer.f_ID)
            l_cachedIntegerCanBeNull := l_smallIntegerSingletonFactory.getAt_1(l_integerCanBeNull.intValue_0())
            if ((!l_list.contains_1(l_cachedIntegerCanBeNull))) {
                l_list.add_1(l_cachedIntegerCanBeNull)
            }
        }
        return l_list
    }
}


