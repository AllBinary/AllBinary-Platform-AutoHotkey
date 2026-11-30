; Generated Code Do Not Modify
; package org.allbinary.gui.dialog

class FileJDialog extends JDialog {
    f_logUtil := JNull
    f_finishedListenerInterface := JNull
    f_jFileChooser1 := JNull

    initFields_FileJDialog() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_FileJDialog_0() {
        this.jinit_JDialog_0()
        this.initFields_FileJDialog()
        this.initComponents_0()
        this.getJFileChooser1_0().setMultiSelectionEnabled_1(true)
        return this
    }
    jinit_FileJDialog_2(l_parent, l_modal) {
        this.jinit_JDialog_2(l_parent, l_modal)
        this.initFields_FileJDialog()
        this.initComponents_0()
        this.getJFileChooser1_0().setMultiSelectionEnabled_1(true)
        return this
    }
    addFinishedListener_1(l_finishedListenerInterface) {
        this.f_finishedListenerInterface := l_finishedListenerInterface
    }
    initComponents_0() {
        this.f_jFileChooser1 := JFileChooser().jinit_JFileChooser_0()
        this.setDefaultCloseOperation_1(WindowConstants.f_DISPOSE_ON_CLOSE)
        this.f_jFileChooser1.addActionListener_1(FileJDialog_FileJDialog_Anon_initComponents_1().jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1(this))
        l_layout := GroupLayout().jinit_GroupLayout_1(this.getContentPane_0())
        this.getContentPane_0().setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING, l_layout.createSequentialGroup_0().addContainerGap_2(org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).add_4(this.f_jFileChooser1, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addContainerGap_0()))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_layout.createSequentialGroup_0().addContainerGap_0().add_4(this.f_jFileChooser1, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, 357, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addContainerGap_2(org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        this.pack_0()
    }
    jFileChooser1ActionPerformed_1(l_evt) {
        this.f_logUtil.putF_3(("Starting Action Command: " . JR.str(l_evt.getActionCommand_0())), this, "ActionPerformed")
        l_files := this.getJFileChooser1_0().getSelectedFiles_0()
        if ((JR.eq(l_evt.getActionCommand_0(), this.getJFileChooser1_0().f_CANCEL_SELECTION))) {
            this.setVisible_1(false)
        }
        if ((JR.eq(l_evt.getActionCommand_0(), this.getJFileChooser1_0().f_APPROVE_SELECTION))) {
            if (((l_files != JNull) && (l_files.Length > 0))) {
                this.f_finishedListenerInterface.onFiles_1(l_files)
            }
        }
    }
    static main_1(l_args) {
        EventQueue.invokeLater_1(FileJDialog_FileJDialog_Anon_main_1().jinit_FileJDialog_FileJDialog_Anon_main_1_0())
    }
    getJFileChooser1_0() {
        return this.f_jFileChooser1
    }
    setJFileChooser1_1(l_jFileChooser1) {
        this.f_jFileChooser1 := l_jFileChooser1
    }
}

class FileJDialog_FileJDialog_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_FileJDialog_FileJDialog_Anon_initComponents_1() {
    }
        jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_FileJDialog_FileJDialog_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jFileChooser1ActionPerformed_1(l_evt)
        }
}

class FileJDialog_FileJDialog_Anon_main_1 extends ARunnable {

    initFields_FileJDialog_FileJDialog_Anon_main_1() {
    }
        jinit_FileJDialog_FileJDialog_Anon_main_1_0() {
            this.jinit_ARunnable_0()
            this.initFields_FileJDialog_FileJDialog_Anon_main_1()
            return this
        }
        run_0() {
            FileJDialog().jinit_FileJDialog_2(JFrame().jinit_JFrame_0(), true).setVisible_1(true)
        }
}


