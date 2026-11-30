; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathCacheFactory extends JObject {
    f_basicArrayListUtil := JNull
    f_hashtable := JNull
    static f_pathFactory := JNull

    static __New() {
        if (this.Prototype.__Class != "PathCacheFactory")
            return
        PathCacheFactory.f_pathFactory := PathCacheFactory().jinit_PathCacheFactory_0()
    }

    initFields_PathCacheFactory() {
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }
    jinit_PathCacheFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PathCacheFactory()
        return this
    }
    static getInstance_0() {
        return PathCacheFactory.f_pathFactory
    }
    getSize_0() {
        return this.f_hashtable.size_0()
    }
    add_2(l_pathId, l_list) {
        this.f_hashtable.put_2(l_pathId, l_list)
    }
    remove_1(l_pathId) {
        this.f_hashtable.remove_1(l_pathId)
    }
    removeAll_0() {
        this.f_hashtable.clear_0()
        if ((this.f_hashtable.size_0() > 0)) {
            throw JR.throwable(Exception().jinit_Exception_1("Did not clear"))
        }
    }
    getOrCreate_1(l_pathIdInteger) {
        l_listCanBeNull := this.f_hashtable.get_1(l_pathIdInteger)
        if ((l_listCanBeNull == JNull)) {
            l_listCanBeNull := this.f_basicArrayListUtil.getImmutableInstance_0()
        }
        return l_listCanBeNull
    }
}


