; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class BasicGeographicMapExtractedPathsCacheFactory extends BaseBasicArrayListCache {
    f_maxConcurrentPaths := 0
    f_maxPaths := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicGeographicMapExtractedPathsCacheFactory")
            return
        BasicGeographicMapExtractedPathsCacheFactory.f_instance := BasicGeographicMapExtractedPathsCacheFactory().jinit_BasicGeographicMapExtractedPathsCacheFactory_0()
    }

    initFields_BasicGeographicMapExtractedPathsCacheFactory() {
    }
    static getInstance_0() {
        return BasicGeographicMapExtractedPathsCacheFactory.f_instance
    }
    jinit_BasicGeographicMapExtractedPathsCacheFactory_0() {
        this.jinit_BaseBasicArrayListCache_0()
        this.initFields_BasicGeographicMapExtractedPathsCacheFactory()
        return this
    }
    init_2(l_maxConcurrentPaths, l_maxPaths) {
        if ((l_maxConcurrentPaths != this.f_maxConcurrentPaths)) {
            l_index := l_maxConcurrentPaths
            jforN66646 := true
            while ((jforN66646 ? (jforN66646 := false, true) : (l_index--, true)) && ((l_index >= this.f_maxConcurrentPaths))) {
                this.f_list.add_1(BasicArrayListS().jinit_BasicArrayListS_1(l_maxPaths))
            }
            this.f_maxConcurrentPaths := l_maxConcurrentPaths
        }
        this.f_maxPaths := l_maxPaths
    }
    getPaths_0() {
        if ((this.f_list.size_0() > 0)) {
            return this.f_list.removeAt_1(0)
        } else {
            return BasicArrayListS().jinit_BasicArrayListS_1(this.f_maxPaths)
        }
    }
    release_1(l_list) {
        l_index := JR.i32(l_list.size_0() - 1)
        jforN67043 := true
        while ((jforN67043 ? (jforN67043 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            BasicGeographicMapExtractedPathCacheFactory.getInstance_0().release_1(l_list.get_1(l_index))
        }
        l_list.clear_0()
        this.f_list.add_1(l_list)
    }
}


