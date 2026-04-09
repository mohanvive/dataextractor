import ballerina/sql;

// Policy record type matching the MySQL table schema
type Policy record {|
    string policyId;
    string? planId;
    string? planName;
    string? planType;
    string? employerGroupId;
    string? employerGroupName;
    string? coverageLevel;
    string? effectiveDate;
    string? terminationDate;
    decimal? premiumAmount;
    string? currency;
    string? policyStatus;
|};

// Query builder helper type
type QueryBuilder record {|
    string query;
    sql:ParameterizedQuery parameterizedQuery;
|};
