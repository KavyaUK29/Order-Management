sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/PurchaseOrderAnalyticsList",
	"project1/test/integration/pages/PurchaseOrderAnalyticsObjectPage"
], function (JourneyRunner, PurchaseOrderAnalyticsList, PurchaseOrderAnalyticsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onThePurchaseOrderAnalyticsList: PurchaseOrderAnalyticsList,
			onThePurchaseOrderAnalyticsObjectPage: PurchaseOrderAnalyticsObjectPage
        },
        async: true
    });

    return runner;
});

