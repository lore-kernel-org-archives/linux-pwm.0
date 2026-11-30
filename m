Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033198;
	b=DlmQPvHv1H74iQqhYCscGW3XEMEKFta6+Wwe2n4dT1473L5ef2tQJfXfxyhamktXa4Uq
	 ENc1moKXDQkGreCi8OBSC7vzuYU6+Y3n/xOs3ahCnNU/H69rj9Ncu3t9vYBYSS/3IKP7/
	 XJ/Sa+ltp/9/daD7kvEGaSNUDwW4+UeJp4E25ByqHmXYQX/OVHSfoPleEGxybUq76BqtI
	 AkWlgg1/S1o6WUQGUOxnSSD7Me0i0hsni3Psv7s5oaA+5ojSHN9KcfsnkPu14MkTphAP8
	 PH2WZsAlgAkwZ11q+e2RkAOoliuDjWb6SvPWR7Ohf9Ekz2gjixypZl8r2zUV9XOgrww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033198;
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
	bh=oVvuKig6bTyVxUTqjGJK3Nt+ugJPlQ0Xx+7/GgjnQMQ=;
	b=z5vaaIzN1Wi9y3Q9emJUqwE3DIn5w9LJ22XtDcN9GglYobF1qCHM8AVOexISCNHiV+cf
	 OJ9A58L4Zv8tIpKJzzAXzbdeWXTHGgNfZg8QR/RVvGM0lMql/Q+xwc6BeFshbgW6JfrU3
	 +bzPhYrCwewFBIdwd9t+AoJxyP/AKEG8L+bhdVHwwgCDnvln/S5h/NquyBXStFvKy3zHh
	 FXR2io3OLv0DFjSzf6hxYDEiuPvibtwpanmkZhfYsiPbzUlIOvHZzI5hoj3wYPozzkiE2
	 fDfFl3aj6uDCsv6pGaZPxVsUxlAQWh1FYhPbxnZkvTlLrTdShB4V3/1x+Q+CL0OueAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=u7cjnA2f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.124
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022124.outbound.protection.outlook.com [52.101.126.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B453B606A31C;
	Mon, 30 Nov 2026 10:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B453B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=u7cjnA2f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gbfQdfOHK98raxzWsoUB2I1Xm6Rug5/njC/yRzOgfFu9fTNN0Gz5f5enMR9IwLzGT4G7mO4os5UbJ8TThoIHZy9XwMn9xcmh+NKSWu0KHyhkHF4V5iJ/P6PQnVC2fTUEr4+0cC3MOnMHLZqpfQn2FeISCLUc2BEP4HTsc6Fb1ukCZn2K0avIVNqF1CY9pC10htlWiiivORXDP/lQHO1ITTvEd6GMG1r+d1gPU+PDnfPfTnkh0k45mbnokc1mL6E+0FLzM6KlFt4Qi8OGiIVDTg9urWZXCuGKN4oMtP+wzaFLnhIAm3WQoEzUeYx+tVTVWALONEvaBFIZ1Jo9RObzqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oVvuKig6bTyVxUTqjGJK3Nt+ugJPlQ0Xx+7/GgjnQMQ=;
 b=BaQ2cZazoYDmy9rU3opfVjRx+H91JyQWm66tbz0TUF/vERD0PCRoy5VeCwwd1AaUhzlZ2xJe0ID/l7SvOdS8a9OySloY48hBa5Fxkfv4XArJoQZTM1ZH8dF1ysUiKwbZmZ21isIcA3Fbs0FHKUZx/iZd5tsUrhhZnClFlPzCLLGxUdcS7z4AgR636I3STyXBXPcbSBGvVZTTDY9j1UGzR+WJHdGRHRnrd01dpOwI0uB4tXnWRB2/QQxtY2jCJ11ZCMpJsDYko1Equmwl3+yfHCI36azJYtuaLmEmCtegXUbvWjIbRTYbRqHpXxaXldIHUv5rc62MFzEwhN2YX4yQ2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oVvuKig6bTyVxUTqjGJK3Nt+ugJPlQ0Xx+7/GgjnQMQ=;
 b=u7cjnA2fOkKdyAfsy4XZFrTXgmGEywQmV1M+/PnG3zEWBpP0pJShTBOAJP4AziANXrvQOjkHeJtu6XqLLpl1MMg4m9lloIUVNLbcMUCRrjt8AFbGwKLVEgWQjjp3C+HD6wDU6nu0fmfcSJaP07YR9xgDD7IAmqZLMzJUY83RGtajYkCoTNsfSx6OfYiBykKoMABofrzaaUFjMv/Wl99ZDIMGul8PmKSj5v85iTwT7iMMxok4bYXqolnDj+xoTDtbwt+/3pV4WutWLg87qBBsuLQf3z0tzWv9tXgHAoO4ywIZZIrEaGzj8XwqYCw80W+DM94m1Es3VQjel+tJvrcNYA==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by OSQPR03MB8794.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 10:06:34 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:06:34 +0000
Message-ID: <941538a9-9e79-4275-8892-3d93c050663e@amlogic.com>
Date: Mon, 30 Nov 2026 18:06:29 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] pwm: meson: add the PWM count driver data
Content-Language: en-US
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-2-d28a2015177d@amlogic.com>
 <aw01OAIy4gGjXvDI@monoceros>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw01OAIy4gGjXvDI@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR02CA0019.apcprd02.prod.outlook.com
 (2603:1096:4:195::13) To TYZPR03MB6896.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|OSQPR03MB8794:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9bec1779-0ca6-4c1e-b122-2e70090bc315
