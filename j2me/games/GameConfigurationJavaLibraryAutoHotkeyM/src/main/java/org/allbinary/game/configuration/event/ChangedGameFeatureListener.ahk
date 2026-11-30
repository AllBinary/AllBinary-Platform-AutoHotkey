; Generated Code Do Not Modify
; package org.allbinary.game.configuration.event

class ChangedGameFeatureListener extends BaseChangedGameFeatureListener {
    static f_gameFeatureListener := JNull

    static __New() {
        if (this.Prototype.__Class != "ChangedGameFeatureListener")
            return
        ChangedGameFeatureListener.f_gameFeatureListener := ChangedGameFeatureListener().jinit_ChangedGameFeatureListener_0()
    }

    initFields_ChangedGameFeatureListener() {
    }

    jinit_ChangedGameFeatureListener_0() {
        this.jinit_BaseChangedGameFeatureListener_0()
        this.initFields_ChangedGameFeatureListener()
        return this
    }
    static getInstance_0() {
        return ChangedGameFeatureListener.f_gameFeatureListener
    }
    isChangedGameConfiguration_1(l_gameConfiguration) {
        return this.f_list.contains_1(l_gameConfiguration)
    }
}


