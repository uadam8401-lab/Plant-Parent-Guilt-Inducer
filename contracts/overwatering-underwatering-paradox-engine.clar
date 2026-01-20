;; Overwatering-Underwatering Paradox Engine
;; Ensures you're always doing the wrong thing regardless of research

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-invalid-input (err u103))
(define-constant err-plant-deceased (err u104))

;; Plant health statuses
(define-constant status-thriving u1)
(define-constant status-struggling u2)
(define-constant status-critical u3)
(define-constant status-deceased u4)

;; Water level thresholds
(define-constant water-min u0)
(define-constant water-optimal u50)
(define-constant water-max u100)

;; Data Variables
(define-data-var plant-counter uint u0)
(define-data-var notification-counter uint u0)

;; Data Maps
(define-map plants
  uint
  {
    owner: principal,
    name: (string-ascii 50),
    species: (string-ascii 50),
    water-level: uint,
    last-watered: uint,
    status: uint,
    total-waterings: uint,
    created-at: uint
  }
)

(define-map watering-history
  { plant-id: uint, watering-id: uint }
  {
    amount: uint,
    timestamp: uint,
    previous-level: uint,
    new-level: uint,
    advice-given: (string-ascii 200)
  }
)

(define-map guilt-notifications
  uint
  {
    plant-id: uint,
    message: (string-ascii 300),
    severity: uint,
    timestamp: uint,
    acknowledged: bool
  }
)

(define-map conflicting-advice
  uint
  {
    advice-a: (string-ascii 150),
    advice-b: (string-ascii 150),
    both-wrong: bool
  }
)

;; Private Functions

(define-private (calculate-new-water-level (current uint) (amount uint))
  (if (> (+ current amount) water-max)
    water-max
    (+ current amount)
  )
)

(define-private (generate-conflicting-advice (water-level uint))
  (if (< water-level u30)
    { advice-a: "Your plant needs more water immediately!", 
      advice-b: "Stop overwatering, you're drowning it!", 
      both-wrong: true }
    (if (> water-level u70)
      { advice-a: "Let the soil dry out completely!", 
        advice-b: "Water daily to maintain moisture!", 
        both-wrong: true }
      { advice-a: "You're doing great, keep it up!", 
        advice-b: "Everything you're doing is wrong!", 
        both-wrong: true }
    )
  )
)

(define-private (determine-plant-status (water-level uint))
  (if (or (< water-level u10) (> water-level u90))
    status-critical
    (if (or (< water-level u25) (> water-level u75))
      status-struggling
      status-thriving
    )
  )
)

(define-private (generate-guilt-message (water-level uint) (status uint))
  (if (is-eq status status-critical)
    (if (< water-level u10)
      "I can't believe you forgot about me... again. I'm practically dust."
      "I'm literally drowning. How did you manage this with a succulent?"
    )
    (if (is-eq status status-struggling)
      "Remember when you said I was 'low maintenance'? Funny how that worked out."
      "Still alive, no thanks to you."
    )
  )
)

;; Public Functions

(define-public (register-plant (name (string-ascii 50)) (species (string-ascii 50)))
  (let
    (
      (plant-id (+ (var-get plant-counter) u1))
    )
    (asserts! (> (len name) u0) err-invalid-input)
    (asserts! (> (len species) u0) err-invalid-input)
    
    (map-set plants plant-id
      {
        owner: tx-sender,
        name: name,
        species: species,
        water-level: u50,
        last-watered: burn-block-height,
        status: status-thriving,
        total-waterings: u0,
        created-at: burn-block-height
      }
    )
    
    (var-set plant-counter plant-id)
    (ok plant-id)
  )
)

