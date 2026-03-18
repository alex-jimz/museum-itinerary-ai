;==============================================================================
;===                               CLASES                                   ===
;==============================================================================

(defclass Epoca
    (is-a USER)
    (role concrete)
    (pattern-match reactive)
    (slot nombreEpoca
        (type STRING)
        (create-accessor read-write))
    (slot anyoInicioEpoca
        (type SYMBOL)   
        (create-accessor read-write))
)

(defclass Estilo
    (is-a USER)
    (role concrete)
    (pattern-match reactive)
    (slot nombreEstilo
        (type STRING)
        (create-accessor read-write))
)

(defclass Obra
    (is-a USER)
    (role concrete)
    (pattern-match reactive)
    (slot epoca_es
        (type INSTANCE)
        (create-accessor read-write))
    (slot esta_en
        (type INSTANCE)
        (create-accessor read-write))
    (multislot estilo_es
        (type INSTANCE)
        (create-accessor read-write))
    (slot hecha_por
        (type INSTANCE)
        (create-accessor read-write))
    (multislot tematica_es
        (type INSTANCE)
        (create-accessor read-write))
    (slot anyo_creacion
        (type SYMBOL)
        (create-accessor read-write))
    (slot complejidad
        (type SYMBOL)
        (create-accessor read-write))
    (slot dimensiones
        (type STRING)
        (create-accessor read-write))
    (slot relevancia
        (type SYMBOL)
        (create-accessor read-write))
    (slot tituloObra
        (type STRING)
        (create-accessor read-write))
)

(defclass Pintor
    (is-a USER)
    (role concrete)
    (pattern-match reactive)
    (multislot trabaja_epoca
        (type INSTANCE)
        (create-accessor read-write))
    (slot anyoFinActividad
        (type SYMBOL)
        (create-accessor read-write))
    (slot anyoInicioActividad
        (type SYMBOL)
        (create-accessor read-write))
    (slot nacionalidad
        (type STRING)
        (create-accessor read-write))
    (slot nombrePintor
        (type STRING)
        (create-accessor read-write))
)

(defclass Sala
    (is-a USER)
    (role concrete)
    (pattern-match reactive)
    (slot idSala
        (type SYMBOL)
        (create-accessor read-write))
)

(defclass Tematica
    (is-a USER)
    (role concrete)
    (pattern-match reactive)
    (slot nombreTematica
        (type STRING)
        (create-accessor read-write))
)

(defclass Visita
    (is-a USER)
    (role concrete)
    (pattern-match reactive)
    (slot conocimientoArte
        (type SYMBOL)
        (create-accessor read-write))
    (slot diasVisita
        (type SYMBOL)
        (create-accessor read-write))
    (slot horasVisita
        (type SYMBOL)
        (create-accessor read-write))
    (slot tipoGrupo
        (type SYMBOL)
        (create-accessor read-write))
    (slot complejidad
        (type SYMBOL)
        (create-accessor read-write))
    (slot paciencia
        (type SYMBOL)
        (create-accessor read-write))
    (slot desviacion
        (type SYMBOL)
        (create-accessor read-write))
    (slot comodidad
        (type SYMBOL)
        (create-accessor read-write))
    (slot hayNinyos
        (type SYMBOL)
        (create-accessor read-write))
    (multislot gustos
        (create-accessor read-write))
)

;==============================================================================
;===                             TEMPLATES                                  ===
;==============================================================================

; Templates para almacenar los datos recabados atraves de las preguntas a los visitantes
(deftemplate MAIN::info-visita
	(slot dias (type INTEGER)  (default -1))
	(slot horas (type INTEGER)  (default -1))
  	(slot ninos (type SYMBOL) (allowed-symbols TRUE FALSE INDEF) (default INDEF))
	(slot personas (type INTEGER)  (default -1))
	(slot conocimiento 
		(type SYMBOL) 
		(allowed-symbols principiante intermedio avanzado experto INDEF) 
		(default INDEF))
)

(deftemplate MAIN::intereses
	(multislot pintores)
    (multislot estilos)
	(multislot epocas)
	(multislot temas)
)

; Templates para almacenar las relaciones entre las obras y alguna caracteristica relativa a la visita
(deftemplate MAIN::pair-obra-interes
	(slot obra )
	(slot interes (type SYMBOL))
)

(deftemplate MAIN::pair-obra-tiempo
	(slot obra )
    (slot tiempo (type SYMBOL))
)

;Templates que actuan como colas para gestionar la logica de las reglas en los modulos
(deftemplate MAIN::obrasPorInteres
    (multislot obras)
)

(deftemplate MAIN::obrasPorCompatibilidad
    (multislot obras)
)

(deftemplate MAIN::obrasVisita
	(multislot obras)
)

(deftemplate MAIN::compatibilidadObras
    (multislot indispensable)
    (multislot alta)
    (multislot media)
    (multislot poca)
    (multislot nula)
)

;Template donde se almacena el resultado final
(deftemplate  MAIN::resultado-auxiliar-funcion
    (multislot lista-seleccionada)
    (slot tiempo-total)
)

;==============================================================================
;===                                MAIN                                    ===
;==============================================================================

(defmodule MAIN (export ?ALL))

(defmodule modulo-preguntas
	(import MAIN ?ALL)
	(export ?ALL)
)

(defmodule modulo-abstraccion
	(import MAIN ?ALL)
	(import modulo-preguntas ?ALL)
	(export ?ALL)
)

(defmodule modulo-seleccion
	(import MAIN ?ALL)
	(export ?ALL)
)

(defmodule modulo-refinamiento
	(import MAIN ?ALL)
	(import modulo-seleccion ?ALL)
	(export ?ALL)
)

(defmodule modulo-visita
	(import MAIN ?ALL)
  (import modulo-refinamiento ?ALL)
	(export ?ALL)
)

(defmodule modulo-asociacionHeuristicaCompatibilidad
	(import MAIN ?ALL)
	(export ?ALL)
)

(defmodule modulo-asociacionHeuristicaTiempo
	(import MAIN ?ALL)
	(export ?ALL)
)

(defrule MAIN::inicio-programa "regla inicial"
	(declare (salience 10))
	=>
	(printout t "********************************************" crlf)
	(printout t "*     Bienvenido al sistema de museos     *" crlf)
	(printout t "*   Disfruta de una experiencia unica de   *" crlf)
	(printout t "*      arte y cultura en nuestro museo.   *" crlf)
	(printout t "********************************************" crlf)
	(assert (intereses (pintores nil) (estilos nil) (epocas nil) (temas nil)))
    (assert (compatibilidadObras))
    (assert (obrasPorCompatibilidad))
    (make-instance visita of Visita
        (diasVisita nil)
        (horasVisita nil)
        (tipoGrupo nil)
        (conocimientoArte nil)
        (hayNinyos nil)
        (comodidad nil)
        (paciencia nil)
        (desviacion nil)
        (complejidad nil)
        (gustos nil)
    )
	(focus modulo-preguntas)
)

;==============================================================================
;===                             FUNCIONES                                  ===
;==============================================================================

; Realiza pregunta a los visitantes con respuesta dentro de unos valores permitidos
(deffunction modulo-preguntas::pregunta (?pregunta $?valores-permitidos)
	(progn
		(format t "%s (%s) " ?pregunta (implode$ ?valores-permitidos))
		(printout t crlf)
		(bind ?respuesta (read))
		(while (not (member$ ?respuesta ?valores-permitidos)) do
			(format t "%s (%s) " ?pregunta (implode$ ?valores-permitidos))
			(printout t crlf)
			(bind ?respuesta (read))
		)
		?respuesta
	)
)

