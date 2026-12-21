Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797850351;
	b=1MhG4rgA8CkbuH4r3RyauXCbyvVsFn190gGanDGFCD8d0FhaKogfF5UR6I5J+MkW/nc+
	 ADUPbidATZR7fKwKkTn+Qo6UoY5OAusov6EZzNTLfzyeWKT8tqAirM5zDjZj9XbGi+96v
	 vF0PJlCZJV6dk3PWRmeYGIasCr4RwSbNrwe8HAIUfL7uKFqOVtMGoMjbcVRMYVoBvk3+B
	 AA5VTW/lEOB+8kWnuZaes/JZAiKJrSG8W4PjOxUtdABvKHyjBQIEQAYGMiX2j+0DVDSdT
	 BgtUPhiaESpoLXTRfe+dzT67qt1txiRbdJi3d3rU5oAzr90HF9JONVsJYdaZJf/6dXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850351;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=cNF/hXMcubovcv17qGiWoWXnk1OTniH13MmqqTd+Y9o=;
	b=QXEyiq+AMXPSm18T7Jofi8D0ORZVaHSQiRAwnTMRicFpRyuh4S6pXLftl78FylZdAtst
	 Z2VoaEvL/CbsQr2CIRz/GC5yXIWWDBEYKVvj9XPpagSnI9n7Yk0EziSlxiPjlCNLG9Rn6
	 Hpylnctm46woaQx3bYB7nPB8xhlbj7MgjD1718rWrBjTUrrU3akZ7RqK45ZvFNPbMgK0k
	 XTpX0i2iy+8+j6nJCufN6KrRHekeo1WDvCpWHyWgog5T5XrYjc/fjMl9Qhmf2ydEqFvaS
	 8G3wTs9TbVAJxdoUmTbPfYVyFcABdg5NymvfC19MCNNt5lb6xKnOBvw9gXrjNVgZVdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=KFhRuGpR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.83
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023083.outbound.protection.outlook.com [52.101.127.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3062E606A332;
	Mon, 21 Dec 2026 10:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3062E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=KFhRuGpR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s7tdnFSdtIx8qf65JUUba2w5SI6s90wAxBRuZ4ORJU88EXIQxkiUEciPSUJwFrpzv5nX/79Xp3mBqP2WYcPF+y79gj4bBesbrpfR5rKAflFx0eNgLpRRUlhagMXtfyc2ymdMkt6J4cCGHkMi/E+oLQiRUBbvLg3D01OS4EPKu9OmKbWGM3Y6uZX9VpoUMOaPoBV3Fxt/vOYJUwvhxhXzD4l7ID4m2oURA8oxhZTqtiX7zybW5ylhtJg395LR/6JA0LieHFuLX4q8hXK0T2JHTuLC9hGnoPeLsWfHrZ1VdNKl0VwePVQ3GABgwo6INUbjfTV5gYBJ0FuAMFO4y2IZ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cNF/hXMcubovcv17qGiWoWXnk1OTniH13MmqqTd+Y9o=;
 b=mQ0YxI+NS+hUuE1EVhGW9/LOlTNDyyHovt8qLFz7fVixHE5E08la3Rk85NCwzJBhmcR1tQYuWS+Dm+BuhnJTMUGKWgsqse0OgqxE13ZGImmyy2lYYkBlXf296OP2ewHXBSi0rk/Mw2DNybL0mbnLIoZqrPig9QDN/n7KUGFGvy36iBa+9EYOymQqyIbkUasVxEPiVKmH2PBWQGy/t4QlK8XrBblsqq2MVo5d1XsZOWlkRK3mq+F3qfMYafvLOZWjDTxXqwppUH0n940fvLpvyYtzvsl8lKKO0b2nIrVjnUJdtXTsu5/LGuNFKB580TztSBs4qIbjoZytyvaS7plsaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cNF/hXMcubovcv17qGiWoWXnk1OTniH13MmqqTd+Y9o=;
 b=KFhRuGpRvq0N0HUDRY98KirCCyokzo+mAzcIlSKE50t/yFVEyjfvhMXgO7vDrwIt4WtEbU5736+ge/J2omP0ijiLR/uRQtYGqkEjlo4zw1dDEiE+vWowyqG/+pSvXN1akGvSUT75xa22vbDzUm51wuDLf9rhx8/Y2mvm4jGsbzjmo3R4ZOBH3PGyG+tbcZbcN2HnycCxfp9iW7pbgOWjon53ghhFpCQ3otm2y5VK45EYGHks30wk403R9xWqkkBPOdpyHhIJ/URFiy5mpaMCYkZU6oNNjEviwqd7z+jGJGt6dWHC9IfM2hqNaDufVJg1sr7wzYXKE+f44clz2l06DA==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by SEYPR03MB7965.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 10:52:26 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:52:26 +0000
Message-ID: <dd9e9e7b-d35c-49b2-baac-ad01b1b4402a@amlogic.com>
Date: Mon, 21 Dec 2026 18:52:22 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] pwm: meson: add the PWM count driver data
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, Alexandre Mergnat <amergnat@baylibre.com>
References: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
 <20261201-s6-s7-pwm-v6-2-703cc13d4da5@amlogic.com>
 <ayj2TFHDlpApnY5N@monoceros>
