class ArmaDeFilo{
  const filo
  const longitud

  method poderDeAtaque() = filo*longitud
}

class ArmaContundente{
  const peso

  method poderDeAtaque() = peso
}

class Armadura {
  method puntosDeArmaduraQueAportaA(luchador)  
}

class Casco inherits Armadura{
  override method puntosDeArmaduraQueAportaA(luchador) = 10
}

class Escudo inherits Armadura{
  override method puntosDeArmaduraQueAportaA(luchador) = 5 + luchador.destreza()*0.1
}

class Gladiador {
  var nivelDevida = 100
  method nivelDevida() = nivelDevida

  method destreza()
  method fuerzaPromedio()
  method defensa() 
  method poderAtaqueArma() 

  method cambiarArma(nueva)

  method serAtacado(daño) {
    nivelDevida = (nivelDevida - daño).max(0)
  }

  method atacarA(otroGladiador) {
    otroGladiador.serAtacado(self.poderDeAtaqueDeGladiador()-otroGladiador.defensa())
  }

  method poderDeAtaqueDeGladiador() = self.poderAtaqueArma() + self.fuerzaPromedio()

  method crearGrupoCon(otroGladiador)

  method pelearContra(otroGladiador) {
    self.atacarA(otroGladiador)
    if (otroGladiador.nivelDevida()>0) {
      otroGladiador.atacarA(self)
    }
  }

  method curar() {
    nivelDevida = 100
  }

  method estaVivo() = nivelDevida > 0

  method gladiadorMasFuerteVivo() = self
}


class Mirmillon inherits Gladiador{
  var fuerzaPromedio
  var armadura
  var arma
  
  override method destreza() = 15 
  override method fuerzaPromedio() = fuerzaPromedio

  override method defensa() = armadura.puntosDeArmaduraQueAportaA(self) + self.destreza()
  override method poderAtaqueArma() = arma.poderDeAtaque()

  override method cambiarArma(nueva) {
    arma = nueva
  }
  method cambiarArmadura(nueva) {
    armadura = nueva
  }

  override method crearGrupoCon(otroGladiador) = new GrupoGladiadores(nombreDelGrupo= "mirmillolandia", gladiadores= [self, otroGladiador], cantidadDePeleas= 0)
}
class Dimachaerus inherits Gladiador{
  var destreza
  const armas = []

  override method destreza() = destreza
  override method fuerzaPromedio() = 10

  override method defensa() = self.destreza()*0.5

  override method cambiarArma(nueva) {
    armas.add(nueva)
  }

  override method poderAtaqueArma() = armas.sum({a=>a.poderDeAtaque()})
  override method atacarA(otroGladiador) { 
    super(otroGladiador);
    destreza += 1

  }

  override method crearGrupoCon(otroGladiador) = new GrupoGladiadores(nombreDelGrupo= "D-" + (self.poderDeAtaqueDeGladiador() + otroGladiador.poderDeAtaqueDeGladiador()), gladiadores= [self, otroGladiador], cantidadDePeleas= 0)
  }

//GRUPO
class GrupoGladiadores{
  const nombreDelGrupo
  const property gladiadores = []
  var property cantidadDePeleas

  method registrarPelea() {
    cantidadDePeleas += 1
  }

  method agregarGladiador(nuevo) {
    gladiadores.add(nuevo)
  }

  method quitarGladiador(nuevo) {
    gladiadores.remove(nuevo)
  }

  method gladiadorMasFuerteVivo() = gladiadores.filter({g=>g.estaVivo()}).max({g=>g.poderDeAtaqueDeGladiador()})

  method curar() {
    gladiadores.forEach({g=>g.curar()})
  }
}

//COLISEO
object coliseo {
  const gruposDeGladiadores = []


  method curarAGladiador(gladiador) {
    gladiador.curar()
  }

  method curar(bando) {
    bando.curar()
  }

  method agregarGrupo(nuevo) {
    gruposDeGladiadores.add(nuevo)
  }

  method pelearGrupos(grupo1, grupo2) {
    grupo1.gladiadorMasFuerteVivo().pelearContra(grupo2.gladiadorMasFuerteVivo())
    grupo1.gladiadorMasFuerteVivo().pelearContra(grupo2.gladiadorMasFuerteVivo())
    grupo1.gladiadorMasFuerteVivo().pelearContra(grupo2.gladiadorMasFuerteVivo())

    grupo1.registrarPelea()
    grupo2.registrarPelea()
  }

  method pelearContraGladiador(grupo, gladiador) {
    grupo.gladiadorMasFuerteVivo().pelearContra(gladiador)
    grupo.gladiadorMasFuerteVivo().pelearContra(gladiador)
    grupo.gladiadorMasFuerteVivo().pelearContra(gladiador)

    grupo.registrarPelea()
  }
}