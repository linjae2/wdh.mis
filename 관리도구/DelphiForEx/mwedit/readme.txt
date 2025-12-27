Hi all!

Now my part on mwEdit is done.
I'd like to invite the Delphi comunity to develop mwEdit further.
If there are significant enhancements say about 50% I'll abandon
all rights and put the source into Public Domain.
The enhancements counting for thesse 50% have not simple to be
addaptions of TmwPasSyn to other languages like C++ or Java,
which would be too easy.
Because I'm a very ill man, maintaining the source is too much
effort for me.
Michael Hieke has kindly offered to maintain the source.
If you have something to contribute send it to:
"Michael Hieke" <mghie@bigfoot.com>
Please, visually mark all changed parts with a comment!

Martin

----------------------
Files in main folder:
  - cbHPSyn.pas:           HP48 assembler syntax highlighter TcbHPSyn, work of
                           Cyrille de Brebisson
  - cbHPSyn.dcr:           component icon for TcbHPSyn
  - CIHC11Syn.pas:         68HC11 assembler syntax highlighter TCIHC11Syn, work
                           of Nils Springob
  - CIHC11Syn.dcr:         component icon for TCIHC11Syn
  - cbUtils.pas:           fast string list (using hashing), used in cbHPSyn
  - cwCACSyn.pas:          CA-Clipper highlighter TcwCACSyn, work of Carlos
                           Wijders
  - cwCACSyn.dcr:          component icon for TcwCACSyn
  - DBmwEdit.pas:          data-aware TmwCustomEdit descendant TDBmwEdit, work
                           of Vladimir Kuznetsov.
  - DBmwEdit.dcr:          component icon for TDBmwEdit
  - DcjCppSyn.pas:         C++ syntax highlighter TDcjCppSyn, work of Michael
                           Trier
  - DcjCppSyn.dcr:         component icon for TDcjCppSyn
  - DcjJavaSyn.pas:        Java syntax highlighter TDcjJavaSyn, work of Michael
                           Trier
  - DcjJavaSyn.dcr:        component icon for TDcjJavaSyn
  - DcjPerlSyn.pas:        Perl syntax highlighter TDcjPerlSyn, work of Michael
                           Trier
  - DcjPerlSyn.dcr:        component icon for TDcjPerlSyn
  - dmBatSyn.pas:          DOS batch file highligher TdmBatSyn, work of David
                           Muir
  - dmBatSyn.dcr:          component icon for TdmBatSyn
  - dmDFMSyn.pas:          DFM syntax highlighter TdmDFMSyn, work of David Muir
  - dmDFMSyn.dcr:          component icon for TdmDFMSyn
  - dmMLSyn.pas:           Standard ML syntax highlighter TdmMLSyn, work of
                           David Muir
  - dmMLSyn.dcr:           component icon for TdmMLSyn
  - hkAWKSyn.pas:          AWK highlighter ThkAWKSyn, work of Hideo Koiso
  - hkAWKSyn.dcr:          component icon for ThkAWKSyn
  - hkHTMLSyn.pas:         HTML highlighter ThkHTMLSyn, work of Hideo Koiso
  - hkHTMLSyn.dcr:         component icon for ThkHTMLSyn
  - izIniSyn.pas:          INI files highlighter TizIniSyn, work of Igor P.
                           Zenkov
  - izIniSyn.dcr:          component icon for TizIniSyn
  - jsKixSyn.pas:          Kix script files highlighter TjsKixSyn, work of Jeff
                           D. Smith
  - jsKixSyn.dcr:          component icon for TjsKixSyn
  - lbVBSSyn.pas:          VBScript highlighter TlbVBSSyn, work of Luiz C. Vaz
                           de Brito
  - lbVBSSyn.dcr:          component icon for TlbVBSSyn
  - mkGalaxySyn.pas:       Galaxy PBEM highlighter TmkGalaxySyn, work of
                           Martijn van der Kooij
  - mkGalaxySyn.dcr:       component icon for TmkGalaxySyn
  - mwBaanSyn.pas:         Baan 4GL highlighter TmwBaanSyn, work of riceball
  - mwBaanSyn.dcr:         component icon for TmwBaanSyn
  - mwCacheSyn.pas:        Cache object script highlighter TmwCacheSyn, work of
                           Pavel Krehula
  - mwCacheSyn.dcr:        component icon for TmwCacheSyn
  - mwCompletionProposal.pas:
                           component to present a list of possible completion
                           texts, work of Cyrille de Brebisson
  - mwCompletionProposal.dcr:
                           component icon for TmwCompletionProposal
  - mwCSSSyn.pas:          Cascading stylesheets highlighter TmwCSSSyn, work of
                           Tony De Buys
  - mwCSSSyn.dcr:          component icon for TmwCSSSyn
  - mwCustomEdit.pas:      custom edit component TmwCustomEdit
  - mwCustomEdit.dcr:      component icon for TmwCustomEdit
  - mwCustomEdit.res:      bookmark images for TmwCustomEdit
  - mwDemo.ico:            demo program icon
  - mwDmlSyn.pas:          GEMBASE highlighter TmwDmlSyn, work of Peter Adam
  - mwDmlSyn.dcr:          component icon for TmwDmlSyn
  - mwEdit State Of Development.rtf:
                           file with bugs, features under construction, features
                           requested etc.
  - mwEdit.inc:            common DEFINEs
  - mwEditPropertyReg:     common Register for all property editors
  - mwEditReg.pas:         "one unit to bind them" - common Register for all
                           mwEdit components; all components can still be
                           installed separately
  - mwEditReg.dcr:         all component icons
  - mwEditSearch.pas:      very fast search engine, work of Martin Waldenburg
  - mwEditStrings.pas:     string list container, work of Martin Waldenburg
  - mwExport.pas:          common exporter ancestor, work of James D. Jacobson
  - mwFortranSyn.pas:      Fortran highlighter TmwFortranSyn, work of riceball
  - mwFortran.dcr:         component icon for TmwFortranSyn
  - mwFoxproSyn.pas:       Foxpro highlighter TmwFoxproSyn, work of riceball
  - mwFoxproSyn.dcr:       component icon for TmwFoxproSyn
  - mwGeneralSyn.pas:      general syntax highlighter TmwGeneralSyn
  - mwGeneralSyn.dcr:      component icon for TmwGeneralSyn
  - mwHighlighter.pas:     common highlighter ancestor
  - mwHighlighterManager:  Design-time-only component to choose highlighters to
                           create from a list of registered highlighter classes,
                           workk of Primoz Gabrijelcic
  - mwHTMLExport.pas:	   HTML exporter TmwHTMLExport, work of James D.
                           Jacobson
  - mwHTMLExport.dcr:      component icon for TmwHTMLExport
  - mwJScriptSyn.pas:      Javascript highlighter TmwJScriptSyn, work of Tony
                           de Buys
  - mwJScriptSyn.dcr:      component icon for TmwJScriptSyn
  - mwKeyCmdEditor.pas:    shortcut editor
  - mwKeyCmdEditor.dfm:    shortcut editor
  - mwKeyCmdsEditor.pas:   custom keyboard assignment editor
  - mwKeyCmdsEditor.dfm:   custom keyboard assignment editor
  - mwKeyCmds.pas:         keyboard processing part of TmwCustomEdit
  - mwLocalStr.pas:	   unit to hold all strings that might be localized,
                           work of Michael Hieke
  - mwPasSyn.pas:          ObjectPascal syntax highlighter TmwPasSyn
  - mwPasSyn.dcr:          component icon for TmwPasSyn
  - mwRTFExport.pas:       RTF exporter TmwRTFExport, work of James D. Jacobson
  - mwRTFExport.dcr:       component icon for TmwRTFExport
  - mwSupportClasses.pas:  supporting classes for mwCustomEdit
  - mwSupportProcs.pas:    supporting procedures for mwCustomEdit
  - nhAsmSyn.pas:          x86 assembly syntax highlighter TnhAsmSyn, work of
                           Nick Hoddinott
  - nhAsmSyn.dcr:          component icon for TnhAsmSyn
  - odPySyn.pas:           Python highlighter TodPySyn, work of Olivier Deckmyn
  - odPySyn.dcr:           component icon for TodPySyn
  - odPythonBehaviour.pas: Python indentation component TodPythonBehaviour
  - odPythonBehaviour.dcr: component icon for TodPythonBehaviour
  - pasting.txt:           see version.rtf
  - psVisualBasicSyn.pas:  Visual Basic highlighter TpsVisualBasicSyn, work of
			   Max Horváth
  - psVisualBasicSyn.dcr:  component icon for TpsVisualBasicSyn
  - readme.txt:            this file
  - siTCLTKSyn.pas:        TCL/TK syntaxt highlighter TsiTCLTKSyn, work of Igor
                           Shitikov
  - siTCLTKSyn.dcr:        component icon for TsiTCLTKSyn
  - uTextDrawer.pas:       a helper class for drawing fixed-pitched font
                           characters, work of Hanai Tohru
  - version.rtf:           version history, RTF format
  - wbADSP21xxSyn.pas:     ADSP21xx assembler highlighter TwbADSP21xxSyn, work
                           of Wynand Breytenbach
  - wbADSP21xxSyn.dcr:     component icon for TwbADSP21xxSyn
  - wmMultiSyn.pas:        Meta highlighter to use different highlighters for
                           different regions of source code, work of Willo van 
                           der Merwe
  - wmMultiSyn.dcr:        component icon for TwmMultiSyn
  - wmPHPSyn.pas:          PHP highlighter TwmPHPSyn, work of Willo van der
                           Merwe
  - wmPHPSyn.dcr:          component icon for TwmPHPSyn
  - wmSQLSyn.pas:          SQL highlighter TwmSQLSyn, work of Willo van der
                           Merwe
  - wmSQLSyn.dcr:          component icon for TwmSQLSyn
  - wmSybaseSyn.pas:       Sybase SQL highlighter TwmSybSQLSyn, work of Willo
                           van der Merwe
  - wmSybaseSyn.dcr:       component icon for TwmSybSQLSyn

Other folders:
  - Contribs:              contributions, not (yet) included in main package, 
                           see file index.txt for a description
  - Demos
    - adv_demo:            advanced editor demo with multiple editors on
                           tabcontrol, option dialog, action handling, work of
                           Willo van der Merwe
    - BCB1Demo:            demo for Borland C++ Builder 1, work of Michael Trier
    - BCB3Demo:            demo for Borland C++ Builder 3, work of Michael Trier
    - CodeExDemo:          simple Code Explorer - demo for OnToken event, work
                           of Andy Jeffries
    - CodeEx_CB:           simple Code Explorer, C++ Builder version, work of
                           Jeff Corbets
    - D4demo:              demo for Borland Delphi 4 (works in D2 and D3 too,
                           just ignore all errors when opening the project)
    - Data files:          sample source files to test highlighters with
    - pas2html:            console app to read pascal source text from clipboard
                           and paste it back exported to HTML, work of Primoz
                           Gabrijelcic
  - mwSynGen:              grammar generator, work of Martin Waldenburg
  - Packages:              design-time packages for D3, D4, D5, and CB3, CB4

--------------------------------------------------------------------------------
VERSION:      0.92
LAST UPDATE:  2000-01-23
