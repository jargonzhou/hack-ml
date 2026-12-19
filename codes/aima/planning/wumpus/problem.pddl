(define (problem wumpus-4x4)
  (:domain wumpus-world)

  (:objects
    agent1 - agent
    r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 r13 r14 r15 r16 - room
    exit - room
  )

  (:init
    ;; agent start
    (at agent1 r1)
    (has-arrow agent1)

    ;; gold location
    (gold r12)

    ;; hazards
    (wumpus r6)
    (pit r10)
    (pit r14)

    ;; adjacency (partial grid encoding)
    (adjacent r1 r2)
    (adjacent r2 r1)
    (adjacent r2 r3)
    (adjacent r3 r2)
    (adjacent r3 r4)
    (adjacent r4 r3)

    (adjacent r1 r5)
    (adjacent r5 r1)
    (adjacent r2 r6)
    (adjacent r6 r2)
    (adjacent r3 r7)
    (adjacent r7 r3)
    (adjacent r4 r8)
    (adjacent r8 r4)

    (adjacent r5 r6)
    (adjacent r6 r5)
    (adjacent r6 r7)
    (adjacent r7 r6)
    (adjacent r7 r8)
    (adjacent r8 r7)

    ;; second row
    (adjacent r5 r9)
    (adjacent r9 r5)
    (adjacent r6 r10)
    (adjacent r10 r6)
    (adjacent r7 r11)
    (adjacent r11 r7)
    (adjacent r8 r12)
    (adjacent r12 r8)

    ;; third row
    (adjacent r9 r10)
    (adjacent r10 r9)
    (adjacent r10 r11)
    (adjacent r11 r10)
    (adjacent r11 r12)
    (adjacent r12 r11)

    (adjacent r9 r13)
    (adjacent r13 r9)
    (adjacent r10 r14)
    (adjacent r14 r10)
    (adjacent r11 r15)
    (adjacent r15 r11)
    (adjacent r12 r16)
    (adjacent r16 r12)

    ;; fourth row
    (adjacent r13 r14)
    (adjacent r14 r13)
    (adjacent r14 r15)
    (adjacent r15 r14)
    (adjacent r15 r16)
    (adjacent r16 r15)
  )

  (:goal
    (and
      (has-gold agent1)
      ;; (at agent1 exit)
      (at agent1 r1)
    )
  )
)