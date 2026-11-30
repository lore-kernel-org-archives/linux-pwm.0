Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796038167;
	b=MXMcM4YHMda9PtcyoTZFjQUGGFG4EePAYe/067Oxvv8Ek63wHFg5JgJbA+0GxVq0EQPg
	 KXPFSw+jIolhLcR83ugPyBzhP7wCDH8PREQ4sFMb6fJXKNr6lqmc5GvuoFQE3VOptA90O
	 ZxX55H6Y6C3rq1g6FjRUU9BtEncxMKjx8sdOGsM7tYmEaA27SuK6jG95PAhSqdhn3Vf7F
	 3j1+HMrhFfKSn62Ms8MDKmbNGqZVAEJ4WfgWBlIMe+P83qjnYvKk3cSPEA3kQ8jvlZ63E
	 WiKwO54FaxqCetOPN/D+hvgHdqPajmoYLIynDENmIBpqCGvcAznLrEjkXEOYysMM7EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038167;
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
	bh=EYb5hZqGj1w3uUCRkV++L0xwPalMRb/z8+O7UlVO454=;
	b=DR7GcCYYA/s1ZdQ7bhUtmyNNG/Oe5X8hUYo8ACBjcpnkO3JZYnMIUmE21bsSboYWXdYQ
	 8DHR5KlAkGeyFdzaKl665VYdewMuH/lLUZsc+nF9eM2ULh0GCMbjHmkHfZwAoNsvXYZyp
	 n3Wh1QJaUJNbycAUQ7iuYpxljpnYwO1mRX8Q8Rolvu6qvOXfoRSON5cQDGqVP/cvqPu0c
	 zJG4ch9k0iUK/vFcHj5vEh8xwP9bqq1r8bRrR64xYdUQSbSF8d1P8XYRDQ6UXjl0N1CL/
	 1YoWks1L0uSXWX0h+HEQIHkRx+GJVGlggWCUyXwwDY+dwWm8VVYmWl1rU3GKmWne73g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=M7PSktFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.109
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022109.outbound.protection.outlook.com [52.101.126.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EBC606A31C;
	Mon, 30 Nov 2026 11:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EBC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=M7PSktFw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FYqJNZN0h4CU9M0W8GaEIQuJD87JQLgl9N2hLGHr4QXnem0dsE1gz2XQAYBcfsZtLf06d/BwelsgPc6KMA7608+dBNQSIxPHAdlxOQ0SMYyn4auSEV5rbkxqEfttvR2r8be3MpqGyGeR7Cd3GCQ6W8DXPi3ycGKzFf/PVAaJsyH3X5cI3Xij9DogYoP2HxrV4ViE+E3AwhRrIwFbyvBCgI8mzYMod6TyteymQZBZGYfVZdxsVtKkc/G2bjUrFHn5EzLIHtK9mgITQm7l6hlOPz0SZh8SPvBxAbQEpy6qaLBTseX4gvkx7oNkdXweLTEhyDIgys2IpNOGABaCFLwb7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EYb5hZqGj1w3uUCRkV++L0xwPalMRb/z8+O7UlVO454=;
 b=h7A0dkkN0R2kOxqa8wN8eJvWdegYN142CA5OZWamunHHo7Y+KZEELFWwRZIC6wJby6mz4zj/v8wA1R90vVz5A9Q2giTv4pj6WWITv1FzSv/CqjHmO8Fp/CcMf2Nl7REiSfVUBmiUCP+8Q+qshrGcb9ToRyxSjawBMJwo+thLwxgnwNBeQ6FDgxO1SbiaoctajDOOs0Qx5H8QEzkQGXERgvvGjyK8pzVNw1txhsQ4nEwkWpfJ1mGAXI7+WddXE+xXSVDA7w1wQHpmpUVRaSivS6mWqLBoRd6mPEZDf7UQdOPQ7n2FMAzSJEReRV+sghd3yFwzVz3CiAkNSbJwYH+xKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EYb5hZqGj1w3uUCRkV++L0xwPalMRb/z8+O7UlVO454=;
 b=M7PSktFwHjg7JY/2QUIC9rQbQjTwJ3wvgHunV2MIwl3UChX9D8tYDDcWeGfO/1u5IeViH/3WX5xhTO9jJ5daC25AqmP1rMuA7buSRFTft0VJ76mHPRXUMVJ5wjLaUN/4NcxgogtHMVNHVooLX0iBu/z7koZQHc3yzIJa443C19SeqPkdC8JD62dH7REpRkAoT+xCnSGUlTYS+2AfJh7TiQUf8DP1Bgk0BMsD36upsCvpFR+N7leiwGpMsvn+D+tqS/O6ijy8E4kE+itNq45TJWHEMMzfYUbx94RHEsTwYOv/Jm1GkvtXJP4RoImVnY+tiGx7kLMQkzKr7wovMZg/ug==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by KUYPR03MB9998.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 11:29:22 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:29:22 +0000
Message-ID: <f4ea13a3-43ce-4133-8e94-943a9d3c0654@amlogic.com>
Date: Mon, 30 Nov 2026 19:29:16 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for S6
 S7 S7D
Content-Language: en-US
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, Junyi Zhao <junyi.zhao@amlogic.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Alexandre Mergnat <amergnat@baylibre.com>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-1-d28a2015177d@amlogic.com>
 <aw00y9WBIB2ZnMcR@monoceros>
 <39e70ac3-8fd6-4c22-821c-a27f3030be8d@amlogic.com>
 <aw1aFuuR_g4WR3dm@monoceros>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw1aFuuR_g4WR3dm@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2P153CA0011.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::14) To TYZPR03MB6896.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|KUYPR03MB9998:EE_