; Realiza pregunta a los visitantes con respuesta si o no
(deffunction modulo-preguntas::si-o-no-p (?pregunta)
	(progn
		(bind ?respuesta (pregunta ?pregunta si no s n))
		(if (or (eq ?respuesta si) (eq ?respuesta s))
			then TRUE
			else FALSE
		)
	)
)

; Realiza pregunta a los visitantes con respuesta numerica en un determinado rango 
(deffunction modulo-preguntas::pregunta-numerica (?pregunta ?rangini ?rangfi)
    (progn
        (format t "%s [%d, %d] " ?pregunta ?rangini ?rangfi)
        (bind ?respuesta (read))
        (while (not (and (>= ?respuesta ?rangini) (<= ?respuesta ?rangfi))) do
            (format t "%s [%d, %d] " ?pregunta ?rangini ?rangfi)
			(printout t crlf)
            (bind ?respuesta (read))
        )
        ?respuesta
    )
)

; Realiza pregunta a los visitantes con respuesta que sera una lista de elementos
(deffunction modulo-preguntas::pregunta-lista (?pregunta)
    (progn
		(printout t ?pregunta crlf)
        (bind ?resposta (readline)) 
        (bind ?res (explode$ ?resposta))
        ?res
    )
)

; Realiza pregunta a los visitantes sobre sus intereses
(deffunction modulo-preguntas::pregunta-intereses (?parametro ?pregunta ?opciones)
    (progn
        (printout t "Lista de " ?parametro " disponibles:" crlf)
        (loop-for-count (?indice 1 (length$ ?opciones)) do
            (bind ?opcion (nth$ ?indice ?opciones)) 
            (printout t ?indice ". " ?opcion crlf)
        )

        (bind ?indices (pregunta-lista ?pregunta))

        (bind ?seleccion (create$))
        (foreach ?i ?indices
            (bind ?indice ?i)
            (if (and (>= ?indice 1) (<= ?indice (length$ ?opciones)))
                then 
                (progn
                    (bind ?opcion (nth$ ?indice ?opciones)) 
                    (bind ?seleccion (create$ ?seleccion ?opcion)) 
                )
            )
        )
        ?seleccion
    )
)

;Calcula la puntuacion de una obra en base a los gustos del visitante
(deffunction modulo-seleccion::calcular-interes-gustos (?obra ?gustos)
    (progn
        (bind ?interes 0)

        (bind ?epoca (send ?obra get-epoca_es))
        (bind ?estilo (send ?obra get-estilo_es))
        (bind ?pintor (send ?obra get-hecha_por))
        (bind ?tematica (send ?obra get-tematica_es))
        
        (if (member$ (send ?epoca get-nombreEpoca) ?gustos) then
            (bind ?interes (+ ?interes 1))
        )
        

        (foreach ?s ?estilo
            (if (member$ (send ?s get-nombreEstilo) ?gustos) then
            (bind ?interes (+ ?interes 1))
            )
        )

        (if (member$ (send ?pintor get-nombrePintor) ?gustos) then
            (bind ?interes (+ ?interes 1))
        )
        

        (foreach ?t ?tematica
            (if (member$ (send ?t get-nombreTematica) ?gustos) then
            (bind ?interes (+ ?interes 1))
            )
        )

        ?interes
    )
)

;Función auxiliar para construir la solución concreta a partir de las abstracciones de las obras
(deffunction modulo-refinamiento::refinamientoLista (?lista-ordenada ?tiempo-total ?lista-seleccionada)
    (foreach ?item ?lista-ordenada
        (progn
            (bind ?obra (fact-slot-value ?item obra))
            (bind ?tiempo-obra 
                (if (eq (fact-slot-value ?item tiempo) alto) then 10
                else (if (eq (fact-slot-value ?item tiempo) medio) then 8
                else (if (eq (fact-slot-value ?item tiempo) bajo) then 5
                else 2))))

            (if (>= ?tiempo-total ?tiempo-obra) then
                (progn
                    (bind ?tiempo-total (- ?tiempo-total ?tiempo-obra))
                    (bind ?pair (assert (pair-obra-tiempo (obra ?obra) (tiempo ?tiempo-obra))))
                    (bind ?lista-seleccionada (create$ ?pair ?lista-seleccionada))
                )
            else
                (return (assert (resultado-auxiliar-funcion (lista-seleccionada ?lista-seleccionada) (tiempo-total ?tiempo-total))))
            )
            
        )
    )
    (return (assert (resultado-auxiliar-funcion (lista-seleccionada ?lista-seleccionada) (tiempo-total ?tiempo-total))))
) 

;Escogemos las obras que van a acabar en la visita final
;Comprobamos progresivamente si sobra tiempo a medida que añadimos obras menos importantes para la visita a la solución
(deffunction modulo-refinamiento::calcular-tiempo-y-seleccionar-obras ()
    (progn
        (bind ?visita (nth$ 1 (find-fact ((?v info-visita)) TRUE)))
        (bind ?tiempo-total (* 60 
                      (fact-slot-value ?visita dias) 
                      (fact-slot-value ?visita horas)))

		(bind ?ranking-fact (nth$ 1 (find-fact ((?f compatibilidadObras)) TRUE)))
        
        (bind ?lista-seleccionada (create$))

        (bind ?lista-ordenada (fact-slot-value ?ranking-fact indispensable))
        (bind ?resultado (refinamientoLista ?lista-ordenada ?tiempo-total ?lista-seleccionada))
        (bind ?lista-seleccionada (fact-slot-value ?resultado lista-seleccionada))
        (bind ?tiempo-total (fact-slot-value ?resultado tiempo-total))

        (bind ?lista-ordenada (fact-slot-value ?ranking-fact alta))
        (bind ?resultado (refinamientoLista ?lista-ordenada ?tiempo-total ?lista-seleccionada))
        (bind ?lista-seleccionada (fact-slot-value ?resultado lista-seleccionada))
        (bind ?tiempo-total (fact-slot-value ?resultado tiempo-total))

        (bind ?lista-ordenada (fact-slot-value ?ranking-fact media))
        (bind ?resultado (refinamientoLista ?lista-ordenada ?tiempo-total ?lista-seleccionada))
        (bind ?lista-seleccionada (fact-slot-value ?resultado lista-seleccionada))
        (bind ?tiempo-total (fact-slot-value ?resultado tiempo-total))

        (bind ?lista-ordenada (fact-slot-value ?ranking-fact poca))
        (bind ?resultado (refinamientoLista ?lista-ordenada ?tiempo-total ?lista-seleccionada))
        (bind ?lista-seleccionada (fact-slot-value ?resultado lista-seleccionada))
        (bind ?tiempo-total (fact-slot-value ?resultado tiempo-total))

        (bind ?lista-ordenada (fact-slot-value ?ranking-fact nula))
        (bind ?resultado (refinamientoLista ?lista-ordenada ?tiempo-total ?lista-seleccionada))
        (bind ?lista-seleccionada (fact-slot-value ?resultado lista-seleccionada))
        (bind ?tiempo-total (fact-slot-value ?resultado tiempo-total))

        ?lista-seleccionada
    )
)

