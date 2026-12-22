Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939023;
	b=HhBCjk72iGURuHMmgWwjYLoO4RKOEY/of/pBFQ2O4I21XxWqRDUhWZFNAsBEKOPcuOCg
	 YfpSAUDsorm9KriLazx2kn06VUx70zHyI4M09pLP0VzZFM+jKLsDm9viwYIziJfv9tkST
	 iRvSVBP1hIrAh17m8/9MzXeChPJNzJARHAx3CL33p1i7cWnty+oG+LQcrUGJtk7iVaMt4
	 vhKhzV/iJqdujuYZxt7gfviQ6OJVJ26gqkGIpr9kk3nfJQ0PNpZ/kWG3cYL048h61yZLy
	 BSoxNzYplY46rUDmX3dVyDuvO40ygquSmGjEwwSUxkOefprdz5z2jnsdMbcyfiT8Pzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939023;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/LhZoM8/+g6k58ol9MjHOBwKJbq3g4NK3CovZqUkrDU=;
	b=YI1cxb65+tEP4i/Ib5QTxFmfgQT4w7Jlw5p7nMTcCbcFSJcar+NJpZ0hXADoieA0BJVN
	 Md7PpZYOvOQsh75qM5Pc4Z5dDyv6tsRYZkNbon6MCsEx8lcmtoagz988X6doN+0BhcQCh
	 vidh+OYtbcmhRQkuZyX+Mn5woRapddAsA6athXjVrK30Fxxa9Lxu2ykaHJ3Rbiz+wDijN
	 0JmlroWw3a46aLKmee2y20Z/szs0Wm8HqZd0V1ZNM1WSkUEYHLZUdrumYJo8RZQELL9cO
	 g+qi8fcwW46GdBECY6RZtJzgAmf6wIz+8ocJAVJ4PkrAwkNsmUWnYnun/uMvh3zDZMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=P3eJqV87;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZJ4obq55;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8225F606A333;
	Tue, 22 Dec 2026 11:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8225F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=P3eJqV87;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZJ4obq55
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9AB351805635;
	Tue, 22 Dec 2026 06:29:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=/LhZoM8/+g6k58ol9MjHOBwKJbq3g4NK3CovZqUkrDU=; b=P3eJqV8
	7uR3CEnNniys+RGYxnHx5bYUIoV0Lk6vggf0keGon1wT11mxOe92DNHfUUFr/4dt
	ffvIeEGQa3qVkZTIrWwTMVd/qqA6/Rwo9xwFg1LEPW+0tN/iaWPIRe3YEJyEmNLM
	SNpkVfRbvru6zgZy4cfVD9KtKXBhQcvrE8Bj5TiWpcg3+c3vQ/ln6n5Pjpe2NyKF
	WZi1nyTMgyJVf9QKukHnLz/IgIZCcZcOStcKUWC8PVwI+Iq0vkjzAWwd6Pc6J9xt
	t96SLJyZwfgtuXfB3XPbCFgXVsUq2QszuP/BfpAB/3tGxmuyko2+x0Dhlb5G1WWC
	zexgXHLdCCuPqAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=/LhZo
	M8/+g6k58ol9MjHOBwKJbq3g4NK3CovZqUkrDU=; b=ZJ4obq55sRx60WTxZ/FCu
	9VNxvFyGq8FfwDGve/hA+NwiESwBRAVHXFFJ7Zj1ueT7iiMJmhK3Q3ifQjJRJt82
	hm6palHHqs2pDE+ZsN67kHoFXv9KhLLF62MKEgBK+Tcbde7I71vs8yoWqFc5LUez
	v3QNiY4c0QEefMxqYix6GHS/jpnomwiXbbgCMWH0T3MFh40BH1cqS2K6o35BzOsF
	cMBHzpWeXGmyNwCdz0pAutANGDVq4EntZDfE1P2/vs2LKcN3J2XLOcL0zwHfsqSm
	g2x5ZO1EIvLvnrML3TFzVaCtnfzA++bLWuvPBYIdWUT1dlRlpUhJPdlKJpe0pjvC
	g==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010032.outbound.protection.outlook.com [52.101.56.32])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmftgub8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 06:29:55 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LlXgfL6D9j3H59mpygz4A2e+O2ecnQdzfZ8xfefvx8N6dlZWmjv3NMZ23zZvZkvi1Cac4wiiJOuMibNVfGHogBjY0v4DMpWZb0S9xlnyIhVlgwE7dWTIesPQBZbhQSofYXbW0LOqHhkcuHveH4LxAPe6Z19/plk7sVx8HY6Z7R4RsG4MtDTQgBBEblBQA+dFdT4i+yHDeSnRgL33DYJZ+M5oMelSkGabrhMMgIjRH3cZkMg5SilzsItTxy7DQ31vKml7u4d2QYeXDcaGquOdr05v32Fnb5vJUOM8bqkFgJZB6sR/fnvGVhBXo5PdS3Pt+POHug1fnBpxT6kHaULCDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/LhZoM8/+g6k58ol9MjHOBwKJbq3g4NK3CovZqUkrDU=;
 b=yC9n/b7zi/vjM1lIK826pZnc7X0EMrnqWsR2+QkvZZRpPr5GLkRMIR/oTz8ZejqOjJlkDTJ7X2OQ8juuplVsmxu2/H25QIFBIGJnXZ8v2MFEeFRIdzL4QDoYSK1HHTHquGzwY8WXD2MxI+68pMdlEhyW+FZheyeSDLKCPLYYza5yvUOffPFrYBWCtLFo+p2aCl+6TghI6voMmCXJVO0bPHppUpfqjdLvQfqAF58Lz3eQiXyGWZB7G7+cam4KK5MsffO05+rKCKutO24ZC/sSxBZBQKsJCuUIHYx0lTwPQb3K0a/czOZ7Wt3rq3bwXdDZlw4c3fLK7Oc10hbvlO8k4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MN2PR03MB5007.namprd03.prod.outlook.com (2603:10b6:208:1b1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:29:53 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:29:53 +0000
Date: Tue, 22 Dec 2026 11:29:48 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: =?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?= <alvin.sipraga@analog.com>
Cc: =?UTF-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        =?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?= <alvin@pqrs.dk>,
        Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic chip lock
Message-ID: <20261222112948.6c17b7e61b1a7e5d@analog.com>
In-Reply-To: <20261222102110.8835455028174b23@analog.com>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261220115059.b3ca24f37e62f09c@analog.com>
 <ayjVtBhhDXiFiv4e@monoceros>
 <ayj_bRarMD-CXFA7@analog.com>
 <20261222102110.8835455028174b23@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0029.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::16) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MN2PR03MB5007:EE_
