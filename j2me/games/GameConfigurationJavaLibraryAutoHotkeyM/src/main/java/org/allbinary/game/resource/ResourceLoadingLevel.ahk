; Generated Code Do Not Modify
; package org.allbinary.game.resource

class ResourceLoadingLevel extends JObject {
    f_name := JNull
    f_level := 0

    initFields_ResourceLoadingLevel() {
    }
    jinit_ResourceLoadingLevel_2(l_name, l_level) {
        this.jinit_JObject_0()
        this.initFields_ResourceLoadingLevel()
        this.f_name := l_name
        this.f_level := l_level
        return this
    }
    getLevel_0() {
        return this.f_level
    }
    getName_0() {
        return this.f_name
    }
}


