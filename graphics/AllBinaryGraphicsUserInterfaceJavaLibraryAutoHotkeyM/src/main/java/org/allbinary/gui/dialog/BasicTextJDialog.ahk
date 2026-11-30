; Generated Code Do Not Modify
; package org.allbinary.gui.dialog

class BasicTextJDialog extends JDialog {
    f_closeListenerInterface := JNull
    f_jButton1 := JNull
    f_textJLabel := JNull

    initFields_BasicTextJDialog() {
    }
    jinit_BasicTextJDialog_3(l_parent, l_modal, l_text) {
        this.jinit_JDialog_2(l_parent, l_modal)
        this.initFields_BasicTextJDialog()
        this.initComponents_0()
        this.setText_1(l_text)
        return this
    }
    setText_1(l_text) {
        this.f_textJLabel.setText_1(l_text)
    }
    addCloseListener_1(l_closeListenerInterface) {
        this.f_closeListenerInterface := l_closeListenerInterface
    }
    jinit_BasicTextJDialog_1(l_text) {
        this.jinit_JDialog_0()
        this.initFields_BasicTextJDialog()
        this.initComponents_0()
        this.f_textJLabel.setText_1(l_text)
        return this
    }
    initComponents_0() {
        this.f_jButton1 := JButton().jinit_JButton_0()
        this.f_textJLabel := JLabel().jinit_JLabel_0()
        this.setDefaultCloseOperation_1(WindowConstants.f_DISPOSE_ON_CLOSE)
        this.f_jButton1.setText_1("OK")
        this.f_jButton1.addActionListener_1(BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1().jinit_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1_1(this))
        this.f_textJLabel.setText_1("No Text Set")
        l_layout := GroupLayout().jinit_GroupLayout_1(this.getContentPane_0())
        this.getContentPane_0().setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1(this.f_jButton1)).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addComponent_4(this.f_textJLabel, GroupLayout.f_DEFAULT_SIZE, 184, Short.f_MAX_VALUE))).addContainerGap_0()))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addGap_3(20, 20, 20).addComponent_4(this.f_textJLabel, GroupLayout.f_PREFERRED_SIZE, 20, GroupLayout.f_PREFERRED_SIZE).addGap_3(30, 30, 30).addComponent_1(this.f_jButton1)))
        this.pack_0()
    }
    jButton1ActionPerformed_1(l_evt) {
        this.setVisible_1(false)
        if ((this.f_closeListenerInterface != JNull)) {
            this.f_closeListenerInterface.onClose_0()
        }
    }
    static main_1(l_args) {
        EventQueue.invokeLater_1(BasicTextJDialog_BasicTextJDialog_Anon_main_1().jinit_BasicTextJDialog_BasicTextJDialog_Anon_main_1_0())
    }
}

class BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1() {
    }
        jinit_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jButton1ActionPerformed_1(l_evt)
        }
}

class BasicTextJDialog_BasicTextJDialog_Anon_main_1 extends ARunnable {

    initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1() {
    }
        jinit_BasicTextJDialog_BasicTextJDialog_Anon_main_1_0() {
            this.jinit_ARunnable_0()
            this.initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1()
            return this
        }
        run_0() {
            BasicTextJDialog().jinit_BasicTextJDialog_3(JFrame().jinit_JFrame_0(), true, "Test").setVisible_1(true)
        }
}


