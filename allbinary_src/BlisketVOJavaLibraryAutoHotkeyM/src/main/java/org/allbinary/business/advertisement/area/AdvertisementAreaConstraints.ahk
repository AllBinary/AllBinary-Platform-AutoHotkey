; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.area

class AdvertisementAreaConstraints extends JObject {
    static jinterfaces := " AdvertisementAreaConstraintsInterface "
    f_displayInBrowserContraintsInterface := JNull
    f_twoDimensionConstraintsInterface := JNull

    initFields_AdvertisementAreaConstraints() {
    }
    jinit_AdvertisementAreaConstraints_1(l_document) {
        this.jinit_JObject_0()
        this.initFields_AdvertisementAreaConstraints()
        l_node := DomSearchHelper.getNode_2(AdvertisementAreaData.getInstance_0().f_NAME, l_document.getChildNodes_0())
        this.f_displayInBrowserContraintsInterface := DisplayInBrowserContraints().jinit_DisplayInBrowserContraints_1(l_node)
        this.f_twoDimensionConstraintsInterface := TwoDimensionalConstraint().jinit_TwoDimensionalConstraint_1(l_node)
        return this
    }
    setDisplayInBrowserContraints_1(l_displayInBrowserContraintsInterface) {
        this.f_displayInBrowserContraintsInterface := l_displayInBrowserContraintsInterface
    }
    getTwoDimensionContraints_1(l_twoDimensionConstraintsInterface) {
        this.f_twoDimensionConstraintsInterface := l_twoDimensionConstraintsInterface
    }
    getDisplayInBrowserContraints_0() {
        return this.f_displayInBrowserContraintsInterface
    }
    getTwoDimensionContraints_0() {
        return this.f_twoDimensionConstraintsInterface
    }
}


