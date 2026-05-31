class Persona {
    const provinciaDeResidencia

    method puedeSerAtendidaPor_(unProfesional) = unProfesional.provinciasDondePuedeTrabajar().contains(provinciaDeResidencia)
}

class Institucion {
    const universidadesReconocidas

    method puedeSerAtendidaPor_(unProfesional) = universidadesReconocidas.any({ u => u == unProfesional.universidad() })
}

class Club {
    const ubicacionDeSedes
    
    method puedeSerAtendidaPor_(unProfesional) = ubicacionDeSedes.any({ u => unProfesional.provinciasDondePuedeTrabajar().contains(u) })
}