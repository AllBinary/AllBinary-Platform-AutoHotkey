; Generated Code Do Not Modify
; package org.allbinary.game.layer.identification

class GroupLayerManagerListener extends LayerManagerEventListener {
    f_logUtil := JNull
    f_list := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "GroupLayerManagerListener")
            return
        GroupLayerManagerListener.f_SINGLETON := GroupLayerManagerListener().jinit_GroupLayerManagerListener_0()
    }

    initFields_GroupLayerManagerListener() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return GroupLayerManagerListener.f_SINGLETON
    }
    jinit_GroupLayerManagerListener_0() {
        this.jinit_LayerManagerEventListener_0()
        this.initFields_GroupLayerManagerListener()
        LayerManagerEventHandler.getInstance_0().addListener_1(this)
        return this
    }
    clear_0() {
        l_groupList := JNull
        l_size := this.f_list.size_0()
        l_index := JR.i32(l_size - 1)
        jforN71363 := true
        while ((jforN71363 ? (jforN71363 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_groupList := this.f_list.f_objectArray[l_index + 1]
            l_groupList.clear_0()
        }
    }
    getGroupSizeFromInterface_1(l_groupInterfaceCompositeInterface) {
        l_groupInterfaceArray := l_groupInterfaceCompositeInterface.getGroupInterface_0()
        return this.getGroupSize_1(l_groupInterfaceArray[1])
    }
    getGroupSize_1(l_groupInterface) {
        l_id := l_groupInterface.getGroupId_0()
        return this.getGroupSizeById_1(l_id)
    }
    getList_1(l_groupInterface) {
        l_id := l_groupInterface.getGroupId_0()
        return this.getListById_1(l_id)
    }
    getListById_1(l_groupId) {
        l_groupList := this.f_list.f_objectArray[l_groupId + 1]
        return l_groupList
    }
    getGroupSizeById_1(l_groupId) {
        l_groupList := this.f_list.f_objectArray[l_groupId + 1]
        l_size := l_groupList.size_0()
        return l_size
    }
    areAllOtherGroupsEmpty_1(l_groupInterface) {
        l_id := l_groupInterface.getGroupId_0()
        l_size := this.f_list.size_0()
        l_index := JR.i32(l_size - 1)
        jforN72402 := true
        while ((jforN72402 ? (jforN72402 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if ((l_id != l_index)) {
                l_groupSize := this.getGroupSizeById_1(l_index)
                if ((l_groupSize != 0)) {
                    this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Group Size: ").appendint_1(l_groupSize).toString_0(), this, "areAllOtherGroupsEmpty")
                    return false
                }
            }
        }
        return true
    }
    isIdInList_2(l_id, l_excludeGroupList) {
        l_size := l_excludeGroupList.size_0()
        l_groupInterfaceArray := JNull
        l_groupInterface := JNull
        l_groupId := 0
        l_index := JR.i32(l_size - 1)
        jforN72875 := true
        while ((jforN72875 ? (jforN72875 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_groupInterfaceArray := l_excludeGroupList.f_objectArray[l_index + 1]
            l_size2 := l_groupInterfaceArray.Length
            l_index2 := 0
            jforN72991 := true
            while ((jforN72991 ? (jforN72991 := false, true) : (l_index2++, true)) && ((l_index2 < l_size2))) {
                l_groupInterface := l_groupInterfaceArray[l_index2 + 1]
                l_groupId := l_groupInterface.getGroupId_0()
                if ((l_groupId == l_id)) {
                    return true
                }
            }
        }
        return false
    }
    areAllOtherGroupsLessThan_2(l_excludeGroupList, l_maxSize) {
        l_size := this.f_list.size_0()
        l_index := JR.i32(l_size - 1)
        jforN73393 := true
        while ((jforN73393 ? (jforN73393 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if ((!this.isIdInList_2(l_index, l_excludeGroupList))) {
                l_groupSize := this.getGroupSizeById_1(l_index)
                if ((l_groupSize >= l_maxSize)) {
                    return false
                }
            }
        }
        return true
    }
    init_1(l_total) {
        while ((this.f_list.size_0() <= JR.i32(l_total + 1))) {
            this.f_list.add_1(BasicArrayListD().jinit_BasicArrayListD_0())
        }
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onCreateLayerManagerEvent_1(l_layerManagerEvent) {
        l_layerInterface := l_layerManagerEvent.getLayerInterface_0()
        l_groupInterfaceArray := l_layerInterface.getGroupInterface_0()
        l_size := l_groupInterfaceArray.Length
        l_id := 0
        l_groupList := JNull
        l_index := 0
        jforN74148 := true
        while ((jforN74148 ? (jforN74148 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_id := l_groupInterfaceArray[l_index + 1].getGroupId_0()
            l_groupList := this.f_list.f_objectArray[l_id + 1]
            if ((l_groupList == JNull)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("id: ").appendint_1(l_id).toString_0(), this, "onCreateLayerManagerEvent")
            }
            if ((!l_groupList.contains_1(l_layerInterface))) {
                l_groupList.add_1(l_layerInterface)
            } else {
            }
        }
    }
    onDeleteLayerManagerEvent_1(l_layerManagerEvent) {
        l_layerInterface := l_layerManagerEvent.getLayerInterface_0()
        l_groupInterfaceArray := l_layerInterface.getGroupInterface_0()
        l_size := l_groupInterfaceArray.Length
        l_id := 0
        l_groupList := JNull
        l_index := 0
        jforN74814 := true
        while ((jforN74814 ? (jforN74814 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_id := l_groupInterfaceArray[l_index + 1].getGroupId_0()
            l_groupList := this.f_list.f_objectArray[l_id + 1]
            l_groupList.remove_1(l_layerInterface)
        }
    }
    log_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_GROUP := "Group: "
        l_SPACE := CommonSeps.getInstance_0().f_SPACE
        l_TOTAL_LABEL := CommonLabels.getInstance_0().f_TOTAL_LABEL
        l_size := this.f_list.size_0()
        l_index := JR.i32(l_size - 1)
        jforN75353 := true
        while ((jforN75353 ? (jforN75353 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_groupList := this.f_list.f_objectArray[l_index + 1]
            l_stringBuffer.append_1(l_GROUP)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(l_SPACE)
            l_stringBuffer.append_1(l_TOTAL_LABEL)
            l_stringBuffer.appendint_1(l_groupList.size_0())
            l_stringBuffer.append_1(l_SPACE)
        }
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "log")
    }
}


