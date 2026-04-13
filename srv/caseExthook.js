const cds = require('@sap/cds');
const { executeHttpRequest } = require('@sap-cloud-sdk/http-client');


async function getcustomerEtag(sscv2customerSrv, customerId) {

    const path = `/salesQuotes/${quoteId}`;

    //console.log("[GET ETag] Calling:", path);

    const response = await sscv2customerSrv.send({
        method: "GET",
        path,
        headers: { Accept: "application/json" }
    });

    console.log("sscv2customerSrv Response Body:", JSON.stringify(response));

    // Read ETag from the payload
    const etag = response?.value?.etag;
    const payload = response?.value;


    if (!etag) {
        console.error("sscv2customerSrv No ETag found in response!");
        throw new Error("ETag not found");
    }

    console.log("sscv2customerSrv Retrieved ETag:", etag);

    return {
        etag,
        payload
    };
}

class caseExthook extends cds.ApplicationService {
    init() {

        this.on('copyCustomerDatatoForm', async (req) => {
            console.log("copyCustomerDatatoForm triggered");
            const { data } = req.data;
            const currentImage = data.currentImage;
            const beforeImage = data.beforeImage;

            try {
                //console.log("Incoming Payload:", JSON.stringify(req.data));

                console.log("Current Image:", JSON.stringify(currentImage));
                if (!currentImage) {
                    return req.error(400, "Missing case payload");
                }

                // 🔹 Extract Required Fields
                const caseId = currentImage.id;
                const caseType = currentImage.caseType;
                const caseDisplayId = currentImage.displayId;
                const individualCustomer = currentImage.individualCustomer;
                const customerId = individualCustomer.id;
                console.log("Extracted customerId:", customerId);

                if (caseType != 'Z12') {
                    return { status: "Not relevant Case type" };
                }

                const caseForms = currentImage.forms || [];
                const firstForm = caseForms.length > 0 ? caseForms[0] : null;
                const formId = firstForm ? firstForm.id : null;
                console.log("Extracted Form ID:", formId);
                //  Stop if no formId
                if (!formId) {
                    console.log(" No formId found, exiting...");
                    return { status: "No form found" };
                }

                if (formId) {

                    const sscv2customerSrv = await cds.connect.to('Individual.Customer.Service"');
                    console.log("Connected to service:", sscv2customerSrv);
                    let { etag: quoteEtag, payload: quote } =
                        await getcustomerEtag(sscv2customerSrv, customerId);

                }

                return { status: "success" };

            } catch (error) {
                console.error("Update form failed:", error?.response?.data || error.message);
                return req.error(500, "Form update failed");
            }

        });

    }
}

module.exports = { caseExthook };