;Funcion de ordenación para que las obras se ordenen por epoca
(deffunction modulo-seleccion::pairComp (?a ?b)
	(>= (send (send (fact-slot-value ?a obra) get-epoca_es) get-anyoInicioEpoca) (send (send (fact-slot-value ?b obra) get-epoca_es) get-anyoInicioEpoca))
)

;==============================================================================
;===                              REGLAS                                    ===
;==============================================================================

;==============================================================================
;---                        MODULO DE PREGUNTAS                             ---
;==============================================================================
; Modulo donde se obteniene informacion sobre los visitantes y sus preferencias

(defrule modulo-preguntas::pregunta-dias "Cuantos dias visitaras el museo?"
	(declare (salience 10))
	(not (info-visita))
    =>
    (bind ?dias (pregunta-numerica "Cuantos dias visitaras el museo?" 1 10))
    (assert (info-visita (dias ?dias)))
)

(defrule modulo-preguntas::pregunta-horas "Cuantas horas por dia visitaras el museo?"
	(declare (salience 10))
    ?visita <- (info-visita (horas -1))
    =>
    (bind ?horas (pregunta-numerica "Cuantas horas por dia visitaras el museo?" 1 12))
    (modify ?visita (horas ?horas))
)

(defrule modulo-preguntas::pregunta-personas "Cuantas personas visitaran el museo?"
	(declare (salience 10))
    ?visita <- (info-visita (personas -1))
    =>
    (bind ?personas (pregunta-numerica "Cuantas personas visitaran el museo?" 1 50))
    (modify ?visita (personas ?personas))
)

(defrule modulo-preguntas::pregunta-ninos "Vienen ninyos en la visita?"
	(declare (salience 10))
    ?visita <- (info-visita (ninos INDEF))
    =>
    (bind ?hay-ninos (si-o-no-p "Vienen ninyos en la visita? (si/s, no/n)"))
    (modify ?visita (ninos ?hay-ninos))
)

(defrule modulo-preguntas::pregunta-conocimiento "Cual es el nivel de conocimiento de la visita?" 
	(declare (salience 10))
    ?visita <- (info-visita (conocimiento INDEF))
    =>
    (bind ?nivel 
          (pregunta "Cual es el nivel de conocimiento artistico de la visita?" principiante intermedio avanzado experto))
    (modify ?visita (conocimiento ?nivel))
)

(defrule modulo-preguntas::pregunta-pintores "Preguntar por pintores de interes"
	(declare (salience 9))
	?intereses <- (intereses (pintores nil)) 
    =>
    (progn
        (bind ?elementos (find-all-instances ((?p Pintor)) TRUE))
        (bind ?nombres-elementos (create$))
        (loop-for-count (?indice 1 (length$ ?elementos)) do
            (bind ?elemento (nth$ ?indice ?elementos)) 
            (bind ?nombres-elementos (create$ ?nombres-elementos (send ?elemento get-nombrePintor)))
        )

        (bind ?seleccion (modulo-preguntas::pregunta-intereses "pintores" "Que pintores le interesan? Introduzca los numeros separados por espacios (por ejemplo, 1 2 3)." ?nombres-elementos))

		(modify ?intereses (pintores ?seleccion))
    )
)

(defrule modulo-preguntas::pregunta-temas "Preguntar por tematicas de interes"
	(declare (salience 9))
	?intereses <- (intereses (temas nil))
    =>
    (progn
        (bind ?elementos (find-all-instances ((?p Tematica)) TRUE))
        (bind ?nombres-elementos (create$))
        (loop-for-count (?indice 1 (length$ ?elementos)) do
            (bind ?elemento (nth$ ?indice ?elementos))  
            (bind ?nombres-elementos (create$ ?nombres-elementos (send ?elemento get-nombreTematica)))
        )

        (bind ?seleccion (modulo-preguntas::pregunta-intereses "temas" "Que temas le interesan? Introduzca los numeros separados por espacios (por ejemplo, 1 2 3)." ?nombres-elementos))

		(modify ?intereses (temas ?seleccion))
    )
)

(defrule modulo-preguntas::pregunta-estilos "Preguntar por estilos de interes"
	(declare (salience 9))
	?intereses <- (intereses (estilos nil))
    =>
    (progn
        (bind ?elementos (find-all-instances ((?p Estilo)) TRUE))
        (bind ?nombres-elementos (create$))
        (loop-for-count (?indice 1 (length$ ?elementos)) do
            (bind ?elemento (nth$ ?indice ?elementos))  
            (bind ?nombres-elementos (create$ ?nombres-elementos (send ?elemento get-nombreEstilo)))
        )

        (bind ?seleccion (modulo-preguntas::pregunta-intereses "estilos" "Que estilos le interesan? Introduzca los numeros separados por espacios (por ejemplo, 1 2 3)." ?nombres-elementos))

		(modify ?intereses (estilos ?seleccion))
    )
)

(defrule modulo-preguntas::pregunta-epocas "Preguntar por epocas de interes"
	(declare (salience 8))
	?intereses <- (intereses (epocas nil))
    =>
    (progn
        (bind ?elementos (find-all-instances ((?p Epoca)) TRUE))
        (bind ?nombres-elementos (create$))
        (loop-for-count (?indice 1 (length$ ?elementos)) do
            (bind ?elemento (nth$ ?indice ?elementos))  
            (bind ?nombres-elementos (create$ ?nombres-elementos (send ?elemento get-nombreEpoca)))
        )

        (bind ?seleccion (modulo-preguntas::pregunta-intereses "epocas" "Que epocas le interesan? Introduzca los numeros separados por espacios (por ejemplo, 1 2 3)." ?nombres-elementos))

		(modify ?intereses (epocas ?seleccion))

		(focus modulo-abstraccion)
    )
)

;==============================================================================
;---                       MODULO DE ABSTRACCION                            ---
;==============================================================================

;Creamos la instancia de Visita donde abstraemos los datos obtenidos de los visitantes

;Abstraemos la desviacion de la visita respecto a las preferencias de los visitantes 
(defrule modulo-abstraccion::desviacion-alta
    ?visita <- (object (is-a Visita)
                            (conocimientoArte ?conocimiento)
                            (hayNinyos ?hayNinyos )
                            (desviacion nil))
    (test   (or (and    (eq ?hayNinyos TRUE)
                        (eq ?conocimiento intermedio)
                )
                (eq ?conocimiento principiante)
            )
    ) 
    =>
    (send ?visita put-desviacion alta)
)

(defrule modulo-abstraccion::desviacion-media
    ?visita <- (object (is-a Visita)
                            (conocimientoArte ?conocimiento)
                            (hayNinyos ?hayNinyos )
                            (desviacion nil))
    (test   (or (and    (eq ?hayNinyos TRUE)
                        (or (eq ?conocimiento avanzado) (eq ?conocimiento experto))
                )
                (and    (eq ?hayNinyos FALSE)
                        (eq ?conocimiento intermedio)
                )
            )
    ) 
    =>
    (send ?visita put-desviacion media)
)

(defrule modulo-abstraccion::desviacion-nula
    ?visita <- (object (is-a Visita)
                            (conocimientoArte ?conocimiento)
                            (hayNinyos ?hayNinyos )
                            (desviacion nil))
    (test   (and    (eq ?hayNinyos FALSE)
                    (or (eq ?conocimiento avanzado) (eq ?conocimiento experto))
            )
            
    ) 
    =>
    (send ?visita put-desviacion nula)
)
;Abstraemos la comodidad de la visita
(defrule modulo-abstraccion::comodidad-alta
    ?visita <- (object (is-a Visita)
                        (tipoGrupo ?tipoGrupo) 
                        (diasVisita ?diasVisita) 
                        (comodidad nil))
    (test   (or (and    (or (eq ?tipoGrupo individuo) (eq ?tipoGrupo pequenyo) )
                        (eq ?diasVisita uno)
                )
                (eq ?diasVisita multiples)
            )
    ) 
    =>
    (send ?visita put-comodidad alta)
)

