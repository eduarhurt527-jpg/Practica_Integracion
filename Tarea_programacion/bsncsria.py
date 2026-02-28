from abc import ABC ,abstractmethod
#define clased abztrracta CuentaBancaria
class CuentaBancaria(ABC):
    #cLASE ABSTRACTA QUE REPRESENTA CUENTA GENERICA
    def __init__(self,numero_cuenta,titular,saldo):
        self.numero_cuenta=numero_cuenta
        self.saldo_titular=titular
        self.saldo=saldo
        #propiedades  getters
        @property
        def numero_cuenta(self):
            return self._numero_cuenta
        @property
        def titular(self):
            return self._titular
        @property
        def saldo(self):
            return self._saldo#retorna saldo
        #Metodos comunes
        def depositar(self,cantidad):
            if cantidad>0:
                self._saldo+=cantidad
                print(f"deposito exitoso:{cantidad}.Nuevo saldo: {self._saldo}")
            else:
                print("Cantidad de deposito invalido")
        #mostrar la ionformacion e imprimir el valor
        def mostrar_info(self):
            print(f"Numero de Cuenta:{self._numero_cuenta}")
            print(f"Titular:{self.titular}")
            print(f"Saldo:{self._saldo}")
        #metodo abstracto
        @abstractmethod
        def retirar(self,cantidad):
            pass #indicamos que el metodo no tiene implementacion en clase base
        
    