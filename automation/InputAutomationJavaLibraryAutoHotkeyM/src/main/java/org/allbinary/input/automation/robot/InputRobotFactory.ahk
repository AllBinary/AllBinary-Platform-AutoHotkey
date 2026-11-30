; Generated Code Do Not Modify
; package org.allbinary.input.automation.robot

class InputRobotFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_hashtable := JNull
    f_helpSetListenerInterface := JNull
    static f_inputRobotFactory := JNull

    static __New() {
        if (this.Prototype.__Class != "InputRobotFactory")
            return
        InputRobotFactory.f_inputRobotFactory := InputRobotFactory().jinit_InputRobotFactory_0()
    }

    initFields_InputRobotFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }
    static getInstance_0() {
        return InputRobotFactory.f_inputRobotFactory
    }
    jinit_InputRobotFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputRobotFactory()
        try {
            l_graphenv := GraphicsEnvironment.getLocalGraphicsEnvironment_0()
            l_screens := l_graphenv.getScreenDevices_0()
            l_inputRobotInterface := JNull
            l_i := 0
            jforN70409 := true
            while ((jforN70409 ? (jforN70409 := false, true) : (l_i++, true)) && ((l_i < l_screens.Length))) {
                l_inputRobotInterface := InputRobot().jinit_InputRobot_1(l_screens[l_i + 1])
                this.f_logUtil.putF_3(("Adding Robot: " . l_inputRobotInterface.getName_0()), this, "getRobots")
                this.get_0().put_2(l_inputRobotInterface.getName_0(), l_inputRobotInterface)
            }
            this.f_logUtil.putF_3(("Number Of Robots: " . JR.str(this.f_hashtable.size_0())), this, "getRobots")
        } catch Any as jcaughtN70269e {
            jcaughtN70269 := JR.caught(jcaughtN70269e)
            if (JR.instanceOf(jcaughtN70269, "Exception")) {
                l_e := jcaughtN70269
            this.f_logUtil.putF_3(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR)
            } else {
                throw jcaughtN70269
            }
        }
        return this
    }
    addListener_1(l_helpSetListenerInterface) {
        this.f_helpSetListenerInterface := l_helpSetListenerInterface
    }
    add_1(l_inputRobotInterface) {
        this.f_logUtil.putF_3(("Adding InputRobotInterface: " . l_inputRobotInterface.getName_0()), this, "add")
        this.get_0().put_2(l_inputRobotInterface.getName_0(), l_inputRobotInterface)
        l_helpSet := l_inputRobotInterface.getHelpSet_0()
        if ((this.f_helpSetListenerInterface != JNull)) {
            if ((l_helpSet != JNull)) {
                if ((!JavaHelpSetNotifier.isNotified_1(l_helpSet))) {
                    l_helpSetEvent := HelpSetEvent().jinit_HelpSetEvent_3(this, l_helpSet, HelpSetEvent.f_HELPSET_ADDED)
                    this.f_helpSetListenerInterface.helpSetAdded_1(l_helpSetEvent)
                }
            } else {
                this.f_logUtil.putF_3(("Null HelpSet For: " . l_inputRobotInterface.getName_0()), this, "add")
            }
        } else {
            this.f_logUtil.putF_3("No HelpSet Listener", this, "add")
        }
    }
    loadLibraries_0() {
        l_set := this.get_0().keySet_0()
        this.f_logUtil.putF_3("Loading Libraries", this, "loadLibraries")
        l_nameArray := l_set.toArray_0()
        l_size := l_nameArray.Length
        l_index := 0
        jforN71661 := true
        while ((jforN71661 ? (jforN71661 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_inputRobotInterface := InputRobotFactory.getInstance_0().get_1(l_nameArray[l_index + 1])
            InputRobotFactory.loadLibrary_1(l_inputRobotInterface)
        }
    }
    static loadLibraries_1(l_collection) {
        l_logUtil := LogUtil.getInstance_0()
        l_logUtil.putF_3("Loading Libraries", "InputRobotFactory", "loadLibraries")
        l_iterator := l_collection.iterator_0()
        while (l_iterator.hasNext_0()) {
            InputRobotFactory.loadLibrary_1(l_iterator.next_0())
        }
    }
    static loadLibrary_1(l_inputRobotInterface) {
        l_logUtil := LogUtil.getInstance_0()
        if (InterfaceUtil.isImplemented_2(SecuredNativeLibraryInterface, l_inputRobotInterface)) {
            l_logUtil.putF_3(("Loading Library: " . l_inputRobotInterface.getName_0()), "InputRobotFactory", "loadLibraries")
            l_securedNativeLibraryInterface := l_inputRobotInterface
            l_securedNativeLibraryInterface.load_0()
        }
    }
    unloadLibraries_0() {
        this.f_logUtil.putF_3("Unloading Libraries", this, "unloadLibraries")
        l_set := this.get_0().keySet_0()
        l_inputRobotInterface := JNull
        l_inputRobotArray := l_set.toArray_0()
        l_size := l_inputRobotArray.Length
        l_index := 0
        jforN72679 := true
        while ((jforN72679 ? (jforN72679 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_inputRobotInterface := this.get_1(l_inputRobotArray[l_index + 1])
            if (InterfaceUtil.isImplemented_2(SecuredNativeLibraryInterface, l_inputRobotInterface)) {
                this.f_logUtil.putF_3(("Unloading Library: " . l_inputRobotInterface.getName_0()), this, "unloadLibraries")
                l_securedNativeLibraryInterface := l_inputRobotInterface
                l_securedNativeLibraryInterface.unload_0()
            }
        }
    }
    get_0() {
        return this.f_hashtable
    }
    get_1(l_name) {
        this.f_logUtil.putF_3(("Getting Robot: " . l_name), this, "getRobots")
        return this.f_hashtable.get_1(l_name)
    }
}


