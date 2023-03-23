#!/usr/bin/env perl

# uplatex
$latex            = 'platex -synctex=1 -halt-on-error';
$latex_silent     = 'platex -synctex=1 -halt-on-error -interaction=batchmode';
# lualatex
# $lualatex = 'lualatex -shell-escape -synctex=1 -interaction=nonstopmode';

$bibtex           = 'pbibtex %O %B';
# $biber            = 'biber --bblencoding=utf8 -u -U --output_safechars';
$dvipdf           = 'dvipdfmx %O -o %D %S';
$makeindex        = 'mendex %O -o %D %S';
$max_repeat       = 5;
$pdf_mode         = 3;
$pvc_view_file_via_temporary = 0;
$pdf_previewer    = "evince";

