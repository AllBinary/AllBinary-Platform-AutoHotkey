; Generated Code Do Not Modify
; package org.allbinary.input.automation.osgi

class DesktopBundle extends JObject {
    f_bundle := JNull
    static f_DESKTOP_SYMBOLIC_NAME := "org.knopflerfish.bundle.desktop"

    initFields_DesktopBundle() {
    }
    jinit_DesktopBundle_0() {
        this.jinit_JObject_0()
        this.initFields_DesktopBundle()
        l_bundleContext := InputAutomationBundleActivator.getBundleContext_0()
        if ((l_bundleContext != JNull)) {
            l_bundleArray := l_bundleContext.getBundles_0()
            l_index := 0
            jforN67275 := true
            while ((jforN67275 ? (jforN67275 := false, true) : (l_index++, true)) && ((l_index < l_bundleArray.Length))) {
                l_bundle := l_bundleArray[l_index + 1]
                l_symbolicName := l_bundle.getSymbolicName_0()
                if ((l_symbolicName.compareTo_1(DesktopBundle.f_DESKTOP_SYMBOLIC_NAME) == 0)) {
                    this.f_bundle := l_bundle
                }
            }
        } else {
            l_textJDialog := BasicTextJDialog().jinit_BasicTextJDialog_1("BundlContext is Null")
            l_textJDialog.setVisible_1(true)
        }
        return this
    }
    start_0() {
        this.f_bundle.start_0()
    }
}