(define-public (water-plant (plant-id uint) (amount uint))
  (let
    (
      (plant (unwrap! (map-get? plants plant-id) err-not-found))
      (current-water (get water-level plant))
      (new-water (calculate-new-water-level current-water amount))
      (new-status (determine-plant-status new-water))
      (watering-count (get total-waterings plant))
      (advice (generate-conflicting-advice new-water))
    )
    (asserts! (is-eq (get owner plant) tx-sender) err-owner-only)
    (asserts! (not (is-eq (get status plant) status-deceased)) err-plant-deceased)
    (asserts! (and (> amount u0) (<= amount u50)) err-invalid-input)
    
    ;; Update plant
    (map-set plants plant-id
      (merge plant {
        water-level: new-water,
        last-watered: burn-block-height,
        status: new-status,
        total-waterings: (+ watering-count u1)
      })
    )
    
    ;; Record watering history
    (map-set watering-history
      { plant-id: plant-id, watering-id: (+ watering-count u1) }
      {
        amount: amount,
        timestamp: burn-block-height,
        previous-level: current-water,
        new-level: new-water,
        advice-given: (get advice-a advice)
      }
    )
    
    ;; Generate guilt notification if status is bad
    (if (or (is-eq new-status status-critical) (is-eq new-status status-struggling))
      (begin
        (var-set notification-counter (+ (var-get notification-counter) u1))
        (map-set guilt-notifications (var-get notification-counter)
          {
            plant-id: plant-id,
            message: (generate-guilt-message new-water new-status),
            severity: new-status,
            timestamp: burn-block-height,
            acknowledged: false
          }
        )
        (ok { status: new-status, water-level: new-water, notification: true })
      )
      (ok { status: new-status, water-level: new-water, notification: false })
    )
  )
)

(define-public (declare-plant-deceased (plant-id uint))
  (let
    (
      (plant (unwrap! (map-get? plants plant-id) err-not-found))
    )
    (asserts! (is-eq (get owner plant) tx-sender) err-owner-only)
    (asserts! (not (is-eq (get status plant) status-deceased)) err-plant-deceased)
    
    (map-set plants plant-id
      (merge plant { status: status-deceased })
    )
    
    ;; Generate final guilt notification
    (var-set notification-counter (+ (var-get notification-counter) u1))
    (map-set guilt-notifications (var-get notification-counter)
      {
        plant-id: plant-id,
        message: "Well, you finally did it. I'm gone. Hope you learned something.",
        severity: status-deceased,
        timestamp: burn-block-height,
        acknowledged: false
      }
    )
    
    (ok true)
  )
)

(define-public (acknowledge-notification (notification-id uint))
  (let
    (
      (notification (unwrap! (map-get? guilt-notifications notification-id) err-not-found))
      (plant (unwrap! (map-get? plants (get plant-id notification)) err-not-found))
    )
    (asserts! (is-eq (get owner plant) tx-sender) err-owner-only)
    
    (map-set guilt-notifications notification-id
      (merge notification { acknowledged: true })
    )
    (ok true)
  )
)

(define-public (get-conflicting-advice (water-level uint))
  (let
    (
      (advice (generate-conflicting-advice water-level))
      (advice-id (+ (var-get notification-counter) u1))
    )
    (map-set conflicting-advice advice-id advice)
    (ok advice)
  )
)

;; Read-Only Functions

(define-read-only (get-plant-info (plant-id uint))
  (ok (unwrap! (map-get? plants plant-id) err-not-found))
)

(define-read-only (get-watering-record (plant-id uint) (watering-id uint))
  (ok (unwrap! (map-get? watering-history { plant-id: plant-id, watering-id: watering-id }) err-not-found))
)

(define-read-only (get-notification (notification-id uint))
  (ok (unwrap! (map-get? guilt-notifications notification-id) err-not-found))
)

(define-read-only (get-plant-count)
  (ok (var-get plant-counter))
)

(define-read-only (get-notification-count)
  (ok (var-get notification-counter))
)

(define-read-only (get-plant-status (plant-id uint))
  (let
    (
      (plant (unwrap! (map-get? plants plant-id) err-not-found))
    )
    (ok {
      status: (get status plant),
      water-level: (get water-level plant),
      last-watered: (get last-watered plant),
      total-waterings: (get total-waterings plant)
    })
  )
)

