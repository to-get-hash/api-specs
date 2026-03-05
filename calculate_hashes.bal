import ballerina/crypto;
import ballerina/file;
import ballerina/io;

public function main() returns error? {
    // Stripe
    string stripePath = "openapi/stripe/stripe/2024-06-20/openapi.yaml";
    string? stripeHash = calculateHash(stripePath);
    io:println(string `stripe.stripe: ${stripeHash ?: "FILE NOT FOUND"}`);

    // Twilio
    string twilioPath = "openapi/twilio/twilio/1.51.0/openapi.yaml";
    string? twilioHash = calculateHash(twilioPath);
    io:println(string `twilio.twilio: ${twilioHash ?: "FILE NOT FOUND"}`);

    // DocuSign Admin
    string docusignAdminPath = "openapi/docusign/admin/v2.1/openapi.yaml";
    string? docusignAdminHash = calculateHash(docusignAdminPath);
    io:println(string `docusign.admin: ${docusignAdminHash ?: "FILE NOT FOUND"}`);

    // DocuSign Click
    string docusignClickPath = "openapi/docusign/click/v1/openapi.yaml";
    string? docusignClickHash = calculateHash(docusignClickPath);
    io:println(string `docusign.click: ${docusignClickHash ?: "FILE NOT FOUND"}`);

    // DocuSign eSignature
    string docusignEsignPath = "openapi/docusign/esign/v2.1/openapi.yaml";
    string? docusignEsignHash = calculateHash(docusignEsignPath);
    io:println(string `docusign.esignature: ${docusignEsignHash ?: "FILE NOT FOUND"}`);

    // HubSpot CRM Associations
    string hubspotPath = "openapi/hubspot/crm.associations/v4/openapi.yaml";
    string? hubspotHash = calculateHash(hubspotPath);
    io:println(string `hubspot.crm.associations: ${hubspotHash ?: "FILE NOT FOUND"}`);
}

function calculateHash(string relativePath) returns string? {
    boolean|error exists = file:test(relativePath, file:EXISTS);
    if exists is error || !exists {
        return ();
    }

    byte[]|io:Error content = io:fileReadBytes(relativePath);
    if content is io:Error {
        return ();
    }
    byte[] hash = crypto:hashSha256(content);
    return hash.toBase16();
}
