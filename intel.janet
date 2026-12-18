# Pure-Janet JetBrains-style language intelligence for css.

(def- css-keywords ["display" "position" "flex" "grid" "color" "background" "border" "margin" "padding" "width" "height" "font-size" "font-weight" "z-index" "opacity" "transition" "transform" "@media" "@keyframes" "@import" "@layer" ":root" ":hover" ":focus"])
(def- css-stdlib ["calc()" "var()" "clamp()" "minmax()" "repeat()" "rgb()" "rgba()" "hsl()" "linear-gradient()" "url()"])
(def- css-symbol-rules [["@keyframes " "function"] ["--" "variable"] ["." "class"]])
(def- css-import-prefixes ["@import "])

(lang-intel/define "css"
  {:keywords css-keywords
    :completions (janet-intel/context-completions "css" css-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "css" buf path text css-symbol-rules css-import-prefixes))
    :hover (janet-intel/hover-with-ast "css")
    :inspections [(janet-intel/todo-inspection "css")
                  (janet-intel/trailing-ws-inspection "css")]
    :intentions [(janet-intel/flip-eq-intention "css")
                 (janet-intel/doc-comment-intention "css" "/*")]})

(defn- css-decorate-colors [buf]
  (buffer/decor-clear-layer buf "css-colors")
  (def lines (string/split "\n" (buffer/slice buf 0 (buffer/len buf))))
  (for i 0 (length lines)
    (def ln (in lines i))
    (when-let [idx (string/find "#" ln)]
      (def hex (string/slice ln idx (min (+ idx 7) (length ln))))
      (when (or (= (length hex) 4) (= (length hex) 7))
        (buffer/decor-set-eol buf "css-colors" i (string " ■ " hex) "constant-face")))))

(event/on "buffer-after-save"
  (fn [ev]
    (when-let [buf (when-let [s (get ev :buffer-id)] (scan-number s))]
      (when (= (try (buffer/major-mode buf) ([_] nil)) "css-mode")
        (css-decorate-colors buf)))))
