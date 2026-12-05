// PRACTICA RECUPERATORIO WOLLOK

class Empleado {
    var property puesto
    var salud = 100
    const habilidades = []

    method cumplir(mision) {

    }

    method estaIncapacitado() = salud < self.saludCritica()

    method saludCritica() = puesto.saludCritica()

    method puedeUsar(habilidad) = not self.estaIncapacitado() && self.poseeHabilidad(habilidad)

    method poseeHabilidad(habilidad) = habilidades.contains(habilidad)

    method recibirDaño(cantidad) {
        salud -= cantidad
    }

    method finalizarMision(mision) {
        if( salud > 0 ) {
            self.completarMision(mision)
        }
    }

    method completarMision(mision) {
        puesto.completarMision(mision)
    }

    method agregarHabilidades(nuevasHabilidad) {
        habilidades.add(nuevasHabilidad)
    }
}

class Mision {
    var peligrosidad
    const habilidadesRequeridas = []

    method serCumplidaPor(asignado) {
        if( not self.reuneHabilidadesRequeridas(asignado) ) {
            throw new DomainException(message = "La mision no se puede cumplir")
        }
        asignado.recibirDaño(peligrosidad)
        asignado.finalizarMision(self)
    }

    method reuneHabilidadesRequeridas(asignado) = habilidadesRequeridas.all({ habilidad => asignado.puedeUsar(habilidad)} )

    method enseñarHabilidades(empleado) {
        self.habilidadesRequeridasQueNoPosee(empleado).forEach({ habilidad => empleado.agregarHabilidades(habilidad) })
    }

    method habilidadesRequeridasQueNoPosee(empleado) = habilidadesRequeridas.filter({ habilidad => not empleado.poseeHabilidad(habilidad) })
}

class Jefe inherits Empleado {
    const subordinados = []

    override method poseeHabilidad(habilidad) = super(habilidad) or self.habilidadesSubordinados(habilidad)

    method habilidadesSubordinados(habilidad) = subordinados.any({ subordinado => subordinado.puedeUsar(habilidad) })
}

object puestoEspia {
    method saludCritica() = 15

    method completarMision(mision, empleado) {
        mision.enseñarHabilidades(empleado)
    }
}

class PuestoOficinista {
    var cantEstrellas = 0

    method saludCritica() = 40 - 5 * cantEstrellas

    method completarMision(mision) {
        cantEstrellas += 1
    }

    method convertirseEnEspia(empleado) {
        if( cantEstrellas < 3 ) {
            throw new DomainException(message = "No se puede convertir en espia")
        }
        empleado.puesto(puestoEspia)
    }
}

class Equipo {
    const empleados = []

    method puedeUsarHabilidad(habilidad) = empleados.any({ empleado => empleado.puedeUsar(habilidad) })

    method recibirDaño(cantidad) {
        empleados.forEach({ empleado => empleado.recibirDaño(cantidad / 3) })
    }

    method finalizarMision(mision) {
        empleados.forEach({ empleado => empleado.finalizarMision(mision) })
    }
}