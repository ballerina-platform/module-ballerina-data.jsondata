// Copyright (c) 2026, WSO2 LLC. (https://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied. See the License for the
// specific language governing permissions and limitations
// under the License.

import ballerina/test;

type BooleanField record {|
    boolean b;
|};

type BooleanOrStringField record {|
    boolean|string b;
|};

@test:Config {
    groups: ["numberToBoolean"],
    dataProvider: numberToBooleanDataProvider
}
isolated function testNumberIsNotConvertedToBoolean(string sourceData, typedesc<record {}> expType,
        string expectedMessage) {
    record {}|Error result = parseString(sourceData, {}, expType);
    test:assertTrue(result is Error);
    test:assertEquals((<Error>result).message(), expectedMessage);
}

function numberToBooleanDataProvider() returns [string, typedesc<record {}>, string][] => [
    [string `{"b":1}`, BooleanField, "incompatible value '1' for type 'boolean' in field 'b'"],
    [string `{"b":0}`, BooleanField, "incompatible value '0' for type 'boolean' in field 'b'"],
    [string `{"b":1}`, BooleanOrStringField, "incompatible value '1' for type '(boolean|string)' in field 'b'"],
    [string `{"b":0}`, BooleanOrStringField, "incompatible value '0' for type '(boolean|string)' in field 'b'"]
];