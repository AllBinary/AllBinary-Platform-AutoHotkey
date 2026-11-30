; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class SmallBasicColorCacheFactory extends JObject {
    f_SIZE := 0
    f_INDEX_TO_COLOR := JNull
    f_BASIC_COLOR_ARRAY := JNull
    f_colorIndex := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SmallBasicColorCacheFactory")
            return
        SmallBasicColorCacheFactory.f_instance := SmallBasicColorCacheFactory().jinit_SmallBasicColorCacheFactory_0()
    }

    initFields_SmallBasicColorCacheFactory() {
        this.f_SIZE := 255
        this.f_INDEX_TO_COLOR := JR.newArray(this.f_SIZE, 0)
        this.f_BASIC_COLOR_ARRAY := JR.newArray(this.f_SIZE, JNull)
        this.f_colorIndex := 0
    }
    static getInstance_0() {
        return SmallBasicColorCacheFactory.f_instance
    }
    jinit_SmallBasicColorCacheFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SmallBasicColorCacheFactory()
        return this
    }
    add_1(l_basicDefaultColor) {
        this.f_BASIC_COLOR_ARRAY[this.f_colorIndex + 1] := l_basicDefaultColor
        this.f_INDEX_TO_COLOR[this.f_colorIndex + 1] := l_basicDefaultColor.intValue_0()
        this.f_colorIndex++
    }
    getAndOrCreate_1(l_colorAsInt) {
        l_basicColor := JNull
        l_index := 0
        jforN66869 := true
        while ((jforN66869 ? (jforN66869 := false, true) : (l_index++, true)) && ((l_index < this.f_SIZE))) {
            if ((this.f_INDEX_TO_COLOR[l_index + 1] == l_colorAsInt)) {
                return this.f_BASIC_COLOR_ARRAY[l_index + 1]
            }
        }
        l_ALPHA_MASK := JR.i32(0xFF000000)
        l_basicColor := BasicColorFactory.getInstance_0().createInstanceAN_3((l_colorAsInt & l_ALPHA_MASK), (l_colorAsInt & 0x00FFFFFF), StringUtil.getInstance_0().f_EMPTY_STRING)
        this.add_1(l_basicColor)
        return l_basicColor
    }
}


