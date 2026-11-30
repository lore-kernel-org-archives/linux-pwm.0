Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.110
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033443;
	b=wcnIYfJlij141HM33hvQdI7wQF8ZKB01pOpILyVakfVfASfhlnKRHQLLZgxno/57IwRE
	 ozmyzyAsEE1vGqWvvnShSI/UvcDvq3oBPaR3b450EwhUFqp4DP7/fkwNGdKT7IvRvkVMX
	 M6vOmiEHqHM8fq8zzoKpjLASFXgg+Ye3CjnvnB4bEXaiTb3XsOsmyQY1E6V3XkFw/xHjh
	 259RrUacyh7cljzqFoE8R+eNXAALdIh207Bu0W+mXWxabjc1nBt75MdhC43bakUTKNabu
	 KGwIo1KKZna+AjwjRKS85uc3RcLpP8FXpoMWxByAwfZIv+KTSnwL1TBKSn3+K3FPTCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033443;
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
	bh=EOkPpRJC5eg4ZEkINxcH1BcvwerEU0UT3WoavKUH0FQ=;
	b=TPExTdp42YuYCkvpF/4LbNA1awxVUqh6145n07BepGtZaevyg4m5IH8wBQiwgv7QDg0A
	 06JGXkoog/0WO8X613D6nT1b2r8r5EHjutHhzFPDhgHF5tZTncNdIcYmbsc73UVcNZCT6
	 kPZYSNCa+XcmTQke97x6adsawG2it6BpAHFadtkpHSx327ZZIso9JB6SFgOuGo1XH+QBc
	 GCTP2ZTVrRgE2tISrR/wQkOL+0I5N8ddgB6p5yDs8hxNU1S4N7Ds/xacyeUWupueM66js
	 oONQP5RPXO8ETvEkyHqIbPhqZ+l43NR1607BhQDvJHF+FsPAaWA3uP/6RfRUv7Ped3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Xqm8iVEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.110
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023110.outbound.protection.outlook.com [52.101.127.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78350606A31C;
	Mon, 30 Nov 2026 10:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78350606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Xqm8iVEC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vg+NwLxjaUyXVNpZw8RAbpSHpehWWdHiI9iByU5sNB1Jv5/Qc+Ay6Ie3xsHw5iWcLnWmh2diDiTvSnTcSqVX4KeRgAC8VGg2vBINA6WlnrRqHSw/9I8Cb2IoBeBrXfgQP86pmdgnePHl32pNmN8J2AkGJYqyZIm6TGqCEYiJ6Tac0grySpJWQSpsaXyvjIGj/2XUp2uboJtUF9gfhXpTOjTtANyZAKatNHd/FYLWn+FTHnJHsvVqq2XLnlFrbWIkgVN2PyB8kzQBSxI3y6c+KJTAdGyn5KNkWPlFeWoQNlN+cexip+HJHTYqG+NgTSY+KUqLH1LrYQM+W4k2POhcsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EOkPpRJC5eg4ZEkINxcH1BcvwerEU0UT3WoavKUH0FQ=;
 b=EEq2ZAa2KWW1Zn9jrEp53gaOO1RHMA8KTWEIOAr+hmeaXExqGdJGcTcONrNtkjw5ptWfoocr1UtmvRppFQ2q9zM0skwzExTwi2H+jow8lyUtIZS/JWSkO8GjLd3KYYdV16WmiJ2vWQeNydd9mzRym64LQv25B+R66TC7Pj/ypnxIp604ci6o5Fnle3BqLyHzOOwHhnZHzwiQjEWZJ/aAu8IrdEFdXOMzPQ5RyZ8NCxuY/bv2+At41/gbcaemHPJnaS/tEznMb0kEsSK1lxgUeguZs6nxPiDHOkWgyKWAg8F1LGfN54nYkEW2jDdhoN5/ceV2Etxmv9SiyNI2eht46A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EOkPpRJC5eg4ZEkINxcH1BcvwerEU0UT3WoavKUH0FQ=;
 b=Xqm8iVECdHioiyWD3TlvJnQsyIvWtGvqcpnls5ol/BHIZHLsg2RejSSBktg3udQuKy2pL/wAtOkMu7Rl7OmARDso2thUV9bH9MGUxB4Er0fjBczpiEJfr2jua9s1dhejMhxiwNYsizFcq38zMaXhhizgacYeH3LXJIDu/Zza1IpTZwvWlwVxBFpVe/6gsffJBTTx/G51703vTUF6I02J3B8qeicGgGKheslEhIqBhnUxr0YheQR50pA0FYN63uj6kS74t06uRtDyrK7DIwXjy7EsooWaO1yaqf/pDC34U7F3DVeCPzoax6q3r8a4UTZRS4fTsW+qIgxt5syI45vovQ==
Received: from PUZPR03MB6888.apcprd03.prod.outlook.com (2603:1096:301:100::7)
 by KUXPR03MB9953.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 10:10:39 +0000
Received: from PUZPR03MB6888.apcprd03.prod.outlook.com
 ([fe80::5fc1:b7a:831:340f]) by PUZPR03MB6888.apcprd03.prod.outlook.com
 ([fe80::5fc1:b7a:831:340f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:10:38 +0000
Message-ID: <39e70ac3-8fd6-4c22-821c-a27f3030be8d@amlogic.com>
Date: Mon, 30 Nov 2026 18:10:28 +0800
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
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw00y9WBIB2ZnMcR@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2P153CA0053.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::22)
 To TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PUZPR03MB6888:EE_|KUXPR03MB9953:EE_
X-MS-PublicTrafficType: Email
client-request-id: ea8d230d-526c-46a4-9dc9-2527ecf37e8b
request-id: ee7daefd-95c6-44c8-a2ad-08df4eca2b7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	kXJloWjI2gUQI2WTd/3292QJQ/Ap3TPzUJH2TTorvFmVw5KhOPrERVHhDQ0IE6nUnsHU92BxA42EiDCtJmO/JZwip1SII5nInir+f9TyyymdNt6RkJasAK6SCi/tqJbonGUNhKAk/L3/9TyKy+wJIYT2Sw+rHkVLwaDffJuInp64Pw6u2Ka/cjLxTQW1OdJ2WJ3UvCHYwieJNARQHzuBZDfCWFAN9mIYumcfmBa0W8WJPmUSAE8WyEhB6ayhLVXVVR3DXaCP6s0lBCqstOflfQIswzrFknyfbocGL54Fkqk+3amP5pGi2Z5vLGDkrTARpeFp+m3xtt8QKsZ0hymdMXWsld6nn3xQW/qgid3sa89v+qf8zS3ZEo/8Z14Eyc8CkH5Jsk7i1vgddW4nOG1N8rGpHFLczYMDORaLgQhu1h12KflZDZ1P1ydj94WHwHotFg2kPW43r9guDD+eXbWz++05/KEbJN3AJqIwZhrXcpPufp30VcXb0NQSMI9vnfANNtfZkmDWSw6qJ+IJqdikOc8UH1nmN+p/K9TnltOrTcSTdnzi8ghOzIyy/xzrSbuL5QGsnf9RgaA1KeuWc5j/9yW8CfuvwDk1U0Qqd9u8UQ90+oqUDb4vaDW+T6YF4itU
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UENOVEtCTXNoSzNESVBVVjdqQlNvSTdmQTFPb2VoNyswWnlpZlBudVJUcTB5?=
 =?utf-8?B?NHc1TEl4b0NOanlvaTJRQnlNQlJLTmNmMWFqdmZlT3MySnVaUEl4ZWdrNWlk?=
 =?utf-8?B?aktJeEFJc3hBeFYvbFJnT3gxQzVRRXFzWXR6bnV5WEZKMTFFdzlubVRlT3JI?=
 =?utf-8?B?UEJKeTBTNzBXNkxHOVp1MTNXdjBOY3ZqOXVwcTAvN2R0b3ZTOU9VNXREQ29m?=
 =?utf-8?B?aTlabThnZFp0SUVHWDEyOTVvTlBkK2NBSm1Ba0JKdXgzZEdLajZBekNoU0VI?=
 =?utf-8?B?UmF3UjczeHNrNVJsOXJRKzhscnlkSmhLTitvUEhVcmQrT0g2RjFYa21CdGZz?=
 =?utf-8?B?cUJ0Yjk2ZE5hR2dUOGRhQWYrWm9mREFUTzJZUERyQWVGWXdSWlNnRmZ4S21E?=
 =?utf-8?B?Q2tPREJUcXd0dzVnK0ZhVXl1ZjRobCtYYnh6UzNZMVFPNStGblkwaGpVK2Fj?=
 =?utf-8?B?TkhSb2pTY1Z5VlFFeTk2RVJHc2JtUDJxWnZOaDZmNTBGZE03Q3dnWEZHYTQ0?=
 =?utf-8?B?T0Rlb0JjRVdPOGpZc1gvMUYvRmRNYTlZeERzKzBuVlNIaUpYZW5QMmptMXFn?=
 =?utf-8?B?TnpDQ0dNQWF3bDEvaDl1ODBXTEkrVmtEbWcrUUhmMkJIaHNTUWdNLzJTTFFY?=
 =?utf-8?B?ZTk4WXlMZlFYQ2lQQ1FTUHJPakdScyt3L0xBQXF5TnlCV1h6UEh5RE9LSlV6?=
 =?utf-8?B?d3ZseWlxMktidUg2R2sxTldsVHl5NlZTaUlZVGE3WWkzVUtURzZQaGlwVW5D?=
 =?utf-8?B?VjR5RUlRd0pKMlVJcFZtNUJ5WGViU043STgvcGhPL0ZiVlltZ3lGcGorVEx2?=
 =?utf-8?B?STFkL0FGRmNHY0NoZVM4OXk2YWVqbStqWTI1ajcvWjkzYllSSE9tM1NtK3Ry?=
 =?utf-8?B?T09zQXNleVFpeXpGM1ZsZjNKeTNRa2wrQ1pobDk4VDVwRTBpOUN1WnoyMlZT?=
 =?utf-8?B?bkZVVDRVYlQrbnNkK0JtUmdISjVnRFcvTnUrRWZvaHR3WitzQlUxdFpMUHJL?=
 =?utf-8?B?VWk3SXh1RGIxZEp2dEJBWEZaZEk3aFFkeHVDc3h1RDZMR2JTMGVSeDQxdVNY?=
 =?utf-8?B?U2pwUnd3aVYwYlR4UWZWZ2E0d0FJNFdNL3R4NW11aEZXdnY2aXo2V2RQcWwz?=
 =?utf-8?B?YXZiNGl2QUNaRWpwTDFPQU9kTmpzU1FCMTNLdVlXRC9xZGZtdGxDSCtNTVo0?=
 =?utf-8?B?eWJabGt3NnRzd0VaeTVBWVNIRUM1TGVZcGN2YXJoRHRITEpseG0wU2NDNXM1?=
 =?utf-8?B?dTRablg0dnVXQlNsOXh3Rkd3K05NZEFFMFluejdFNkNMZXp2MnJjUlo3dVFa?=
 =?utf-8?B?MUg3SUFRaVdyUVNQam5NMzRnbmZHOFI1QWk4ODVLaXpac1oxVlN0OTVZbFZk?=
 =?utf-8?B?Z1dIdC9reklwZVc2blpVUHYrZ0NkUGl1L2lITTM3bTZkd2c2Sm00R1IxcGdR?=
 =?utf-8?B?RlZNcExHcWVFK2swZnNOOGtocC9ibzZsUld4S3hIb2g5TGhxVWZBU1FkZE52?=
 =?utf-8?B?ZnlVL09nYnN6R0FUbFBjelhMVUxxS2l0MnNXUzBhUVQxM0RhVVl0RzBTcnlW?=
 =?utf-8?B?NnRSM3U1ZXgzdmNpQ3hRSGlFZEU3K2pLOGpUMDZ4emI1ZUlLNTg5T0p0eDVs?=
 =?utf-8?B?VE1uMVIvbEZ2Q2U4SWRlL2NPcXovS1dvdFhsbVp5d2xzMTBpUlNmQzM1UGRu?=
 =?utf-8?B?MUtuZnZCazVkUzRMZFh2VGNxNTgvUWx4Y3VBYmNTOGRyRWdZY0NFaUxJTk14?=
 =?utf-8?B?emZ6a0pTUHBCWk5uSk5LU1EwSmRveHV2MGNsdWE5WXRwS1NDMDZWZEZsNWZN?=
 =?utf-8?B?SlBMckduV2RsTGtYcWNGSHAzaXY5aTN0N1J5RlJKcUgxNmwwUkV1LzRkaDZl?=
 =?utf-8?B?WEVudlRpTDhldlFOeDlsL0dyTEpranR2UDJxUmtyTW0yOWhrKzdmRFdSKzVz?=
 =?utf-8?B?eFVXRCtoVkJCTGlCcHFFQmJYOWJEenVuV0V2NnlWNzB5UlNNNTIvRHIrSE05?=
 =?utf-8?B?UkdZaGRHMTV2d3VMZU50TUdsYnJ0U0xud2xoNmx2THBiVTc3UGdpNlc4dG5H?=
 =?utf-8?B?ZlJWamFWanhXc0tzaW5uZVpPWlplOThPYVlrdlpRdHF6d2prSzYrZmJwK21j?=
 =?utf-8?B?d1htNC9ySFVueGdTUFdNcG5ZNGF1bXFhWjVhT2M4bUNianY0RUVNelBKbWpy?=
 =?utf-8?B?eWhydmZWWjF4Y3hSZ0dXbEI4bGJ0WDU3cmcxcjFHSnpIdWxiZjJyRDFEQ2pk?=
 =?utf-8?B?RDJBUzdyZU92QkFXNTQyUDB5M3B2UjN5Y3M2MGxEbzBSMWdLeFlicDhENitS?=
 =?utf-8?B?akxtVndNcUpZU09BK0Y3dkNBdUdHbVJCUGdVdGlQL1JCVGZuR0hoUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee7daefd-95c6-44c8-a2ad-08df4eca2b7e
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:10:38.6363
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4CGNqkyKKOqlFO4Qn30rdR+mIRBXZZDteXHXmp3g6JxBj24E2Svpn+JLemsrlh8rZpZ2SLaSNIrCgnNQi5/OGQ4gS29pY01C5WxKI+2NKf4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB9953

Hi Uwe,
    Thanks for your reveiw.

On 2026/11/30 16:34, Uwe Kleine-König wrote:
> On Thu, Aug 27, 2026 at 08:40:10AM +0000, Xianwei Zhao via B4 Relay wrote:
>> From: Junyi Zhao<junyi.zhao@amlogic.com>
>>
>> Amlogic S7/S7D/S6 different from the previous SoCs, a controller
>> includes one pwm, at the same time, the controller has only one
>> input clock source.
>>
>> Signed-off-by: Junyi Zhao<junyi.zhao@amlogic.com>
>> Reviewed-by: Krzysztof Kozlowski<krzysztof.kozlowski@oss.qualcomm.com>
>> Reviewed-by: Martin Blumenstingl<martin.blumenstingl@googlemail.com>
>> Reviewed-by: Alexandre Mergnat<amergnat@baylibre.com>
>> Signed-off-by: Xianwei Zhao<xianwei.zhao@amlogic.com>
>> ---
>>   .../devicetree/bindings/pwm/pwm-amlogic.yaml          | 19 +++++++++++++++++++
>>   1 file changed, 19 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
>> index c337d85da40f..93fa97f4011b 100644
>> --- a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
>> +++ b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
>> @@ -37,6 +37,7 @@ properties:
>>         - enum:
>>             - amlogic,meson8-pwm-v2
>>             - amlogic,meson-s4-pwm
>> +          - amlogic,s7-pwm
>>         - items:
>>             - enum:
>>                 - amlogic,a4-pwm
>> @@ -45,6 +46,11 @@ properties:
>>                 - amlogic,t7-pwm
>>                 - amlogic,meson-a1-pwm
>>             - const: amlogic,meson-s4-pwm
>> +      - items:
>> +          - enum:
>> +              - amlogic,s6-pwm
>> +              - amlogic,s7d-pwm
>> +          - const: amlogic,s7-pwm
>>         - items:
>>             - enum:
>>                 - amlogic,meson8b-pwm-v2
>> @@ -146,6 +152,19 @@ allOf:
>>           clock-names: false
>>         required:
>>           - clocks
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            enum:
>> +              - amlogic,s7-pwm
>> +    then:
>> +      properties:
>> +        clocks:
>> +          maxItems: 1
>> +        clock-names: false
> The clock doesn't have a name? It's fine for me to keep as suggested in
> this patch, but maybe it would be cleaner to state a name just to make
> it easier to match to the reference for a human?!
> 
I get the impression that the maintainer prefers not to specify a clock 
name when there is only one clock input.

https://lore.kernel.org/all/20230612092611.12385-1-krzysztof.kozlowski@linaro.org/

> Best regards
> Uwe
