# Structural Toolkit for Revit

A library of 43 tools for structural engineers, for Revit 2024, 2025, 2026 and 2027. The **Toolkit Hub** inside Revit installs only the tools you choose and tells you when an update is available.

**Status:** first release. The 12 shop drawing tools and the 8 rebar modelling tools were tried inside Revit 2026; the other versions are built but not yet tried. Try it on a detached copy of your model first.

## Rebar and shop drawing tools
Rebar Setup, Rebar Audit, Rebar Clashes, BBS Sync, Element Views, Bar Tags, Bar Breakdown, Rebar Dimensions, Clean Rebar Views, Bar Schedules, Pack Sheets and Sheet Audit. Start with **Rebar Setup**, which adds the parameters that the others need.

## Rebar modelling tools
Design Data, Foundation Rebar, Column Rebar, Beam Rebar, Slab Rebar, Stair Rebar, Split Long Bars and Rebar Plans. They model the bars that you write; they do not design. Start with **Design Data**, the table of columns, beams and footings by mark. Check the cover, strengths and lap lengths in each tool before you run it, and run **Rebar Clashes** afterwards: bars of crossing beams can meet at a joint.

## Install
1. Press **Code**, then **Download ZIP**, and extract the ZIP.
2. Close Revit and run `Install.bat`. It installs the Hub for the current user, without administrator rights.
3. Open Revit. The add-in is not digitally signed, so Revit may ask: choose **Always Load** if you trust this source.
4. On the **Structural Toolkit** tab, press **Toolkit Hub** and install the tools you need.

To remove it, close Revit and run `Uninstall.bat`. Project settings are kept.

## التسطيب
1. دوس **Code** ثم **Download ZIP**، وفك الملف.
2. اقفل Revit وشغّل `Install.bat`. مش محتاج صلاحيات Admin.
3. افتح Revit، ولو سألك اختار **Always Load** لو واثق في المصدر.
4. من تاب **Structural Toolkit** افتح **Toolkit Hub** وسطّب الأدوات اللي محتاجها بس.

`catalog.json` lists every tool with its version and SHA-256 checksum. The Hub refuses a file that does not match.
