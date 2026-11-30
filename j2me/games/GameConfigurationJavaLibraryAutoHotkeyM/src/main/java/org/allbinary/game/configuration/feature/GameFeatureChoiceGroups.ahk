; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class GameFeatureChoiceGroups extends JObject {
    f_hashtable := JNull
    static f_gameFeatureChoiceGroupsExclusive := JNull
    static f_gameFeatureChoiceGroupsMultiple := JNull

    static __New() {
        if (this.Prototype.__Class != "GameFeatureChoiceGroups")
            return
        GameFeatureChoiceGroups.f_gameFeatureChoiceGroupsExclusive := GameFeatureChoiceGroups().jinit_GameFeatureChoiceGroups_0()
        GameFeatureChoiceGroups.f_gameFeatureChoiceGroupsMultiple := GameFeatureChoiceGroups().jinit_GameFeatureChoiceGroups_0()
    }

    initFields_GameFeatureChoiceGroups() {
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }
    jinit_GameFeatureChoiceGroups_0() {
        this.jinit_JObject_0()
        this.initFields_GameFeatureChoiceGroups()
        return this
    }
    static getExclusiveInstance_0() {
        return GameFeatureChoiceGroups.f_gameFeatureChoiceGroupsExclusive
    }
    static getMultipleInstance_0() {
        return GameFeatureChoiceGroups.f_gameFeatureChoiceGroupsMultiple
    }
    get_0() {
        return this.f_hashtable
    }
    add_2(l_name, l_list) {
        this.f_hashtable.put_2(l_name, l_list)
    }
}


