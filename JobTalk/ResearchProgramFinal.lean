import LeanTeX

#latex_slide "Research Program" do
   latex![|\centering|]
   tikz [] do
      node["diagram header=primary1"] spec_title at ("-9.5em",2) "Specification"
      node["diagram header=primary2"] impl_title at (0,2) "Implementation"
      node["diagram header=primary3"] ecosystem_title at ("9.5em",2) "Ecosystem"

      node["diagram box=primary1"] spec_prior_work at
        ("($(spec_title) - (0,3.5em)$)") latex![|CertiSuSLiK~[ICFP21]:\\{\fontsize{8}{8}\selectfont{Certified Synthesis}}|]

      node["diagram box=primary2"] impl_prior_work at
         ("($(impl_title) - (0,3.5em)$)") latex![| Sisyphus~[PLDI23]:\\{\fontsize{8}{8}\selectfont{Proof Repair}}|]

      node["diagram box=primary3"] ecosystem_prior_work at
         ("($(ecosystem_title) - (0,3.5em)$)") latex![|Axolocl~[CAV25]:\\{\fontsize{8}{8}\selectfont{Proof Localisation}}|]

      with coordinates
        (leftx, _) := [|(spec_title.west)|],
        (rightx, _) := "(impl_title.east)",
        (_, lasty) := "(spec_prior_work)"
      in
           node[
             "diagram box=yellow",
             "primary vertical={primary1!20}{primary2!20}",
             "minimum height=5em",
             s!"minimum width=\{{rightx}-{leftx}}",
             "align=left"
           ] spec_and_impl_future_work at (s!"\{({leftx} + {rightx})/2}", s!"{lasty} - 5em") latex![|
           Beyond Sequential:\\
           {\fontsize{8}{8}\selectfont{- Concurrent Programs}}\\
           {\fontsize{8}{8}\selectfont{- Randomised Algorithms}}\\
           {\fontsize{8}{8}\selectfont{- Distributed Systems}}
         |]
      node["diagram box=primary3", "align=left", "minimum height=5em"] at ("($(ecosystem_prior_work) - (0,5em)$)") latex![|
      Proof Hardening\\
      Version Evolution\\
      Tactic Repair
      |]

      with coordinates
        (leftx, _) := [|(spec_title.west)|],
        (rightx, _) := "(ecosystem_title.east)",
        (_, lasty) := "(spec_and_impl_future_work)"
      in
           node[
             "diagram box=primary1",
             -- "primary vertical={primary1!20}{primary2!20}",
             "minimum height=3em",
             s!"minimum width=\{{rightx}-{leftx}}",
             "align=left"
           ] long_future_work at (s!"\{({leftx} + {rightx})/2}", s!"{lasty} - 4.5em") latex![|
           Preventative Maintenance: Language Design, Unverified Code
         |]
      node["diagram caption", "anchor=east"] at ("($(spec_prior_work.west) - (0.5em,0.0em)$)") "Prior\\\\Work"
      node["diagram caption", "anchor=east"] at ("($(spec_and_impl_future_work.west) - (0.5em,0.0em)$)") "Future\\\\Work"
      node["diagram caption", "anchor=east"] at ("($(long_future_work.west) - (0.5em,0.0em)$)") "Beyond"