request-id: b6fbb878-408b-4f62-e5c1-08df4ec99d17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|5023799004|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	yUt/3VN4hej3LmCn83SR+7QnsjJmxStK06s4L8ucdtK822VcKd9aUITHYGhsvjb1pFzfZbwX9qlIQpkzexv63gb9NmouZAB6hq4BD/m/RsVpkK5jk8s0rhaQ20HQRjavu4lrM1kUTp8AV6we4g3KuPSUNhU0QpjhsuOAJS4PUa6Wch8177HUHmEAtHA+dC4X13OYnSsVMm2zES+mXTf4kH2X7RaaVTgL/MQNQgAgNbMDbVuFoztfzpJZhE/B+LLcA/9CS2zF/CvcUSQg9dqOTyOybLKUPD1LwEZJ0MUyOPGsMGdcoR+MVfxcmU9b98nKzM2oKv7XJJ3BmUltGIeuC3QkjWXEUGGT9dMn5KXqTpIJ0iuNCOMc14h55GQ3G48PtEl08vkneW+bcOvIP+xDAdmizg4STTR4CUxxWE9iq0VhvZgl1SRT9urrp6qNgv+ciuHK48jwrlzztM075LyLLF1PBn7anEkitkw7MhxpRftnKXDX0HpsWgJgd28KkwKW/qjSFwMcniARfQkK3pQ0EKBzrZQ0jhzoNNBDR7EMTyzLBBJo9J8X9tiAGyXl4nWlLyMMXxbwwf8ZNu5aEz7I6rKlZs+u7FqEGdiZcKMol/cqxzy5glu5VXmI5C/2dVbyEU1eMB78PJMBZT1Uq4dQhpkxaDS1tj/b8TZnEEl2i80=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SWtpWFo2Y2RjcWcyYUs3MW9Hcml6dFhucEpxQzVXWVNzNktmMHJPUmhXMWd6?=
 =?utf-8?B?UW9OSDM5N1RQdjMvSkNVRjhvMERWSzJlWlJqQktLNFJxdld5SlFiUWM3Ni9M?=
 =?utf-8?B?ZG9SNE5TZEt4dS85UEN3QkhMdHM5NHQ4SEJyVzh3RHlYR2dqdEdyc1hEcWla?=
 =?utf-8?B?RVlZTGFndUdLOWlzRXMxcU9Ub0lsbjRwVUJZM1J1SThRZmZELzd6UlBlN3VO?=
 =?utf-8?B?c1NHWmo0RGtXMWtZM1AyV3JsQUNLOEViMS81UjEyRjJYWmk4UEdiZ0NZWXV3?=
 =?utf-8?B?aW9XU1JSQXR0TXFUaXBiNWhaZWJaY2FxQ0UrUEJ5blRpRHoxVVNpOVVkd044?=
 =?utf-8?B?aXg2bjZhM2x3SEpGUkkwT3Z1VjFvamt3TlMyMzlnK3pVdmVWOEVYZmFrM0Vn?=
 =?utf-8?B?ZEpBTFB5ekcxTHZFMDlqODM0OHlRY1VHbDhvOU55NHlXclR1RXNSZ0VvVXhW?=
 =?utf-8?B?azRBTEZNc1dRa05ONnhsN05TZGt4K2QwalBhb29jL3ZvN1pTSnMwRitWZFcw?=
 =?utf-8?B?UC9heWtlVGVhSHNOdTcyK20wcjJuN01ud3NGUTV2QkI4b3BzdndKWnFzRWNk?=
 =?utf-8?B?bUZGeVNnMkhJUkQ1NzdIMkZzU1Njc053MjdnRGJDZ2Jyakg3dEdqeTIvenVs?=
 =?utf-8?B?dXBoRGZvN2FPOVpXdmZzb0ZDdTJnMEwwaSs1K0lNenh4L2NUOHhUckZnKzdi?=
 =?utf-8?B?MUF3SFNkWkpjUVBMbCtRZ3lReWpUNUE0Qnd0S1ZYN1A2T3Mvaml0Rmk1WDNh?=
 =?utf-8?B?anBsemk1NVFYdmJjcFF1U1drYXBMa2Iya3dXd09aNkRZQ2RocEZ5M0hDSkhY?=
 =?utf-8?B?a1o0MjlaT0gvVk1leENBRzl4TnBjSm91TVhkT1J5UXplVmZ3RzI2c0d2WndZ?=
 =?utf-8?B?N2hGdGJzLzlsNUJMMDh1c25Eazl6TDE3VkxDdGRQOUFQS0lqdEJhNFlaWGQx?=
 =?utf-8?B?N0F5UVI3U2pubDJDMUw0YlVXTEQ4RmtBeGhHcW5wczgxUnhVd0hGSUI3Zlgv?=
 =?utf-8?B?bytuVi9WcVZLeDNpdjgzS3VKRmtLVmFaQjBIQmxjSlR3MWc4WUpNV2IrVCs1?=
 =?utf-8?B?M1M1SUJhbkw3MnR2NnJVajl0YThpU3l1YW4zc21iY2hWdlppREdCTUdNVEdj?=
 =?utf-8?B?TVZ2MVNZVlV1a2F6OVV0S0xuVENMcEtzMHd6L0xOYVR4L3ppczd5MHFhdy9E?=
 =?utf-8?B?NkQzREN3Ry9YNUV0R3QzVm9JWjgxNTlnRmVHa3NFRnB3b0MyR3ZhZS83UjhE?=
 =?utf-8?B?eGtYNHRTK2pydVhBeElwVjFTMjNsbStMWWlMYWVVZVNiMDRjcHR5UVZKck9n?=
 =?utf-8?B?dHYrTWZTOVFLSFhDNXFLZnR5ZDgvdzZmNlFBV3R4UTZNYnRoMDZ2ekpuMk12?=
 =?utf-8?B?TDUyMC9UZ0hEaDcvSlhkSzA3ejU0c29rUVZISCtMYS9VR3RIaUZHcFFuYm1z?=
 =?utf-8?B?ZTE4UitXWVVoZUVIZU1hSjhCY3BLbi9HZjB0NnlBQnNGc3pRUHB0M09zTHZ3?=
 =?utf-8?B?S2wrREpFU0NkM2w5S2k3MmFsUVZuNkdnMnZKbDFIeHlud1RmaVpMWVM1cnlW?=
 =?utf-8?B?YTNpMHQrdGhsSjJjdXZPWk9PY05jTWhiSDdiUFhScXZmSlJQeFc0Slc3RHFo?=
 =?utf-8?B?NTdIVHJmaXkxTkk1WVRPK2V3ZXdmdzhwT3pJT1lFcHoyVmNCZjJ1TmZadFdw?=
 =?utf-8?B?dkx4NFVuODBEbDJQelBhbEJMa2tCUDlySWdQckUvNlVyNDRjaEwwUEt2K3oy?=
 =?utf-8?B?OThvR0lOTGV3VmFyR2sxczJSandZaUhYOTcxczVRb2k4VVRYR3BVbkY5aWV6?=
 =?utf-8?B?aWRuVWFNT1lmTTJKYVd5VlV4N3NWSFhjMkpDN0c2MDdtVDdmcnRrN0hiK1kz?=
 =?utf-8?B?ekFOZ3FucHZCcjh3ZkVXNDc0WjkvYThwelFNOUdIbEkyWWFJOERkZFgzNy9t?=
 =?utf-8?B?SXhLb1c4eXp4dXRENjdCLzlKNnl3RjVaeGIrUTcwaUhpMUNMTElBOWpzV1ph?=
 =?utf-8?B?YUMwZFNpajNJdWJ2THJBdE5qcWRGRC9IbVVpQmloMjFocWs4b0V6ZnUvTlky?=
 =?utf-8?B?TjV2QTNZMWxoWVBjMlR2c2t6N05LUzc0ZklUS3lNUFBFVzhJaUR0ZzIvWTJw?=
 =?utf-8?B?Mlg0eHYvS0NkQzBHWHFla2Jqc0I4NE0vY2FUUDhSemoxR1hLM1YrOVhjS2dI?=
 =?utf-8?B?NWNjVW9RNE1JR0hMUVZUd1g2K3hBdkN0WmNudDF1TzgvM1ZmYml2aFRJQlJz?=
 =?utf-8?B?Rlc0c0YxdjVuaXN3V2xHSU14dG9sL3BzYUszWkQxT0hzWjRsRmNjdVdBblJm?=
 =?utf-8?B?aFFWT0RPd2k4bWdWbnkrRThTUVFhQzR2b0VadHBsTzNoYnEyTjNXdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6fbb878-408b-4f62-e5c1-08df4ec99d17
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:06:34.2534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OqT+46greawaJOIInrnKE3Dl32ZZCRt9vLeOwneUdbqwIZ8Wl2l4rg0l6kxmJtEax3nIfQiDZbhMjAd29ce990bnYT8ycVZ6LB2QHyMFfz0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSQPR03MB8794

Hi Uwe,
    Thanks for your review.

On 2026/11/30 16:39, Uwe Kleine-König wrote:
> 
> Hello,
> 
> On Thu, Aug 27, 2026 at 08:40:11AM +0000, Xianwei Zhao via B4 Relay wrote:
>> From: Xianwei Zhao<xianwei.zhao@amlogic.com>
>>
>> Add .npwm fill the  existing entries, use it in probe, and switch the loop
>> in meson_pwm_init_clocks_meson8b() and meson_pwm_init_channels_s4() to
>> chip->npwm. No functional change.
> I'd write:
> 
> 	To prepare adding support for XYZ which doesn't have 2 but 17
> 	PWM outputs, make the various loops iterater using chip->npwm
> 	instead of the constant MESON_NUM_PWMS.
> 
> I would expect that MESON_NUM_PWMS can be dropped in this commit?
> 

I will follow your log when writing the commit message.

> Otherwise looks fine.
