import universidades.*
class Empresa {
    const property contratados
    const honorarioDeReferencia
    const clientes = []

    method contratadosDeLaUniversidad_(unaUniversidad) = contratados.count({ c => c.universidad() == unaUniversidad })
    method profesionalesCaros() = contratados.filter({ c => c.honorarioPorHora() > honorarioDeReferencia })
    method universidadesDeLosContratados() = contratados.map({ c => c.universidad() }).asSet()
    method profesionalMasBarato() = contratados.min({ c => c.honorarioPorHora() })
    method esDeGenteAcotada() = !contratados.any({ c => c.provinciasDondePuedeTrabajar().size() > 3 })
    method esPocoAtractivo_(unProfesional) {
        return
        self.provinciasDondeSePuedeBrindarServicio().difference(unProfesional.provinciasDondePuedeTrabajar().asSet()).isEmpty() &&
        self.profesionalMasBarato().honorarioPorHora() < unProfesional.honorarioPorHora()
    }
    method provinciasDondeSePuedeBrindarServicio() = contratados.map({ c => c.provinciasDondePuedeTrabajar() }).flatten().asSet()

    //solicitantes-clientes
    method puedeSatisfacerA_(unSolicitante) = contratados.any({ c => unSolicitante.puedeSerAtendidaPor_(c) })
    method empleadoQuePuedeDarServicioA_(unSolicitante) = contratados.find({ c => unSolicitante.puedeSerAtendidaPor_(c) })
    method darServicioA_(unSolicitante) {
        if(self.puedeSatisfacerA_(unSolicitante)){
            self.empleadoQuePuedeDarServicioA_(unSolicitante).cobrar(self.empleadoQuePuedeDarServicioA_(unSolicitante).honorarioPorHora())
            clientes.add(unSolicitante)
        } else self.error("No se cumplen los requisitos para brindar un servicio")
    }

    method nroDeClientes() = clientes.size()
    method tieneComoClienteA_(unSolicitante) = clientes.contains(unSolicitante)
}   