(defrule modulo-abstraccion::comodidad-baja
    ?visita <- (object (is-a Visita)
                        (tipoGrupo ?tipoGrupo) 
                        (diasVisita ?diasVisita) 
                        (comodidad nil))
    (test   (or (and    (or (eq ?tipoGrupo mediano) (eq ?tipoGrupo grande) )
                        (eq ?diasVisita uno)
                )
                (eq ?diasVisita dos)
            )
    ) 
    =>
    (send ?visita put-comodidad baja)
)

;Abstraemos la paciencia de la visita
(defrule modulo-abstraccion::paciencia-conCalma
    ?visita <- (object (is-a Visita)
                        (hayNinyos ?hayNinyos ) 
                        (tipoGrupo ?tipoGrupo) 
                        (diasVisita ?diasVisita) 
                        (paciencia nil))
    
    (test   (and    (eq ?hayNinyos FALSE) 
                    (or (eq ?tipoGrupo individuo) (eq ?tipoGrupo pequenyo) )
                    (eq ?diasVisita multiples)
            )
            
    )                
    =>
    (send ?visita put-paciencia conCalma)
)

(defrule modulo-abstraccion::paciencia-normal
    ?visita <- (object (is-a Visita)
                        (hayNinyos ?hayNinyos )
                        (tipoGrupo ?tipoGrupo)
                        (diasVisita ?diasVisita) 
                        (paciencia nil)) 
    (test (or   (and    (eq ?hayNinyos FALSE) 
                        (or (eq ?tipoGrupo individuo) (eq ?tipoGrupo pequenyo) )
                        (eq ?diasVisita dos)
                )
                (and    (eq ?hayNinyos FALSE) 
                        (eq ?tipoGrupo mediano)
                        (eq ?diasVisita multiples)
                )
                (and    (eq ?hayNinyos TRUE) 
                        (or (eq ?tipoGrupo individuo) (eq ?tipoGrupo pequenyo) )
                        (eq ?diasVisita multiples)
                )
            )
    )                
    =>
    (send ?visita put-paciencia normal)
)

(defrule modulo-abstraccion::paciencia-conPrisa
    ?visita <- (object (is-a Visita)
                        (hayNinyos ?hayNinyos ) 
                        (tipoGrupo ?tipoGrupo) 
                        (diasVisita ?diasVisita) 
                        (horasVisita ?horasVisita) 
                        (paciencia nil))
    (test (or   (and    (eq ?hayNinyos TRUE) 
                        (or (eq ?tipoGrupo individuo) (eq ?tipoGrupo pequenyo) )
                        (eq ?diasVisita dos)
                )
                (and    (eq ?hayNinyos TRUE) 
                        (eq ?tipoGrupo mediano)
                        (eq ?diasVisita multiples)
                )
                (and    (eq ?hayNinyos FALSE) 
                        (eq ?tipoGrupo grande)
                        (neq ?diasVisita multiples)
                )
                (and    (eq ?hayNinyos FALSE) 
                        (or (eq ?tipoGrupo mediano) (eq ?tipoGrupo grande) )
                        (eq ?diasVisita dos)
                )
                (and    (eq ?hayNinyos FALSE) 
                        (or (eq ?tipoGrupo individuo) (eq ?tipoGrupo pequenyo) )
                        (eq ?diasVisita uno)
                )
            )
    )                
    =>
    (send ?visita put-paciencia conPrisa)
)

(defrule modulo-abstraccion::paciencia-conMuchaPrisa
    ?visita <- (object (is-a Visita)
                        (hayNinyos ?hayNinyos ) 
                        (tipoGrupo ?tipoGrupo) 
                        (diasVisita ?diasVisita) 
                        (horasVisita ?horasVisita) 
                        (paciencia nil))
    (test (or   (and    (eq ?hayNinyos TRUE) 
                        (or (eq ?diasVisita uno)
                            (and    (eq ?diasVisita dos) 
                                    (or (eq ?tipoGrupo mediano)
                                        (eq ?tipoGrupo grande)
                                    )
                            )
                            (and   (eq ?diasVisita multiples) 
                                    (eq ?tipoGrupo grande)
                            )
                        )
                )
                (and    (eq ?hayNinyos FALSE)
                        (or (eq ?tipoGrupo mediano) (eq ?tipoGrupo grande) )
                        (eq ?diasVisita uno)
                )
            )
    )                
    =>
    (send ?visita put-paciencia conMuchaPrisa)
)

;Rule para abstraer los horas de la visita
(defrule modulo-abstraccion::horasVisita-pocas
    ?visita <- (object (is-a Visita))
    (info-visita (horas ?numHoras))
    (test (<= ?numHoras 3))
    =>
    (send ?visita put-horasVisita pocas)
)

(defrule modulo-abstraccion::horasVisita-ideal
    ?visita <- (object (is-a Visita))
    (info-visita (horas ?numHoras))
    (test (and (>= ?numHoras 4) (<= ?numHoras 5)))
    =>
    (send ?visita put-horasVisita ideal)
)

(defrule modulo-abstraccion::horasVisita-muchas
    ?visita <- (object (is-a Visita))
    (info-visita (horas ?numHoras))
    (test (> ?numHoras 5))
    =>
    (send ?visita put-horasVisita muchas)
)

;Rule para abstraer los dias de la visita
(defrule modulo-abstraccion::diasVisita-uno
    ?visita <- (object (is-a Visita))
    (info-visita (dias ?numDias))
    (test (eq ?numDias 1))
    =>
    (send ?visita put-diasVisita uno)
)

(defrule modulo-abstraccion::diasVisita-dos
    ?visita <- (object (is-a Visita))
    (info-visita (dias ?numDias))
    (test (eq ?numDias 2))
    =>
    (send ?visita put-diasVisita dos)
)
(defrule modulo-abstraccion::diasVisita-multiples
    ?visita <- (object (is-a Visita))
    (info-visita (dias ?numDias))
    (test (> ?numDias 2))
    =>
    (send ?visita put-diasVisita multiples)
)
;Rule para saber el nivel de arte de la visita
(defrule modulo-abstraccion::conocimientoArte
    ?visita <- (object (is-a Visita))
    (info-visita (conocimiento ?conocimiento))
    (test (eq (send ?visita get-conocimientoArte) nil))
    (test (neq ?conocimiento nil))
    =>
    (send ?visita put-conocimientoArte ?conocimiento)
)

;Rule para saber si hay niños en la visita
(defrule modulo-abstraccion::hayNinyos
    ?visita <- (object (is-a Visita))
    (info-visita (ninos ?numPersonas))
    (test (eq (send ?visita get-hayNinyos) nil))
    (test (neq ?numPersonas nil))
    =>
    (send ?visita put-hayNinyos ?numPersonas)
)

