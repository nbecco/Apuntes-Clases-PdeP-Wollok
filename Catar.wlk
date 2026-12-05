// PRACTICA RECUPERATORIO WOLLOK

class Cocinero {
    var especialidad

    method cambiarEspecialidad(nuevaEspecialidad) {
        especialidad = nuevaEspecialidad
    }

    method cocinar() = especialidad.cocinar()

    method catar(plato) = especialidad.catar(plato)
}

class Pastelero {
    const nivelDulzorDeseado

    method catar(plato) = ((5 * plato.cantAzucar()) / nivelDulzorDeseado).min(10)

    method cocinar() = new Postre(colores = nivelDulzorDeseado/50)
}

class Chef {
    const cantCaloriasDeseadas

    method platoCumpleExpectativa(plato) = plato.esBonito() and cantCaloriasDeseadas >= plato.cantCalorias()

    method catar(plato) = if( self.platoCumpleExpectativa(plato) ) 10 else 0

    method cocinar() = new Principal(cantAzucar = cantCaloriasDeseadas, esBonito = true)
}

class SousChef inherits Chef {
    override method catar(plato) = if( self.platoCumpleExpectativa(plato) ) 10 else (plato.cantCalorias() / 100).min(6)

    override method cocinar() = new Entrada()
}



class Platos {
    const baseCalorias = 100

    method cantCalorias() = 3 * self.cantAzucar() + baseCalorias

    method cantAzucar() // Abstract
    method esBonito() // Abstract
}

class Entrada inherits Platos {
    override method cantAzucar() = 0
    override method esBonito() = true
}
class Principal inherits Platos {
    const cantAzucar
    const esBonito

    override method cantAzucar() = cantAzucar
    override method esBonito() = esBonito
}
class Postre inherits Platos {
    const colores
    override method cantAzucar() = 120
    override method esBonito() = colores > 3
}


class Torneo {
    const platosDeParticipantes = []
    const catadores = []

    method sumarParticipaciones(cocinero) {
        platosDeParticipantes.add(cocinero.cocinar())
    }

    method puntuacionTotal(plato) = catadores.sum({ catador => catador.catar(plato) })

    method ganador() {
        if( platosDeParticipantes.isEmpty() ) {
            throw new DomainException(message = "No hay participantes")
        }
        return platosDeParticipantes.max({ plato => self.puntuacionTotal(plato) }).cocinero()
    }
}