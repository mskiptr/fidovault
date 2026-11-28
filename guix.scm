(use-modules (guix build-system pyproject)
             (guix build-system python)
             (guix git-download)
             (guix licenses)
             (guix packages)
             (gnu packages python)
             (gnu packages python-build)
             (gnu packages python-crypto)
             (gnu packages security-token))

(define-public python-pynentry
  (package
    (name "python-pynentry")
    (version "0.1.9")
    (source (origin
              (method git-fetch)
              (uri (git-reference
                    (url "https://github.com/Laharah/pynentry.git")
                    (commit "c1643e2cb44a7f4fd98def224bea4b25cf1a8fa8")))
              (sha256
               (base32 "04hi9v108a4m11c3pms34h5g5rpxlf8hlvpawczy2jspq4lf31sk"))
              (file-name (git-file-name name version))))
    (build-system python-build-system)
    (arguments `(#:tests? #f)) ; the test seems to require using pinentry interactively
    (native-inputs (list python-setuptools))
    (home-page "https://github.com/Laharah/pynentry")
    (synopsis "Wrapper for pinentry for Python")
    (description "PynEntry is a pythonic wrapper around pinentry for secure password input.")
    (license expat)))

(define-public fidovault
  (package
    (name "fidovault")
    (version "0.3.0")
    (source (origin
              (method git-fetch)
              (uri (git-reference
                    (url "https://github.com/tmo1/fidovault.git")
                    (commit (string-append "v" version))))
              (sha256
               (base32 "1072y6la35mhldi60ihndwrf3ixhsvxqpyv4wp4nkjfqizpmlaha"))
              (file-name (git-file-name name version))))
    (build-system pyproject-build-system)
    (arguments `(#:tests? #f)) ; there are no tests here and this phase fails because of that
    (propagated-inputs (list python-cryptography python-fido2 python-pynentry))
    (native-inputs (list python-flit-core))
    (home-page "https://github.com/tmo1/fidovault")
    (synopsis "Encrypt and decrypt secrets using hardware FIDO2 keys")
    (description "FidoVault is a tool to control access to secrets
                  via symmetric encryption and decryption using hardware FIDO2 keys.")
    (license gpl3+)))

fidovault
