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

type OptionalName record {|
    string name?;
|};

type OptionalNames record {|
    string[] names?;
|};

final Options & readonly nilAsOptionalFieldOptions = {
    allowDataProjection: {
        nilAsOptionalField: true
    }
};

@test:Config {
    groups: ["nullString"],
    dataProvider: nullStringDataProvider
}

isolated function testNullStringWithNilAsOptionalField(string sourceData, typedesc<record {}> expType,
        record {} expected) returns error? {
    record {} fromString = check parseString(sourceData, nilAsOptionalFieldOptions, expType);
    test:assertEquals(fromString, expected);

    record {} fromBytes = check parseBytes(sourceData.toBytes(), nilAsOptionalFieldOptions, expType);
    test:assertEquals(fromBytes, expected);

    stream<byte[], error?> byteStream = [sourceData.toBytes()].toStream();
    record {} fromStream = check parseStream(byteStream, nilAsOptionalFieldOptions, expType);
    test:assertEquals(fromStream, expected);
}

function nullStringDataProvider() returns [string, typedesc<record {}>, record {}][] => [
    [string `{"name":"null"}`, OptionalName, {"name": "null"}],
    [string `{"names":["a","null","b"]}`, OptionalNames, {"names": ["a", "null", "b"]}],
    [string `{"name":null}`, OptionalName, {}]
];

@test:Config {
    groups: ["nullString"]
}
isolated function testNullListMemberWithNilAsOptionalField() {
    string[]|Error result = parseString("[null]", nilAsOptionalFieldOptions);
    test:assertTrue(result is Error);
    test:assertEquals((<Error>result).message(), "incompatible expected type 'string' for value 'null'");
}