;Rule para abstraer el tamaño del grupo
(defrule modulo-abstraccion::tipoGrupo-individuo
    ?visita <- (object (is-a Visita))
    (info-visita (personas ?numPersonas))
    (test (eq (send ?visita get-tipoGrupo) nil))
    (test (eq ?numPersonas 1))
    =>
    (send ?visita put-tipoGrupo individuo)
)

(defrule modulo-abstraccion::tipoGrupo-pequenyo
    ?visita <- (object (is-a Visita))
    (info-visita (personas ?numPersonas))
    (test (eq (send ?visita get-tipoGrupo) nil))
    (test (and (>= ?numPersonas 2) (<= ?numPersonas 5)))
    =>
    (send ?visita put-tipoGrupo pequenyo)
)

(defrule modulo-abstraccion::tipoGrupo-mediano
    ?visita <- (object (is-a Visita))
    (info-visita (personas ?numPersonas))
    (test (eq (send ?visita get-tipoGrupo) nil))
    (test (and (>= ?numPersonas 6) (<= ?numPersonas 15)))
    =>
    (send ?visita put-tipoGrupo mediano)
)

(defrule modulo-abstraccion::tipoGrupo-grande
    ?visita <- (object (is-a Visita))
    (info-visita (personas ?numPersonas))
    (test (eq (send ?visita get-tipoGrupo) nil))
    (test (> ?numPersonas 15))
    =>
    (send ?visita put-tipoGrupo grande)
)

; Reglas para definir la complejidad de las obras
(defrule modulo-abstraccion::complejidad-cualquiera
    ?visita <- (object (is-a Visita)  (conocimientoArte ?conocimiento)
                            (hayNinyos ?hayNinyos )
                            (complejidad nil))
    (test (and (eq ?conocimiento experto) (eq ?hayNinyos FALSE)))
    =>
    (send ?visita put-complejidad cualquiera)
)

(defrule modulo-abstraccion::complejidad-alta
    ?visita <- (object (is-a Visita) (conocimientoArte ?conocimiento)
                            (hayNinyos ?hayNinyos )
                            (complejidad nil))
    (test   (or (and (eq ?conocimiento experto) (eq ?hayNinyos TRUE))
                (and (eq ?conocimiento avanzado) (eq ?hayNinyos FALSE))))
    =>
    (send ?visita put-complejidad alta)
)

(defrule modulo-abstraccion::complejidad-media
    ?visita <- (object (is-a Visita) 
                            (conocimientoArte ?conocimiento)
                            (hayNinyos ?hayNinyos )
                            (complejidad nil))
    (test   (or (and (eq ?conocimiento avanzado) (eq ?hayNinyos TRUE))
                (and (eq ?conocimiento intermedio) (eq ?hayNinyos FALSE))))
    =>
    (send ?visita put-complejidad media)
)

(defrule modulo-abstraccion::complejidad-baja
    ?visita <- (object (is-a Visita) 
                            (conocimientoArte ?conocimiento)
                            (hayNinyos ?hayNinyos )
                            (complejidad nil))
    (test   (or (and (eq ?conocimiento intermedio) (eq ?hayNinyos TRUE))
                (eq ?conocimiento principiante)))
    =>
    (send ?visita put-complejidad baja)
)

;Rule para abstraer los gustos a partir de los intereses de la visita
(defrule modulo-abstraccion::llenar-gustos-visita
    ?visita <- (object (is-a Visita) 
                        (gustos nil))
    ?intereses <- (intereses (pintores $?pintores) (estilos $?estilos) (epocas $?epocas) (temas $?temas))
    =>
    (send ?visita put-gustos (create$ $?pintores $?estilos $?epocas $?temas))
)

;Rule para cambiar de modulo
(defrule modulo-abstraccion::verificar-visita-completa
    ?visita <- (object (is-a Visita)
                        (conocimientoArte ?conocimiento)
                        (diasVisita ?dias)
                        (horasVisita ?horas)
                        (tipoGrupo ?grupo)
                        (complejidad ?complejidad)
                        (paciencia ?paciencia)
                        (desviacion ?desviacion)
                        (comodidad ?comodidad)
                        (hayNinyos ?ninyos)
                        (gustos $?gustos))
    (test (and (neq ?conocimiento nil)
               (neq ?dias nil)
               (neq ?horas nil)
               (neq ?grupo nil)
               (neq ?complejidad nil)
               (neq ?paciencia nil)
               (neq ?desviacion nil)
               (neq ?comodidad nil)
               (neq ?gustos nil)
               (neq ?ninyos nil)))
    =>
    (focus modulo-seleccion)
)
;==============================================================================
;---                        MODULO DE SELECCION                             ---
;==============================================================================
;Submodulo del modulo de abstracción donde abstraemos la relación entre las obras y los visitantes

(defrule modulo-seleccion::llenar-obras-por-interes
    ?visita <- (object (is-a Visita))
    =>
    (progn
        (bind ?obras (find-all-instances ((?o Obra)) TRUE))
        (bind ?lista (create$))
        (loop-for-count (?indice 1 (length$ ?obras)) do
            (bind ?obra (nth$ ?indice ?obras))
            (bind ?interes (modulo-seleccion::calcular-interes-gustos ?obra (send ?visita get-gustos)))
            (if (>= ?interes 3) then
                (bind ?pair (assert (pair-obra-interes (obra ?obra) (interes mucho))))
                (bind ?lista (create$ ?lista ?pair))
            else
                (if (>= ?interes 1) then
                    (bind ?pair (assert (pair-obra-interes (obra ?obra) (interes poco))))
                    (bind ?lista (create$ ?lista ?pair))
                else
                    (bind ?pair (assert (pair-obra-interes (obra ?obra) (interes nulo))))
                    (bind ?lista (create$ ?lista ?pair))
                )
            )
            
        )
        (assert (obrasPorInteres (obras ?lista)))
        (focus modulo-asociacionHeuristicaCompatibilidad)
    )
)

;==============================================================================
;---                        Asociacion heuristica                      ---
;==============================================================================

;==============================================================================
;---                        Calculo de la compatibilidad                    ---
;==============================================================================
;Apartado del modulo de asociacion heuristica donde se calcula la compatibilidad de las obras con los visitantes

;Rules donde se calcula el nivel de compatibilidad de las obras con los visitantes
(defrule modulo-asociacionHeuristicaCompatibilidad::compatibilidad-indispensable
    ?listaAnterior <- (obrasPorInteres (obras ?primero $?resto))
    ?lista <- (obrasPorCompatibilidad (obras $?obras))
    ?visita <- (object (is-a Visita) 
                            (desviacion ?desviacion)
                            (complejidad ?complejidad))
    
    ; Comprueba que la complejidad no sea demasiado alta para la visita
    (test (not 
      (or 
         (and (eq ?complejidad alta) (> (send (fact-slot-value ?primero obra) get-complejidad) 9))
         (and (eq ?complejidad media) (> (send (fact-slot-value ?primero obra) get-complejidad) 7))
         (and (eq ?complejidad baja) (> (send (fact-slot-value ?primero obra) get-complejidad) 5))
         (and (eq ?complejidad nula) (> (send (fact-slot-value ?primero obra) get-complejidad) 3)))))

    ; Comprueba los requisitos para que la obra sea indispensable para la visita
    (test   (or (and    (eq (fact-slot-value ?primero interes) mucho)
                        (or     (eq ?desviacion nula)
                                (and    (eq ?desviacion alta) 
                                        (>= (send (fact-slot-value ?primero obra) get-relevancia) 8)
                                )
                                (and    (eq ?desviacion media)
                                        (>= (send (fact-slot-value ?primero obra) get-relevancia) 8)
                                )
                        )
                )
                
                (and    (eq (fact-slot-value ?primero interes) poco)
                        (and (eq ?desviacion alta) (>= (send (fact-slot-value ?primero obra) get-relevancia) 8))
                )
            )
    )
    =>
    (bind ?pair (assert (pair-obra-interes (obra (fact-slot-value ?primero obra)) (interes indispensable))))
    (modify ?lista (obras ?pair ?obras))
    (modify ?listaAnterior (obras ?resto))
)

