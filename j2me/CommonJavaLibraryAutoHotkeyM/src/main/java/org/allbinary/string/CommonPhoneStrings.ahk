; Generated Code Do Not Modify
; package org.allbinary.string

class CommonPhoneStrings extends JObject {
    f_UP := JNull
    f_DOWN := JNull
    f_LEFT := JNull
    f_RIGHT := JNull
    f_ZERO := JNull
    f_ONE := JNull
    f_TWO := JNull
    f_THREE := JNull
    f_FOUR := JNull
    f_FIVE := JNull
    f_SIX := JNull
    f_SEVEN := JNull
    f_EIGHT := JNull
    f_NINE := JNull
    f_POUND := JNull
    f_STAR := JNull
    f_FIRE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommonPhoneStrings")
            return
        CommonPhoneStrings.f_instance := CommonPhoneStrings().jinit_CommonPhoneStrings_0()
    }

    initFields_CommonPhoneStrings() {
        this.f_UP := "UP"
        this.f_DOWN := "DOWN"
        this.f_LEFT := "LEFT"
        this.f_RIGHT := "RIGHT"
        this.f_ZERO := "0"
        this.f_ONE := "1"
        this.f_TWO := "2"
        this.f_THREE := "3"
        this.f_FOUR := "4"
        this.f_FIVE := "5"
        this.f_SIX := "6"
        this.f_SEVEN := "7"
        this.f_EIGHT := "8"
        this.f_NINE := "9"
        this.f_POUND := "#"
        this.f_STAR := "*"
        this.f_FIRE := "FIRE"
    }

    jinit_CommonPhoneStrings_0() {
        this.jinit_JObject_0()
        this.initFields_CommonPhoneStrings()
        return this
    }
    static getInstance_0() {
        return CommonPhoneStrings.f_instance
    }
}


