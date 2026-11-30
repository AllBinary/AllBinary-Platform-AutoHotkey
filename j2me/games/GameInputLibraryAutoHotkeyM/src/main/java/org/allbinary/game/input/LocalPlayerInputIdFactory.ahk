; Generated Code Do Not Modify
; package org.allbinary.game.input

class LocalPlayerInputIdFactory extends JObject {
    f_logUtil := JNull
    f_MAX_NUMBER_OF_PLAYERS := 0
    f_MAX_FAST_DEVICEID := 0
    f_deviceIdToplayerId := JNull
    f_playerIdToDeviceId := JNull
    f_playersInPlay := JNull
    f_totalDevicesMapped := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LocalPlayerInputIdFactory")
            return
        LocalPlayerInputIdFactory.f_instance := LocalPlayerInputIdFactory().jinit_LocalPlayerInputIdFactory_0()
    }

    initFields_LocalPlayerInputIdFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_MAX_NUMBER_OF_PLAYERS := 6
        this.f_MAX_FAST_DEVICEID := 65
        this.f_deviceIdToplayerId := JR.newArray(this.f_MAX_FAST_DEVICEID, 0)
        this.f_playerIdToDeviceId := JR.newArray(this.f_MAX_NUMBER_OF_PLAYERS, 0)
        this.f_playersInPlay := JR.newArray(this.f_MAX_NUMBER_OF_PLAYERS, false)
        this.f_totalDevicesMapped := 0
    }
    jinit_LocalPlayerInputIdFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LocalPlayerInputIdFactory()
        l_index := JR.i32(this.f_deviceIdToplayerId.Length - 1)
        jforN67701 := true
        while ((jforN67701 ? (jforN67701 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_deviceIdToplayerId[l_index + 1] := JR.i32(-(1))
        }
        return this
    }
    static getInstance_0() {
        return LocalPlayerInputIdFactory.f_instance
    }
    getDeviceId_1(l_playerInputId) {
        return this.f_playerIdToDeviceId[l_playerInputId + 1]
    }
    getPlayerForDevice_1(l_deviceId) {
        l_index := 0
        if ((l_deviceId < this.f_MAX_FAST_DEVICEID)) {
            l_playerInputId := this.f_deviceIdToplayerId[l_deviceId + 1]
            if ((l_playerInputId != JR.i32(-(1)))) {
                return l_playerInputId
            }
        } else {
            l_index := JR.i32(this.f_totalDevicesMapped - 1)
            jforN68039 := true
            while ((jforN68039 ? (jforN68039 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                if ((this.f_playerIdToDeviceId[l_index + 1] == l_deviceId)) {
                    return l_index
                }
            }
        }
        l_index := this.f_totalDevicesMapped
        if ((l_deviceId < this.f_MAX_FAST_DEVICEID)) {
            this.f_deviceIdToplayerId[l_deviceId + 1] := l_index
        } else {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Added DeviceId: ").appendint_1(l_deviceId).append_1(" beyond fast Id list").toString_0(), this, "getPlayerForDevice")
        }
        this.f_playerIdToDeviceId[l_index + 1] := l_deviceId
        AnalogLocationInputFactory.getInstance_0().addPlayer_1(this.f_totalDevicesMapped)
        this.f_totalDevicesMapped++
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Added DeviceId: ").appendint_1(l_deviceId).append_1(" at: ").appendint_1(l_index).append_1(" Total: ").appendint_1(this.f_totalDevicesMapped).toString_0(), this, "getPlayerForDevice")
        return l_index
    }
    getTotalDevicesInPlay_0() {
        l_total := 0
        l_index := JR.i32(this.f_totalDevicesMapped - 1)
        jforN68849 := true
        while ((jforN68849 ? (jforN68849 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if ((this.f_playersInPlay[l_index + 1] == true)) {
                l_total++
            }
        }
        return l_total
    }
    isPlayerInPlay_1(l_playerInputId) {
        return this.f_playersInPlay[l_playerInputId + 1]
    }
    setPlayerInPlay_1(l_playerInputId) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Setting PlayerInPlay with playerInputId: ").appendint_1(l_playerInputId).toString_0(), this, "setPlayerInPlay")
        this.f_playersInPlay[l_playerInputId + 1] := true
    }
    setPlayerOutOfPlay_1(l_playerInputId) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Setting PlayerOutOfPlay with playerInputId: ").appendint_1(l_playerInputId).toString_0(), this, "setPlayerOutOfPlay")
        this.f_playersInPlay[l_playerInputId + 1] := false
    }
    getPlayersInPlay_0() {
        return this.f_playersInPlay
    }
}


