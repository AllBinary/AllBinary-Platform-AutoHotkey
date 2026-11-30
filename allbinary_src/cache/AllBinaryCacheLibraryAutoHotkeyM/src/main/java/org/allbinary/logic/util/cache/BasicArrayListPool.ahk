; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class BasicArrayListPool extends AbstractArrayListPool {

    initFields_BasicArrayListPool() {
    }
    jinit_BasicArrayListPool_1(l_cacheableInterfaceFactoryInterface) {
        this.jinit_AbstractArrayListPool_1(l_cacheableInterfaceFactoryInterface)
        this.initFields_BasicArrayListPool()
        return this
    }
    clear_0() {
        this.f_buffers.clear_0()
    }
    remove_1(l_key) {
        l_size := this.f_buffers.size_0()
        if ((l_size > 0)) {
            return this.f_buffers.removeAt_1(JR.i32(l_size - 1))
        } else {
            return this.f_cacheableInterfaceFactoryInterface.getInstance_1(l_key)
        }
    }
    addAll_1(l_usedList) {
        l_index := l_usedList.size_0()
        while ((((--l_index) >= 0))) {
            l_anyType := l_usedList.f_objectArray[l_index + 1]
            this.add_1(l_anyType)
        }
        l_usedList.clear_0()
    }
    releaseUsedBackToPool_1(l_usedList) {
        l_index := l_usedList.size_0()
        while ((((--l_index) >= 0))) {
            l_list := l_usedList.f_objectArray[l_index + 1]
            if ((l_list.size_0() == 0)) {
                l_usedList.removeAt_1(l_index)
                this.add_1(l_list)
            }
        }
    }
}