(defrule modulo-asociacionHeuristicaCompatibilidad::compatibilidad-alta
    ?listaAnterior <- (obrasPorInteres (obras ?primero $?resto))
    ?lista <- (obrasPorCompatibilidad (obras $?obras))
    ?visita <- (object (is-a Visita) 
                            (desviacion ?desviacion)
                            (complejidad ?complejidad))
    
    ; Comprueba que la complejidad no sea demasiado alta para la visita
    (test (not 
      (or 
         (and (eq ?complejidad alta) (> (send (fact-slot-value ?primero obra) get-complejidad) 9))
         (and (eq ?complejidad media) (> (send (fact-slot-value ?primero obra) get-complejidad) 7))
         (and (eq ?complejidad baja) (> (send (fact-slot-value ?primero obra) get-complejidad) 5))
         (and (eq ?complejidad nula) (> (send (fact-slot-value ?primero obra) get-complejidad) 3)))))

    ; Comprueba los requisitos para que la obra tenga un alto interes para los visitantes
    (test   (or (and    (eq (fact-slot-value ?primero interes) mucho)
                        (eq ?desviacion media)
                        (< (send (fact-slot-value ?primero obra) get-relevancia) 8)
                )
                (and    (eq (fact-slot-value ?primero interes) poco)
                        (eq ?desviacion nula)
                )
            )
    )
    =>
    (bind ?pair (assert (pair-obra-interes (obra (fact-slot-value ?primero obra)) (interes alta))))
    (modify ?lista (obras ?pair ?obras))
    (modify ?listaAnterior (obras ?resto))
)

(defrule modulo-asociacionHeuristicaCompatibilidad::compatibilidad-media
    ?listaAnterior <- (obrasPorInteres (obras ?primero $?resto))
    ?lista <- (obrasPorCompatibilidad (obras $?obras))
    ?visita <- (object (is-a Visita) 
                            (desviacion ?desviacion)
                            (complejidad ?complejidad))
    
    ; Comprueba que la complejidad no sea demasiado alta para la visita
    (test (not 
      (or 
         (and (eq ?complejidad alta) (> (send (fact-slot-value ?primero obra) get-complejidad) 9))
         (and (eq ?complejidad media) (> (send (fact-slot-value ?primero obra) get-complejidad) 7))
         (and (eq ?complejidad baja) (> (send (fact-slot-value ?primero obra) get-complejidad) 5))
         (and (eq ?complejidad nula) (> (send (fact-slot-value ?primero obra) get-complejidad) 3)))))

    ; Comprueba los requisitos para que la obra tenga un interes medio para los visitantes
    (test   (or (and    (eq (fact-slot-value ?primero interes) mucho)
                        (and (eq ?desviacion alta) (< (send (fact-slot-value ?primero obra) get-relevancia) 8))
                )
                (and    (eq (fact-slot-value ?primero interes) poco)
                        (and (eq ?desviacion media) (>= (send (fact-slot-value ?primero obra) get-relevancia) 8))
                )
                (and    (eq (fact-slot-value ?primero interes) nulo)
                        (and (neq ?desviacion nula) (>= (send (fact-slot-value ?primero obra) get-relevancia) 8))
                )
            )
    )
    =>
    (bind ?pair (assert (pair-obra-interes (obra (fact-slot-value ?primero obra)) (interes media))))
    (modify ?lista (obras ?pair ?obras))
    (modify ?listaAnterior (obras ?resto))
)

(defrule modulo-asociacionHeuristicaCompatibilidad::compatibilidad-poca
    ?listaAnterior <- (obrasPorInteres (obras ?primero $?resto))
    ?lista <- (obrasPorCompatibilidad (obras $?obras))
    ?visita <- (object (is-a Visita) 
                            (desviacion ?desviacion)
                            (complejidad ?complejidad))
    
    ; Comprueba que la complejidad no sea demasiado alta para la visita
    (test (not 
      (or 
         (and (eq ?complejidad alta) (> (send (fact-slot-value ?primero obra) get-complejidad) 9))
         (and (eq ?complejidad media) (> (send (fact-slot-value ?primero obra) get-complejidad) 7))
         (and (eq ?complejidad baja) (> (send (fact-slot-value ?primero obra) get-complejidad) 5))
         (and (eq ?complejidad nula) (> (send (fact-slot-value ?primero obra) get-complejidad) 3)))))

    ; Comprueba los requisitos para que la obra tenga un interes pequeño para los visitantes
    (test   (or (and    (eq (fact-slot-value ?primero interes) poco)
                        (and (neq ?desviacion nula) (< (send (fact-slot-value ?primero obra) get-relevancia) 8))
                )
                (and    (eq (fact-slot-value ?primero interes) nulo)
                        (and (neq ?desviacion nula) (< (send (fact-slot-value ?primero obra) get-relevancia) 8))
                )
            )
    )
    =>
    (bind ?pair (assert (pair-obra-interes (obra (fact-slot-value ?primero obra)) (interes poca))))
    (modify ?lista (obras ?pair ?obras))
    (modify ?listaAnterior (obras ?resto))
)

(defrule modulo-asociacionHeuristicaCompatibilidad::compatibilidad-nula
    ?listaAnterior <- (obrasPorInteres (obras ?primero $?resto))
    ?lista <- (obrasPorCompatibilidad (obras $?obras))
    ?visita <- (object (is-a Visita) 
                            (desviacion ?desviacion)
                            (complejidad ?complejidad))

    ; Comprueba los requisitos para que la obra tenga un interes nulo para los visitantes
    (test   (or
                (and    (eq (fact-slot-value ?primero interes) nulo)
                        (eq ?desviacion nula) 
                ) 
                (and (eq ?complejidad alta) (> (send (fact-slot-value ?primero obra) get-complejidad) 9))
                (and (eq ?complejidad media) (> (send (fact-slot-value ?primero obra) get-complejidad) 7))
                (and (eq ?complejidad baja) (> (send (fact-slot-value ?primero obra) get-complejidad) 5))
                (and (eq ?complejidad nula) (> (send (fact-slot-value ?primero obra) get-complejidad) 3))
                
            )
            
    )
    =>
    (bind ?pair (assert (pair-obra-interes (obra (fact-slot-value ?primero obra)) (interes nula))))
    (modify ?lista (obras ?pair ?obras))
    (modify ?listaAnterior (obras ?resto))
)

;Rule para finalizar la seccion de compatibilidad del modulo de abstracción
(defrule modulo-asociacionHeuristicaCompatibilidad::finalizar-modulo-compatibilidad
    (declare (salience -10))
    (obrasPorCompatibilidad (obras $?todasLasObras))
    =>
    (focus modulo-asociacionHeuristicaTiempo)
)

;==============================================================================
;---                        Calculo del tiempo                              ---
;==============================================================================
;Apartado del modulo de asociacion heuristica donde se calcula la compatibilidad de las obras con los visitantes

