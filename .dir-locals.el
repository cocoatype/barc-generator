((typescript-mode
  . ((eglot-server-programs
      . ((typescript-mode . ("typescript-language-server" "--stdio"
                             :initializationOptions (:tsserver (:path "./Web/node_modules/typescript/lib"))))))))
 (typescript-ts-mode
  . ((eglot-server-programs
      . ((typescript-ts-mode . ("typescript-language-server" "--stdio"
                                :initializationOptions (:tsserver (:path "./Web/node_modules/typescript/lib"))))))))
 (tsx-ts-mode
  . ((eglot-server-programs
      . ((tsx-ts-mode . ("typescript-language-server" "--stdio"
                         :initializationOptions (:tsserver (:path "./Web/node_modules/typescript/lib")))))))))
