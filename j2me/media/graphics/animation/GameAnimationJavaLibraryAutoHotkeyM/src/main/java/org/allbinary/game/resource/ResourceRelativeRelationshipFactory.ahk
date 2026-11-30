; Generated Code Do Not Modify
; package org.allbinary.game.resource

class ResourceRelativeRelationshipFactory extends JObject {
    static jinterfaces := " ResourceRelativeRelationshipFactoryInterface "
    f_basicArrayListUtil := JNull
    f_hashtable := JNull
    f_initialized := false

    initFields_ResourceRelativeRelationshipFactory() {
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }

    jinit_ResourceRelativeRelationshipFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ResourceRelativeRelationshipFactory()
        return this
    }
    init_1(l_level) {
        this.setInitialized_1(true)
    }
    getResourceRelativeRelationshipList_1(l_resource) {
        l_listCanBeNull := this.f_hashtable.get_1(l_resource)
        if ((l_listCanBeNull == JNull)) {
            return this.f_basicArrayListUtil.getImmutableInstance_0()
        }
        return l_listCanBeNull
    }
    addResourceRelativeRelationship_2(l_resource, l_hardPoint) {
        l_list := this.getResourceRelativeRelationshipList_1(l_resource)
        if ((JR.eq(l_list, this.f_basicArrayListUtil.getImmutableInstance_0()))) {
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        }
        l_list.add_1(l_hardPoint)
        this.f_hashtable.put_2(l_resource, l_list)
    }
    isLoadingLevel_1(l_level) {
        return false
    }
    isFeature_0() {
        return false
    }
    setInitialized_1(l_initialized) {
        this.f_initialized := l_initialized
    }
    isInitialized_0() {
        return this.f_initialized
    }
}


