; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class CurrentlyPressedTouchButtonSingleton extends JObject {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CurrentlyPressedTouchButtonSingleton")
            return
        CurrentlyPressedTouchButtonSingleton.f_instance := CurrentlyPressedTouchButtonSingleton().jinit_CurrentlyPressedTouchButtonSingleton_0()
    }

    initFields_CurrentlyPressedTouchButtonSingleton() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return CurrentlyPressedTouchButtonSingleton.f_instance
    }
    jinit_CurrentlyPressedTouchButtonSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_CurrentlyPressedTouchButtonSingleton()
        return this
    }
    size_0() {
        return this.f_list.size_0()
    }
    removeAt_1(l_index) {
        return this.f_list.removeAt_1(l_index)
    }
    remove_1(l_touchButtonInput) {
        return this.f_list.remove_1(l_touchButtonInput)
    }
    get_1(l_index) {
        return this.f_list.f_objectArray[l_index + 1]
    }
    contains_1(l_touchButtonInput) {
        return this.f_list.contains_1(l_touchButtonInput)
    }
    add_1(l_touchButtonInput) {
        this.f_list.add_1(l_touchButtonInput)
    }
}


