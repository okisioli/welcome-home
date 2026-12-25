// ==UserScript==
// @name         Airtable Vertical Table Tabs
// @namespace    https://github.com/okisioli/welcome-home
// @version      0.1.0
// @description  Display Airtable base table tabs in a fixed left column.
// @match        https://airtable.com/*
// @run-at       document-start
// @noframes
// @grant        GM_addStyle
// ==/UserScript==

(() => {
    'use strict';

    // Keep the native tab nodes in place so Airtable still handles navigation.
    // The layout applies only while a desktop table strip and its table pane are present.
    const pane = '#firstContainer:has(> #appControlsContainer > .v2AppControlsBar:not(.hide, .absolute) #appControlsTablesTabs):has(> #table)';
    const controls = `${pane} > #appControlsContainer`;
    const bar = `${controls} > .v2AppControlsBar`;
    const strip = `${bar} > div:has(#appControlsTablesTabs)`;
    const scroller = `${strip} [data-tutorial-selector-id="appControlsTablesTabsContainer"]`;

    GM_addStyle(`
        ${pane} {
            display: grid !important;
            grid-template-columns: clamp(9rem, 18vw, 14rem) minmax(0, 1fr);
            grid-template-rows: minmax(0, 1fr);
        }

        ${controls} {
            grid-area: 1 / 1;
            display: flex !important;
            min-width: 0;
            min-height: 0;
            height: auto !important;
        }

        ${pane} > #table {
            grid-area: 1 / 2;
        }

        ${bar} {
            flex-direction: column !important;
            width: 100% !important;
            height: 100% !important;
            min-height: 0;
        }

        /* Remove the clipping and overlays used by the horizontal scroller. */
        ${strip},
        ${strip} > div:has(> [data-tutorial-selector-id="appControlsTablesTabsContainer"]) {
            display: flex;
            flex: 1 1 auto;
            flex-direction: column;
            position: static !important;
            min-height: 0;
            padding: 0 !important;
            clip-path: none !important;
        }

        ${strip} > [aria-label^="Scroll tables "] {
            display: none !important;
        }

        ${scroller} {
            flex-direction: column !important;
            align-items: stretch;
            overflow: hidden auto !important;
            scrollbar-width: thin !important;
            padding: 0.25rem !important;
            margin: 0 !important;
        }

        ${scroller} #appControlsTablesTabs,
        ${scroller} [role="tablist"] {
            flex-direction: column !important;
            min-width: 0;
        }

        ${scroller} .tableTabContainer,
        ${scroller} .tableTab {
            flex: 1 1 auto !important;
            min-width: 0;
        }
    `);
})();
