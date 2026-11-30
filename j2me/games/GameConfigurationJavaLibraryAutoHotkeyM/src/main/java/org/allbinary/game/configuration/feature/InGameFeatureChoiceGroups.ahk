; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class InGameFeatureChoiceGroups extends JObject {
    f_hashtable := JNull
    static f_gameFeatureChoiceGroupsExclusive := JNull
    static f_gameFeatureChoiceGroupsMultiple := JNull

    static __New() {
        if (this.Prototype.__Class != "InGameFeatureChoiceGroups")
            return
        InGameFeatureChoiceGroups.f_gameFeatureChoiceGroupsExclusive := InGameFeatureChoiceGroups().jinit_InGameFeatureChoiceGroups_0()
        InGameFeatureChoiceGroups.f_gameFeatureChoiceGroupsMultiple := InGameFeatureChoiceGroups().jinit_InGameFeatureChoiceGroups_0()
    }

    initFields_InGameFeatureChoiceGroups() {
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }
    jinit_InGameFeatureChoiceGroups_0() {
        this.jinit_JObject_0()
        this.initFields_InGameFeatureChoiceGroups()
        return this
    }
    static getExclusiveInstance_0() {
        return InGameFeatureChoiceGroups.f_gameFeatureChoiceGroupsExclusive
    }
    static getMultipleInstance_0() {
        return InGameFeatureChoiceGroups.f_gameFeatureChoiceGroupsMultiple
    }
    get_0() {
        return this.f_hashtable
    }
    add_2(l_name, l_list) {
        this.f_hashtable.put_2(l_name, l_list)
    }
}


