class Autos {
  var property color

  method capacidadPasajeros() 
  method velocidadMaxima()
  method peso()
}

class ChevroletCorsa inherits Autos {
  override method color() = "Rosa"

  override method capacidadPasajeros() = 4
  override method velocidadMaxima() = 150
  override method peso() = 1300
}
class RenaultKwid  inherits Autos{
  var tieneTanque = true

  method sacarTanque() {tieneTanque = false}
  method ponerTanque() {tieneTanque = true} 
  override method capacidadPasajeros() {if (!tieneTanque) return 4 else return 3}

  override method velocidadMaxima() {if (tieneTanque) return 120 else return 110}
  override method peso() {if (tieneTanque) return 1200 + 150 else return 1200}

  override method color() = "Azul"
}
object trafic {
  var tipoInterior = comodo
  var motorActual = pulenta
  method cambiarMotor(motorNuevo) {motorActual = motorNuevo}
  method cambiarInterior(interiorNuevo) {tipoInterior = interiorNuevo}

  method capacidadPasajeros() = tipoInterior.capacidad()
  method peso() = tipoInterior.peso() + motorActual.peso() + 4000
  method velocidadMaxima() = motorActual.velocidad()

  method color() = "Blanco"
}
// Cosas de la Trafic
object comodo {
  method peso() = 700
  method capacidad() = 5
}
object popular {
  method peso() = 1000
  method capacidad() = 12
}
object pulenta {
  method peso() = 800
  method velocidad() = 130
}
object bataton {
  method peso() = 500
  method velocidad() = 80
}