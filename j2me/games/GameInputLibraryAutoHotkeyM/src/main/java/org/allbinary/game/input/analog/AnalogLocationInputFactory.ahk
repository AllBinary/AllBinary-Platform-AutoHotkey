; Generated Code Do Not Modify
; package org.allbinary.game.input.analog

class AnalogLocationInputFactory extends JObject {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnalogLocationInputFactory")
            return
        AnalogLocationInputFactory.f_instance := AnalogLocationInputFactory().jinit_AnalogLocationInputFactory_0()
    }

    initFields_AnalogLocationInputFactory() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return AnalogLocationInputFactory.f_instance
    }
    jinit_AnalogLocationInputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AnalogLocationInputFactory()
        return this
    }
    addPlayer_1(l_playerInputId) {
        l_analogLocationInput := AnalogLocationInput.f_NULL_ANALOG_LOCATION_INPUT
        if ((l_playerInputId < this.f_list.size_0())) {
            l_analogLocationInput := this.f_list.get_1(l_playerInputId)
        }
        if ((JR.eq(l_analogLocationInput, AnalogLocationInput.f_NULL_ANALOG_LOCATION_INPUT))) {
            l_analogLocationInput := AnalogLocationInput().jinit_AnalogLocationInput_1(l_playerInputId)
            this.f_list.add_1(l_analogLocationInput)
        }
    }
    getInstanceForPlayer_1(l_playerInputId) {
        return this.f_list.get_1(l_playerInputId)
    }
    getList_0() {
        return this.f_list
    }
}


