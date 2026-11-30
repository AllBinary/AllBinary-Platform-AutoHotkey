; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class BasicArrayListResetablePool extends AbstractArrayListPool {

    initFields_BasicArrayListResetablePool() {
    }
    jinit_BasicArrayListResetablePool_1(l_cacheableInterfaceFactoryInterface) {
        this.jinit_AbstractArrayListPool_1(l_cacheableInterfaceFactoryInterface)
        this.initFields_BasicArrayListResetablePool()
        return this
    }
    clear_0() {
    }
    remove_1(l_key) {
        l_size := this.f_buffers.size_0()
        if ((l_size > 0)) {
            return this.f_buffers.removeAt_1(JR.i32(l_size - 1))
        } else {
            return this.f_cacheableInterfaceFactoryInterface.getInstance_1(l_key)
        }
    }
}


