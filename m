Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.110
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119403;
	b=KUU4bB34U7gECcl1vNrjemYi3YmjnJhzNcBHRDbUq74cx9c5FMTXAS/p34emw++ROLjP
	 O9DiU8hXNbY7nauPTvPUvrF+tAfmbTivhgIDlHeePY0gnnjg3HeVtbbYtRj7jGZLvwGWh
	 sWuVlyHr2wwR/hFnhv9xj1qoPbqZUpHn5od8tOY8V0/5L2pcKPV3mTjnYLolY09zeRwQh
	 mrReGQ6pN40nmoQaFvUItm0tbhQSixzWofoggPJvH57gSejgcDAbwiNI/azlT3L0GocYO
	 Aw09+G+Nekx+KsSfUzUX62v0jCkL4mO0rwBoIz9gYvMPT3CoNGJm/HGzvzDu7ayh5dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119403;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2MO5Zl0hO6erX5v9brSbklXvrGgt7OAONyfDqzv69SI=;
	b=OOK8cPbQnO46bzoUZ73edABebePNdVJrsWjtggRaqoFtcL9i49aDAOB06j0417iFRfvN
	 wBB84khjkx0an47BG/arXWhRso5WX22Ult4WamoZAh7idqwNvHs3hEGYQo6PTSfFIBzQm
	 nt6dvPSAz+mR7wXx2H281t/5QEQuOIyZqhYO4t4/Lw31Q27xInmwdiLkDcrOc2KGO6emL
	 BXFQFuSxn1sY4apG1lEfDcM2cp0J+EvfLQeSxoc+sV7WIcWXeyhVCZrdqdGLuVND+5xG5
	 8hVkZpsgbWJZvYMvHCXLYyZoz0sy6EIf6I3a8B8Iej2oElGNPzwh1tOyJeygNzjkxRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=V5FziVAJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.110
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023110.outbound.protection.outlook.com [52.101.127.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831C4606A31A;
	Tue,  1 Dec 2026 10:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=V5FziVAJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lDTJVxKXdk47VEUQn54F/eNF/AoBK2OeBIMq1yhXqpIeSL++Fi0UbqaulhNeOiQzR9oMlNvmgkZ/K2vibfXNJb01JaBKMNtUDln7k5KNebTV7cPVIj7R2aJYqBah/mP44JUKYsoKcu+meooSnQvsPwk1AXKBgCKBn0a0XcMiQY/bIkKH2NbDgCb6Ld8k5JO/OKOScO42NpLqT8Q7u2D1JifdKxRPa2C6JrLB8pQjOt5Wj55OGpLqoEICRielswuGILEpioJkOn+TDg4eq/KtJHU58FSwiJHqnjcjqYOpojktRD2EQOzWY8Y7r+bz5GpOXxbFCslqQlGQ3eHNyXrefA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2MO5Zl0hO6erX5v9brSbklXvrGgt7OAONyfDqzv69SI=;
 b=Y3rQlUlUHCsfsP8ziWr2F1yDG4lagCEtKNNbX3cdgOUOAweKwCdXbcbSMqA//00M7SQjP3e1wb5fp38MMudapIVsqu9nhBgilSHHKcHQ0FaCxJz1FpZpB+iKDjXKPC4+A2Juj4ktfktKp4/OWnIJ8QWy4JLCxbWWAKv7pdbLnGbxZlVQOKAMU0mm7S38hBUZK3VxYYKZh+SBiR4kymSmO1MnkU7b1sqekTgiTH20AHPfqwuS/QjDODdsBgFrCqN0uz4SMWzm3+mzyij4FhuPgi/w0Rz0qf7WWwXptTan1x1/vbd3kUvLUYI7pcU3N+Q+KJcFHN+2XLJEvoF4kIYUlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2MO5Zl0hO6erX5v9brSbklXvrGgt7OAONyfDqzv69SI=;
 b=V5FziVAJfnNvoPa2DErs6zDiIlpgyjJXLHk7iWB3k7jRfIePTyb+rtNGGt/h0CcKt6QO33/uG8BQPzBw9kni0ANthaUKmV07QH9gfB5KLkP5cwgV+PgOrdjmh2IFwuRtldnZ/+tKZHX5xo2oI6iySvbAP7u+aJSiXCba30IR/GZL/LsvZ8VmniLvtczbfQX/1wgmj+a1iFr15EGZ3uTcETWK1felSGxD0I7uR/NwWavReou/OlPQYMSMoDX58neLaTWTiYAEiMDjvMJ5I/D8iIUtb8aEJg3ZZhsWhSGhW9RD9MoczYONUovUK2d7iZQUlNM5sPDHTcuhIaK2L64A5Q==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by OSNPR03MB9582.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 10:03:19 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 10:03:19 +0000
Message-ID: <49f483f0-9fa7-4807-941d-9948204cd409@amlogic.com>
Date: Tue, 1 Dec 2026 18:03:14 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] pwm: meson: use bulk API for per-channel clocks
Content-Language: en-US
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, Alexandre Mergnat <amergnat@baylibre.com>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-3-d28a2015177d@amlogic.com>
 <aw04uiBecd2apFgW@monoceros>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw04uiBecd2apFgW@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0038.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::15) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|OSNPR03MB9582:EE_
