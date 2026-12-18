Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606095;
	b=r8mBiww0r3MgHwkcwun7FNjWT66K4I42Yg5pWQDASuwigUj0TyAtmLOLUQwCCf2sB+PE
	 tPUsbeghykXF8Rvg+/Qd1RrqsINUAe4ezcbGh8Q8GNn/2g41d5lqaQvm2XJ6ndeQzV2MB
	 myNgZCl9RxOMsiYhPQgAkKkuG0/FyQ1hE1ljrpJfRNZIDWMJE6dtpy5V1RT0prUk+KlOP
	 VlvlzLmbCCSvDqx+ouK1FopbHF5dM17GANEJcNF2eZJablmdWemF0ARVXW+lP4mgnZa8O
	 bSq5tKgo7XfeLQWlj0BOuCyl/k16JCITX6WaRq9gId6rmP2H+wGteLOMXt7Bijyw6RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606095;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+OHGL24OckWPtRXdvMyOzI9Ul5TTHqzotiW849yC74c=;
	b=WVvIy2nYuKLNfAPsxmfNIqPUJLxWEcHKh7lkicIbxCQwFAq8nrb1Vd4W92Jd/nTPZPgw
	 PjI0exOn7X+YZS0QHmH+kL1m8equJcxOQwQt/Pp+rRuK/lm/XyGcYLpq/OUIMQkjs5Ecv
	 ljDi/V2O75L4Nfvr0Ja5XU9k/dToO6kcusUp3KdnrdiICvHwMM74cez6B4OgMYePYJ26T
	 rYeoQehGMfXEpx2cUIOsJx9xghy9wvR4RAqnqwqa1U5FCSNjHsmAfRhrakShjFI/FUeEh
	 9YoZccpoR+bT6dTVnbJqnOmiQIGZ9OySrfv1EJx4P3+F0SDxiuX6B7jWWkNNMOVjqbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="RRCGcBc/";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SRSbSuf2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A360606A32D;
	Fri, 18 Dec 2026 15:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A360606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RRCGcBc/;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SRSbSuf2
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEdT47202074;
	Fri, 18 Dec 2026 10:01:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=+OHGL24OckWPtRXd
	vMyOzI9Ul5TTHqzotiW849yC74c=; b=RRCGcBc/xWJt8LduKxdLb7EutKvaXhma
	V3uz3r3Cvj7AoaFtdA+rEWHrrmti5rNe5RHczxQOV7fkUtCIPrEho/SdmgLnHia3
	4KZDEoMEy9YT2AEvta8liOBNP310yn4Y/I4WNp06O5hHM/ijLasrQgmwaZqSeH8E
	Zf01Anzmv2FBJtrRvOtpNb1fTQy8s4Kn9+gX7wIfE89ZrfeexQc8vjrLFTsqyXOQ
	iy63QvxB36A8yQKoCsCxayVnM1K2hEfiAxWy+APlXwSDEDwEZoyXNEZlkrcrDcRG
	qY/C2wg0dOHBXbMTl60KZkzYAghiK8Tj4oiWIquQxcf8F6Tdm/smRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=+OHGL24OckWPtRXdvMyOzI9Ul5T
	THqzotiW849yC74c=; b=SRSbSuf2EJfqqPon5BIjW4n0TrT6JAdYEzU8uRaejrB
	ac1fGXH3EqScKyOdsdaQ74alJTf2XK2NXrbKHqFpHzsaldRR63Ap8K4UiNRknjVQ
	HgDl2MOqTpObwClhpec9ZWGonafEGirP4iC7uKscMfJ0Aiot8SVKVOmaeKs9+RPY
	BZ1XoOqMQKyc4hhXwYPK5tYTRfHoOG8tcYwdWGz/3M0TPZyATVBuS0cUrYDZeTxq
	OyDgiAvruK1+hqcH7rxdle6Y/iRQeCNyvCP92HyoqqwCDZhEMJ/jJk7qaIvACk2U
	VQENLbuThvjGl087Hvh9SGXALBm9lSCdU4Hfaeo0YtA==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010052.outbound.protection.outlook.com [52.101.85.52])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jmdgn77q8-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:01:00 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oUmm7bprmWbmvDAVDjSMQs8PlnQG/CUD+c/B5YAgTvdNo54J0Ia5R5nZfwbwZkSrd92s4tHh3m8ghIpNp1ri+WWAKWAHUGQPMHXLmSgrbsLVbV9M8b6xq6NJcirg0CVinvkWGKViMpOlg54zmRPxcERTuQtVuYvmovEPl8rNpCpYfN0qAxHUivkQ+KslpJDXKqYGRj4FAx3eI5c5M5n9cEwBdhEVXETMDSea50rHWs530tubAENO+qM+pVWE+tM+bkbEbGrOkEqEM5FKdP48eJIe7P8pDdzEgc2J1A6NfFXkZD+SUVnnuB1eo1oEkerCC7uWiUhQVlKPkNnt5VV4Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+OHGL24OckWPtRXdvMyOzI9Ul5TTHqzotiW849yC74c=;
 b=gddm+Hs9RUKWU4Ik2XeCg2F2e9O0JxgxLJ/cOOuq20XMLtC8iNUBjqT3tywW3R+HVqkmJXP3d4hBc/xKmzsUXLgZf7monVurlmF1kfNLQLxi9feglDJZ2fNfxhbmS7kOcCxXq26kEmwiC1jFzvS33WjlnuHRW5+WUohq7/K8M6f3dUvbkIZvA3JP4ydr/kvi8dKogeNX+FNi1Hw0rVYBJHCkfR4hf7XAKo62vAzlFP9lfasF0SbXYBcOStRhlHm90scjUxpX4zen3K1jFiogLwtt/Ij8DEz/CQYkI9rBjJHJXhvSGgTu4udcpBoPIjkpy7GyVfuR0dmwIEgdfkeJjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from DM4PR03MB5981.namprd03.prod.outlook.com (2603:10b6:5:388::24)
 by BN9PR03MB6153.namprd03.prod.outlook.com (2603:10b6:408:11e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 15:00:40 +0000
Received: from DM4PR03MB5981.namprd03.prod.outlook.com
 ([fe80::7af0:3071:4d42:63ed]) by DM4PR03MB5981.namprd03.prod.outlook.com
 ([fe80::7af0:3071:4d42:63ed%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 15:00:39 +0000
From: =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Date: Fri, 18 Dec 2026 16:00:21 +0100
Subject: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSQ6DMAxA0asgr7FEIqiAq1QsgusWIzHFYZAQd
 29Kl2/x/wnKXlihTk7wvInKNEaYNAHq3PhhlFc02Mw+jDUlzvuALkyDEIpf1G2MeWULyslVbZF
 BDGfPbznu6bP5W9e2Zwq/E1zXFw2giQh2AAAA
X-Change-ID: 20261218-pwm-atomic-irqsave-4925c4ca9b50
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin@pqrs.dk>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: AS4P251CA0005.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d2::10) To DM4PR03MB5981.namprd03.prod.outlook.com
 (2603:10b6:5:388::24)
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
X-MS-TrafficTypeDiagnostic: DM4PR03MB5981:EE_|BN9PR03MB6153:EE_
X-MS-Office365-Filtering-Correlation-Id: aa15587e-fa8e-4387-a244-08df5d17ae13
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|11063799006|10067099003|261009223027099003|56012099006|261021135927099003|261026130827099003|261021123027099003|261021130227099003|261022075727099003|261021121427099003|261022105027099003|261022115727099003|261022113327099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
 VU9XGvOyijbgiJmR12Wq9PyDYxTe8WcuK1QAnieJSdJFl1QQSasTU1QpTL951zutwGjneS7Ht0zzJtGYSqFnSQgqyWgwNpcbod8XrkAQXWx6z19uJJ/g8SsqSGNJQqdpdATK7H8HLLk1KC+a9lNLMY7oNZvAyHtZ9EM/kRD7gZM4x2fRMqi/SdiRyeBADjPILbUgqvq89gds+RKqN7FfL22glnMWhkBLW3kcTdTPIWdWKQKc1yNseeCz3GZA5VyVrpDOx6S1q2PgrykBkwyTd0rYhbl4PeH76Wg/pJELCFciuxW45W//HdAu/c7/r7zjF1WMaXyE6zAXJSRoEcV1ZUbARC+lomlpsnFQsZNKfDMVzrOpRE8ssXHct2rXiLYoRhO65M7xI5pCRrVDgpWV/HSz0R/Ag1c8Xu7mbO1bJm/O6MlMvlw80+EEwWxrYRfU4f9MRTX0KRLlkO2K7RC/A5yEkksXBEVHYfkyeg/MTFtC0LniGmBc8dpxDYrwebLZ3Uf9Lqb0tTyLK2Udi+wv8Kwvm3qQkFeq2UYmpsOLxFl6tNIs+VIHRQUsZtDAUQlFJsnMf4JYmd1d72KqpCXSyH/4sZvhCx85klWeuB266UNZ4hXhd5S8BiseTLWFzexbxho2k5wA+AppyN8eioLiGS9fonRwJQx6ZW0fLWZ2640=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR03MB5981.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(11063799006)(10067099003)(261009223027099003)(56012099006)(261021135927099003)(261026130827099003)(261021123027099003)(261021130227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261022115727099003)(261022113327099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?LzBOb295VmFXK3VnVWhqZFlKYUw0WUZRSXRKNU9wUkR4bktJVTNSKytwNm5X?=
 =?utf-8?B?a25ZZnl4Y2Z3bTZDZVlTWXFXUG45NWhJRFBFRno1a3NKSW5QUXBpNFRIMUFv?=
 =?utf-8?B?R3RZMmE2TkhhT0NUaE5XTVk4TkI3dWlhcjBFNTdQNGk3eUVFQzB0K0RnWGh4?=
 =?utf-8?B?NXVMK1lPQi9VbTRvZjhpaW1UVlBhRjdvMFJISW9GelArTi8xSXdrbnpRdjQ1?=
 =?utf-8?B?NElpMkUzNG5SOHFlamlhNnUwRmR1Z0V6VlYxU1JVVnEyd0NlYzU4cG5KM3l4?=
 =?utf-8?B?Sm1iR1liSG1FMGZKUnVlZVkrODJxYVJZaHlLYm5tY09xYkh5dWp5Z2NsTW10?=
 =?utf-8?B?WFJ2dlN5bll3OGN3N1lMQUNFektCMGFhV3FLM1dudjRpU1FMTTBxamlzTnh6?=
 =?utf-8?B?eERWL0REZ2NEZlhPSlhCWEpJWlNIZU1iZU82UEFKUzRRYjFCOCtqTWxNbHJu?=
 =?utf-8?B?am9aZjZaRTM0TEtyN1ZLWC82UVlkWm40MG03L3lKWWYxY1R2dWI0T1ZLaVdH?=
 =?utf-8?B?REczbyszcXBzcGlzWFBLOHd4K3J3WjJJakxWZzRrM2NRVWU4MkI2WU1yK1JR?=
 =?utf-8?B?WjlVWlpPZENJbSs5YzQvTFBmejdIRzQzWVpmYjhFQmxyWDBHTmJSbW5vcEto?=
 =?utf-8?B?VHlxRTBNeTR3TUxaaGpxOEpjVWVycjB4WTQrTmVNQmN4MVBXS1BGWWZjTGRO?=
 =?utf-8?B?N1o2M2JXWGtHcUIyQThRS09ZUk9zR2RoNjZ5VlNCQ3pDcDFZSlFvVlJzNXNU?=
 =?utf-8?B?dXJJV1llR2tIb2dPQ1pENjZ6ZnREVEV5YjRZaU1WTU0xbTZzU3UrQ2VmY25S?=
 =?utf-8?B?amhiTEoyRlQ0YkY1cUgrTm03YVV2L2dFOHRUM3JBb1VPdmpUMklhUlZMQmQy?=
 =?utf-8?B?TC9MMU53aW8yR0dxNklPSkZxL0plT1lQaFI0dUU1NU1QZUFPVXdmTUN4UWcr?=
 =?utf-8?B?R1JBNVhlaUk1MCtzNnkrOWE2YXlkYlFGL0dnaFBHSnRSRFgwYnREa1drTGN4?=
 =?utf-8?B?MmpobFB6MTA5THdWajRlb3VsZ2pEUlVpdXdteGhVemNIWHNPUytNdnpDdmlU?=
 =?utf-8?B?cHpUZHBBNFZmNU93Q29jV1JOdHo5VlJMUVRrOUszTEFYNFNSZWY0a0o3cDlK?=
 =?utf-8?B?RjhYTVhjUmp2WGU3bVpzcU9mR3kvZVNBaWRxY1E3a29rYUhZZ1RIVG1VM0tB?=
 =?utf-8?B?WEpnNFZPYzI4SkYwL2lqQjhyYVJLdUc3QUFrR3FHK212em9lN0tKVC9SQ2Fk?=
 =?utf-8?B?QkY3cE5EcmpTOVFoelhDTWN3NWhlZ2NpaTRYN0oyQWFkODBvNXdnQnZkVTVM?=
 =?utf-8?B?VmRZSndIZkg5ZlRHQXorY2txM2x1WVRncndlTmFCM21JYkdVRXREc2VDcjhX?=
 =?utf-8?B?c3dzY0dOanBOem9JT1k0N0hZSjA4TGJja2tVRm5vOER2Ym5DOVhidjZ4cmMz?=
 =?utf-8?B?TGY3eUl6MWx4QS9MUE91alowNGZKd2JSd1BBNjVXcXRoVk1PcGptRlNScDk5?=
 =?utf-8?B?MEVPbWJRcVF0L1dFZUM1c2RWaUV0N3Q2Z3dnb2Fkc0hZeGF6WmtpZlU0eWhW?=
 =?utf-8?B?T0lhbTVhVlhUNkVMcmUxR0d3L3R3cDFKMDZvdHA1bnFEUnlHNFpBN1JZbWpw?=
 =?utf-8?B?ZEJ0WDYwaGxjS1RNYUFrbnRGYU43TXY0WnZOWUxTMmlGVXZiM0RmdEJweUwr?=
 =?utf-8?B?UzZjY2lFN1d2blRzWG90ZGhHUnhSUWYzdjlhQnhiL3Q1TGtqUDR6cDdKVUkv?=
 =?utf-8?B?K0JhZHJFbWJsbVU4a2ZzNjcxQVdTWjVTWkh6L25wRlhRcFhpTWgrTld6cWRU?=
 =?utf-8?B?eUx3QVZUUFFobmhGNi9JVFNoRElXaHVzYmpRMnVFRTM1NFBLaHdUL0VmZ1Y2?=
 =?utf-8?B?U3ovblVGTE41dU80NFBiaGRzVjI2ZTZFZ1R1QjQ0UXg5QmRTUUFpdU54Yk9a?=
 =?utf-8?B?cVZ3T0xMdmY3QXlTMytreW5GaDlDYTVYMHFUR1BEUFFvQjVmekNaZmppNXFB?=
 =?utf-8?B?RGppT0ZISEJDSWthNXo2NmxWbk54L0JXbWFWSzlHZFF1dHp1WExTR2tIdmFC?=
 =?utf-8?B?WEh3b0JkQmY5d1QzVlNjY0VwQWFSNHRZYm84VFMwVGlqT3hsV1Qra1d3VUxi?=
 =?utf-8?B?S1VSbEgwd3EzdkI1V2orOWpEV3RnWFd3aE9Gc1N2d00zdUNmcnVZeExOcFNS?=
 =?utf-8?B?QUFtNnljbTYzc2E0UDdjV28zNGVaMUJrUk9sQ1FCK0N1Vkc0cjlldDFDaHpp?=
 =?utf-8?B?QW15ZFZlZE4wVFhvVkNBS1dpYXFkRXc1K0N3YXdPTEV4RWdqa0NqN210R1Iw?=
 =?utf-8?B?dlRqcW14cU9vVk1YbmVFU3BUSGJMZ3hyK3BxNWRIMFpjQjZCZXVQdz09?=
X-Exchange-RoutingPolicyChecked:
	m4G75Yi1D8QnNhUoh+mTl8ojRqUHU3PU1fNWYvTcYPfcJoO/vZS6zxxzaEPX2VxPWB0qX+30lU18IX5LqJ3RLesh90nd3FCW9Kk3ZsNgZsQu+/aBX8RsfVp93sf3e9DUitDY/ndmxTfQXJoMxvvSQ+71lL0jnNNlROkeMSIYEFr6T0GHhEhXtp0dmMOQT+sGaC1sRpFXO7qoyAGpK/jk6kzhI6RRJ5uGuk4mQQmo8to4EE7+KPv26XJsDrDMWcnXneg2Zz7VgHHTguepfmwxAiFjTeXrhxAfYavb1JKjE3HQkD7BK+e93j9+0XiihXuzz75UavwTd1sCONxBhVSINA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa15587e-fa8e-4387-a244-08df5d17ae13
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB5981.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:00:39.9020
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1T4uZxhDFTXzM7xoNPwZyiHMcG9q3z3uIw52piKlAH6tGM1+Qpp6JHW17Y8kQ80b2LGFOar66qrT5di3bIGUnS4QdY1kkgzRnd6niK88nZc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6153
X-Proofpoint-ORIG-GUID: R8pqyCc9QiBg-DaPVvGuVIYe5BnnDvcr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfX5bAdnUEDTCAz
 J0f9LNYWS+IoxWwYvCUZI+Rkz5ObMhyE/baG0tU4MRZRr4bNAyGte+rhB1yY+UOFjMhuPpgjSgV
 3vC28YfbFRln6r/o6xCfl/yE7tnwp84OJRoUoAo/5gBwgrgbwtZ5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfX/ft/8EJm96tI
 BK4AOr+n6pQ5YE6YIiQSEucNjaxHIFahHpWCxiWWJoLqXaQ8Tdzgi2L9L8ym9wLTLPGXrfo/hfC
 FESuqs3p4NYKRtRB5T5xFi4X2S2yLvFENPqgUtsJ3561tl4rXbftCPJA1NhDxCicaX4s6AjrgXW
 7VVoJSrLdfDRDfjeffvJin6oBYo731/iENyOikfcSJ1J4B9I2fTKuR0yt6PebyHVwM/rbO8cfVM
 Dgqk8dKasrc/2G6qvkaTSQAvtmJ5OJ5CKDjv2m9aJ/iX38cJBv0zw7y4LPIfP8gWUb1HA65yEax
 cAk0CrK7R8tdH49nCdrYDpGo2BZIWmarWa8zj4CU7LVu+qW0HnfnBZ2LroH/CN8wOHkx1BB8z0z
 m8715z4ECXFfiOYEWdtPe5z1dfWfUEh9dNbKbN8LbzvsnoRr4hTFPTOF4bzyBqddTqs7uZ/fWsk
 M9c8aBtwpict67lsiPg==
X-Authority-Analysis: v=2.4 cv=YMwKWhGx c=1 sm=1 tr=0 ts=6b254aac cx=c_pps
 a=F2A7jaVQFOduNxX/8CKReg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=gAnH3GRIAAAA:8 a=tYLIdw1B10Mki6-ljDoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: R8pqyCc9QiBg-DaPVvGuVIYe5BnnDvcr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 priorityscore=1501 clxscore=1011 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180059

PWM chips' .ops calls are serialized through a per-chip lock in the
core. If the chip advertises pwm_chip::atomic = true, an atomic_lock of
type spinlock_t is used. These locks were introduced in the blamed
commit below.

pwm_apply_atomic() may be called from any context, including hardirq.
Indeed, of the few users of this API, pwm-ir-tx does exactly that: it
calls pwm_apply_atomic() from a hrtimer callback which - on
non-PREEMPT_RT kernels - runs in hardirq context.

pwm_apply_might_sleep() is basically the same function, except that it's
not allowed to be called in atomic context and contains a might_sleep().
Internally, both can call ops->apply(), wrapped with the equivalent of a
spin_lock(&chip->atomic_lock).

This situation can lead to a deadlock. Consider an atomic PWM chip with
two channels, one consumed by a user (P) in process context, and the
other by a user (Q) in hardirq context (like pwm-ir-tx):

  (P) pwm_apply_might_sleep()
  (P)   spin_lock(&chip->atomic_lock);
        // IRQ fires for (Q) on the same CPU
  (Q)     pwm_apply_atomic()
  (Q)       spin_lock(&chip->atomic_lock); // deadlock

The problem is that (P)'s spin_lock() didn't disable interrupts, so it
got interrupted by (Q).

There are other APIs besides pwm_apply_*() which lock in the same way,
and for which the above scenario can be rephrased.

With a synthetic reproducer in QEMU, lockdep rightly complains with:

  inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
  pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
  ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atomic+0x35/0xb0
  ...
  locks held by pwm-dl/0/64: 1, on CPU#0:
   #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_might_sleep+0x46/0xb0

Fix this by using the spin_lock_irqsave() variant instead. While it can
arguably lead to longer irqsoff periods triggered from process context,
the underlying PWM chip is atomic anyway, so it should be relatively
brisk in its ->apply() op and the impact should be quite minimal.

On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
doesn't disable interrupts there (it's exactly the same as spin_lock()).

Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
---
 drivers/pwm/core.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
index 4c6d716e5fde..f8fa9dd3e891 100644
--- a/drivers/pwm/core.c
+++ b/drivers/pwm/core.c
@@ -35,23 +35,30 @@ static DEFINE_MUTEX(pwm_lock);
 
 static DEFINE_IDR(pwm_chips);
 
-static void pwmchip_lock(struct pwm_chip *chip)
+static unsigned long pwmchip_lock(struct pwm_chip *chip)
 {
+	unsigned long flags = 0;
+
 	if (chip->atomic)
-		spin_lock(&chip->atomic_lock);
+		spin_lock_irqsave(&chip->atomic_lock, flags);
 	else
 		mutex_lock(&chip->nonatomic_lock);
+
+	return flags;
 }
 
-static void pwmchip_unlock(struct pwm_chip *chip)
+static void pwmchip_unlock(struct pwm_chip *chip, unsigned long flags)
 {
 	if (chip->atomic)
-		spin_unlock(&chip->atomic_lock);
+		spin_unlock_irqrestore(&chip->atomic_lock, flags);
 	else
 		mutex_unlock(&chip->nonatomic_lock);
 }
 
-DEFINE_GUARD(pwmchip, struct pwm_chip *, pwmchip_lock(_T), pwmchip_unlock(_T))
+DEFINE_LOCK_GUARD_1(pwmchip, struct pwm_chip,
+		    _T->flags = pwmchip_lock(_T->lock),
+		    pwmchip_unlock(_T->lock, _T->flags),
+		    unsigned long flags)
 
 static bool pwm_wf_valid(const struct pwm_waveform *wf)
 {

---
base-commit: ec556da6a372f7799edc2053a39a5c9f5ba790b2
change-id: 20261218-pwm-atomic-irqsave-4925c4ca9b50

Best regards,
--  
Alvin Šipraga <alvin.sipraga@analog.com>