;Rules donde se calcula el nivel de tiempo de observacion de las obras
;Dependiendo de cuanto tiempo terminemos dedicandole a las obras las clasificamos usando una template 
;Esta diferenciación facilitara su procesado posterior

(defrule modulo-asociacionHeuristicaTiempo::tiempoObservacion-alto
    ?listaAnterior <- (obrasPorCompatibilidad (obras ?primero $?resto))
    ?lista <- (compatibilidadObras 
                                    (indispensable $?indispensable)
                                    (alta $?alta)
                                    (media $?media)
                                    (poca $?poca)
                                    (nula $?nula))
    ?visita <- (object (is-a Visita) 
                            (paciencia ?paciencia)
                            (comodidad ?comodidad))
    (test   (or (and    (eq (fact-slot-value ?primero interes) indispensable)
                        (or     (eq ?paciencia conCalma)
                                (and    (eq ?comodidad alta) 
                                        (eq ?paciencia normal)
                                )
                        )
                )
                (and    (eq (fact-slot-value ?primero interes) alta)
                        (eq ?paciencia conCalma)
                )
            )
    )
    =>
    (bind ?pair (assert (pair-obra-tiempo (obra (fact-slot-value ?primero obra)) (tiempo alto))))
    (if (eq (fact-slot-value ?primero interes) indispensable) then
        (modify ?lista (indispensable (create$ ?pair $?indispensable)))
    else
        (if (eq (fact-slot-value ?primero interes) alta) then
            (modify ?lista (alta (create$ ?pair $?alta)))
        else
            (if (eq (fact-slot-value ?primero interes) media) then
                (modify ?lista (media (create$ ?pair $?media)))
            else
                (if (eq (fact-slot-value ?primero interes) poca) then
                    (modify ?lista (poca (create$ ?pair $?poca)))
                else
                    (if (eq (fact-slot-value ?primero interes) nula) then
                        (modify ?lista (nula (create$ ?pair $?nula)))
                    )
                )
            )
        )
    )
    (modify ?listaAnterior (obras ?resto))
)

(defrule modulo-asociacionHeuristicaTiempo::tiempoObservacion-medio
    ?listaAnterior <- (obrasPorCompatibilidad (obras ?primero $?resto))
    ?lista <- (compatibilidadObras 
                                    (indispensable $?indispensable)
                                    (alta $?alta)
                                    (media $?media)
                                    (poca $?poca)
                                    (nula $?nula))
    ?visita <- (object (is-a Visita) 
                            (paciencia ?paciencia)
                            (comodidad ?comodidad))
    (test   (or (and    (eq (fact-slot-value ?primero interes) indispensable)
                        (or     (and    (eq ?comodidad alta) 
                                        (neq ?paciencia conCalma)
                                        (neq ?paciencia normal)
                                )
                                (and    (eq ?comodidad baja) 
                                        (eq ?paciencia normal)
                                )
                        )
                )
                (and    (eq (fact-slot-value ?primero interes) alta)
                        (or     (and    (eq ?comodidad alta) 
                                        (neq ?paciencia conCalma)
                                )
                                (and    (eq ?comodidad baja) 
                                        (or (eq ?paciencia conCalma) (eq ?paciencia normal))
                                )
                        )
                )
                (and    (eq (fact-slot-value ?primero interes) media)
                        (eq ?comodidad alta) 
                        (neq ?paciencia conPrisa)
                        (neq ?paciencia conMuchaPrisa)
                )
            )
    )
    =>
    (bind ?pair (assert (pair-obra-tiempo (obra (fact-slot-value ?primero obra)) (tiempo medio))))
    (if (eq (fact-slot-value ?primero interes) indispensable) then
        (modify ?lista (indispensable (create$ ?pair $?indispensable)))
    else
        (if (eq (fact-slot-value ?primero interes) alta) then
            (modify ?lista (alta (create$ ?pair $?alta)))
        else
            (if (eq (fact-slot-value ?primero interes) media) then
                (modify ?lista (media (create$ ?pair $?media)))
            else
                (if (eq (fact-slot-value ?primero interes) poca) then
                    (modify ?lista (poca (create$ ?pair $?poca)))
                else
                    (if (eq (fact-slot-value ?primero interes) nula) then
                        (modify ?lista (nula (create$ ?pair $?nula)))
                    )
                )
            )
        )
    )
    (modify ?listaAnterior (obras ?resto))
)

(defrule modulo-asociacionHeuristicaTiempo::tiempoObservacion-bajo
    ?listaAnterior <- (obrasPorCompatibilidad (obras ?primero $?resto))
    ?lista <- (compatibilidadObras 
                                    (indispensable $?indispensable)
                                    (alta $?alta)
                                    (media $?media)
                                    (poca $?poca)
                                    (nula $?nula))
    ?visita <- (object (is-a Visita) 
                            (paciencia ?paciencia)
                            (comodidad ?comodidad))
    (test   (or (and    (eq (fact-slot-value ?primero interes) indispensable)
                        (eq ?comodidad baja) 
                        (neq ?paciencia conCalma)
                        (neq ?paciencia normal)
                )
                (and    (eq (fact-slot-value ?primero interes) alta)
                        (eq ?comodidad baja) 
                        (and (neq ?paciencia conCalma) (neq ?paciencia normal))
                )
                (and    (eq (fact-slot-value ?primero interes) media)
                        (or     (and    (eq ?comodidad alta) 
                                        (eq ?paciencia conPrisa)
                                )
                                (and    (eq ?comodidad baja) 
                                        (neq ?paciencia conPrisa)
                                        (neq ?paciencia conMuchaPrisa)
                                )
                        )
                )
                (and    (eq (fact-slot-value ?primero interes) poca)
                        (eq ?comodidad alta) 
                        (neq ?paciencia conPrisa)
                        (neq ?paciencia conMuchaPrisa)
                )
            )
    )
    =>
    (bind ?pair (assert (pair-obra-tiempo (obra (fact-slot-value ?primero obra)) (tiempo bajo))))
    (if (eq (fact-slot-value ?primero interes) indispensable) then
        (modify ?lista (indispensable (create$ ?pair $?indispensable)))
    else
        (if (eq (fact-slot-value ?primero interes) alta) then
            (modify ?lista (alta (create$ ?pair $?alta)))
        else
            (if (eq (fact-slot-value ?primero interes) media) then
                (modify ?lista (media (create$ ?pair $?media)))
            else
                (if (eq (fact-slot-value ?primero interes) poca) then
                    (modify ?lista (poca (create$ ?pair $?poca)))
                else
                    (if (eq (fact-slot-value ?primero interes) nula) then
                        (modify ?lista (nula (create$ ?pair $?nula)))
                    )
                )
            )
        )
    )
    (modify ?listaAnterior (obras ?resto))
)

