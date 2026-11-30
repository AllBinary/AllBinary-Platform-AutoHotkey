; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class Feature extends JObject {
    f_name := JNull
    static f_hashtable := JNull

    static __New() {
        if (this.Prototype.__Class != "Feature")
            return
        Feature.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }

    initFields_Feature() {
    }
    jinit_Feature_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_Feature()
        this.f_name := l_name
        Feature.add_2(l_name, this)
        ChangedGameFeatureListener.getInstance_0().add_1(this)
        return this
    }
    static getInstance_1(l_name) {
        return Feature.f_hashtable.get_1(l_name)
    }
    static add_2(l_name, l_gameFeature) {
        Feature.f_hashtable.put_2(l_name, l_gameFeature)
    }
    toString_0() {
        return this.getName_0()
    }
    getName_0() {
        return this.f_name
    }
}


