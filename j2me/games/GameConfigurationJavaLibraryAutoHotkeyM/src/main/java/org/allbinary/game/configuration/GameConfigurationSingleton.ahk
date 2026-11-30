; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameConfigurationSingleton extends JObject {
    f_list := JNull
    f_hashtable := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "GameConfigurationSingleton")
            return
        GameConfigurationSingleton.f_SINGLETON := GameConfigurationSingleton().jinit_GameConfigurationSingleton_0()
    }

    initFields_GameConfigurationSingleton() {
    }
    static getInstance_0() {
        return GameConfigurationSingleton.f_SINGLETON
    }
    jinit_GameConfigurationSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_GameConfigurationSingleton()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
        return this
    }
    getInstanceByName_1(l_name) {
        return this.f_hashtable.get_1(l_name)
    }
    getOptionsBasicArrayList_0() {
        return this.f_list
    }
    add_1(l_gameConfiguration) {
        this.f_list.add_1(l_gameConfiguration)
    }
    getHashtable_0() {
        return this.f_hashtable
    }
}


