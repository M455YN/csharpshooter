// Text made safe for what it goes into. (A webview page's own script has its copy: it cannot require this.)

/** For HTML text and attribute values. */
const escapeHtml = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);

/** For XML element text, as the publish profiles are written. */
const escapeXmlText = (s) => String(s).replace(/[&<>]/g, (c) => `&#${c.charCodeAt(0)};`);

/** For XML text and attribute values, with the named entities MSBuild's and the solution's files have. */
const escapeXml = (s) => String(s).replace(/&/g, '&amp;').replace(/"/g, '&quot;').replace(/</g, '&lt;').replace(/>/g, '&gt;');

/** For a literal inside a regular expression. */
const escapeRegExp = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');

module.exports = { escapeHtml, escapeXmlText, escapeXml, escapeRegExp };
