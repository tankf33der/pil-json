(load "@lib/jsonNEW.l")

(cd "./json-org")
(for F (dir ".")
   (catch '(NIL) (in F (readJson)))
   (when @@ (prinl "file:" F " failed"))
)

(cd "../nst")
(for F (dir ".")
   (catch '(NIL) (in F (readJson)))
   (when (and @@ (= "y" (car (chop F)))) (prinl "file:" F " failed"))
)

(msg 'ok)
(bye)