Content-Language: en-US
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <ayj2TFHDlpApnY5N@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SEWP216CA0012.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2b4::18) To TYZPR03MB6896.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|SEYPR03MB7965:EE_
X-MS-PublicTrafficType: Email
client-request-id: 676d29ac-ae42-446d-992e-c246a5e11398
request-id: b8ad40cf-8c96-48c2-939b-08df5f508018
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|56012099006|4143699003|11063799006|5023799004|6133799003|3023799007|22082099003|18002099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	T0I/0cXv6L8X91Vf847Ds3qeI/eFGclit2GBuOle8WUAsL4mu6uH7CZFr+IIRTIN0GHWEStll3K/X/tHia5JZeOsb97v9VwzzcvDylA5d7YiKn5uWFxi5SY0i9b666aOwuqI4t2V8RzStzHBJQbvnd6Z0W8kMDJaCRXwOTN55OxwPD6C7nyInbEgrOXYZSOGiEtWIVuDjQBdpeBkvtLd8AIydGblr7TTriFvDe1EIQfwOxoATLTzXiUpVAWwq1XtOhWDkq6n9cBWXqAEmCs6v3sR9vWV9Km6OQv31jtnQpIk+l/e9lQXYAAV5QRkAwCuIGZAsah7ezrINtI349cFb7BrJA23Sfiz4+sFcqo0MZisLJls/uTLGrxmjLBKvvNjEps/S4r/tB+UcRou05j6e41SUcrQDhvvQLxNGKBKIoBJ0lFEuuRn9dLn/ta3uaA7oxRMzDjzlt3dF0MS2n0Ax8p+Dr8haub5eMlpu0KqK9YwHHWgla7TdPdHNWIA++EN7eDCmmnM8A1ms/3pmQwB7HWb+CXmXdvudmMD+s88LODyZvzXQ+6kQ0Pwac+OqO7+K0oeYGgfwJE4GNJTIerCzSkGJ4Rtj37zmZrCKqIU7lGLJC/4kYXtI7GDcWJjsVXS8qjCOIbZinxPR3AcTP3EwyjDG3pC0MN6dWIxTQjlGx8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VEhCOVF0ZUxJdUVHMHZpWnJua1JKbnFuNVBKeWZIT3NzaE4xNHJJejhlT0F3?=
 =?utf-8?B?bFM2OG50WlRyczl5Vm53MGlPbVZSK1RsTjhVcEtZU2dBRk5nS0ZmNDM3QVVX?=
 =?utf-8?B?WUdhcmhzbzVIUjJqTnEwK0xnRjgwNm9hQm1VUDg3L3NBMkVLWVczaWlRRmVj?=
 =?utf-8?B?aU8valgrVXhpN1UvOFB5NmpsaHcxNGEwbS9GeXlzYWhlWVdrTElnUjhZdFYw?=
 =?utf-8?B?eW9kVWJHS1ZEZmMyWUFqc09YNS9BYnZSaW1CWEkxUkJpZkF3SkJJSW9HbkJw?=
 =?utf-8?B?UEk1cHRQUDR4QW9mS29NcG43RE5rWkt6SzMrazJpY0pTT25sVkxvMldpdW80?=
 =?utf-8?B?VDBwMG5PbzZuWVVkWkJHTGczSmFEeTZkV3RIRXdnRjhhVU1SUDZqSGZMaVFQ?=
 =?utf-8?B?c3pjSy94NmljMDVaR0NOYXRjUTY4T1pDUUN5Nm5oT2FYUkJzV2pxTXc1MVkr?=
 =?utf-8?B?aUF5MEtRTzhob0xmMHlybCt0azgrRnRzUEdoQVNKcDV6VExEeUtxemxGSVRO?=
 =?utf-8?B?cjhWUGRQcm9td1l2Z05qdzRPV3NwZ3dTY1NaNlFKRHhUVkVRM1d3bVFHVmVZ?=
 =?utf-8?B?R1QzQkJUcUlQcnRadGJ2V2Q0TVlmeU95K2xBa1JJL2RoYUVDK2xYZ2p4dkZX?=
 =?utf-8?B?V0tCSSt1MGMvOUZuVks0WEg1REQxSnFGU0l5NXR1TG5oRTFoZncwWldTQWx4?=
 =?utf-8?B?UWNSY1BUdGFCaWRsaXU0YmlZNS80T2dCQ2tHUEoxMUtwMU9rVlhHWDhHcExR?=
 =?utf-8?B?enFxR25tOVhreUp4MHVzSzNvUUljL0xJMFQ0dlh6amFTR1FvZEdlMWpNQk9D?=
 =?utf-8?B?bjY2Y3M4a3VCbGE4OFNUVnNJNWp4WG1JQnd3ZDFwVmJwOXByMzQ3dUd0RUMz?=
 =?utf-8?B?cmtPSmFsRE1mcis2TUpKM3BLMXBFT3NselhZejMwR0VrbXR2SkFwRkdBRmc3?=
 =?utf-8?B?THU5QUpkUzkxaklFRWJCamZja3Rjd25zY1VRSUx5TDdQNG12c0VEMDNnbloz?=
 =?utf-8?B?NzZhM2lNcGRpamZsRjdJTkF5U1E0bHVKRUJBbEVwSmUzd2tnUDFYbGFSY2Jl?=
 =?utf-8?B?WmtzenhzeExPeVJQdWorcFhpR3NtQWJDVXd6ai93bEoxQnQvUTBvVDdWK3dm?=
 =?utf-8?B?QTdieGdsVnlkbVNxRUtlTnhvNGk1alZJdFRIcVhHVENuZTBNM2hOT2ZoUUxX?=
 =?utf-8?B?MGxMOG5TL08rZzhqOFR1d0lvd0hDa2R4NGJ3RElXdHhuZ2NEWVRNM3QvVG1R?=
 =?utf-8?B?YmRIZFl1Y1NpN3FZUGhESlpKU3lXQm5obkY0UXo5dWhBN3hwcGR2TFhmbnYy?=
 =?utf-8?B?allmM20zVzVtKzU1TExKRUg3MGZzRjRRUVNkc2g0NlhNcnBSUVVJUlp6aStR?=
 =?utf-8?B?MjRTMHJEWWV4Y0Z4SE1yVUsxdVczd29xbGNYOVNMWUlmTmxmNGZ5TFZSYTQ0?=
 =?utf-8?B?ZU1TbXczRlNVbmgzSkZWRUppWGRqM04vOTJpRXdHUlFoVG9TOVVOTjQvcHRp?=
 =?utf-8?B?Qm1FcmRKQUVITkx1OWFLdm41RmR3bjlCVTAvdXhKL3Zwa2lnS2dEdnM3cDlM?=
 =?utf-8?B?dHRjcG1kb1FzeWt3Nkx5SmZ1WDJXSWpXOTRtNUUzajhCZmtXbmZQdUZZTDFM?=
 =?utf-8?B?aWVRSUo4WVA5aEZIakw0ZDBUbmZ0UjAvUHNxUUcvUVdpNzhvVUowVDRDLytL?=
 =?utf-8?B?bytXSFUzZmRIS2MvOGFBc2gzbmlGc0VQZDZBWW44emJwSDBYM3paZ1NpY3Qr?=
 =?utf-8?B?b2dORk1jeFlyNzlJaTA0RXplemdSdWpaZWdmS25ySWlhaWRzUlRPTUJ2SHBF?=
 =?utf-8?B?ckhFK3Z3Mys3eFhZQ3VMYjA2ZWJlUWQvNVh3UFpRQlQvMFNsVTRSclZieDlz?=
 =?utf-8?B?QUN0U004d0JkOTRLSEZ0L3ZJQ0ZpMzVmMkFWVlVySVJZRnVVSlNoc2RUbjBl?=
 =?utf-8?B?bGFKOEZzOGpvM084d1haUjd3eWdOQS9Zem5nNWpwczdXWGhDY29Ja3pONHFU?=
 =?utf-8?B?VTNCVXAzZ1NZMWFVbkY2SldiR2trS3BlQlJ4L1FwU01IUFIzT3o5SFhhc0dT?=
 =?utf-8?B?a3U3RDdZdzN0eWxhaHplK1l2bzJ0L3JaeUpNZDhBK25FeDVqRll3eEFYcE1t?=
 =?utf-8?B?TEpEOVV5WGJmUnhmeXlSN25ZckVReEptS3BFTGtiMDVqbzZSb0pJT1NQaUVy?=
 =?utf-8?B?UWpmMDAzQm8zTmd1YXpBcGc0ZVYreUlTWjFwdnd4L0RYS1daVnZ2aFc4d3po?=
 =?utf-8?B?S0t4U3ZxcjBybGRJWUh4Wmprc1NuMTJvdDNvNFdCalV1NmZRRUE1NnhCamZM?=
 =?utf-8?B?c3hQUFQ5M1I4MFY4b1F0ZlpBREgyRGZ6djRNSVcxbVMveERhc2wxUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8ad40cf-8c96-48c2-939b-08df5f508018
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:52:26.3530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OhjeO+Wkv6tfpVykOsTJfphZxvrkyH+7tt9dtsfvCjlYDIXod/JhgxDK84PXv+rTg62nMGlVnqC2aXWVOGH+ZYPKTdi7Trmo/NMRWKWayqg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB7965

