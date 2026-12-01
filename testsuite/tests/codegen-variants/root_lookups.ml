(* TEST
 script = "sh ${test_source_directory}/root_lookups.sh \
   ${ocamlsrcdir}/stdlib ${codegen_variant}";
 split [
 | codegen_variant = "base";
 | codegen_variant = "fp";
 | codegen_variant = "sc";
 ]
 variant_available;
 compiler_directory_suffix = ".${codegen_variant}";
 setup-ocamlopt.opt-build-env;
 script;
 check-program-output;
*)

(* A file inside the library root is looked up in the tree of the
   selected variant whichever way the compiler comes to it.  root_lookups.sh
   makes a root whose two trees hold different files under the same names,
   and links from another directory with files that it names by their
   paths inside the root: a .cmx file, also one that is found in a
   directory given to -I, an archive, a C object, an interface given to
   -open-cmi-x, and a manifest that is itself inside the root.  Most of
   them are also named by relative paths, from that directory outside the
   root, with the root named by an absolute path and by a relative one.

   One alternative compiles for the base variant: its tree is the root itself,
   and nothing changes there.  The others compile for a variant with a tree
   of its own, one with frame pointers and one with stack checks: the
   compiler under test has at least one of the two wherever it has
   variants. *)
