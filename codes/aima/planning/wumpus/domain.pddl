(define (domain wumpus-world)
  (:requirements :strips :typing)

  (:types
    agent room
  )

  (:predicates
    (at ?a - agent ?r - room)
    (adjacent ?r1 - room ?r2 - room)

    (wumpus ?r - room)
    (pit ?r - room)
    (gold ?r - room)

    (has-agent ?a - agent)
    (has-gold ?a - agent)
    (has-arrow ?a - agent)

    (wumpus-dead)
  )

  ;; MOVE
  (:action move
    :parameters (?a - agent ?from - room ?to - room)
    :precondition (and
      (at ?a ?from)
      (adjacent ?from ?to)
      (not (wumpus ?to))
      (not (pit ?to))
    )
    :effect (and
      (not (at ?a ?from))
      (at ?a ?to)
    )
  )

  ;; GRAB GOLD
  (:action grab
    :parameters (?a - agent ?r - room)
    :precondition (and
      (at ?a ?r)
      (gold ?r)
    )
    :effect (and
      (has-gold ?a)
      (not (gold ?r))
    )
  )

  ;; SHOOT ARROW
  (:action shoot
    :parameters (?a - agent ?r - room ?w - room)
    :precondition (and
      (at ?a ?r)
      (has-arrow ?a)
      (wumpus ?w)
    )
    :effect (and
      (not (has-arrow ?a))
      (wumpus-dead)
      (not (wumpus ?w))
    )
  )

  ;; CLIMB OUT (goal action)
  (:action climb
    :parameters (?a - agent ?r - room)
    :precondition (at ?a ?r)
    :effect (at ?a exit)
  )
)