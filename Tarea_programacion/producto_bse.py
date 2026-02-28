from abc import ABC,abstractmethod

def __init__(self,codigo,nombre,precio,stock,categoria):
    self._codigo=codigo
    self._nombre=nombre
    self._precio=precio
    self._stock=stock
    self._categoria=categoria
    @property
    def codigo(self):
        return self.codigo
    @codigo.setter
    def codigo(self):
        return self.codigo
    @codigo.setter
    def codigo(self,valor):
        if not valor or valor.strip()=="":
            raise ValueError("eL CODIGO NO PUEDE ESTAR VACIO")
        self._nombre=valor.strip()
       
            