; Generated Code Do Not Modify
; package org.allbinary.android

class NullParcelable extends JObject {
    static jinterfaces := " Parcelable "
    static f_NULL_PARCELABLE := JNull

    static __New() {
        if (this.Prototype.__Class != "NullParcelable")
            return
        NullParcelable.f_NULL_PARCELABLE := NullParcelable().jinit_NullParcelable_0()
    }

    initFields_NullParcelable() {
    }

    jinit_NullParcelable_0() {
        this.jinit_JObject_0()
        this.initFields_NullParcelable()
        return this
    }
    describeContents_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    writeToParcel_2(l_dest, l_flags) {
    }
}


