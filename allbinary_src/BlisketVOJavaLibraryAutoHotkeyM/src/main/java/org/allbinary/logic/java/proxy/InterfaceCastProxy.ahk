; Generated Code Do Not Modify
; package org.allbinary.logic.java.proxy

class InterfaceCastProxy extends JObject {
    static jinterfaces := " InvocationHandler "
    f_anyType := JNull

    initFields_InterfaceCastProxy() {
    }
    jinit_InterfaceCastProxy_1(l_anyType) {
        this.jinit_JObject_0()
        this.initFields_InterfaceCastProxy()
        this.f_anyType := l_anyType
        return this
    }
    static newInstance_1(l_anyType) {
        return Proxy.newProxyInstance_3(JR.getClass(l_anyType).getClassLoader_0(), JR.getClass(l_anyType).getInterfaces_0(), InterfaceCastProxy().jinit_InterfaceCastProxy_1(l_anyType))
    }
    invoke_3(l_proxyObject, l_proxyMethod, l_proxyArgs) {
        l_methodName := l_proxyMethod.getName_0()
        l_realMethod := JR.getClass(this.f_anyType).getMethod_2(l_methodName, l_proxyMethod.getParameterTypes_0())
        if ((!l_realMethod.isAccessible_0())) {
            l_realMethod.setAccessible_1(true)
        }
        return l_proxyMethod.invoke_2(this.f_anyType, l_proxyArgs)
    }
}


