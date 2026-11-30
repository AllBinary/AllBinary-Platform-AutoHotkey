; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class BasicGeographicMapExtractedPathCacheFactory extends BaseBasicArrayListCache {
    f_maxConcurrentPaths := 0
    f_maxPaths := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicGeographicMapExtractedPathCacheFactory")
            return
        BasicGeographicMapExtractedPathCacheFactory.f_instance := BasicGeographicMapExtractedPathCacheFactory().jinit_BasicGeographicMapExtractedPathCacheFactory_0()
    }

    initFields_BasicGeographicMapExtractedPathCacheFactory() {
    }
    static getInstance_0() {
        return BasicGeographicMapExtractedPathCacheFactory.f_instance
    }
    jinit_BasicGeographicMapExtractedPathCacheFactory_0() {
        this.jinit_BaseBasicArrayListCache_0()
        this.initFields_BasicGeographicMapExtractedPathCacheFactory()
        return this
    }
    init_2(l_maxConcurrentPaths, l_maxPaths) {
        if ((l_maxConcurrentPaths != this.f_maxConcurrentPaths)) {
            l_index := l_maxConcurrentPaths
            jforN66596 := true
            while ((jforN66596 ? (jforN66596 := false, true) : (l_index--, true)) && ((l_index >= this.f_maxConcurrentPaths))) {
                this.f_list.add_1(BasicArrayListS().jinit_BasicArrayListS_1(l_maxPaths))
            }
            this.f_maxConcurrentPaths := l_maxConcurrentPaths
        }
        this.f_maxPaths := l_maxPaths
    }
    getPath_0() {
        if ((this.f_list.size_0() > 0)) {
            return this.f_list.removeAt_1(0)
        } else {
            return BasicArrayListS().jinit_BasicArrayListS_1(this.f_maxPaths)
        }
    }
    release_1(l_list) {
        l_list.clear_0()
        this.f_list.add_1(l_list)
    }
}