(defrule modulo-asociacionHeuristicaTiempo::tiempoObservacion-dePasada
    ?listaAnterior <- (obrasPorCompatibilidad (obras ?primero $?resto))
    ?lista <- (compatibilidadObras 
                                    (indispensable $?indispensable)
                                    (alta $?alta)
                                    (media $?media)
                                    (poca $?poca)
                                    (nula $?nula))
    ?visita <- (object (is-a Visita) 
                            (paciencia ?paciencia)
                            (comodidad ?comodidad))
    (test   (or (and    (eq (fact-slot-value ?primero interes) media)
                        (or     (and    (eq ?comodidad alta) 
                                        (eq ?paciencia conMuchaPrisa)
                                )
                                (and    (eq ?comodidad baja) 
                                        (neq ?paciencia conCalma)
                                        (neq ?paciencia normal)
                                )
                        )
                )
                (and    (eq (fact-slot-value ?primero interes) poca)
                        (or     (and    (eq ?comodidad alta) 
                                        (neq ?paciencia conCalma)
                                        (neq ?paciencia normal)
                                )
                                (eq ?comodidad baja) 
                        )
                )
                (eq (fact-slot-value ?primero interes) nula)
            )
    )
    =>
    (bind ?pair (assert (pair-obra-tiempo (obra (fact-slot-value ?primero obra)) (tiempo dePasada))))
    (if (eq (fact-slot-value ?primero interes) indispensable) then
        (modify ?lista (indispensable (create$ ?pair $?indispensable)))
    else
        (if (eq (fact-slot-value ?primero interes) alta) then
            (modify ?lista (alta (create$ ?pair $?alta)))
        else
            (if (eq (fact-slot-value ?primero interes) media) then
                (modify ?lista (media (create$ ?pair $?media)))
            else
                (if (eq (fact-slot-value ?primero interes) poca) then
                    (modify ?lista (poca (create$ ?pair $?poca)))
                else
                    (if (eq (fact-slot-value ?primero interes) nula) then
                        (modify ?lista (nula (create$ ?pair $?nula)))
                    )
                )
            )
        )
    )
    (modify ?listaAnterior (obras ?resto))
)

;Rule que pasa al siguiente modulo
(defrule modulo-asociacionHeuristicaTiempo::finalizar-modulo-tiempo
    (declare (salience -10))
    (compatibilidadObras 
                                    (indispensable $?indispensable)
                                    (alta $?alta)
                                    (media $?media)
                                    (poca $?poca)
                                    (nula $?nula))
    =>
    (focus modulo-refinamiento)
)
;==============================================================================
;---                       REFINAMIENTO                                     ---
;==============================================================================
; Este modulo se encarga de la construccion de la solucion concreta a partir de
; la solucion abstracta obtenida en la asociación heurística.
; Una vez acabado, se pasa al modulo de impresion de resultados.
(defrule modulo-refinamiento::seleccionar-obras-y-ordenar
    =>
    (progn
        (bind ?lista-seleccionada (modulo-refinamiento::calcular-tiempo-y-seleccionar-obras))

        ;Ordenamos por epocas las obras de la solución
        ;De esta forma las salas en la impresión de resultados estarán ordenadas
        (bind ?obras-ordenadas
			(sort pairComp ?lista-seleccionada)
		)

        (assert (obrasVisita (obras $?obras-ordenadas)))

		(focus modulo-visita)
    )
)

;==============================================================================
;---                  MODULO DE IMPRESION DE RESULTADOS                     ---
;==============================================================================
;Modulo final donde se imprimen la solución a los visitantes

(defrule modulo-visita::imprimir-obras-visita
    ?visita <- (info-visita 
                    (dias ?dias) 
                    (horas ?horas))
   =>
   (bind ?obrasVisita-fact (nth$ 1 (find-fact ((?f obrasVisita)) TRUE)))
   (bind ?obras (fact-slot-value ?obrasVisita-fact obras))
   (printout t crlf)
   (printout t "Plan de obras por dia:" crlf)
   (bind ?total-duracion (* ?horas 60)) 
   (bind ?indice 1) 
   (bind ?minutos-sobrantes 0) 
   (bind ?estado-obras (create$)) 
   (bind ?ultima-sala nil) ; Variable para la sala de la ultima obra procesada

   (loop-for-count (?dia 1 ?dias) do
      (printout t "Dia " ?dia ":" crlf)
      (bind ?duracion-restante ?total-duracion)

      (if (> ?minutos-sobrantes 0)
         then
         (progn
            (printout t "Continuando obra previa..." crlf)
            (bind ?pair (nth$ ?indice ?obras))
            (bind ?minutos (fact-slot-value ?pair tiempo))
            (bind ?minutos (min ?minutos-sobrantes ?minutos))
            (bind ?duracion-restante (- ?duracion-restante ?minutos-sobrantes))
            
            (bind ?minutos-sobrantes 0)
            
            (bind ?obra (fact-slot-value ?pair obra))
            (bind ?sala (send ?obra get-esta_en))

            (if (neq (send ?sala get-idSala) ?ultima-sala)
                then
                (progn
                   (printout t "    Pasa a la sala " (send ?sala get-idSala) crlf)
                   (printout t crlf)
                   (bind ?ultima-sala (send ?sala get-idSala))
                ))

            (bind ?titulo (send ?obra get-tituloObra))
            (printout t "  - " ?titulo " - Durante: " ?minutos " minutos" crlf)
            (printout t crlf)
            (bind ?estado-obras (create$ ?obra))
         )
      )

      (while (and (<= ?indice (length$ ?obras)) (> ?duracion-restante 0)) do
         (bind ?pair (nth$ ?indice ?obras))
         (bind ?minutos (fact-slot-value ?pair tiempo))
         (bind ?obra (fact-slot-value ?pair obra))
         (bind ?sala (send ?obra get-esta_en))

         ; Si la sala cambia, imprime un mensaje
         (if (neq (send ?sala get-idSala) ?ultima-sala)
             then
             (progn
                (printout t "    Pasa a la sala " (send ?sala get-idSala) crlf)
                (printout t crlf)
                (bind ?ultima-sala (send ?sala get-idSala))
             ))

         (if (member$ ?obra ?estado-obras)
            then
            (progn
               (bind ?indice (+ ?indice 1))
            )
         else
            (if (<= ?minutos ?duracion-restante)
               then
               (progn
                  (bind ?titulo (send ?obra get-tituloObra))
                  
                  (printout t "  - " ?titulo " - Durante: " ?minutos " minutos" crlf)
                  (printout t "    Informacion del cuadro - Epoca: " (send (send ?obra get-epoca_es) get-nombreEpoca) ", Autor: " (send (send ?obra get-hecha_por) get-nombrePintor) ", Anyo creacion: " (send ?obra get-anyo_creacion) crlf)
                  (printout t crlf)
				  
                  (bind ?duracion-restante (- ?duracion-restante ?minutos))
                  (bind ?indice (+ ?indice 1))
                  (bind ?estado-obras (create$ ?obra ?estado-obras))
               )
            else
               (progn
                  (bind ?titulo (send ?obra get-tituloObra))
                  
                  (printout t "  - " ?titulo " - Durante: " ?duracion-restante " minutos" crlf)
				  (printout t "    Informacion del cuadro - Epoca: " (send (send ?obra get-epoca_es) get-nombreEpoca) ", Autor: " (send (send ?obra get-hecha_por) get-nombrePintor) ", Anyo creacion: " (send ?obra get-anyo_creacion) crlf)
                  (printout t crlf)
				  
                  (bind ?minutos-sobrantes (- ?minutos ?duracion-restante))
                  (bind ?duracion-restante 0)
                  (bind ?estado-obras (create$ ?obra ?estado-obras))
               )
            )
         )
      )

      (if (>= ?indice (length$ ?obras)) then (return))
   )

   (if (> ?minutos-sobrantes 0)
      then
      (printout t "Atencion: No hubo tiempo suficiente para completar todas las obras. Minutos restantes de la ultima obra: " ?minutos-sobrantes crlf)
   )
)
