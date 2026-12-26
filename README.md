# abap-branding

> **Moved.** `zabapdoc_cl_adoc_brand` is part of [abap-business-documents](https://github.com/abap-documents/abap-business-documents) from its 0.7, with the same name and interface. New installations use that repository. This repository stays for its existing tags. If this package is installed, remove it before pulling abap-business-documents 0.7, so that the class belongs to one package only.

Shared corporate design, colors, fonts, logos and reusable document styles for ABAP.

Use `zabapdoc_cl_adoc_brand=>theme( 'Modern' )` to start a profile.
Choose Classic, Modern, Industrial, Minimal or Corporate. The names are case-sensitive, and any other name returns an initial profile. Validate after editing with `valid`: two `#RRGGBB` colors, the font Arial, Georgia or Verdana, 8 to 24 points, a margin of 5 to 40 mm and a logo of at most 250000 bytes. Logo bytes are opaque. Decode and verify the image before layout. Map the profile to the available fonts of your renderer. [Edit a design](https://abap-documents.github.io/app-branding-editor/).

Install the tagged source with abapGit in its own package. Use the paired -702 tag on older systems. Run `npm ci` and `npm test` on Node 22. Checks use synthetic data and transpiled ABAP. Target system activation remains unverified.
