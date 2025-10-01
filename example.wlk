// REPL -> cmd + shift + p.
object plazoFijo {
  method tasa(monto) = if (monto > 100000) 1.15 else 1.08
  
  method rendimiento(monto) = monto * self.tasa(monto)
}

object fondoFima {
  var property generador = generadorRandom
  
  method rendimiento(monto) = monto * generador.valor()
}

object generadorRandom {
  method valor() = 0.randomUpTo(2)
}

object monedero {
  var dineroEnCuenta = 50000
  const inversiones = [fondoFima, plazoFijo]
  
  method ponerDinero(monto) {
    self.verificarMonto(monto)
    dineroEnCuenta += monto
  }
  
  method sacarDinero(monto) {
    self.verificarMonto(monto)
    if (monto > dineroEnCuenta) {
      throw new DomainException(
        message = "El monto a retirar no puede ser mayor a " + dineroEnCuenta
      )
    }
    dineroEnCuenta -= monto
  }
  
  method verificarMonto(monto) {
    if (monto < 0) {
      throw new DomainException(
        message = "El monto ingresado no puede ser negativo."
      )
    }
  }
  
  method buenasInversiones() = inversiones.filter(
    { inversion => inversion.rendimiento(
        dineroEnCuenta
      ) >= (dineroEnCuenta * 1.1) }
  )
}