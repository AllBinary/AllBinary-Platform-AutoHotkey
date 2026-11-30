; Generated Code Do Not Modify
; package org.allbinary.game.input.mapping

class PersistentInputMapping extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_enumerationUtil := JNull
    f_inputMapping := JNull
    f_inputMappingEventListenerInterface := JNull
    f_inputPersistance := JNull
    f_inputMappingEvent := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PersistentInputMapping")
            return
        PersistentInputMapping.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_PersistentInputMapping() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_enumerationUtil := EnumerationUtil.getInstance_0()
        this.f_inputMapping := InputToGameKeyMapping().jinit_InputToGameKeyMapping_0()
        this.f_inputMappingEventListenerInterface := NullInputMappingEventListener.f_NULL_INPUT_MAPPING_EVENT_LISTENER
        this.f_inputMappingEvent := InputMappingEvent().jinit_InputMappingEvent_1(this)
    }
    static getNullInstance_0() {
        if ((JR.eq(PersistentInputMapping.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            PersistentInputMapping.f_instance := PersistentInputMapping().jinit_PersistentInputMapping_1(GamePersistanceStrings.getInstance_0().f_SAVED_INPUT_CONFIGURATION_RECORD_ID)
        }
        return PersistentInputMapping.f_instance
    }
    jinit_PersistentInputMapping_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_PersistentInputMapping()
        this.f_inputPersistance := InputPersistance().jinit_InputPersistance_1(l_name)
        return this
    }
    getTotalMapped_0() {
        return this.getInputMapping_0().getHashtable_0().size_0()
    }
    isDefaultNew_0() {
        return false
    }
    getDefault_0() {
        return InputToGameKeyMapping.getNullInstance_0()
    }
    setDefault_1(l_abeClientInformation) {
        this.getInputMapping_0().removeAll_0()
        this.getInputMapping_0().addMapping_1(this.getDefault_0())
        this.save_1(l_abeClientInformation)
    }
    update_1(l_abeClientInformation) {
        this.f_inputPersistance.deleteAll_1(l_abeClientInformation)
        this.save_1(l_abeClientInformation)
    }
    save_1(l_abeClientInformation) {
        this.f_inputPersistance.save_2(l_abeClientInformation, this.getInputMapping_0().getHashtable_0())
        this.f_inputMappingEvent.setInputToGameKeyMapping_1(this.getInputMapping_0())
        if ((this.getInputMappingEventListenerInterface_0() != JNull)) {
            this.getInputMappingEventListenerInterface_0().onInputMappingEvent_1(this.f_inputMappingEvent)
        }
    }
    init_1(l_abeClientInformation) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_INIT)
        try {
            this.f_inputPersistance.loadAll_1(l_abeClientInformation)
        } catch Any as jcaughtN71544e {
            jcaughtN71544 := JR.caught(jcaughtN71544e)
            if (JR.instanceOf(jcaughtN71544, "Exception")) {
                l_e := jcaughtN71544
            PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            this.f_inputPersistance.deleteRecoreStore_1(l_abeClientInformation)
            this.setDefault_1(l_abeClientInformation)
            this.f_inputPersistance.loadAll_1(l_abeClientInformation)
            } else {
                throw jcaughtN71544
            }
        }
        l_list := this.f_inputPersistance.getList_0()
        l_totalMappedTo := 0
        l_size := l_list.size_0()
        l_hashtable := JNull
        l_enumeration := JNull
        l_mappedToInput := JNull
        l_gameActionInput := JNull
        l_index := 0
        jforN72059 := true
        while ((jforN72059 ? (jforN72059 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_hashtable := l_list.f_objectArray[l_index + 1]
            l_enumeration := l_hashtable.keys_0()
            while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
                l_mappedToInput := this.f_enumerationUtil.nextElement_1(l_enumeration)
                l_gameActionInput := l_hashtable.get_1(l_mappedToInput)
                l_totalMappedTo++
                this.getInputMapping_0().add_2(l_gameActionInput, l_mappedToInput)
            }
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("End - Total Loaded Keys Mapped: ")
        l_stringBuffer.appendint_1(this.getTotalMapped_0())
        l_stringBuffer.append_1(" to: ")
        l_stringBuffer.appendint_1(l_totalMappedTo)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_INIT)
    }
    setInputMappingEventListenerInterface_1(l_inputMappingEventListenerInterface) {
        this.f_inputMappingEventListenerInterface := l_inputMappingEventListenerInterface
    }
    getInputMappingEventListenerInterface_0() {
        return this.f_inputMappingEventListenerInterface
    }
    getInputMapping_0() {
        return this.f_inputMapping
    }
    isDelete_1(l_input) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    isSystemInput_1(l_input) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
}


