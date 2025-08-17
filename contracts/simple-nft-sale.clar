;; Simple NFT Sale Contract
;; A basic contract for selling NFTs at fixed prices

;; Define the NFT
(define-non-fungible-token simple-nft uint)

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-insufficient-payment (err u102))
(define-constant err-already-sold (err u103))
(define-constant err-invalid-nft-id (err u104))

;; NFT pricing map - maps NFT ID to price in microSTX
(define-map nft-prices uint uint)

;; NFT ownership tracking
(define-map nft-owners uint principal)

;; Set price for an NFT (only owner can set prices)
(define-public (set-nft-price (nft-id uint) (price uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (> nft-id u0) err-invalid-nft-id)
    (map-set nft-prices nft-id price)
    ;; Mint the NFT to contract owner initially
    (try! (nft-mint? simple-nft nft-id contract-owner))
    (map-set nft-owners nft-id contract-owner)
    (print {action: "price-set", nft-id: nft-id, price: price})
    (ok true)))

;; Buy an NFT at the set price
(define-public (buy-nft (nft-id uint))
  (let (
    (price (unwrap! (map-get? nft-prices nft-id) err-not-found))
    (current-owner (unwrap! (map-get? nft-owners nft-id) err-not-found))
  )
    (begin
      (asserts! (> nft-id u0) err-invalid-nft-id)
      (asserts! (is-eq current-owner contract-owner) err-already-sold)
      ;; Transfer STX payment to contract owner
      (try! (stx-transfer? price tx-sender contract-owner))
      ;; Transfer NFT to buyer
      (try! (nft-transfer? simple-nft nft-id current-owner tx-sender))
   
      (map-set nft-owners nft-id tx-sender)
      (print {action: "nft-purchased", nft-id: nft-id, buyer: tx-sender, price: price})
      (ok true))))


(define-read-only (get-nft-price (nft-id uint))
  (map-get? nft-prices nft-id))


(define-read-only (get-nft-owner (nft-id uint))
  (map-get? nft-owners nft-id))