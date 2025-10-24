;; Freight Class Determination Platform
;; Handles product classification, density calculation, and NMFC assignment

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-invalid-density (err u103))

;; Data Variables
(define-data-var classification-counter uint u0)

;; Data Maps
(define-map freight-classifications
  { classification-id: uint }
  {
    product-name: (string-ascii 100),
    weight: uint,
    dimensions: { length: uint, width: uint, height: uint },
    density: uint,
    nmfc-code: (string-ascii 20),
    freight-class: uint,
    submitter: principal,
    timestamp: uint
  }
)

(define-map product-classifications
  { product-name: (string-ascii 100) }
  { classification-id: uint }
)

;; Private Functions
(define-private (calculate-volume (length uint) (width uint) (height uint))
  (* (* length width) height)
)

(define-private (calculate-density (weight uint) (volume uint))
  (if (> volume u0)
    (/ (* weight u1000) volume)
    u0
  )
)

(define-private (determine-freight-class (density uint))
  (if (>= density u50)
    u50
    (if (>= density u35)
      u55
      (if (>= density u30)
        u60
        (if (>= density u22)
          u65
          (if (>= density u15)
            u70
            (if (>= density u13)
              u77
              (if (>= density u10)
                u85
                (if (>= density u8)
                  u92
                  (if (>= density u6)
                    u100
                    (if (>= density u4)
                      u125
                      (if (>= density u2)
                        u150
                        (if (>= density u1)
                          u175
                          u200
                        )
                      )
                    )
                  )
                )
              )
            )
          )
        )
      )
    )
  )
)

;; Public Functions
(define-public (classify-product
  (product-name (string-ascii 100))
  (weight uint)
  (length uint)
  (width uint)
  (height uint)
  (nmfc-code (string-ascii 20))
)
  (let
    (
      (classification-id (+ (var-get classification-counter) u1))
      (volume (calculate-volume length width height))
      (density (calculate-density weight volume))
      (freight-class (determine-freight-class density))
    )
    (asserts! (is-none (map-get? product-classifications { product-name: product-name })) err-already-exists)
    (asserts! (> density u0) err-invalid-density)
    
    (map-set freight-classifications
      { classification-id: classification-id }
      {
        product-name: product-name,
        weight: weight,
        dimensions: { length: length, width: width, height: height },
        density: density,
        nmfc-code: nmfc-code,
        freight-class: freight-class,
        submitter: tx-sender,
        timestamp: stacks-block-height
      }
    )
    
    (map-set product-classifications
      { product-name: product-name }
      { classification-id: classification-id }
    )
    
    (var-set classification-counter classification-id)
    (ok classification-id)
  )
)

(define-read-only (get-classification (classification-id uint))
  (ok (map-get? freight-classifications { classification-id: classification-id }))
)

(define-read-only (get-product-classification (product-name (string-ascii 100)))
  (match (map-get? product-classifications { product-name: product-name })
    classification-data
      (ok (map-get? freight-classifications { classification-id: (get classification-id classification-data) }))
    (ok none)
  )
)

(define-read-only (get-classification-count)
  (ok (var-get classification-counter))
)


;; title: freight-classifier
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