X-MS-PublicTrafficType: Email
client-request-id: b9bc4590-9bfd-45de-8f1c-f5f2960d6201
request-id: 673067b1-3a68-46f0-f845-08df4ed52e28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	HKBtoEEnhT4T/xoVD3FB/wNCjEtbABk71HOzZogVvxckjdviTQ97z2B0j04SlYsZ7stMQ9NtW5pn3FAD0HZDoWiJZWtlivHMaDbJZ5BOnm3VRjuQk/xKBYhoOsTR/G09anysM5VZktjrWcijeTgOv7qMum5d1Z0Y/Rfe44Viz6t65qZEOIS4UFqizG338HRFXbwn9Lp/HaFS9G/qDaXy9/H2uMGjdUlNYdjVqZ7MyDXuqdUn9IvdPZ5G5cN+GBPSgutoCWtPkUK8GJuV/ttLEhDGPUoJ9+kdu0CQXHiKUzSwr7CK3RtE3D22TyGb4JMFMr38eKVVZLKk/jtbytjH8y69IIyNsyX1FvvAzP1KQSCiD9Y8MbmFmtnxeRmeDntmE0toS4m/6DxBbmIu8gVwFTJGWU79zzXETqmg1VikgvXkTXVGzIbSR6mMY7ypvQ2dcW4UBne2YgyheTv7r+x7YtvAoMq8b8t01tj+bjYpeVJYjYfrUtbIwccIg/lJegW5Oo6yGKY0aX1Ya+2mzMBt30mo2YuYn2dhdst27cVheRZuDXUqHvrRtBhT7sg3gvRXima6iKmDaTiZz2FxuyRRX6Sp/NSi/gYKHha+jTDtbbAzSuadqdawZMbB+Ysh2Q/e
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QjNsVkRGNDBkY25VdC91aVFkc3BIVk9FK1ZGRTU3ZU8yclN0azd3dm9xKzNS?=
 =?utf-8?B?NkNnNzd5QkVvYmF5dVZablBCYyt6WFhURCtUcUUzUEpkV3RYaUh3bXVNamUw?=
 =?utf-8?B?U0dLNGg5SU85RW4yblRLdUN3N3FUTkpPVlExcy92Zk5WYWZNajRoeVpMVks3?=
 =?utf-8?B?Nkw0VmlwTytzRThNc1dSZ3MxeFJrNDE2RDFYYjVxc0pJNXdOTU8rUEYxaWdU?=
 =?utf-8?B?U0wwTkZyWmdIeDlzQ1BzcmliZU1ZUGhOWkRRSDBZaDdSd3JVTWVmb1lwSTd0?=
 =?utf-8?B?eTZSZmtFSWF3dGdROVFWZjR5ZUJ1eFpXMzgvZDJJdFBtMVR5UHVpMHVNOGdQ?=
 =?utf-8?B?SzBkWXFGUkkxRkdFK0xLR2FaQmx4SnZoSUxTdGZQY1F4ZjJZMUtvSHZJVnRK?=
 =?utf-8?B?OVg0OXQ2UkFIYmtDQ3MyL1hEQW5taEVLYUNmUDlmZTd1VFRCOGlnT0JXdFM3?=
 =?utf-8?B?WkFWeWlzcWdZUitzWjJVUGp2N3hPaGVvQWs2ZXBpS2xibkl3OWRhbEJNSHNF?=
 =?utf-8?B?WXFBdkpyc3pCNmJvMkJCV2NzZlV1Y20yM3A0aHBSNUo2ZFRBYTFPQy9SMkht?=
 =?utf-8?B?bUxINmlZTHBkVFlML0dnQkhZWTh3UVQ1aENIYWJidkdZcGFmRDgwbjJwaXVo?=
 =?utf-8?B?VXJsNHZmT054UElWK1BmT2tvNVFuNzFtMURGemlvK21EeXdveVdnOFhHV2k0?=
 =?utf-8?B?Y3VSeFdaZjF3b3ZKNTR0d253czZtVDZUYWhyS0JtRDIrVUFsekM5OFRvUWVV?=
 =?utf-8?B?bDFTU2h6R0h1aDlmMXU3dEF0R29VdE1QWHR3YUZTUzRYQ3hlWUdveCs1MTNO?=
 =?utf-8?B?cnk1b0VkUGNpSTl6NWN5YmFwelBYQVdpTWRQYkdpT3VnSnNJb0xJMjQrNkdv?=
 =?utf-8?B?U1JHQ3gvbWQ5WVJhRXpRRFV6cU1FVStWUmZMZjZlZGdtU05aR0JsYXgwakVq?=
 =?utf-8?B?dU00VkJNcUZlTkhTNXJ6Vm1EZ21BeU00eW0rVUh1WUY3dzhCcW9jelNiU1ZP?=
 =?utf-8?B?WXd5aHdsc2RIQiswMElzNkJFTXRGb0VlL1VHZXlIVnh4OWN3VWdhN3Y4aUYz?=
 =?utf-8?B?ZHFJaFo2SHNQZWh0eGhnS3hFejBGc3A5R2I0N1VGa1ZXQXhlRitnbGhPcTQ3?=
 =?utf-8?B?YlM2Zi9ia3oyL0plQlltYVVhU25SamIvTnk5Z2t6VndBc0pwL1JFcFJQT0Va?=
 =?utf-8?B?RHc3Zk05aWs0a0x6T0ZoSnZub2g5RERWWEdUcC9IbWVzUE00V3BhbzlSSjFY?=
 =?utf-8?B?STVxUUVubzk0dUFsSDRpQ3lMMytvTzFLLzBCUGZnd2l5OGd4NDZRK0VoL1Ur?=
 =?utf-8?B?QXA0eGVDV3A4bVJxVjJITzdOeHhsUU42NVJ1dG95NnNSSnMzS2RLQW1LamRz?=
 =?utf-8?B?MFBYdmw5SnY0SHI5MWkvNHFhZHdXanlMYi84N3RJdTJtblovdE1HTThodnRy?=
 =?utf-8?B?bm5VTzBQVmtIeXdjTzhPRXpDUnozMHV4YU50OU5xM0tnc1l3T0x5dFRZWGxl?=
 =?utf-8?B?UGlhOVg1Wktxb3RmNThrbmUzL3ZrdGd0UnhTSUY3ZUpjbi96Z0hwVitsWU4z?=
 =?utf-8?B?SW9VOWVpeGcvSU01QWtBOXFsOU5yL0tlSm41cGR4MGpYb1pLMk52bThrUVJR?=
 =?utf-8?B?cFFNWHRLQTdNWS9SZ2JBUkF0cFMzSmI5VVhTcTIzVGFNcDIzVmhsNmV5TWdq?=
 =?utf-8?B?TVpwZThCcWJFYkJ1RlgvZXVPL2dwcVRBYVIxWHZIWmNkMVFrYlU0RmdvWDZL?=
 =?utf-8?B?SGxCV3ZJRkxTQ2txTzVXR20vYjBIZU5jNGF0Q1lPazRqVEQ3SEV2YmJyWTJW?=
 =?utf-8?B?YUVoTXN4SzUzTWdqeFlvMG5vejBJN3UwS0dIdmpPNmxJOGlZU29Qamh2K2dx?=
 =?utf-8?B?MHAvNGhVWi92UE9iNi9HYStSbEZCcWRHbWlYbU5CQXpodFhsNUljeldleDBQ?=
 =?utf-8?B?NzZlZ0Q2U29RRTZrRTc4NTlnalgrWXZpOGtCeU9aSFBWd3p5VitzM1hqZnZR?=
 =?utf-8?B?VkpMcHFyc0FpRHF6bjd4RGNGL3JjcUFCQ2htQk44ZDBCSzd4Vk9RTmdscmZ2?=
 =?utf-8?B?MWFKWWE5cFp2VTRMYk0ySGRadHJtRVJBTGd3WVpheG8wT1Z6dVRhMS9GV245?=
 =?utf-8?B?YWNTY1Z6aVN2MzRnNFpEZ2cxekMyVk9hNm5pRk1BTVpVZzZFTjdjNGJPcFFi?=
 =?utf-8?B?dDFtVkxranFyUzE4VUhQM0V0ci9rRXc1Y2JqQkFpZlMxTEZHZ0d2S0lMSUNH?=
 =?utf-8?B?N29VM3dYak1kVEFFZnorTFRnVk9wclBTNEFDdEZPcFhjbURlL3JmKy8zY0hz?=
 =?utf-8?B?ZFcxdEh6Tkk3aFU4ZEF6azlwMDF2RU0xZ2ZGTkRCL0p4bVMwMmNaZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 673067b1-3a68-46f0-f845-08df4ed52e28
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:29:22.1250
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 39Cx9QQuipRDUzHArw48KjuG4ucXj2HXtQVMlyBC41SKoxHzac+Wr4dNNna7lTYIHHgJ4UYrdM/yUDFsCqov5L+ZZJYEtNrZjThiUb0XE8o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB9998

Hi Uwe,

On 2026/11/30 19:16, Uwe Kleine-König wrote:
> Hello,
> 
> On Mon, Nov 30, 2026 at 06:10:28PM +0800, Xianwei Zhao wrote:
>>>> +  - if:
>>>> +      properties:
>>>> +        compatible:
>>>> +          contains:
>>>> +            enum:
>>>> +              - amlogic,s7-pwm
>>>> +    then:
>>>> +      properties:
>>>> +        clocks:
>>>> +          maxItems: 1
>>>> +        clock-names: false
>>> The clock doesn't have a name? It's fine for me to keep as suggested in
>>> this patch, but maybe it would be cleaner to state a name just to make
>>> it easier to match to the reference for a human?!
>>>
>> I get the impression that the maintainer prefers not to specify a clock name
>> when there is only one clock input.
>>
>> https://lore.kernel.org/all/20230612092611.12385-1-krzysztof.kozlowski@linaro.org/
> Agreed it's not helpful if the clock name is just "pwm17" for the 17th
> PWM line. If it's "ipg" or "ahb" or something like that, I'd consider it
> useful, which seem to match Krzysztof's statement.
>

This clock is generic and has no special meaning, so I'll just keep it 
as is here.

> Best regards
> Uwe
