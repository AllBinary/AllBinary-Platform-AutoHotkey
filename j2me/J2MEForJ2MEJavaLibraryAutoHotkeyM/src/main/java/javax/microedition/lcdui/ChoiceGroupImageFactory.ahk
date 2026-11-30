; Generated Code Do Not Modify
; package javax.microedition.lcdui

class ChoiceGroupImageFactory extends JObject {
    f_multiOff := JNull
    f_multiOn := JNull
    f_radioOff := JNull
    f_radioOn := JNull
    f_midpUtil := JNull
    f_imgMultiOffO := JNull
    f_imgMultiOnO := JNull
    f_imgRadioOffO := JNull
    f_imgRadioOnO := JNull
    f_imgMultiOff := JNull
    f_imgMultiOn := JNull
    f_imgRadioOff := JNull
    f_imgRadioOn := JNull
    f_imageArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ChoiceGroupImageFactory")
            return
        ChoiceGroupImageFactory.f_instance := ChoiceGroupImageFactory().jinit_ChoiceGroupImageFactory_0()
    }

    initFields_ChoiceGroupImageFactory() {
        this.f_multiOff := [JR.i8(JR.i32(-(119))), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, JR.i8(JR.i32(-(12))), JR.i8(JR.i32(-(117))), 0, 0, 0, 6, 80, 76, 84, 69, JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(57))), 75, JR.i8(JR.i32(-(33))), JR.i8(JR.i32(-(8))), 0, 0, 0, 30, 73, 68, 65, 84, 120, JR.i8(JR.i32(-(38))), 99, 96, 96, 96, 96, 12, 101, JR.i8(JR.i32(-(8))), JR.i8(JR.i32(-(51))), JR.i8(JR.i32(-(32))), JR.i8(JR.i32(-(64))), 32, JR.i8(JR.i32(-(64))), JR.i8(JR.i32(-(60))), JR.i8(JR.i32(-(64))), JR.i8(JR.i32(-(64))), JR.i8(JR.i32(-(128))), 11, 51, JR.i8(JR.i32(-(122))), 50, JR.i8(JR.i32(-(4))), 6, 0, 63, 116, 3, 1, 53, JR.i8(JR.i32(-(108))), 39, JR.i8(JR.i32(-(26))), 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-(82))), 66, 96, JR.i8(JR.i32(-(126)))]
        this.f_multiOn := [JR.i8(JR.i32(-(119))), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, JR.i8(JR.i32(-(12))), JR.i8(JR.i32(-(117))), 0, 0, 0, 12, 80, 76, 84, 69, JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(69))), 106, 106, 106, 2, 2, 2, 106, JR.i8(JR.i32(-(103))), 14, JR.i8(JR.i32(-(47))), 0, 0, 0, 53, 73, 68, 65, 84, 120, JR.i8(JR.i32(-(38))), 99, 96, 96, 124, JR.i8(JR.i32(-(64))), JR.i8(JR.i32(-(16))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(77))), 3, JR.i8(JR.i32(-(45))), 65, JR.i8(JR.i32(-(111))), 15, 76, 12, 108, 12, 76, 12, JR.i8(JR.i32(-(4))), 12, 76, 12, 18, 12, 76, JR.i8(JR.i32(-(68))), 127, 24, JR.i8(JR.i32(-(104))), 126, 45, 96, 96, JR.i8(JR.i32(-(7))), JR.i8(JR.i32(-(11))), JR.i8(JR.i32(-(109))), JR.i8(JR.i32(-(127))), JR.i8(JR.i32(-(23))), JR.i8(JR.i32(-(65))), 3, 3, JR.i8(JR.i32(-(29))), 127, JR.i8(JR.i32(-(122))), JR.i8(JR.i32(-(113))), 0, 5, 37, 12, JR.i8(JR.i32(-(34))), 1, JR.i8(JR.i32(-(99))), JR.i8(JR.i32(-(83))), 100, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-(82))), 66, 96, JR.i8(JR.i32(-(126)))]
        this.f_radioOff := [JR.i8(JR.i32(-(119))), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, JR.i8(JR.i32(-(44))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(97))), JR.i8(JR.i32(-(75))), 0, 0, 0, 9, 80, 76, 84, 69, JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(69))), 106, 106, 106, JR.i8(JR.i32(-(44))), 13, JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(24))), 0, 0, 0, 42, 73, 68, 65, 84, 120, JR.i8(JR.i32(-(38))), 99, 96, 90, JR.i8(JR.i32(-(59))), JR.i8(JR.i32(-(64))), 32, JR.i8(JR.i32(-(63))), 48, JR.i8(JR.i32(-(127))), 65, JR.i8(JR.i32(-(127))), 65, JR.i8(JR.i32(-(127))), 41, JR.i8(JR.i32(-(127))), JR.i8(JR.i32(-(31))), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, JR.i8(JR.i32(-(6))), JR.i8(JR.i32(-(63))), 80, JR.i8(JR.i32(-(64))), JR.i8(JR.i32(-(64))), JR.i8(JR.i32(-(76))), JR.i8(JR.i32(-(118))), 1, 0, 113, 24, 5, 61, 73, JR.i8(JR.i32(-(68))), JR.i8(JR.i32(-(100))), 98, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-(82))), 66, 96, JR.i8(JR.i32(-(126)))]
        this.f_radioOn := [JR.i8(JR.i32(-(119))), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, JR.i8(JR.i32(-(44))), JR.i8(JR.i32(-(62))), JR.i8(JR.i32(-(97))), JR.i8(JR.i32(-(75))), 0, 0, 0, 12, 80, 76, 84, 69, JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(1))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(69))), JR.i8(JR.i32(-(69))), 106, 106, 106, 2, 2, 2, 106, JR.i8(JR.i32(-(103))), 14, JR.i8(JR.i32(-(47))), 0, 0, 0, 50, 73, 68, 65, 84, 120, JR.i8(JR.i32(-(38))), 5, JR.i8(JR.i32(-(63))), 65, 13, 0, 32, 12, 4, JR.i8(JR.i32(-(63))), JR.i8(JR.i32(-(19))), JR.i8(JR.i32(-(11))), JR.i8(JR.i32(-(117))), 1, 18, 68, JR.i8(JR.i32(-(100))), 10, 52, 19, 94, 72, 64, 17, 101, JR.i8(JR.i32(-(122))), 44, JR.i8(JR.i32(-(44))), JR.i8(JR.i32(-(29))), 98, JR.i8(JR.i32(-(52))), 89, 77, JR.i8(JR.i32(-(102))), 40, 2, 85, JR.i8(JR.i32(-(95))), JR.i8(JR.i32(-(73))), JR.i8(JR.i32(-(63))), JR.i8(JR.i32(-(104))), JR.i8(JR.i32(-(63))), 37, JR.i8(JR.i32(-(117))), 15, JR.i8(JR.i32(-(40))), 119, 10, 41, 78, 26, JR.i8(JR.i32(-(79))), 59, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-(82))), 66, 96, JR.i8(JR.i32(-(126)))]
        this.f_midpUtil := MIDPUtil.getInstance_0()
        this.f_imgMultiOffO := this.f_midpUtil.createImageFromByteArray_3(this.f_multiOff, 0, this.f_multiOff.Length)
        this.f_imgMultiOnO := this.f_midpUtil.createImageFromByteArray_3(this.f_multiOn, 0, this.f_multiOn.Length)
        this.f_imgRadioOffO := this.f_midpUtil.createImageFromByteArray_3(this.f_radioOff, 0, this.f_radioOff.Length)
        this.f_imgRadioOnO := this.f_midpUtil.createImageFromByteArray_3(this.f_radioOn, 0, this.f_radioOn.Length)
        this.f_imgMultiOff := this.f_imgMultiOffO
        this.f_imgMultiOn := this.f_imgMultiOnO
        this.f_imgRadioOff := this.f_imgRadioOffO
        this.f_imgRadioOn := this.f_imgRadioOnO
        this.f_imageArray := [this.f_imgMultiOff, this.f_imgMultiOn, this.f_imgRadioOff, this.f_imgRadioOn]
    }

    jinit_ChoiceGroupImageFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ChoiceGroupImageFactory()
        return this
    }
    static getInstance_0() {
        return ChoiceGroupImageFactory.f_instance
    }
    getImageArray_0() {
        return this.f_imageArray
    }
    init_1(l_imageArray) {
        this.f_imgMultiOff := l_imageArray[1]
        this.f_imageArray[1] := this.f_imgMultiOff
        this.f_imgMultiOn := l_imageArray[2]
        this.f_imageArray[2] := this.f_imgMultiOn
        this.f_imgRadioOff := l_imageArray[3]
        this.f_imageArray[3] := this.f_imgRadioOff
        this.f_imgRadioOn := l_imageArray[4]
        this.f_imageArray[4] := this.f_imgRadioOn
    }
}


