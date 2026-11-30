; Generated Code Do Not Modify
; package org.allbinary.game.resource

class ResourceLoadingLevelFactory extends JObject {
    f_LOAD_EARLY := JNull
    f_LOAD_TOUCH := JNull
    f_LOAD_GAME := JNull
    f_LEVEL := JNull
    f_MAX_LEVEL := JNull
    f_LOAD_ALL := JNull
    f_RESOURCE_LOADING_LEVEL_ARRAY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ResourceLoadingLevelFactory")
            return
        ResourceLoadingLevelFactory.f_instance := ResourceLoadingLevelFactory().jinit_ResourceLoadingLevelFactory_0()
    }

    initFields_ResourceLoadingLevelFactory() {
        this.f_LOAD_EARLY := ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Load Early", JInteger.f_MAX_VALUE)
        this.f_LOAD_TOUCH := ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Load Touch", JR.i32(JInteger.f_MAX_VALUE - 1))
        this.f_LOAD_GAME := ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Load Game", JR.i32(JInteger.f_MAX_VALUE - 2))
        this.f_LEVEL := ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Level", JR.i32(JInteger.f_MAX_VALUE - 99))
        this.f_MAX_LEVEL := ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Max Level", JR.i32(JInteger.f_MAX_VALUE - 100))
        this.f_LOAD_ALL := ResourceLoadingLevel().jinit_ResourceLoadingLevel_2("Load All", JR.i32(-(1)))
        this.f_RESOURCE_LOADING_LEVEL_ARRAY := [this.f_LOAD_ALL, this.f_MAX_LEVEL, this.f_LEVEL, this.f_LOAD_GAME, this.f_LOAD_TOUCH, this.f_LOAD_EARLY]
    }

    jinit_ResourceLoadingLevelFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ResourceLoadingLevelFactory()
        return this
    }
    static getInstance_0() {
        return ResourceLoadingLevelFactory.f_instance
    }
    getLevelString_1(l_level) {
        l_index := 0
        jforN66742 := true
        while ((jforN66742 ? (jforN66742 := false, true) : (l_index++, true)) && ((l_index < this.f_RESOURCE_LOADING_LEVEL_ARRAY.Length))) {
            if ((l_level == this.f_RESOURCE_LOADING_LEVEL_ARRAY[l_index + 1].getLevel_0())) {
                return this.f_RESOURCE_LOADING_LEVEL_ARRAY[l_index + 1].getName_0()
            }
        }
        return JInteger.toString_1(l_level)
    }
}


