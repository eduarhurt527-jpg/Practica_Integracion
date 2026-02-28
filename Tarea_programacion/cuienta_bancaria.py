from typing import List,Optional
from modelos.cujenta_bancaria import CuentaBancaria
from modelos.cuenta_especificas import 
class Banco:
    def __init__(self,nombre):
        pass
        self._nombre=nombre
        self._cuentas:List[CuentaBancaria]=[]
    def agregar_cuenta(self,cuenta:CuentaBancaria):
            self._cuentas.append(cuenta)
            print(f"Cuenta{cuenta.nujmero_cuenta}"
    def listar_cujentas(self)):
            if not self._cujentas:
                    print("No hay cuentas en el banco.")
                    return
            for cuenta in self._cuentas:
                    cuenta.mostrar_info()
                    print("-----------------")
                    def buscar_cujenta(self,numero_cuenta)->Optional[CuentaBancaria]:
             for cuenta in self._cuentas:
                 if cuenta.numero_cuenta == numero_cuenta:
                    return cuenta
                    return None
                    
        