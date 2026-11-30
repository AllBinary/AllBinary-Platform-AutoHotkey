; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class GameKeyEvent extends AllBinaryEventObject {
    f_sourceId := 0
    f_repeated := false
    f_key := 0
    f_gameActionKey := 0
    f_originalKey := 0
    static f_NONE := JNull

    static __New() {
        if (this.Prototype.__Class != "GameKeyEvent")
            return
        GameKeyEvent.f_NONE := GameKeyEvent().jinit_GameKeyEvent_6(NullUtil.getInstance_0().f_NULL_OBJECT, JR.i32(-(1)), JR.i32(-(1)), JR.i32(-(1)), JR.i32(-(1)), false)
    }

    initFields_GameKeyEvent() {
    }
    static createEvent_3(l_anyType, l_sourceId, l_key) {
        return GameKeyEvent().jinit_GameKeyEvent_6(l_anyType, l_sourceId, 0, 0, l_key, false)
    }
    jinit_GameKeyEvent_6(l_anyType, l_sourceId, l_originalKey, l_gameActionKey, l_key, l_repeated) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_GameKeyEvent()
        this.f_sourceId := l_sourceId
        this.setOriginalKey_1(l_originalKey)
        this.f_key := l_key
        this.setGameActionKey_1(l_gameActionKey)
        this.setRepeatEvents_1(l_repeated)
        return this
    }
    init_1(l_anyType) {
        this.setSource_1(l_anyType)
    }
    setRepeatEvents_1(l_repeated) {
        this.f_repeated := l_repeated
    }
    hasRepeatEvents_0() {
        return this.f_repeated
    }
    getKey_0() {
        return this.f_key
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("`nKey: ")
        l_stringBuffer.appendint_1(this.getKey_0())
        return l_stringBuffer.toString_0()
    }
    getOriginalKey_0() {
        return this.f_originalKey
    }
    setOriginalKey_1(l_originalKey) {
        this.f_originalKey := l_originalKey
    }
    getGameActionKey_0() {
        return this.f_gameActionKey
    }
    setGameActionKey_1(l_gameActionKey) {
        this.f_gameActionKey := l_gameActionKey
    }
    getSourceId_0() {
        return this.f_sourceId
    }
}


