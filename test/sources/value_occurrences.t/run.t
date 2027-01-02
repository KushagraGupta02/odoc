Uses of values defined in the same unit link to their definition, whether or
not the interface exports them.

  $ ocamlc -c a.mli a.ml -bin-annot

  $ odoc compile-impl --source-id src/a.ml -I . a.cmt
  $ odoc compile -I . a.cmti

  $ odoc link -I . impl-a.odoc
  $ odoc link -I . a.odoc

  $ odoc html-generate-source --impl impl-a.odocl -o html a.ml

  $ sed -e 's/<span[^>]*>//g' -e 's/<\/span>//g' html/src/a.ml.html | grep -o '<a href="#[^"]*">[^<]*</a>'
  <a href="#local_x_1">x</a>
  <a href="#val-hidden">hidden</a>
  <a href="#local_y_2">y</a>
  <a href="#module-P.val-cursor">P.cursor</a>
  <a href="#val-exported">exported</a>
