;; Funeral Arrangements Automator
;; Pre-generates 'it was beautiful while it lasted' Instagram eulogies

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u200))
(define-constant err-not-found (err u201))
(define-constant err-already-exists (err u202))
(define-constant err-invalid-input (err u203))
(define-constant err-not-deceased (err u204))
(define-constant err-already-memorialized (err u205))

;; Memorial types
(define-constant memorial-simple u1)
(define-constant memorial-poetic u2)
(define-constant memorial-dramatic u3)
(define-constant memorial-humorous u4)

;; Eulogy templates
(define-constant template-basic u1)
(define-constant template-artistic u2)
(define-constant template-philosophical u3)
(define-constant template-sarcastic u4)

;; Data Variables
(define-data-var memorial-counter uint u0)
(define-data-var eulogy-counter uint u0)
(define-data-var template-counter uint u4)

;; Data Maps
(define-map plant-memorials
  uint
  {
    plant-id: uint,
    owner: principal,
    plant-name: (string-ascii 50),
    date-of-passing: uint,
    cause-of-death: (string-ascii 100),
    memorial-type: uint,
    created-at: uint,
    instagram-ready: bool
  }
)

(define-map eulogies
  uint
  {
    memorial-id: uint,
    template-used: uint,
    eulogy-text: (string-ascii 500),
    hashtags: (string-ascii 200),
    filter-suggestion: (string-ascii 30),
    caption-ready: bool
  }
)

(define-map farewell-messages
  { memorial-id: uint, message-id: uint }
  {
    message-text: (string-ascii 300),
    sentiment: (string-ascii 20),
    posted: bool
  }
)

(define-map memorial-metadata
  uint
  {
    total-messages: uint,
    last-updated: uint,
    engagement-ready: bool,
    archived: bool
  }
)

(define-map eulogy-templates
  uint
  {
    template-name: (string-ascii 50),
    opening-line: (string-ascii 150),
    closing-line: (string-ascii 150),
    tone: (string-ascii 20)
  }
)

;; Private Functions

(define-private (generate-cause-of-death (memorial-type uint))
  (if (is-eq memorial-type memorial-simple)
    "Unclear circumstances. Probably neglect."
    (if (is-eq memorial-type memorial-poetic)
      "Returned to the earth from whence it came."
      (if (is-eq memorial-type memorial-dramatic)
        "Tragically succumbed despite heroic rescue attempts."
        "Let's be honest, you forgot to water it."
      )
    )
  )
)

(define-private (generate-hashtags (memorial-type uint))
  (if (is-eq memorial-type memorial-simple)
    "#PlantParent #RIP #GoneButNotForgotten"
    (if (is-eq memorial-type memorial-poetic)
      "#PlantLife #NatureCycle #BeautyInLoss #Botanical"
      (if (is-eq memorial-type memorial-dramatic)
        "#PlantEmergency #SaveThePlants #TooYoungToDie #Tragedy"
        "#PlantFail #Oops #SorryNotSorry #PlantMurder"
      )
    )
  )
)

(define-private (generate-filter-suggestion (memorial-type uint))
  (if (is-eq memorial-type memorial-simple)
    "Clarendon"
    (if (is-eq memorial-type memorial-poetic)
      "Lark"
      (if (is-eq memorial-type memorial-dramatic)
        "Gingham"
        "Nashville"
      )
    )
  )
)

(define-private (create-eulogy-text (plant-name (string-ascii 50)) (template uint))
  (if (is-eq template template-basic)
    "Today we say goodbye to a beautiful soul who brought green to our lives."
    (if (is-eq template template-artistic)
      "In loving memory of a botanical companion. You were too pure for this world."
      (if (is-eq template template-philosophical)
        "Every ending is a new beginning. Rest in peace, dear friend."
        "Well, we tried. It was beautiful while it lasted. Sort of."
      )
    )
  )
)

;; Initialize default templates
(map-set eulogy-templates template-basic
  {
    template-name: "Classic Memorial",
    opening-line: "Today we gather to remember",
    closing-line: "Forever in our hearts and Instagram feeds",
    tone: "respectful"
  }
)

(map-set eulogy-templates template-artistic
  {
    template-name: "Artistic Tribute",
    opening-line: "A masterpiece of nature has left us",
    closing-line: "Your beauty remains in filtered memory",
    tone: "poetic"
  }
)

(map-set eulogy-templates template-philosophical
  {
    template-name: "Deep Thoughts",
    opening-line: "In the cycle of life and death",
    closing-line: "From soil to soil, the circle completes",
    tone: "philosophical"
  }
)

(map-set eulogy-templates template-sarcastic
  {
    template-name: "Honest Truth",
    opening-line: "Let's be real about what happened here",
    closing-line: "Maybe next time we'll read the care instructions",
    tone: "humorous"
  }
)

;; Public Functions

(define-public (create-memorial 
    (plant-id uint) 
    (plant-name (string-ascii 50)) 
    (memorial-type uint))
  (let
    (
      (memorial-id (+ (var-get memorial-counter) u1))
    )
    (asserts! (> (len plant-name) u0) err-invalid-input)
    (asserts! (and (>= memorial-type memorial-simple) (<= memorial-type memorial-humorous)) err-invalid-input)
    
    (map-set plant-memorials memorial-id
      {
        plant-id: plant-id,
        owner: tx-sender,
        plant-name: plant-name,
        date-of-passing: burn-block-height,
        cause-of-death: (generate-cause-of-death memorial-type),
        memorial-type: memorial-type,
        created-at: burn-block-height,
        instagram-ready: true
      }
    )
    
    (map-set memorial-metadata memorial-id
      {
        total-messages: u0,
        last-updated: burn-block-height,
        engagement-ready: true,
        archived: false
      }
    )
    
    (var-set memorial-counter memorial-id)
    (ok memorial-id)
  )
)