Hi Uwe,
   Thanks for your review.

On 2026/12/21 17:53, Uwe Kleine-König wrote:
> Subject:
> Re: [PATCH v6 2/3] pwm: meson: add the PWM count driver data
> From:
> Uwe Kleine-König <ukleinek@kernel.org>
> Date:
> 2026/12/21 17:53
> 
> To:
> xianwei.zhao@amlogic.com
> CC:
> Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
> Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit 
> <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
> Kevin Hilman <khilman@baylibre.com>, Jerome Brunet 
> <jbrunet@baylibre.com>, Martin Blumenstingl 
> <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, 
> devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
> linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
> Alexandre Mergnat <amergnat@baylibre.com>
> 
> 
> 
> On Tue, Dec 01, 2026 at 03:34:13AM +0000, Xianwei Zhao via B4 Relay wrote:
>> From: Xianwei Zhao<xianwei.zhao@amlogic.com>
>>
>> To prepare adding support for S6, S7 and S7D SoCs which don't have 2
>> but 1 PWM outputs, make the various loops iterate using chip->npwm
>> instead of the constant MESON_NUM_PWMS. Add npwm to struct
>> meson_pwm_data, and set .npwm = 2 for existing variants.
>>
>> Reviewed-by: Alexandre Mergnat<amergnat@baylibre.com>
>> Signed-off-by: Xianwei Zhao<xianwei.zhao@amlogic.com>
>> ---
>>   drivers/pwm/pwm-meson.c | 20 +++++++++++++++++---
>>   1 file changed, 17 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
>> index 3a28c853089f..a4b5f3877607 100644
>> --- a/drivers/pwm/pwm-meson.c
>> +++ b/drivers/pwm/pwm-meson.c
>> @@ -108,6 +108,7 @@ struct meson_pwm_data {
>>   	int (*channels_init)(struct pwm_chip *chip);
>>   	bool has_constant;
>>   	bool has_polarity;
>> +	u8 npwm;
>>   };
>>   
>>   struct meson_pwm {
>> @@ -440,7 +441,7 @@ static int meson_pwm_init_clocks_meson8b(struct pwm_chip *chip,
>>   	char name[255];
>>   	int err;
>>   
>> -	for (i = 0; i < MESON_NUM_PWMS; i++) {
>> +	for (i = 0; i < chip->npwm; i++) {
>>   		struct meson_pwm_channel *channel = &meson->channels[i];
>>   		struct clk_parent_data div_parent = {}, gate_parent = {};
>>   		struct clk_init_data init = {};
>> @@ -580,6 +581,7 @@ static int meson_pwm_init_channels_per_channel_clk(struct pwm_chip *chip)
>>   static const struct meson_pwm_data pwm_meson8b_data = {
>>   	.parent_names = { "xtal", NULL, "fclk_div4", "fclk_div3" },
>>   	.channels_init = meson_pwm_init_channels_meson8b_legacy,
>> +	.npwm = 2,
>>   };
>>   
>>   /*
>> @@ -589,6 +591,7 @@ static const struct meson_pwm_data pwm_meson8b_data = {
>>   static const struct meson_pwm_data pwm_gxbb_ao_data = {
>>   	.parent_names = { "xtal", "clk81", NULL, NULL },
>>   	.channels_init = meson_pwm_init_channels_meson8b_legacy,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct meson_pwm_data pwm_axg_ee_data = {
>> @@ -596,6 +599,7 @@ static const struct meson_pwm_data pwm_axg_ee_data = {
>>   	.channels_init = meson_pwm_init_channels_meson8b_legacy,
>>   	.has_constant = true,
>>   	.has_polarity = true,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct meson_pwm_data pwm_axg_ao_data = {
>> @@ -603,6 +607,7 @@ static const struct meson_pwm_data pwm_axg_ao_data = {
>>   	.channels_init = meson_pwm_init_channels_meson8b_legacy,
>>   	.has_constant = true,
>>   	.has_polarity = true,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct meson_pwm_data pwm_g12a_ee_data = {
>> @@ -610,6 +615,7 @@ static const struct meson_pwm_data pwm_g12a_ee_data = {
>>   	.channels_init = meson_pwm_init_channels_meson8b_legacy,
>>   	.has_constant = true,
>>   	.has_polarity = true,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct meson_pwm_data pwm_g12a_ao_ab_data = {
>> @@ -617,6 +623,7 @@ static const struct meson_pwm_data pwm_g12a_ao_ab_data = {
>>   	.channels_init = meson_pwm_init_channels_meson8b_legacy,
>>   	.has_constant = true,
>>   	.has_polarity = true,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct meson_pwm_data pwm_g12a_ao_cd_data = {
>> @@ -624,22 +631,26 @@ static const struct meson_pwm_data pwm_g12a_ao_cd_data = {
>>   	.channels_init = meson_pwm_init_channels_meson8b_legacy,
>>   	.has_constant = true,
>>   	.has_polarity = true,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct meson_pwm_data pwm_meson8_v2_data = {
>>   	.channels_init = meson_pwm_init_channels_meson8b_v2,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct meson_pwm_data pwm_meson_axg_v2_data = {
>>   	.channels_init = meson_pwm_init_channels_meson8b_v2,
>>   	.has_constant = true,
>>   	.has_polarity = true,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct meson_pwm_data pwm_s4_data = {
>>   	.channels_init = meson_pwm_init_channels_per_channel_clk,
>>   	.has_constant = true,
>>   	.has_polarity = true,
>> +	.npwm = 2,
>>   };
>>   
>>   static const struct of_device_id meson_pwm_matches[] = {
>> @@ -699,9 +710,12 @@ static int meson_pwm_probe(struct platform_device *pdev)
>>   {
>>   	struct pwm_chip *chip;
>>   	struct meson_pwm *meson;
>> +	const struct meson_pwm_data *pdata = of_device_get_match_data(&pdev->dev);
> I'm aware this is just moving things so using of_device_get_match_data()
> is fine. If you want add converting to device_get_match_data() on your
> todo list.
> 

OK, once this patch is merged, I'll submit a separate patch for the 
corresponding changes.

>>   	int err;
>>   
>> -	chip = devm_pwmchip_alloc(&pdev->dev, MESON_NUM_PWMS, sizeof(*meson));
>> +	if (pdata->npwm > 2)
> s/2/MESON_NUM_PWMS/ ?
> 
>> +		return -EINVAL;
>> +	chip = devm_pwmchip_alloc(&pdev->dev, pdata->npwm, sizeof(*meson));
>>   	if (IS_ERR(chip))
>>   		return PTR_ERR(chip);
>>   	meson = to_meson_pwm(chip);
>> @@ -713,7 +727,7 @@ static int meson_pwm_probe(struct platform_device *pdev)
>>   	spin_lock_init(&meson->lock);
>>   	chip->ops = &meson_pwm_ops;
>>   
>> -	meson->data = of_device_get_match_data(&pdev->dev);
>> +	meson->data = pdata;
>>   
>>   	err = meson->data->channels_init(chip);
>>   	if (err < 0)
> Otherwise looks fine.
> 
> Best regards
> Uwe
