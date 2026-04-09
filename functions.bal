import ballerina/sql;

// Build dynamic SQL query based on provided filters
function buildPolicyQuery(string? planType, string? policyStatus) returns sql:ParameterizedQuery {
    sql:ParameterizedQuery baseQuery = `SELECT 
        policy_id AS policyId,
        plan_id AS planId,
        plan_name AS planName,
        plan_type AS planType,
        employer_group_id AS employerGroupId,
        employer_group_name AS employerGroupName,
        coverage_level AS coverageLevel,
        effective_date AS effectiveDate,
        termination_date AS terminationDate,
        premium_amount AS premiumAmount,
        currency,
        policy_status AS policyStatus
    FROM policies`;

    sql:ParameterizedQuery whereClause = ``;
    boolean hasCondition = false;

    if planType is string {
        whereClause = sql:queryConcat(whereClause, ` WHERE plan_type = ${planType}`);
        hasCondition = true;
    }

    if policyStatus is string {
        if hasCondition {
            whereClause = sql:queryConcat(whereClause, ` AND policy_status = ${policyStatus}`);
        } else {
            whereClause = sql:queryConcat(whereClause, ` WHERE policy_status = ${policyStatus}`);
        }
    }

    return sql:queryConcat(baseQuery, whereClause);
}