(define-public (generate-eulogy (memorial-id uint) (template-type uint))
  (let
    (
      (memorial (unwrap! (map-get? plant-memorials memorial-id) err-not-found))
      (eulogy-id (+ (var-get eulogy-counter) u1))
      (plant-name (get plant-name memorial))
      (memorial-type (get memorial-type memorial))
    )
    (asserts! (is-eq (get owner memorial) tx-sender) err-owner-only)
    (asserts! (and (>= template-type template-basic) (<= template-type template-sarcastic)) err-invalid-input)
    
    (map-set eulogies eulogy-id
      {
        memorial-id: memorial-id,
        template-used: template-type,
        eulogy-text: (create-eulogy-text plant-name template-type),
        hashtags: (generate-hashtags memorial-type),
        filter-suggestion: (generate-filter-suggestion memorial-type),
        caption-ready: true
      }
    )
    
    (var-set eulogy-counter eulogy-id)
    (ok eulogy-id)
  )
)

(define-public (add-farewell-message 
    (memorial-id uint) 
    (message-text (string-ascii 300)) 
    (sentiment (string-ascii 20)))
  (let
    (
      (memorial (unwrap! (map-get? plant-memorials memorial-id) err-not-found))
      (metadata (unwrap! (map-get? memorial-metadata memorial-id) err-not-found))
      (message-count (get total-messages metadata))
      (message-id (+ message-count u1))
    )
    (asserts! (is-eq (get owner memorial) tx-sender) err-owner-only)
    (asserts! (> (len message-text) u0) err-invalid-input)
    (asserts! (> (len sentiment) u0) err-invalid-input)
    
    (map-set farewell-messages
      { memorial-id: memorial-id, message-id: message-id }
      {
        message-text: message-text,
        sentiment: sentiment,
        posted: false
      }
    )
    
    (map-set memorial-metadata memorial-id
      (merge metadata {
        total-messages: message-id,
        last-updated: burn-block-height
      })
    )
    
    (ok message-id)
  )
)

(define-public (mark-message-posted (memorial-id uint) (message-id uint))
  (let
    (
      (memorial (unwrap! (map-get? plant-memorials memorial-id) err-not-found))
      (message (unwrap! (map-get? farewell-messages { memorial-id: memorial-id, message-id: message-id }) err-not-found))
    )
    (asserts! (is-eq (get owner memorial) tx-sender) err-owner-only)
    
    (map-set farewell-messages
      { memorial-id: memorial-id, message-id: message-id }
      (merge message { posted: true })
    )
    
    (ok true)
  )
)

(define-public (archive-memorial (memorial-id uint))
  (let
    (
      (memorial (unwrap! (map-get? plant-memorials memorial-id) err-not-found))
      (metadata (unwrap! (map-get? memorial-metadata memorial-id) err-not-found))
    )
    (asserts! (is-eq (get owner memorial) tx-sender) err-owner-only)
    
    (map-set memorial-metadata memorial-id
      (merge metadata { 
        archived: true,
        engagement-ready: false,
        last-updated: burn-block-height
      })
    )
    
    (ok true)
  )
)

(define-public (create-custom-template 
    (template-name (string-ascii 50))
    (opening-line (string-ascii 150))
    (closing-line (string-ascii 150))
    (tone (string-ascii 20)))
  (let
    (
      (template-id (+ (var-get template-counter) u1))
    )
    (asserts! (> (len template-name) u0) err-invalid-input)
    (asserts! (> (len opening-line) u0) err-invalid-input)
    (asserts! (> (len closing-line) u0) err-invalid-input)
    
    (map-set eulogy-templates template-id
      {
        template-name: template-name,
        opening-line: opening-line,
        closing-line: closing-line,
        tone: tone
      }
    )
    
    (var-set template-counter template-id)
    (ok template-id)
  )
)

;; Read-Only Functions

(define-read-only (get-memorial (memorial-id uint))
  (ok (unwrap! (map-get? plant-memorials memorial-id) err-not-found))
)

(define-read-only (get-eulogy (eulogy-id uint))
  (ok (unwrap! (map-get? eulogies eulogy-id) err-not-found))
)

(define-read-only (get-farewell-message (memorial-id uint) (message-id uint))
  (ok (unwrap! (map-get? farewell-messages { memorial-id: memorial-id, message-id: message-id }) err-not-found))
)

(define-read-only (get-memorial-metadata (memorial-id uint))
  (ok (unwrap! (map-get? memorial-metadata memorial-id) err-not-found))
)

(define-read-only (get-template (template-id uint))
  (ok (unwrap! (map-get? eulogy-templates template-id) err-not-found))
)

(define-read-only (get-memorial-count)
  (ok (var-get memorial-counter))
)

(define-read-only (get-eulogy-count)
  (ok (var-get eulogy-counter))
)

(define-read-only (get-template-count)
  (ok (var-get template-counter))
)

(define-read-only (get-full-memorial-package (memorial-id uint))
  (let
    (
      (memorial (unwrap! (map-get? plant-memorials memorial-id) err-not-found))
      (metadata (unwrap! (map-get? memorial-metadata memorial-id) err-not-found))
    )
    (ok {
      memorial: memorial,
      metadata: metadata,
      total-messages: (get total-messages metadata),
      is-archived: (get archived metadata)
    })
  )
)

;; title: funeral-arrangements-automator
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

