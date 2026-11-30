; Generated Code Do Not Modify
; package org.allbinary.string

class CommonStrings extends JObject {
    f_EMPTY := JNull
    f_CREATE_IMAGE := JNull
    f_PLEASE_WAIT := JNull
    f_PLEASE_WAIT_FOR_SERVER := JNull
    f_PERIODS := JNull
    f_LOADING := JNull
    f_CONSTRUCTOR := JNull
    f_START := JNull
    f_END := JNull
    f_EXCEPTION := JNull
    f_EXCEPTION_LABEL := JNull
    f_CLEANUP := JNull
    f_INIT := JNull
    f_CLOSE := JNull
    f_UP := JNull
    f_DOWN := JNull
    f_LEFT := JNull
    f_RIGHT := JNull
    f_DIRECTION_NAME := JNull
    f_CREATE := JNull
    f_REMOVE := JNull
    f_UPDATE := JNull
    f_DELETE_6 := JNull
    f_delete_0 := JNull
    f_LOAD := JNull
    f_SAVE := JNull
    f_ADD := JNull
    f_DROP := JNull
    f_INSERT := JNull
    f_VISIT := JNull
    f_START_METHOD_NAME := JNull
    f_END_METHOD_NAME := JNull
    f_GET := JNull
    f_PROCESS := JNull
    f_GET_INSTANCE := JNull
    f_GET_LIST := JNull
    f_RUN := JNull
    f_START_RUNNABLE := JNull
    f_RUNNING := JNull
    f_END_RUNNABLE := JNull
    f_DISABLE := JNull
    f_ENABLE := JNull
    f_SUCCESS := JNull
    f_FAILURE := JNull
    f_NOT_IMPLEMENTED := JNull
    f_UNKNOWN := JNull
    f_ON_EVENT := JNull
    f_IS_VALID := JNull
    f_TOSTRING := JNull
    f_ADD_LISTENER := JNull
    f_REMOVE_LISTENER := JNull
    f_SIZE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommonStrings")
            return
        CommonStrings.f_instance := CommonStrings().jinit_CommonStrings_0()
    }

    initFields_CommonStrings() {
        this.f_EMPTY := "Empty"
        this.f_CREATE_IMAGE := "createImage"
        this.f_PLEASE_WAIT := "Please Wait"
        this.f_PLEASE_WAIT_FOR_SERVER := "Please Wait Getting Data From Server..."
        this.f_PERIODS := "..."
        this.f_LOADING := "Loading..."
        this.f_CONSTRUCTOR := "Constructor"
        this.f_START := "Start"
        this.f_END := "End"
        this.f_EXCEPTION := "Exception"
        this.f_EXCEPTION_LABEL := "Exception: "
        this.f_CLEANUP := "cleanup"
        this.f_INIT := "init"
        this.f_CLOSE := "close"
        this.f_UP := "up"
        this.f_DOWN := "down"
        this.f_LEFT := "left"
        this.f_RIGHT := "right"
        this.f_DIRECTION_NAME := [this.f_DOWN, this.f_LEFT, this.f_RIGHT, this.f_UP]
        this.f_CREATE := "Create"
        this.f_REMOVE := "Remove"
        this.f_UPDATE := "Update"
        this.f_DELETE_6 := "Delete"
        this.f_delete_0 := "delete"
        this.f_LOAD := "load"
        this.f_SAVE := "save"
        this.f_ADD := "Add"
        this.f_DROP := "Drop"
        this.f_INSERT := "Insert"
        this.f_VISIT := "visit"
        this.f_START_METHOD_NAME := this.f_START
        this.f_END_METHOD_NAME := "end"
        this.f_GET := "get"
        this.f_PROCESS := "process"
        this.f_GET_INSTANCE := "getInstance"
        this.f_GET_LIST := "getList"
        this.f_RUN := "run"
        this.f_START_RUNNABLE := "Start Runnable"
        this.f_RUNNING := "Running"
        this.f_END_RUNNABLE := "End Runnable"
        this.f_DISABLE := "disable"
        this.f_ENABLE := "enable"
        this.f_SUCCESS := "Command Success"
        this.f_FAILURE := "Command Failed"
        this.f_NOT_IMPLEMENTED := "Not Implemented"
        this.f_UNKNOWN := "Unknown"
        this.f_ON_EVENT := "onEvent"
        this.f_IS_VALID := "isValid"
        this.f_TOSTRING := "toString"
        this.f_ADD_LISTENER := "addListener"
        this.f_REMOVE_LISTENER := "removeListener"
        this.f_SIZE := "size"
    }

    jinit_CommonStrings_0() {
        this.jinit_JObject_0()
        this.initFields_CommonStrings()
        return this
    }
    static getInstance_0() {
        return CommonStrings.f_instance
    }
}


