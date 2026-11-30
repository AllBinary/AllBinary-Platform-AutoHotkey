; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonFactory extends JObject {
    f_LIST_4 := JNull
    f_list_0 := JNull
    f_savedList := JNull
    f_saved := false
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonFactory")
            return
        TouchButtonFactory.f_SINGLETON := TouchButtonFactory().jinit_TouchButtonFactory_0()
    }

    initFields_TouchButtonFactory() {
        this.f_LIST_4 := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        this.f_list_0 := this.f_LIST_4
        this.f_savedList := this.f_LIST_4
        this.f_saved := false
    }
    static getInstance_0() {
        return TouchButtonFactory.f_SINGLETON
    }
    jinit_TouchButtonFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchButtonFactory()
        return this
    }
    defaultList_0() {
        this.f_list_0 := this.f_LIST_4
        this.toggle_2(false, this.f_LIST_4)
    }
    toggle_2(l_save, l_list) {
        if ((!JR.eq(l_list, BasicArrayListUtil.getInstance_0().getImmutableInstance_0()))) {
            this.f_savedList := l_list
            if ((!this.f_saved)) {
                this.f_list_0 := this.f_savedList
            }
        } else {
            if (l_save) {
                if ((!this.f_saved)) {
                    this.f_saved := true
                    this.f_savedList := this.f_list_0
                    this.f_list_0 := this.f_LIST_4
                } else {
                }
            } else {
                this.f_list_0 := this.f_savedList
                this.f_saved := false
            }
        }
    }
    setList_1(l_list) {
        if ((l_list == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("Null List"))
        }
        this.f_list_0 := l_list
    }
    getList_0() {
        return this.f_list_0
    }
}


