const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const {
        GoodsReceipts,
        GoodsReceiptItems,
        PurchaseOrders,
        POLineItems
    } = cds.entities('vendorpo');


    this.on('confirmReceipt', async (req) => {

        const { poID, receivedQtys } = req.data;

        const receiptItems = JSON.parse(receivedQtys);

        const goodsReceiptID = cds.utils.uuid();

        await INSERT.into(GoodsReceipts).entries({
            ID: goodsReceiptID,
            PurchaseOrder_ID: poID,
            ReceivedBy: req.user.id,
            ReceiptDate: new Date(),
            Status: 'Pending'
        });

        let fullyReceived = true;

        for (const item of receiptItems) {

            await INSERT.into(GoodsReceiptItems).entries({
                ID: cds.utils.uuid(),
                GoodsReceipt_ID: goodsReceiptID,
                POLineItem_ID: item.lineItemID,
                ReceivedQty: item.receivedQty
            });

            const poLine = await SELECT.one.from(POLineItems)
                .where({ ID: item.lineItemID });

            const updatedQty = poLine.DeliveryQty + item.receivedQty;

            await UPDATE(POLineItems)
                .set({
                    DeliveryQty: updatedQty
                })
                .where({ ID: item.lineItemID });

            if (updatedQty < poLine.Quantity) {
                fullyReceived = false;
            }
        }

        await UPDATE(GoodsReceipts)
            .set({
                Status: fullyReceived ? 'Completed' : 'Partial'
            })
            .where({ ID: goodsReceiptID });

        await UPDATE(PurchaseOrders)
            .set({
                Status: fullyReceived ? 'Closed' : 'PartiallyReceived'
            })
            .where({ ID: poID });

        return `Goods receipt confirmed successfully`;
    });

   
    this.on('getPendingDeliveries', async () => {

        return await SELECT.from(PurchaseOrders)
            .columns(
                'ID',
                'TotalValue',
                'Status',
                'DeliveryDate'
            )
            .where({
                Status: { in: ['Approved', 'PartiallyReceived'] }
            });

    });

});