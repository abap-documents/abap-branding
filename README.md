# abap-branding

Shared corporate design, colors, fonts, logos and reusable document styles for ABAP.

Use `zabapdoc_cl_adoc_brand=>theme( 'Modern' )` to start a profile.
Choose Classic, Modern, Industrial, Minimal or Corporate. Validate after editing. Margins are millimeters, type size is in points. Logo bytes are opaque. Decode and verify the image before layout. Map the profile to the available fonts of your renderer. [Edit a design](https://abap-documents.github.io/app-branding-editor/).

Install the tagged source with abapGit in its own package. Use the paired -702 tag on older systems. Run `npm ci` and `npm test` on Node 22. Checks use synthetic data and transpiled ABAP. Target system activation remains unverified.
