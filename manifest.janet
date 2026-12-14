# Css language plugin — IntelliJ-style bundle.
#
# One plugin owns everything about css: highlighting, completion,
# major mode.
(plugin/define
  {:name "css"
   :version "0.1.0"
   :description "CSS language support — syntax highlighting, LSP"
   :author "MagmaIDE"
   :homepage "https://github.com/MagmaIDE/plugin-css"
   :entry "main.janet"
   :languages ["css"]
   :extensions {"css" ["css" "scss"]}
   :lsp {"css" {:single-file true}}
   :capabilities [:process-execution :editor-access]})
