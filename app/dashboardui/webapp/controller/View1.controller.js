sap.ui.define([
    "sap/ui/core/mvc/Controller"
], (Controller) => {
    "use strict";

    return Controller.extend("my.dashboard.dashboardui.controller.View1", {
        onInit() {
            console.log("Controller called")
        }
});
});