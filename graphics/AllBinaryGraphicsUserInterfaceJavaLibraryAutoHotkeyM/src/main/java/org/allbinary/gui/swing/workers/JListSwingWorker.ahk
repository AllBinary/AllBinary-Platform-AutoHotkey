; Generated Code Do Not Modify
; package org.allbinary.gui.swing.workers

class JListSwingWorker extends SwingWorker {
    f_jList := JNull
    f_listModel := JNull

    initFields_JListSwingWorker() {
    }
    jinit_JListSwingWorker_2(l_jList, l_listModel) {
        this.jinit_SwingWorker_0()
        this.initFields_JListSwingWorker()
        this.setJList_1(l_jList)
        this.setListModel_1(l_listModel)
        return this
    }
    doInBackground_0() {
        return JNull
    }
    done_0() {
        this.getJList_0().setModel_1(this.getListModel_0())
    }
    getJList_0() {
        return this.f_jList
    }
    setJList_1(l_jList) {
        this.f_jList := l_jList
    }
    getListModel_0() {
        return this.f_listModel
    }
    setListModel_1(l_listModel) {
        this.f_listModel := l_listModel
    }
}