X-MS-PublicTrafficType: Email
client-request-id: 120c45b3-235b-4c2b-bf47-9353b9facaf6
request-id: 491d8097-6457-4707-b892-08df4f925345
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	1lhjTqSEjTktpfDk7R8zFslncvi76VfXzVJRv8aUid8gIigbeJ0X4SYU+SD4/qXnVACiq9PKMgsOMysdCJp2LM7/xiu8aG5g0nzKV+7ab/sBkj7DiIeAVoQM+g3PIgzsaYwnGqxk9Q35y9YuUYkEQPE0b7+ZYKRuwxMRFvobTIHH9Qv/RK4+LPIA/TgdGevTUiR2+WsiLOj0gJ3xEsC9ObYgZX1JLKJw0iC5XXRH0Qh5/Timoo1nTiDcQBeISzcG87Hgyh0L/fFHXTAxTfxTt/2X38Dnr1ZBV7j0aglt0z44sjoIxRc4uAOQXblaU5G99y2RDXEh8vc7Uy5S8FrbMEwNzm3sX1vut7ZF7PrfxKyFcfztuCfUvnv/87TwsxJ+72dVcafqmvGt8MdxkunyvQwjNiJ3hcjlFvlCzMsWl5aQcDRuhabTKWC1kwCzfQ3hGBhyQY7ZoMcZ8MfFlaNCLAVTO5Tg9w+2TvDC0TIbSzfzoeaa9zxtlJwcBHQ+NlfKjn1lk1AeUYThyZ5tVJ96InVhGncuJHRfb5S40sEJQZ6CC1rnmH8u4OV6iSO/T3LM1rJuy7XWL76t4QTFKlU8gzb2u1MSmv0Dw1pek690gBOyG3NOYwHpJVpiHxEtRp2r
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmVRZ3RSRnZFZ0hqMUxZK00zYVUrUDNCaVRBbjZscStMT05DSytHazVOSm4r?=
 =?utf-8?B?ZEVlZHZMVjVUQThxR3hTTGNPQUU1Y2RNUjNJdTRNbUdnRkZ4dG9PWDVaaDVM?=
 =?utf-8?B?M2ZxRlhySldBdEhmYW9oWDZ0THNZUVJWOElaWGdPd3hiL1pjYkQ0Z05HMmZH?=
 =?utf-8?B?SFhZT1pyOUNkdk16eDdySlNCcnVMQmhJa2U1R0RmWEZ5UjhldDVGQ2tLZFp3?=
 =?utf-8?B?M2NrNDdMMXhxTWo5ZFFDMU5kRFYvK1ByQ1o5NTAxU0VPblBSMUNDZUVmNTlR?=
 =?utf-8?B?ZCs0S3ZzczlSdUkxdnZEREJrQXJSN1diZFFTYy9pd1dUMEljcWt2N2RKVWl3?=
 =?utf-8?B?cktRVTRkZkh4Y29iUTBwdnNNK0dXVXJIenJDeTdRVnVJOU9jMGtURVg3anQ5?=
 =?utf-8?B?YURuYi84bjc5YkllY0xJU1RUQndGOFlTOUNPRUtYbW1tTjZ3bXd3SWtTK3N6?=
 =?utf-8?B?WFMvQ2JObHE4S0p5djNDdHgwRjY1YnlPS2JuZitEdlgvM2N5NGY0a0V5c3c3?=
 =?utf-8?B?Tm42dDFpQTN0RXhpYVVPOHVCZWp6TXlldW9KZ2l5dmlYYzRzcUx4TUtXdkUy?=
 =?utf-8?B?d05LNi9LQmNacjYzc0phRWlZa0JPZklwcFBWK25qVUQ2N09DV2o5TnpZaDVw?=
 =?utf-8?B?RG1SMnUzdHpjQ0lXTmR4T2IyN05CWHQ4eEJPU0VmSE9EYjZ4S3pnaVQyQWd3?=
 =?utf-8?B?MUNHV0EyZmhjZDJpRzZ4akVlUkQxSWlZMUZhYzNiMjI1OEEyV28wbUREQjc4?=
 =?utf-8?B?OUNJWERKNDJId0V4V1NiZ3pxMTVwNEJ3eGowaG80MTdqeTdIWmh6R3lPVXp3?=
 =?utf-8?B?YTBUeEVzU0lBczdPZGx3U1lqOHA0N3pzMEpYendSMUlGbThpT240V3d3VW9i?=
 =?utf-8?B?Y1ZLNi92L0JKaStzT2J3eFJYVTQ5ZExaMzE4aDBheldxNHZpMHV1OFlPRzlR?=
 =?utf-8?B?OGRSZmVFMXZySU51eGdiNVRvOEk0UXVsbU85OVViK3BiZDYrUjNOV0w3c3o0?=
 =?utf-8?B?cnhPL21WMmk1b2FSMlg3clFVd0F3NjdOMFVpMmxFWVJWeXlhRERZcjB5eS9l?=
 =?utf-8?B?Tm5HMG9NV0RwVjlPWEJFUHJUV1hINDBpWkFXcGUrVkFVRnZxQktFaG9ITWtP?=
 =?utf-8?B?eFA4eTU1WWtoVTBub2xCZUdOQkx6ZmFGZEQ0U3BoQ25DVnlQNFBINWVYLzN5?=
 =?utf-8?B?MDhEcHd1dUg4QklKWHpJZWo5cm1rZXJhRlEwZ3Fkci9kbkNDTXZ4R0hodlly?=
 =?utf-8?B?ZUhZU1VLd3JHZW10Uk9sRGRGeGVwcGhoNHJ4TzFqcDNxS0lSSG5wZUkydlAx?=
 =?utf-8?B?SXoxMit6ZjlwZUhwWDAwaHNhUnJkQ3Rkc2xiVkpibUhWWnFZN0Rrang2ck9I?=
 =?utf-8?B?ZE5udG8xd1hQM1lFQlFYQnR4eVhiYitrVnMxVFNTQkJJdlNEZjMxcGpsa3ZP?=
 =?utf-8?B?MnBqUzBwYy84em4zdVF3ZGM1RHl0cWhKT1dVd0d6VlMzSWZHUFUvZFZSNngr?=
 =?utf-8?B?cWtQY3MvTVJZK0FhbWR6TDNPRWwzby9PUDk5L3VMYXpyNFpxK3BPSmFnb3d6?=
 =?utf-8?B?cWo4YjJpNU1EWEo5VXBkY3ZGbFRERWNxZTlpOVRvRGV5RnVnamtDMG1aU2tj?=
 =?utf-8?B?Qm9jU2RxbVVNS2tvUW1QQjFmN2hPUFkxK2pLUmFJd2Q4Z3psMzNMQnNobEx5?=
 =?utf-8?B?UjYvSkZlYm1yYjZuaTVxTEpVc2xUVGJtTitVajNJYVdrQ243eHkrQmQ3NmNT?=
 =?utf-8?B?RmVlaXRibGdEZm9hRmI4SmZlU2p6Y1pjT1dXY0tCUTVmVWNoS1FtRU45ak1k?=
 =?utf-8?B?TlNMT1hkZkIvOTY5QWY2RitoYmxhQVhsUlhwT3Fwb2NZV1hNdjk0aGlSd1RU?=
 =?utf-8?B?T2ZpczlYakF3UmNydkVNY2NFVDdQWlJLTmRPZmM5YXhUTmx6VXN1dGFGaHFw?=
 =?utf-8?B?UlZIUFR5ZkNMTGNvbDZzY3Fidmhqa0VLczFiN1kzTjhqOVhzNlVxTmMzWlBy?=
 =?utf-8?B?UHNpeXVDTTMwYUdRTDdZZmlBY2pWV2dmNzEyMlRBY1hjcFhRWlQ0blA3THQ0?=
 =?utf-8?B?T3N5ZVRtbVl0eDRMcmFJV21SRERXeHdWby9qTXVNbG5lY08wZ3FDeDluU3Fi?=
 =?utf-8?B?TGpLazI4RWUyRW92ck81cXhHeEdoeXVPWldHSlhMQUgzSkJHeVZYeWozajd2?=
 =?utf-8?B?NEFFZ044OGp2elBpR0doYmV3M29sUTF5YmN0NTI4VkNrSXdlRHF2QUhvbHFK?=
 =?utf-8?B?eXZPcDJSWUdiVEFBdTRLOHIvd3FUNUloS2VlL09RYk5MVUgzRGhqdHB0QVV5?=
 =?utf-8?B?M1lzZ2dvSk82OUNkSUpMR2tHcmkzSFRTRXRKdEdQSTNRNHB3Q09yUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 491d8097-6457-4707-b892-08df4f925345
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:03:19.2444
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xXzcxsGgoBd6PooIlqfIh4594BUG81BS6D5TPN7JA+gyrsb4Woxn/hRCzK7NH+ufgF2xtPjfzPc3PaQMS7NbZ+EbBUjiPrgiXptC1Y7izGA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB9582

Hi Uwe,

On 2026/11/30 16:53, Uwe Kleine-König wrote:
> Hello,
> 
> On Thu, Aug 27, 2026 at 08:40:12AM +0000, Xianwei Zhao via B4 Relay wrote:
>> From: Xianwei Zhao<xianwei.zhao@amlogic.com>
>>
>> The S4 PWM driver currently gets each channel clock individually with
>> of_clk_get() and uses a custom cleanup action to release the clocks.
>>
>> Use devm_clk_bulk_get_all() instead to retrieve all per-channel clocks
>> at once. Verify that the number of clocks matches the number of PWM
>> channels and assign each clock to its corresponding channel.
>>
>> This also allows the per-channel clock initialization code to be shared
>> by Meson PWM variants using one clock per channel.
>>
>> Signed-off-by: Xianwei Zhao<xianwei.zhao@amlogic.com>
> I applied this patch (after some trivial conflict resulution due to not
> having the 2nd patch yet) with the indention fix that Alex pointed out
> and his Review-by: tag to
> 
> 	https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git  pwm/for-next
> 
> When you respin the series, please make sure your base contains that
> commit already.

This patch depends on [2/4], otherwise the build will fail.
