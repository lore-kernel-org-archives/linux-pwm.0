Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.118
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160388;
	b=pH71SylGBA/FR5kKLKOedndgmZoPNGzGLNt/JSHKiUIyfI90XlgBUinvBPClHqmTCyNM
	 hd9bt/hSYFfBzriepuNDpMpET6dI5DNBC8MdYtexk7X/91xMTdnnlCpC+Y7c1Pt2R6YOk
	 vyV/OpqirqbJCzywaqAFhTs7QNZHSKjWbOsIIFwlTt2Iyi/tR7ZR4C73M/OWzYojG4NE1
	 Zay9Rg9CVBpFq8ka4oIVUZnwBoOTzoOGETxygP5WXdhrEUlaJwQiGwkISb0fH6mZymL8j
	 YmwHpFywft3ih5dxdxdBTZfESc8oHyrgQFtYIhcpDA+XadBkYR6zMQ9fikYajc8MUdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160388;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8oBGl6pXbHx/L7wGBQmJOyDbGYOdwj8jEwcaeUFf7gQ=;
	b=g15oUfOfwJQGltwrJ8cLv1OVO0jl4G2muATWXDy5RBjtSW85nh70EYeclBpiVRZEs/vC
	 2vEeWnXyPwtoGRjQxbjA0/Elu8/WVPG5//IaOqJorNB4Twqb6i05c7pSoMovpnCr8JIlb
	 iLAsq95suZqF2382KAIKpfydKLduBjrz9kNmBabaXT+0dOE+pZrJj+SKje/oiXvUjyhs3
	 afTjC/b1qve98IbIkGIsGvGcsiLw3m4MJFx/XsIbhRKr/2xYLifqUGuytpSb9Djpg2cdq
	 kqYHOY0RCrDi43fnrKuToWIEMidVVU0ivSDYTAMGZrTLRe9r+YFIhcF6R5Xs8z6znYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=QohmVb0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.118
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020118.outbound.protection.outlook.com [52.101.196.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7516606A31A;
	Tue,  1 Dec 2026 21:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7516606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=QohmVb0L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yg6NYLVA3dnKBO/X19x0HfXgrzeR9WN/WdJ24gqVfcwbZhH1j9EWGHhCxSpvOpxkJvWyMSEn+T7awfB7S7rjVhu1ZJjANj4k2pM2Nd1Zv6Jq+0tSgWb2p05L68eX9Qw9Mxiqecl5qIYU7sCEK+vdSZkp4crJKRapeK/MKJ5SldHuBAori72bwQ16qmwWNroNccBXttaWzseNvpCO1CxE/l42i/WRqIec6/GKM8SSPRzmBH5DmCfAjdrVB6YO0iVXd/NqZnjIPsL/QUozOWOn+NCrP5cySrHPxwoo9ZIHOxWI/cpjEpgZR+X1lDx1H5RwoyidoUCKJIhAlAiXbDRj9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8oBGl6pXbHx/L7wGBQmJOyDbGYOdwj8jEwcaeUFf7gQ=;
 b=PiBAQLgQEiO9UfZ1hmasCS5YRp3a2FWfnFDpJhnw0CBMpteWA2xoojtydpprgz1xqUDm1TiPBe2XpwYYRvpdLq9I1E+IC6ejKGQnk3U5ckor6E9uz9ySJDI1Y/CK3jeSdGD3k37WIN7isJsDkreOAOm58MB+Dxs2TeP0qXTIt1wfhd72uuCwXXgt0IDwU6yQqCLoHzFSKGOhCidxSApzSFWUAuJd15yEwrM2fMGb/wh/SQLtYk61/GXWu9HgtJe49XhmgmcOAIzOkqW0D6AGCmoXbRVLLLITGucnh/JOkNG5UP+QdcOyx7i4futLaH7uJ/+BM7nhtvf9xeQUcKx8/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8oBGl6pXbHx/L7wGBQmJOyDbGYOdwj8jEwcaeUFf7gQ=;
 b=QohmVb0LLcE6hkH7eEoRp89r11Ac58QMGDQzz01WDwLQCd3hJ8CBFwT2iozeq7PrsMIk08mQlwNFWzt68uYQYLjeW0clvoCpNl1COgQQkWWg711L0wezVZH3IZyPUxkMcepSQ+UC/4YQLOFr0Vs1yx5kqtxTaimYrlR9R0ACU9c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO9P265MB7758.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:3b9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 21:26:25 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 21:26:25 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 21:26:24 +0000
Message-Id: <DN9PPTBGABDC.1ICVCGYUXBJPW@garyguo.net>
To: "Andrea della Porta" <andrea.porta@suse.com>, "Guenter Roeck"
 <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 <linux-doc@vger.kernel.org>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@kernel.org>, <linux-pwm@vger.kernel.org>, "Gary Guo"
 <gary@garyguo.net>
Subject: Re: [PATCH v2 1/1] hwmon: Add driver for Raspberry Pi RP1 fan
 tachometer
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261124173900.31266-1-andrea.porta@suse.com>
 <20261124173900.31266-2-andrea.porta@suse.com>
In-Reply-To: <20261124173900.31266-2-andrea.porta@suse.com>
X-ClientProxiedBy: LO4P265CA0011.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::19) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO9P265MB7758:EE_
X-MS-Office365-Filtering-Correlation-Id: cd1054f1-20f4-4df4-29d3-08df4ff1c0f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102130727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	56bKXtQ/6tTh6KWdjvtj8b3SXD2jglK3MuIjosangDUO+TIS64dWBLXeTsvALm1ChUJFNPIPj5/kYmPjdKP31cKhdUAs+aMVgFiVpXn7zXkxTPjt7ELiLxow6Z0w0W1i6WNDpv1ijaxbr9ILO6YkYld4nAG2LAq8YCgQO3p5wUSDyHh8uy4qGefF0N6flRyyRAWDUWuG+7fQGopLJxBzEsBZ4uDQZj3cLDO0ReXzjj/FVDy3SNfScyUeQsqItGUAhpOH+Z2r9b9W1sCbDhdbNOzgFUVCu2CMq7L+N6XCMgZ6Oj9xXHBM+az1iL2pGp9qKfHYvvsYNOOeJBXARp5CXkw6uYEpivwicnhclV6+GfW5rv9gxViBBQvuuwUWYEA9XN/B43NzaQfkHON+WI+PHE/AtVK1xFRuGFhkWlxhC4mgEhTJYEafgYaDumM8ffQLB1MauNuynqgt1LUh3hmTlevbJ/9RkLnEDN8IVmBT/4uKzCsV695c/6k+/nwRBbSqaF5sc2SjeHScDGm4ObSECh8On0kql3ZNaqzEwlHZKVrKDfIcZiqtuuGeayQjBA+MIzkElAYrZAWPL1pvsZ8F8yMlpysW/ACtr03mtWcD2YvvRkyOh1KwGQtJK72R3fr3nYt9vTF/voeF6Dg0iNDYEBpd6miUGWSt+WRj1A4QNco=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102130727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UnJZaDIzTU9xcmEwcC95Wk1RNEFnaEc5enhNTm5sUDRPMmZxWHNwdWplUFR1?=
 =?utf-8?B?MjJ3a0dBUWc1M011MlVvKzVNTDEyWURtZDdwK1JwalVROTF4Sm5xN29mdHMr?=
 =?utf-8?B?OEdOZnppd1VXZXNZZWNKZkZDZ3Vrb2MwSTE1U3dmRVNBeGcyNjBLN01qalBa?=
 =?utf-8?B?dUM2Y3BZejdaMkRSVlpvRURMZ2d0RjRsNjAwejJRdWdmNys5ZU5yQ1pFQ1J4?=
 =?utf-8?B?VkRKb1F3QkUzd1BtRjFrSTEzbFd4bnJuTDZ6UjBFMXo4RDZ5RzY0OFRITzgw?=
 =?utf-8?B?engzY2R2VEFzcy9KcnRkZXlzMm1NeXJqU3RMcjI0ZmV0aW9BclA0eVhkV0F4?=
 =?utf-8?B?RTdlRFc5N3lGVnBjY0lndS9OZHJvYkRtMjNHcXpoNk5VY1ArWlRzQ0hkb3RO?=
 =?utf-8?B?aExTSzFQRjBHb2JjQ3M4b3lVbFVWdWxOWXN6YWlIanN2SFpNTlo4MkhKSWJO?=
 =?utf-8?B?VGNnWFphRksxVzg0U3l1Sm53eGNJRnBnVlJhTU5vdGRLMW5nMVo2WVFRTXIz?=
 =?utf-8?B?Z3dSSnRMY010Vk5wQXNBOEFWamhqL24zMmhoRCtZQjZteW9zdjNQblVvR2tH?=
 =?utf-8?B?dVZMVVZWZGF4RjlBSHJ4bkRyZm9GMmpETW5yV2tsRXJZSUV0eDA0N1hPZjd1?=
 =?utf-8?B?a2loellGb0R0aEQ4WHV1cjIvMnNJZ1gzVkVaSm1rR1dJWlk4SllEM3M5dFBt?=
 =?utf-8?B?UExrMHQ0bU1sVjB4RXFESWFJN1hxVmJFSlB3SUtYN0V6alFjcGhvRHFHOFVY?=
 =?utf-8?B?bG54b1k5cWZVNTdhY1Urd1BFb0xtZWYwaG1SV2doVEZOclBNSzY2d253ZVFW?=
 =?utf-8?B?ZE5iVTQzMk4xU2RWVHIxMTUvcnJNck5IL2JBOFd4ZkQyeUdBd0NtWnc2NndT?=
 =?utf-8?B?VUgvWWQ0WGJPaUpXQmJPU3YrQjREV1piNlV0bTNCTnU4bk4zM2NMQ1QzRm4w?=
 =?utf-8?B?VFZoRG9JbXd5UmdoazZRbkw5d0hvc2JOYlNheEtSVi80bWNPd0lyTWlQNjFJ?=
 =?utf-8?B?UmQyWjJMZ2ZneTRsWnphNlU2YVplR2ZVRmdMaHYyTlBuak1WSFlWdkZsZXFV?=
 =?utf-8?B?U3VWeXZwM3U0UHVlbFNZYTlMTGFoMk9WcTcrcm9LNXN4SDhSUkNsMm91WGtx?=
 =?utf-8?B?aHhwZmFyckQ0K3BVdUZVQm5sbWNxK3RlMFM0MkdNTG5icUtDZDl1ZURpU0x4?=
 =?utf-8?B?VFBQWW5hcmhFRlFWcXZ2NTRpV1hSd25HVmk0U0tHZktkUXpLU1BDeEQ5c2pL?=
 =?utf-8?B?VmNNcEx0OXR1bjJWYWVmcW1na0hESzVHUDhvMkZ0NlAybTE3WXp5QW5RYW9V?=
 =?utf-8?B?dWdTOWlvUXVMZHkrWDNXYnEvT3hYNjJ2Y1RtRk9BbEtiMjVRQzJsV1lEWDRk?=
 =?utf-8?B?ajlEY3dPWGszOTVnUDNZZ3lHWEVOOGlCVVJ1RXZWTGFtU3JvWkdDZ3BITzk2?=
 =?utf-8?B?SkloSEt5d2loSlRNc2dYM28wOGY5d3JsU2pMd2pkenk4cE4waW5LM0hPY1Bn?=
 =?utf-8?B?WllwcVMwdkljbXV0d200TXVjK1hkVk9panZ2WnJLTUM3TE94RGpaTEVQQlJh?=
 =?utf-8?B?RTJLSERTUzVCcWk1djByaUdQekVVRTc0cHkxM3F0UWt2OUhRTGxnSVNHb3Bm?=
 =?utf-8?B?b2Jpamx3NVhrNDRxcWc0RDNtcmdrZGZnSWJVYWkzM1FrUTNIQWplcDZDWVli?=
 =?utf-8?B?L2NuaEZHOHVvcUwwaUNSU1kzNWx1eWEzU3A0cGxLZERNanhyTWpYeldqQU1O?=
 =?utf-8?B?c1FTUkdRTWZVT3dLNFQ2Q294ZU5iY1R6VFVVSlFvT01ObUhCLzlUU01lQW9r?=
 =?utf-8?B?RGh0TnBhRUpCc0hXZi9icHdHRjZBcGFXZUt5VkgxUEVkOUkzQ09ZbXRzMUk1?=
 =?utf-8?B?TzYxT2lZcWRWWmdod09WWnVHZWVtWXpwVWlnODhpL1lCZUEvSlNSOWxybDBm?=
 =?utf-8?B?ZGZSTXlBSHRVV2RRNnJySTZXQlB2MnF6S0lQRWU0UjArOXN5UkErRXIwVGxq?=
 =?utf-8?B?SkU0Zzd2RTI0UmxEVFg3RVF1TWdYeHNZSWFOZ3BxeGt5TEkrSTVpSTZUcHg4?=
 =?utf-8?B?ZDliYUdVcnZJaG5RelFRTUI1ZHlMTDRVVytvZXpncnZ3WmUrMEI5ZE55bytN?=
 =?utf-8?B?SU9iL051ajBYcVhlZ3BLVkhxZFczL2s4ZllzWlBBNEdSWmhDOFJ2MlhTajJK?=
 =?utf-8?B?K1ByQk9hbEZEQUI4SjQ5MHh4djFLZUU3ck4yNlFMQ3h2UzZCaExOTWc5bEpG?=
 =?utf-8?B?QzJ1bnRZZlQ5cEtSb1Y2aFlUNlAwcHgzVTBHY1k3OERPWEo3MWNMdUtIZjd5?=
 =?utf-8?Q?5BxvxK0dfrbMLVB5I9?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: cd1054f1-20f4-4df4-29d3-08df4ff1c0f1
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:26:25.3496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E+YIX1hmMssfKn2vxu67/VQs8fEL/L5efCMu6qsQ8aVmjWjTz21SZ4K7hkWbJVVCg1bvcsPBX8NY7KThLtdnUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO9P265MB7758

