from  modelos.cuenta_bancaria import CuentaBancaria
class CuentaAhorro(CuentaBancaria):
    def __init__(self,numero_cuenta,titular,saldo)#llamada al constructor de la clase
    super().__init__(numero_cuenta,titular,saldo,tasa_interes):
    self._tasa_interes= tasa_interes
    def retirar(self,cantidad):
        if cantidad <=0:
            print("Cantidad de retiro invalida.")
            return
        if self.saldo>=cantidad:
            self._saldo>=cantidad#deberia acceder a un metodod protegido para modifiucar
        else:
            print("Cantidad de deposito iunvalida")
           
            def mostrar_info(self):
            print(f"Numero de Cuenta:{self._numero_cuenta}")
            print(f"Titular:{self._titular}")
            print(f"Saldo:{self._saldo}")
                      