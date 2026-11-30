; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class AbstractArrayListPool extends JObject {
    static jinterfaces := " PoolInterface "
    f_commonStrings := JNull
    f_buffers := JNull
    f_cacheableInterfaceFactoryInterface := JNull

    initFields_AbstractArrayListPool() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_buffers := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_AbstractArrayListPool_1(l_cacheableInterfaceFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_AbstractArrayListPool()
        this.f_cacheableInterfaceFactoryInterface := l_cacheableInterfaceFactoryInterface
        return this
    }
    clear_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    remove_1(l_key) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    add_1(l_cacheableInterface) {
        this.f_buffers.add_1(l_cacheableInterface)
    }
    addArray_1(l_cacheableInterfaces) {
        l_index := 0
        jforN67349 := true
        while ((jforN67349 ? (jforN67349 := false, true) : (l_index++, true)) && ((l_index < l_cacheableInterfaces.Length))) {
            this.f_buffers.add_1(l_cacheableInterfaces[l_index + 1])
        }
    }
}


