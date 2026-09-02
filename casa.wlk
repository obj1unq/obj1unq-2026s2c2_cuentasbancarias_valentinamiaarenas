object casa {
    var cuentaBancariaActual = cuentaCorriente
    var montoTotalDeGastosMensual = 0

    method comprar(montoDeGasto) {
      montoTotalDeGastosMensual += montoDeGasto
      cuentaBancariaActual.extraer(montoDeGasto)
    }
}
object cuentaCorriente {
    var saldo = 1

    method depositar(monto){
        saldo += monto
    }

    method extraer(monto){
        saldo -= monto
    }
}

object cuentaConGastosDeMantenimiento {
    var saldo = 1

    method depositar(monto){
        self.validarDeposito(monto)
        saldo += monto - 10
    }

    method extraer(monto){
        saldo -= monto 
    }

    method validarDeposito(monto){
        if (monto <= 10) {
            self.error("El monto a depositar debe ser mayor al costo por operacion")
        }
    }
}