On Tue Nov 24, 2026 at 5:39 PM GMT, Andrea della Porta wrote:
> Add a hardware monitoring driver to support the fan tachometer on the
> Raspberry Pi RP1 southbridge, found on the Raspberry Pi 5.
>
> The RP1 PWM controller block contains an MMIO register that holds the
> current fan speed in RPM. This register is periodically updated by the
> RP1 internal firmware based on the tachometer pulses.
>
> The RP1 PWM driver registers a "fan" auxiliary device for the
> tachometer. This driver binds to it as an auxiliary driver and reads
> the RPM value through rp1_pwm_read_tachometer(), exported by the PWM
> driver in the 'RP1_PWM' symbol namespace. Since the auxiliary device is
> a child of the PWM controller, no Device Tree node is needed and the
> lifetime of this driver is bound to the one of the PWM controller.
>
> Provides the standard hwmon sysfs attribute 'fan1_input'.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>

Reviewed-by: Gary Guo <gary@garyguo.net>
Tested-by: Gary Guo <gary@garyguo.net>

> ---
>  Documentation/hwmon/index.rst   |  1 +
>  Documentation/hwmon/rp1-fan.rst | 43 ++++++++++++++++++
>  MAINTAINERS                     |  7 +++
>  drivers/hwmon/Kconfig           | 11 +++++
>  drivers/hwmon/Makefile          |  1 +
>  drivers/hwmon/rp1-hwmon.c       | 78 +++++++++++++++++++++++++++++++++
>  6 files changed, 141 insertions(+)
>  create mode 100644 Documentation/hwmon/rp1-fan.rst
>  create mode 100644 drivers/hwmon/rp1-hwmon.c
>
> diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rs=
t
> index 199ca79621e9..2d81cf3b46ff 100644
> --- a/Documentation/hwmon/index.rst
> +++ b/Documentation/hwmon/index.rst

