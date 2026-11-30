; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class BasicColorCacheFactory extends JObject {
    f_hashtable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicColorCacheFactory")
            return
        BasicColorCacheFactory.f_instance := BasicColorCacheFactory().jinit_BasicColorCacheFactory_0()
    }

    initFields_BasicColorCacheFactory() {
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }
    static getInstance_0() {
        return BasicColorCacheFactory.f_instance
    }
    jinit_BasicColorCacheFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicColorCacheFactory()
        return this
    }
    add_1(l_basicDefaultColor) {
        this.f_hashtable.put_2(l_basicDefaultColor.intValue_0(), l_basicDefaultColor)
    }
    getAndOrCreate_1(l_integer) {
        l_basicColor := this.f_hashtable.get_1(l_integer)
        if ((l_basicColor == JNull)) {
            l_basicColor := BasicColorFactory.getInstance_0().createInstance_1(l_integer.intValue_0())
            this.f_hashtable.put_2(l_integer, l_basicColor)
        }
        return l_basicColor
    }
}