X-MS-Office365-Filtering-Correlation-Id: 357c5b67-5f52-42aa-47c1-08df601ee5ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|10070799003|1800799024|376014|56012099006|11063799006|5023799004|4143699003|261009223027099003|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022113327099003|261026130827099003|261022105027099003|261022115727099003|261021135927099003|261021123027099003|261022075727099003|261021121427099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	09TL0N4U8K017zyDKlEdXECxXZ7clrBI58/g8RLRUNAtGpPfFAR5a5EsWnkCqXwQoxVFOrQ9nkbFOJpbZfKnOhqx418pjjlzXOkPpp5yWTjyrGoehfU0xkIq7fSxqketULegU3gPJX0+2NtDmYpQXvvoXjipuwE4NRYzCB+IpT5lB/3vxvPJAgdyDG81nfSxk392jDJRBV9SuUY5UFH7c2lziZkhloPCCnA8ATv9XbomiH8QlWsNLys7OLvHGosc6AP3uGvvSMJg9dqHWqkJUmuhuXWaw9V7PTKguScwR1c0HL73FTQ6Jf6/rdS3NYt987AoM6DupY6dAmo7/uVNBoTWtCXRV0U8GxleQTJNoVajgpdHUbLEJ+qkdH7pyHGYXG+zgmBNOU1iXwfLDlJUXf918TgjEKNNkN6ztbNQaDW+5KQyOoikQ51yiWhcCn4uoS0CY3tu3UZ5h6Kg/CWzpI0tt8I+oUD7raRBHPJIwEBBmvyMObHuYTZ464GEAVwAW7eh6o//39dEPiVFmLJ7+Wsl7/q0AF9yWwH2JY7G+aizZMboX5F2Ztw6TdZ4ZLntEhanLOfeP3htr5PKIo6kMHPh8qOqu276Em7zmbkpWNJhQ5AtbRTJYYuNVrVIZsm6
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(10070799003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022113327099003)(261026130827099003)(261022105027099003)(261022115727099003)(261021135927099003)(261021123027099003)(261022075727099003)(261021121427099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ejlXYW9IakJzNnVzNmd1SmdISmRoQ3JteENrRlY3Tkd4bGl3aDRncGpzUkZH?=
 =?utf-8?B?YkNIY3RJbVpodlBqc3JRZGNzYndsTGpZMUxqWFZQek1PWjVVV3FVTFF0anBW?=
 =?utf-8?B?VHBQcW5aNmM4UFRZMk54M3RvK3RxRkgzbk8yWCtCV2lTRTNzcG82MHhUWjlI?=
 =?utf-8?B?SG93b3BTYmVPcFBwVE5aSW9QNFFpZ2lsdE5Sb04rZUFsMDM5QnVFYTdNKy94?=
 =?utf-8?B?MHorNWN1cy82eUw0SEIrS0VtaCt4S3hOVytERURlV1d3Mk1oSDhTSEZCQkVH?=
 =?utf-8?B?bXRjaWc5dSsrWnVOcmY1MTVvcXJXYjNQbkR5ODlyTDVtQVd3S0xVM25ZaGk2?=
 =?utf-8?B?d0RpeitLNTlGOFVmUTRGR040cHJIR0hKUEhyd0FLRzVKWm15M1MzSThHRU9h?=
 =?utf-8?B?QWVRcXQzenhuOVdlekNCaDRVYVlCTUZoWHpFbE8zdjhsSnRBVEhWL3dZMXVI?=
 =?utf-8?B?cTQwbmZKY3FmSnlyay9DNUMzRjd0cVJCOVBwZ2U5WnNaNEErQjBHT2dMUnhn?=
 =?utf-8?B?aW1EY1p1REZBbnJkTklHK29Gd2hkV3ZQZnc4OFNLNUt4VkJYNVlwN0t6YXlV?=
 =?utf-8?B?Q0h0dlR1UkZKTjM0cUdRWlRyUkFlTklmRGxhUlloSDVzUEZvblFnZEJ0THZv?=
 =?utf-8?B?bnU5SExoWlJHcWtkNmJpYlp2T3FmTFNlbXo0SG9zVzI1d0ZRQTQySVN6TG8y?=
 =?utf-8?B?R3dsZFNMeEo0YnN2QW9Nbk41VldFaGgxNHJqaFAvWmlwMUhzZ0haMzZoQm8v?=
 =?utf-8?B?RnBRSkZmNWl2U0hkQlkxMWRteXRLa0FMdHFwWk5NakxwOSs0UVhPeW1nZy9y?=
 =?utf-8?B?Q2ZKRFlkdUpXcWphNXhEU1JBSFI0bVNzbmZlSGpVdWlPek5RTUhJbVVsa09y?=
 =?utf-8?B?eGJIK0RmR0hTS2xIM2l3WVl5UGNmVW83UTdyUmZkYmw0UGVCRWU3Q1I1OGFx?=
 =?utf-8?B?Z3VMYWR4cFVMdDJIQ3JVNi9TY0Rxd2hWYlpRa080c3Z6bS9NejdPS09YTlRw?=
 =?utf-8?B?QW9zeU5SRHozVkZhZEdmdFFCelAxc3FmMHdnUzd3Y1h6QzB3YUZUZXZNRXZz?=
 =?utf-8?B?TGUzazc4QjJtVUNlSGptWDd3dUE0dHpUcmcybm9MTUtIbXRmODBVRnhaOFY4?=
 =?utf-8?B?SHhnWTJnVFIxdURpNkhMR2xGbi9HSDVkUjJKbEdqOGlLZVNnVGVWR0duaWMv?=
 =?utf-8?B?RXVDQjhQWmJkdzY4YmxWSEFrRnA4TDVaRE41dyt4aHlGeXRURXg1Z2U0MlFx?=
 =?utf-8?B?RVZWRjRCYkpOU3RSSGU5K0RkaVpONXNhQkRTRC9qK3lSTUpNQWdqdkEvVlJr?=
 =?utf-8?B?K0Y2aTRPa0E0YTVNUC9sUDdjMEtjVkhFUmwvUGYycGRodmM5cm00YnVHVlFh?=
 =?utf-8?B?RFBCVGRwR2tSVXBwbHYrWVFqTG9jQ0kvR2tNZUlhcmhxcXhNRTZWU2dEd0oz?=
 =?utf-8?B?LzNXUzlUS0M2ZVk0MlRocUZQOXBHV2JtQ0V2Zk5SMytIblhPNGdYdFhxa09k?=
 =?utf-8?B?S2gxRXdpbjNHRjUvcFpvRFJoSkQzeFA1OEltTTZaMGtESnF6OFJPS2hCMEFN?=
 =?utf-8?B?dlc5OGd2bndweEZxVFB3S2FIMDU3VFo2NUtHWjhZaEVBakcyQnZmSjRPYXFm?=
 =?utf-8?B?VnFJU3l6ZlpMTDVaNFBaYTZBditnK0hTMzhtMm40UzZSVDlJWjZKdDRoVlpS?=
 =?utf-8?B?RkZ3YWNxQnp1eE5McnBZRXZzY3IxRlZiNThBaCt0c0R2aW1PWmVCdE1pZi9y?=
 =?utf-8?B?NlJGaTZEZFdyd2xBck5QNCt3UWc5N3JBV2FJazgyTnhRZ1VuM205UGc0Mm50?=
 =?utf-8?B?S253ZFFOSlh5WWpVeW1IMWNUbzBEK3lTUkdZd1JwUnhkR1BaVTExTDNrNHVH?=
 =?utf-8?B?bjNwK3VvT3p4eHVvNEZiVElLZ2I0TktRdmJIZGErK1F0aC91MnJBVE5Gc0tU?=
 =?utf-8?B?TzZHZllTUWhlSHpLT0pWbmhjUmQ5TVV3NEFpaXdHWmdtZWpMMXhVN1oxZWJk?=
 =?utf-8?B?VVVSeEo1SjV0R2o2eE1hTUpzQVY5d2hTWjJwUC95SzMwa29QUlEzeTRXMGpm?=
 =?utf-8?B?b1U0aldMZWplWGVQK2I1QXk0MGdUNkNqaW9UdXZwb09JWHdPU0kyOENTa2Vy?=
 =?utf-8?B?NWQzb2lXVXBMbzlsdHZaSEFuMnlCS3R0YWdqR1YxSGVYY1RuRDhESW92aFhT?=
 =?utf-8?B?OHRuWXZsZlI5OU5SaytaQmdsVHpWQnRsMzRMYXdaZmppQUtmdFd1LzJWOStB?=
 =?utf-8?B?aFBad0trQWIxTW8vbVdBajhMaDRVNnZoZ1BwUU41QXBxdHRtNjZhRUU5dloz?=
 =?utf-8?B?UGxQWHlmNXJRditpcDZQZUZxTmYwT1lobUdFMHJOR0VYYWF0UnNyZVJDbmxq?=
 =?utf-8?Q?MnKYfxhbjF+Xkr9GOP9oQzNxxu0+ykwUQJWG580PsnPMo?=
X-MS-Exchange-AntiSpam-MessageData-1: N9bgIg8xKk8cYA==
X-Exchange-RoutingPolicyChecked:
	LlHScKtq4GNmtyt8O0M1Ql4am3g6JHfA6NS8C+qIYNsZigf8MYrWoLfwUZJtO0ah6t1X+heThGgkv/FBWgP4X33Gj+Jt4jA5TJf5ksjXWLpERuR7jPWAO0Q5SvqhcWUc+wiRFVOsuR4rBxdAZmaCec4OuEzZ25mAdtxmBiCgYBFHjHMKE4nvgUhaxCOwxi5mGblGwjjlM+oARlaetmmRLZ8RbJCPzpg6f8ciGCEh6v5eZYbYyXveoYKz2sf3YKv7yPDdHEjIBxljquHdsG07XhMjxtxX9eFVK19zcj7Fq84KkwLrchM61WOs/wvvAFrgqWeFquelUElKsryHJxRO0g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 357c5b67-5f52-42aa-47c1-08df601ee5ba
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:29:53.3077
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i22e9QuJq0yRx3CHWcZAn5RljWl6NJcsHNbH3BKR2S3/bnd/79STu9cTrk22ifBYnkWg8YgVpQBOgiKDO4kG7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB5007
X-Authority-Analysis: v=2.4 cv=BvAIUoX5 c=1 sm=1 tr=0 ts=6b2a5f33 cx=c_pps
 a=JAdTqqN4+A8LnUbrk8iLvA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=pGLkceISAAAA:8 a=0q3KURju5WadipsbissA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyOSBTYWx0ZWRfX8wzG0q4KMgZx
 7UjNzsFkGc3Ze6zdQz0z23wbH8RxccGaqoh3/9RLijECJfZ3fwiuLr8FULNLj/ZBekJ0VbzYrIN
 tP7FU5d443KxPwRYmxDpjN17D4FuCasstfJDnKrYVykuf5euJYX7gAC4AsnbqfKmrtkKm76jCh/
 47JpUsxK+baighphultgmOK+tb/TqbxDfuR5h4CpTIgIFW19R3fk0hDrRn6IPAkD+wmDk4rT/KF
 iaDDSHvy5szN1hpBvNi6lW14DPKSZquELo2mr5NaIZlTmYRENyUl4AjQieOHWBCw36RfyXGfY6v
 fXLyl4tDyuAjLkz35WuRw12zH9fdtaWPcvvsJpWceIy550JlwUPp7xVlce7VFV7GNe+K8jtH0h0
 DkBGSnUvbYVBVOnUi0/yJwAEhbTb5GzjUwT2ndIbcV6Ctpr86Fw/Z+BiDxMhYmePklmK9r5W95E
 Iuu/PCtTdPlfbDIu5Ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyOSBTYWx0ZWRfXzRPZqDwHbRU4
 njRCHG1j9TSjw+9PgqZKwo2MPPTV4OCMFZN+dvQ4jR9NkDIW4uH8+xubB2maTJkLDhIngCp0iUj
 sTYvDed+YLDnLNHrKcJ0CCL208zHcFQmSynYjCHW6ecPvBj1W3zI
X-Proofpoint-GUID: Pk_ZS7qc7Ay28nvZIft-L6IL3KD5sTVi
X-Proofpoint-ORIG-GUID: Pk_ZS7qc7Ay28nvZIft-L6IL3KD5sTVi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 impostorscore=0 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220029

On Tue, 22 Dec 2026 10:21:10 +0000, Nuno Sá wrote:
> On Mon, 21 Dec 2026 13:00:57 +0100, Alvin Šipraga wrote:
> > Hi Uwe,
> >
> > On Mon, Dec 21, 2026 at 08:41:39AM +0100, Uwe Kleine-König wrote:
> > > Hello,
> > > 
> > > On Sun, Dec 20, 2026 at 11:50:59AM +0000, Nuno Sá wrote:
> > > > On Fri, 18 Dec 2026 16:00:21 +0100, Alvin Šipraga wrote:
> > > > > PWM chips' .ops calls are serialized through a per-chip lock in the
> > > > > core. If the chip advertises pwm_chip::atomic = true, an atomic_lock of
> > > > > type spinlock_t is used. These locks were introduced in the blamed
> > > > > commit below.
> > > > >
> > > > > pwm_apply_atomic() may be called from any context, including hardirq.
> > > > > Indeed, of the few users of this API, pwm-ir-tx does exactly that: it
> > > > > calls pwm_apply_atomic() from a hrtimer callback which - on
> > > > > non-PREEMPT_RT kernels - runs in hardirq context.
> > > > >
> > > > > pwm_apply_might_sleep() is basically the same function, except that it's
> > > > > not allowed to be called in atomic context and contains a might_sleep().
> > > > > Internally, both can call ops->apply(), wrapped with the equivalent of a
> > > > > spin_lock(&chip->atomic_lock).
> > > > >
> > > > > This situation can lead to a deadlock. Consider an atomic PWM chip with
> > > > > two channels, one consumed by a user (P) in process context, and the
> > > > > other by a user (Q) in hardirq context (like pwm-ir-tx):
> > > > >
> > > > >   (P) pwm_apply_might_sleep()
> > > > >   (P)   spin_lock(&chip->atomic_lock);
> > > > >         // IRQ fires for (Q) on the same CPU
> > > > >   (Q)     pwm_apply_atomic()
> > > > >   (Q)       spin_lock(&chip->atomic_lock); // deadlock
> > > > >
> > > > > The problem is that (P)'s spin_lock() didn't disable interrupts, so it
> > > > > got interrupted by (Q).
> > > > >
> > > > > There are other APIs besides pwm_apply_*() which lock in the same way,
> > > > > and for which the above scenario can be rephrased.
> > > > >
> > > > > With a synthetic reproducer in QEMU, lockdep rightly complains with:
> > > > >
> > > > >   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
> > > > >   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
> > > > >   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atomic+0x35/0xb0
> > > > >   ...
> > > > >   locks held by pwm-dl/0/64: 1, on CPU#0:
> > > > >    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_might_sleep+0x46/0xb0
> > > 
> > > When you write about a synthetic reproducer, does that mean that you
> > > found the problem using some static checker or AI, or did that hit you
> > > "in real life"?
> >
> > I didn't hit the deadlock in "real life", but I stumbled on it due to
> > some related work. I am working on an RFC to deal with a pattern found
> > in some subsystems:
> >
> >   if (provider->atomic)
> >     spin_lock_init(&provider->spinlock);
> >   else
> >     mutex_init(&provider->mutex);
> >
> >   /* ... */
> >
> >   if (provider->atomic)
> >     spin_lock_irqsave(&provider->spinlock);
> >   else
> >     mutex_lock(&provider->mutex);
> >
> > ... by trying to collapsing it to a single object/lock like:
> >
> >   dynlock_init(&provider->dynlock, DYNLOCK_SPINLOCK / DYNLOCK_MUTEX);
> >   dynlock_acquire/release(&provider->dynlock).
> >
> > Why: because I found myself repeating the pattern in some other work for
> > the reset controller subsystem, see [1].
> >
> > [1] https://lore.kernel.org/all/atcf1PFVcn5pdsVO@analog.com/
> >
> > So as part of the RFC I thought I should show how the conversion looks
> > for existing cases: regmap, pmdomain, and PWM too.
> >
> > And when I got around to PWM, I noticed it's not using _irqsave, which
> > seemed a bit weird given the pwm_apply_atomic() API. I used AI to check
> > if there are any truly atomic users though, which found the pwm-ir-tx
> > driver as a relevant example. But the patch, blurb, and its provenance
> > are human :)
> >
> > I figured it's worth sending a patch outside the RFC because it seems
> > like a genuine fix. The reproducer was AI generated so that I could
> > convince myself that the problem is real, in leiu of real hardware. I've
> > attached it here if you're interested but it's nothing special.
> >
> > I didn't cc: stable here because I'm not entirely convinced that this is
> > an issue in any real setups right now. At least when I grepped the
> > mainline devicetrees for pwm-ir-tx compatible, I didn't see any
> > concurrent in-kernel users of a neighbouring channel on the same PWM
> > chip. But with the sysfs interface I suppose it's still possible.
> >
> > > 
> > > > > Fix this by using the spin_lock_irqsave() variant instead. While it can
> > > > > arguably lead to longer irqsoff periods triggered from process context,
> > > > > the underlying PWM chip is atomic anyway, so it should be relatively
> > > > > brisk in its ->apply() op and the impact should be quite minimal.
> > > > >
> > > > > On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
> > > > > doesn't disable interrupts there (it's exactly the same as spin_lock()).
> > > 
> > > So on PREEMPT_RT there is no issue, or on PREEMPT_RT this patch doesn't
> > > help? I think it's the former, right?
> >
> > Yeah, I didn't want to get into the weeds on the details here because
> > the patch blurb was already getting quite long, but...
> >
> > On PREEMPT_RT it is - at least in theory - en even bigger issue if
> > pwm_apply_atomic() is called in hardirq context: not only does regular
> > spinlock_t sleep, so you have to use a raw spinlock, but the requirement
> > trickles down to the PWM chip drivers too (i.e. they also need raw
> > spinlocks). And I can see at least two atomic PWM chip examples using
> > normal spinlock_t: pwm-gpio.c and pwm-atmel-tcb.c.
> >
> > In practice I think it's fine though. Most hardirq stuff is threaded on
> > PREEMPT_RT anyway. And looking at the users of pwm_apply_atomic()
> > in-tree, I think it's not an issue in practice:
> >
> > (1) For pwm-ir-tx: It's using an hrtimer, which on PREEMPT_RT doesn't
> > normally run in hardirq context. See:
> >
> > static void __hrtimer_setup(struct hrtimer *timer, enum hrtimer_restart (*fn)(struct hrtimer *),
> > 			    clockid_t clock_id, enum hrtimer_mode mode)
> > {
> > 	bool softtimer = !!(mode & HRTIMER_MODE_SOFT);
> > 	struct hrtimer_cpu_base *cpu_base;
> > 	int base;
> >
> > 	/*
> > 	 * On PREEMPT_RT enabled kernels hrtimers which are not explicitly
> > 	 * marked for hard interrupt expiry mode are moved into soft
> > 	 * interrupt context for latency reasons and because the callbacks
> > 	 * can invoke functions which might sleep on RT, e.g. spin_lock().
> > 	 */
> > 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !(mode & HRTIMER_MODE_HARD))
> > 		softtimer = true;
> >
> > 	...
> > }
> >
> > But if you have an hrtimer with HRTIMER_MODE_HARD then it will still run
> > in hardirq on PREEMPT_RT. That not the case for pwm-ir-tx though.
> >
> > (2) For pwm-clk: It calls into pwm_apply_atomic() from its clk
> > .enable/disable ops, which the clk API also says have to be atomic. But
> > even the clk core uses a regular spinlock_t here:
> >
> > static DEFINE_SPINLOCK(enable_lock);
> >
> > So if we were in hardirq context on PREEMPT_RT, calling
> > pwm_apply_atomic() with a regular spinlock_t through the pwm-clk driver,
> > then the first offender would actually be the clk API not using a raw
> > spinlock, not PWM. So I think we are fine.
> >
> > Suffice to say, unless there's a genuine usecase for using PWM in
> > hardirq on PREEMPT_RT, the issue doesn't exist. And if there is, then
> > the PWM driver API has to require all atomic PWM chips to use raw
> > spinlocks too, and so does the PWM core. Which seems like something that
> > can be done if and when it is actually needed.
> >
> > > 
> > > > > Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
> > > > > Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
> > > > > ---
> > > > 
> > > > IIRC, we should have ways to see if we're already in IRQ (or user) context so we
> > > > could, in theory, decide what API to use based on that. But likely not
> > > > worth the trouble. So...
> > > 
> > > I think you cannot. (P) above runs in user context and so would choose
> > > the non-irqsave variant yielding exactly the deadlock this patch should
> > > fix.
> >
> > Right, and I think it is also frowned upon to do stuff like that, here's
> > an example from Linus [2]:
> >
> > [2] https://lore.kernel.org/lkml/CAHk-=wht7kAeyR5xEW2ORj7m0hibVxZ3t+2ie8vNHLQfdbN2_g@mail.gmail.com/
>
> Nice reading. Actually there was some nice debate and Linus even states
> that using this kind of checks in core code makes sense. Still does not
> apply here :)
>
> And by looking at this more carefully I'm actually not 100% convinced on
> what we're doing (I'll reply on the patch again).

Forget it! Was just overthinking :)

- Nuno Sá

>
> - Nuno Sá
>
> >
> > Kind regards,
> > Alvin

