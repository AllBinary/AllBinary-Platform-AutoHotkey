; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.dialog

class RotateJDialog extends JDialog {
    f_logUtil := JNull
    f_hashMap := JNull
    f_angleIncrementJTextField := JNull
    f_jButton1 := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_jPanel1 := JNull
    f_totalRotationJTextField := JNull

    initFields_RotateJDialog() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
    }
    jinit_RotateJDialog_2(l_parent, l_modal) {
        this.jinit_JDialog_2(l_parent, l_modal)
        this.initFields_RotateJDialog()
        this.initComponents_0()
        return this
    }
    initComponents_0() {
        this.f_angleIncrementJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_totalRotationJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_jPanel1 := JPanel().jinit_JPanel_0()
        this.f_jButton1 := JButton().jinit_JButton_0()
        this.setDefaultCloseOperation_1(WindowConstants.f_DISPOSE_ON_CLOSE)
        this.f_angleIncrementJTextField.setText_1("36")
        this.f_jLabel1.setText_1("Angle Increment:")
        this.f_totalRotationJTextField.setText_1("360")
        this.f_jLabel2.setText_1("Total Angular Rotation:")
        this.f_jButton1.setText_1("OK")
        this.f_jButton1.addActionListener_1(RotateJDialog_RotateJDialog_Anon_initComponents_1().jinit_RotateJDialog_RotateJDialog_Anon_initComponents_1_1(this))
        l_jPanel1Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel1)
        this.f_jPanel1.setLayout_1(l_jPanel1Layout)
        l_jPanel1Layout.setHorizontalGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_jPanel1Layout.createSequentialGroup_0().addGap_3(62, 62, 62).addComponent_1(this.f_jButton1).addContainerGap_2(62, Short.f_MAX_VALUE)))
        l_jPanel1Layout.setVerticalGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_jButton1))
        l_layout := GroupLayout().jinit_GroupLayout_1(this.getContentPane_0())
        this.getContentPane_0().setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_TRAILING).addComponent_1(this.f_jLabel1).addComponent_1(this.f_jLabel2)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_UNRELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_5(this.f_totalRotationJTextField, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, 31, Short.f_MAX_VALUE).addComponent_5(this.f_angleIncrementJTextField, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_PREFERRED_SIZE, 31, GroupLayout.f_PREFERRED_SIZE)).addContainerGap_0()).addComponent_5(this.f_jPanel1, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_4(this.f_angleIncrementJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel1)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_4(this.f_totalRotationJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel2)).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 16, Short.f_MAX_VALUE).addComponent_4(this.f_jPanel1, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addContainerGap_0()))
        this.pack_0()
    }
    jButton1ActionPerformed_1(l_evt) {
        try {
            this.f_hashMap.put_2(JInteger.valueOf_1(0), JInteger.valueOf_1(this.f_angleIncrementJTextField.getText_0()))
            this.f_hashMap.put_2(JInteger.valueOf_1(1), JInteger.valueOf_1(this.f_totalRotationJTextField.getText_0()))
            (this.getParent_0()).onHashMap_1(this.f_hashMap)
            this.setVisible_1(false)
        } catch Any as jcaughtN79006e {
            jcaughtN79006 := JR.caught(jcaughtN79006e)
            if (JR.instanceOf(jcaughtN79006, "Exception")) {
                l_e := jcaughtN79006
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_EXCEPTION, this, "jButton1ActionPerformed")
            } else {
                throw jcaughtN79006
            }
        }
    }
    static main_1(l_args) {
        EventQueue.invokeLater_1(RotateJDialog_RotateJDialog_Anon_main_1().jinit_RotateJDialog_RotateJDialog_Anon_main_1_0())
    }
}

class RotateJDialog_RotateJDialog_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1() {
    }
        jinit_RotateJDialog_RotateJDialog_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jButton1ActionPerformed_1(l_evt)
        }
}

class RotateJDialog_RotateJDialog_Anon_main_1 extends ARunnable {

    initFields_RotateJDialog_RotateJDialog_Anon_main_1() {
    }
        jinit_RotateJDialog_RotateJDialog_Anon_main_1_0() {
            this.jinit_ARunnable_0()
            this.initFields_RotateJDialog_RotateJDialog_Anon_main_1()
            return this
        }
        run_0() {
            l_dialog := RotateJDialog().jinit_RotateJDialog_2(JFrame().jinit_JFrame_0(), true)
            l_dialog.addWindowListener_1(RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1().jinit_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1_0())
            l_dialog.setVisible_1(true)
        }
}

class RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 extends WindowAdapter {

    initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1() {
    }
            jinit_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1_0() {
                this.jinit_WindowAdapter_0()
                this.initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1()
                return this
            }
            windowClosing_1(l_e) {
                System.exit_1(0)
            }
}


