; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameInput extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_gameKeyEventList := JNull
    f_removalGameKeyEventList := JNull
    f_isRemoveDuplicateKeyPresses := false

    initFields_GameInput() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_GameInput_2(l_gameKeyEventList, l_removalGameKeyEventList) {
        this.jinit_JObject_0()
        this.initFields_GameInput()
        this.f_gameKeyEventList := l_gameKeyEventList
        this.f_removalGameKeyEventList := l_removalGameKeyEventList
        this.f_isRemoveDuplicateKeyPresses := Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_REMOVE_DUPLICATE_KEY_PRESSES)
        return this
    }
    add_1(l_gameKeyEvent) {
        if ((this.f_isRemoveDuplicateKeyPresses && this.f_gameKeyEventList.contains_1(l_gameKeyEvent))) {
            return
        }
        if ((l_gameKeyEvent != JNull)) {
            this.f_gameKeyEventList.add_1(l_gameKeyEvent)
        } else {
            this.f_logUtil.putF_3("Danger Passed Null GameKeyEvent", this, this.f_commonStrings.f_ADD)
        }
    }
    addForRemoval_1(l_gameKeyEvent) {
        this.f_removalGameKeyEventList.add_1(l_gameKeyEvent)
    }
    isForRemoval_1(l_gameKeyEvent) {
        return this.f_removalGameKeyEventList.contains_1(l_gameKeyEvent)
    }
    clear_0() {
        this.f_gameKeyEventList.clear_0()
    }
    removeNonAIInputGameKeyEvents_0() {
        l_list := this.f_gameKeyEventList
        l_gameKeyEvent := JNull
        l_index := l_list.size_0()
        while ((((--l_index) >= 0))) {
            l_gameKeyEvent := l_list.f_objectArray[l_index + 1]
            if ((l_gameKeyEvent.getSourceId_0() != 1)) {
                l_list.removeAt_1(l_index)
            }
        }
    }
    update_0() {
        l_removeList := this.f_removalGameKeyEventList
        l_list := this.f_gameKeyEventList
        l_size := l_removeList.size_0()
        l_index := 0
        jforN69399 := true
        while ((jforN69399 ? (jforN69399 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_removeList.f_objectArray[l_index + 1]
            l_index2 := l_list.size_0()
            while ((((--l_index2) >= 0))) {
                if ((JR.eq(l_list.f_objectArray[l_index2 + 1], l_anyType))) {
                    l_list.removeAt_1(l_index2)
                }
            }
        }
        l_removeList.clear_0()
    }
    getRemovalGameKeyEventList_0() {
        return this.f_removalGameKeyEventList
    }
    getGameKeyEventList_0() {
        return this.f_gameKeyEventList
    }
}


