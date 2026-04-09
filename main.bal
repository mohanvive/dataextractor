import ballerina/http;

// HTTP listener
listener http:Listener httpListener = check new (httpPort);

// HTTP service for policy data extraction
service /api on httpListener {

    // GET endpoint to retrieve policies based on plan type and/or policy status
    resource function get policies(
        @http:Query string? planType = (),
        @http:Query string? policyStatus = ()
    ) returns Policy[]|http:InternalServerError {

        // Build the SQL query based on provided parameters
        var sqlQuery = buildPolicyQuery(planType = planType, policyStatus = policyStatus);

        // Execute query and fetch results
        stream<Policy, error?> policyStream = dbClient->query(sqlQuery = sqlQuery);
        Policy[]|error policies = from Policy policy in policyStream
            select policy;

        // Handle errors
        if policies is error {
            return <http:InternalServerError>{
                body: {
                    message: "Failed to retrieve policies",
                    details: policies.message()
                }
            };
        }

        return policies;
    }
}
