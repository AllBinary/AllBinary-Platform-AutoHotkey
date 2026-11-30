; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class IndexedBasicArrayListCache extends BaseBasicArrayListCache {
    static jinterfaces := " CacheInterface "
    f_commonStrings := JNull
    f_size := 0
    f_index := 0

    initFields_IndexedBasicArrayListCache() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_size := 0
        this.f_index := 0
    }
    static createCache_1(l_size) {
        l_indexedBasicArrayListCache := IndexedBasicArrayListCache().jinit_IndexedBasicArrayListCache_0()
        l_indexedBasicArrayListCache.init_1(l_size)
        return l_indexedBasicArrayListCache
    }
    jinit_IndexedBasicArrayListCache_0() {
        this.jinit_BaseBasicArrayListCache_0()
        this.initFields_IndexedBasicArrayListCache()
        return this
    }
    init_1(l_size) {
        if ((this.f_size < l_size)) {
            this.f_list.ensureCapacity_1(l_size)
            l_index := JR.i32(l_size - 1)
            jforN67163 := true
            while ((jforN67163 ? (jforN67163 := false, true) : (l_index--, true)) && ((l_index >= this.f_size))) {
                this.addDefault_0()
            }
            this.f_size := l_size
        }
    }
    getAt_1(l_index) {
        return this.f_list.f_objectArray[l_index + 1]
    }
    addDefault_0() {
    }
    addObject_1(l_anyType) {
        this.f_list.add_1(l_anyType)
    }
    add_1(l_cacheableInterface) {
        this.f_list.add_1(l_cacheableInterface)
    }
    addArray_1(l_cacheableInterfaces) {
        throw JR.throwable(Exception().jinit_Exception_1("No Imple"))
    }
    clear_0() {
        this.f_index := 0
    }
}


