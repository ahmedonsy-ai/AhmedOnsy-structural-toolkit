# Structural Toolkit for Revit

A library of 23 tools for structural engineers, for Revit 2024, 2025, 2026 and 2027. The **Toolkit Hub** inside Revit installs only the tools you choose and tells you when an update is available.

**Status:** first release. Try it on a detached copy of your model first.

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
