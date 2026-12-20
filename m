Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797767497;
	b=ByMsZ0ZupbaG29vBoAaIcPQ6zYOKUN3dEXkGycv6DuaQAyG7METtf1qlEY+mK/Ljai7d
	 w08LbDgEl13Zj42vQVQXnsAyiB2yx+lpxW/YjBb9dxd/zELXRntx4IxUbQfoD/JsTImYi
	 V9Q6aG/0r7s5eIO2qCyRmAVTNghri+HUIxeEBG2fMXvD2GNAcydearI0pyKzfPZcU2zNK
	 +wstUINaHZQrVZmXT5FPNafbuU0Oc11p5xCASFE6t0E82a2Spafvhv0vFUQYetrN1Sf7o
	 N59Nhex9IT1Ms1sgtCHIjeeXTpMY093GbSU0xYoTPeYGFQN4p7Mv0rQglSgGVahr9tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767497;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MMSn/otARVE5DZsAKK3YcKD8gd6G8dJ2AHv+wWjX4bA=;
	b=nieBqWBCYlMs3apzQqdfpP9XI32Frg4c88DdYKqpNZ/KWGJGNgH1zuqohoGx3nQVY/F1
	 FcDnpNiG8k9VjGJDdrqlayC3Ff1SxGEZ5p3guLU7sqTHj8Pe+FG/istaKeAJtAouN74Kq
	 c94eDMEPSBJd4YLcOqflanI/2mlGU8sPkcL1Aaaf8klXUmzmVK9GBu2+8GVIUaLYf51Kw
	 NdSjqbkHNsKOKnKB/qigfjQ7gpVXdn6DQlUP3wN79+qG5q29YG8BF5IVpp92k2/HWVYND
	 s3zix9u3UQiYAqzrUIHBOdDkThFwQIfFZdv6ba1xhRoHc+Liq0+g/Rz2/TUqeIPSJdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=KyXvCp0a;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=w7Y1G9QA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F1C606A31A;
	Sun, 20 Dec 2026 11:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=KyXvCp0a;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=w7Y1G9QA
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9nDLA3286917;
	Sun, 20 Dec 2026 06:51:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=MMSn/otARVE5DZsAKK3YcKD8gd6G8dJ2AHv+wWjX4bA=; b=KyXvCp0
	apAy/4qRhRQi1Xc2y1SqMzxtWLDnby71XO0ynI+mUOa0erxBNaQoFcT7nZ1LUHnF
	oS5qQ7PJdz0Ie4gj/8GWe4gSZjqVK0UghywwEfFvRxoZ2zjz0V74sAxzIhrlhy6x
	etQccHglcaBIQKyT8YLnaNYa9deRuAWmCEeI1GwWb9/x9pM0D2HzdR3oNcSK1p9A
	7LBxoCaqx1QF0RDUPh2DXHwkgfJqaf/smAtRcENa6Df+d77p6UqiMswNr4RC1yzm
	Yh0mRImG+fYu9sUCUVIEqfWtvRpcYq1ecMogAyKjJxwNe3qvJ+XqqE2edpWXljf3
	yAliL3zJbXwaanA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=MMSn/
	otARVE5DZsAKK3YcKD8gd6G8dJ2AHv+wWjX4bA=; b=w7Y1G9QArqLlqY1Po/IeC
	gLOeLfD4Hp5guHo8T018l6Q5fo67VRR0u1llsydA2GUCFAl+vMo94yW7+RC3zso8
	YASE//IJeRBIBIZVVQQhpHkays8aoezbXB4sKLDQm6DAkI5XYh4rFto+Ai5LI8RR
	0wGv3jkBU0Vq2mKavO4toZ52OlR5hsHbNrBKzeBXkYRS3UrH67z0oOnw+BP6fpal
	mvWXZiNVijnQ6K1dy7ktYcoATuzoxCOyyRdR1/7Tn95v3zoqDtFsG89EG69dd0Dt
	UKcXN43o6iDTXkZqhad65jvGXHEftMNJJhe8sJ6VFQq7gEZVM+XJynmNfLwh4yER
	A==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010021.outbound.protection.outlook.com [52.101.61.21])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jp94j8rqv-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 06:51:06 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OxZHEptf5z6geq1dzXvVKQNuKH8JOlAYMoZC5Ypcv+ifsGFKRGKBv2oYfVydqpct1FsgTWQZa6ahZPQfvF1TAp83R3814A/Ab4OHUwaSTUTT5zsdhIboES9Mn5pO2GY8Pufm7Z9eAWa2FhmiRMS8E4eAxT5iMuiphLiGfI2zGO5/WOPThlT7NtHjifblNrYmQpK3kCuhmUHgUJ8jJo6co8JhI+2tjhVyuJTPRymCSDIWMpNnQUZgeojNefX0F0DgcEBx84LZCFbfY2w1xW9qGGAdsgGDMVx2r/KtW0WX4TTd/JwXmB3GHQHuxfksVwcfzfv9E9QcgrYmR+ATIP29Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MMSn/otARVE5DZsAKK3YcKD8gd6G8dJ2AHv+wWjX4bA=;
 b=ftFaOYwyyR33uF+eYwx4rtGQF2p/MeN4BxVt/kdXTe+YaCZX/nEOm1hp+KNzIc7Cl6gwQk3KgKrwGbpuBIyXMvRlYBRnn838wjdC9JRrPiAZH1cUoHT+SHP5/Dje/cJF7/dmzhHqDcZgXOV4vhCh0LVWBESSBmcBSDT2Zm9DpQlw+IVrMAdr5RKAXm2J6L7FAXVQwkZxp7EuMIxeJqZqKR04D7vJi8gtTDALXUvnKEZc0pMyGL69Jie1nY9FgjbeEQXbH/C1lYGoROlOLvivbiOFRBllcF5xvYs37qvadJ9kwFgE66bno4VmgfCFCd9ul7FZjZusunz30LMbnE0NSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SAAPR03MB661511.namprd03.prod.outlook.com (2603:10b6:802:300::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 11:51:04 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.010; Sun, 20 Dec 2026
 11:51:04 +0000
Date: Sun, 20 Dec 2026 11:50:59 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: =?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?= <alvin.sipraga@analog.com>
Cc: =?UTF-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        =?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?= <alvin@pqrs.dk>,
        =?UTF-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>,
        Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic chip lock
Message-ID: <20261220115059.b3ca24f37e62f09c@analog.com>
In-Reply-To: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0035.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::14) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SAAPR03MB661511:EE_
X-MS-Office365-Filtering-Correlation-Id: b74d70b6-6110-4511-e527-08df5e8f861a
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|376014|7416014|10067099003|6133799003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261021130227099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261026121527099003|261026140227099003|261026130827099003|261102123227099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
 IuyXaqJyF1rvqcb+/1LQQtrLL72BPYNbzv1pNCpRRe3FlQT3oADI9i1g9B60Dl9umK3eXa3rKf/9kKgBHa3kj8kQA+qVzrB2aPH/El8TD4WubXAbc3MxcQYJPuV5hrS26zTRiWeEpIu2MGjRjTSJELGPFtOTM4SMGvaFKxlHjrU6Hm//q+coOOZt1B0adruNHYdHrnBuy9whBkvdyadqveXNBXoMVE6pRcJ2MlpCddmgjTUmvrTRYX0NI0vt6mLVOiU51EXX+73OLYc0JvBTtEjiDQIUCgBT2uj0GLC/bNX0NMviQeHV5UZcpeqK71a4h5vQ02ASuOyW39iopi5vYXFW/oWvRFSBCgNoeRJ6aYaFQmUM7ZCZUL2T2VuhghxBoRNnZDN5oWhnbBG6zY3oelWKulMLpMJOiN/ebEDJ06MzJ//qR9fSrgKtYU0cetgaTMSr/5eNFd0JUmLcMkcduJOuQxOCZCrX7aTzmMOcMDPB7sFPJCID0KmiFpRGlrBa7sCZmaBgZ+VOgwpJjDkqmepT4jyQ969NaX2g8UiDUUD5umy+iRTnM5aFkMjfkjclpYn/sBmo5LII3CSQtai36+O2LrmIC2t47kAQoazGymSwItylpozbnvLjDnvQlRpKwhit1HBV/cf/cOHy9f+RsQyHRnOwI8+6Hm5w40QYk1Y=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(7416014)(10067099003)(6133799003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261021130227099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026121527099003)(261026140227099003)(261026130827099003)(261102123227099003)(56012099006)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?NVNheDc5VDFiWUxQL3Z5N04xNWpJY3RxblAwb3B3L0FNWFNvMXdRc3d5M291?=
 =?utf-8?B?UlE2T2RkbWZrdzFFLzBBZk93R051VDhhU1FKd0Q0a2ttYWZQWWNzbE9QcjZB?=
 =?utf-8?B?MXBvcVpHRHNoZ0tzODRxdWdDcnRIR1VvODlvVis0RXB1bUpXY1cwakFhZHk0?=
 =?utf-8?B?MnErZHFMdk1qSENJcXF6Q0g2T1NFQWI3S3RMVzl3WkNpYmExWkNlZGd6aExv?=
 =?utf-8?B?aTRYNmcvQzNtQjlETWpxYUhNTkNORU9Vb2gzTHl3T0ZIVm40RFBjbG9TTXVL?=
 =?utf-8?B?QXBuK0FIOUZJUFRuNTQ4c1l6dm1lQXIySVVWSFkxdWl1MnppUUxSVEVNaWo3?=
 =?utf-8?B?dlYrR1FWR3FkNVZwWit2dDA0elV1L09YeGYrQ2lEdnc5RElpeCs1V2o1VW40?=
 =?utf-8?B?TXV0Nzh4VnVjQloyN240ajRmb1c5NTIrVWV2OVhGMVN0dVlLU0huVHNRSXEw?=
 =?utf-8?B?enpOblo1OS9EdWFmdVVxQ3ZrZ2VFRDh0ZnNWMkJVREE0ZDdEVW9UbGIyclB1?=
 =?utf-8?B?bEpvcnZ6S25GUEJTckFQVW9XTlRMMERyZVd1L1pMaGpzcUJTNVVWMU5YWXpu?=
 =?utf-8?B?LzFTT2ZHbGUzTzh3ZzFRZEFRelFLTGVESmZ6c3U0VEp5NXROeTdRS01FNW81?=
 =?utf-8?B?WmQydkJmRDV6ZUQyc1A5V2doUDdjazhtRkVHcDVLdVVvSE9QcmVEdFdVcjBl?=
 =?utf-8?B?LzU1Yy9SRmhBajN0MWFxTGE3SW4vZ0xPblhHRXN0V2YxUVlPZ1lsc3BiMGln?=
 =?utf-8?B?QW9xMHNoeFIxZGFwV3M2S0tDUTI0QjhLaFJFMER4dFc1cDZ2ZENmYk1MY3Z6?=
 =?utf-8?B?UWhlZGJFakQ4YmVvRW1sR2Y2ODNJZGFyZ1c4NFNJbHFlaFcwYW1ZOVNxOU13?=
 =?utf-8?B?RkNDOVNJSzhLZWNZQ2xRTjBCOWM2Qm5SVGkrMVJUUmgvSk15OWRPWCt4Rk96?=
 =?utf-8?B?QitaYlhmazlwL0FlWE5PQmVPeUhZd0VEMG51U0k5OFp1M0hMRmtrQ0wwT3l3?=
 =?utf-8?B?NmkydVNqZlVrY3Z5ZFM3YWNWMUkrNlRWOW1aSWJzWTBUS080anBtUFV1ZFJB?=
 =?utf-8?B?SGp4KzJlQlIwamM1MUhxbXE4UStyOEU0RzBMWXdrbm5uU0FTd2YzdzUxTGNF?=
 =?utf-8?B?S0Mva0ViTExoN2RnWEV3TENieHpMTnpGU0NaUmlTak1wQXVObVJJTzN1TGNH?=
 =?utf-8?B?UWhXNjU1TnB3a1krdWZDeUZNUklRMUhMODlGdi8yTldPRE9sSGZmVTk1d0Ju?=
 =?utf-8?B?Mm4xd2FsNlE2TGNPelV6MDVacm1XNlY2NUw1eHdXOHpMVDhaYmxBTno4cTZU?=
 =?utf-8?B?aFhpcW4ydHMwS2RCaXdWQXRtTjUzVzBDYy8vaFBRc1dsVGNSS2tTaXZ0eFNH?=
 =?utf-8?B?Sm9nQm5WYmxWdVE0WEh0SG9FN2pYL0xveEFybHZUeDhJTEdGd09YMElqOHN3?=
 =?utf-8?B?SFAyQ0xmZEVFVjEyYzZmMzJaR2VnV3dPQmQ5cGlDQUJZRnA4a2xzVlB3eWV3?=
 =?utf-8?B?bWYwSTFqeHlKdU1ta0w2dTUrQlpFaEMzdGJCU2ZEU3ZjN3RsQU9pa2pnYjhr?=
 =?utf-8?B?NXZBYUNQeSsrZFFER2xYSG56L2MzK2hZVVJERGVUVHBaR2RDaTlSd01mdG5S?=
 =?utf-8?B?MmNXMHJsR20wdTZyaTJ0RWFsR281MVpYV0tXYk96ckd1V3d0dUpQa1hzTWdH?=
 =?utf-8?B?Zlh3UUU0UEhUallhTDFyVUFGM3VIS0JWbG9iWDVvU3NkRVREaW8rZU1WeVdX?=
 =?utf-8?B?aWpRdWRtRmtPMWw1UlRmbzNhN3BqWS9lRFgwZjdYd3JrRWdDQk11U1JSOEEw?=
 =?utf-8?B?T05xRG05Z3VxM2lvZWRhZVAwcjRBaUtIL1REaXRGbW9VcG03TkRiNjJaaFhw?=
 =?utf-8?B?MjFETFNJU2p5ZG9TdE9nZWlaempYSWd3YkVmR0FLMmpKaFB4MzlPaFFWY21y?=
 =?utf-8?B?TjdHQ0czdC9oNUVJTWZxeWVjSmdtL3RsaU4yOTZaNHIrL2h0bUd5SkNaRXpU?=
 =?utf-8?B?bFhMN3l5azRuMlR1Y2ZIUUxLMjJmZmh5SGpBZ2FDZG9kbkdGYitkcXl1Z2Vq?=
 =?utf-8?B?VHN0OS9TNDJtb3puN1J2Y01PZEp2eWluR0RBVlFQNjZ2QzhSTExuYUE1SmFY?=
 =?utf-8?B?UWU2NVQvMHhXcnpuUGtKVXVjcWhGRENNY2ZJb2xvVWIyemFDdHNHbHBMNU1N?=
 =?utf-8?B?U1BUU3N2UnVWNmRwa0dZdEs0QTNLblQxNlhtZXN3Y2FPaTZlZUkxSzBZc09W?=
 =?utf-8?B?RzhFajBtRHk4K25EVW5pNHJQQWY4cklJbGdFVUpPM0pTczk5bXJTVGo0NHZM?=
 =?utf-8?B?S1BGOXlUdnQ3c002ZStXQ2R4elZuMXlyRDA0RTd1bWhqOEN2K1AxWVp0Mzdj?=
 =?utf-8?Q?zG2/HJ64gBJpfsOe2qx8TGKIbHGz4IK6zltbhVlKRF0cU?=
X-MS-Exchange-AntiSpam-MessageData-1: eiubYqWJwwAjWQ==
X-Exchange-RoutingPolicyChecked:
	nIKJdzBL2E3gV4hj3YxFpD04DHjVr8DO6rRY1EsJKb9iFVJG3Hy0OJ8f8+exhN0cV8lt/hUhq3PbDKyT2Dsf+sVj6IhiY3Cuo1xzMms8hom8Wuu0+6cHDbQJvYyL8Alj5HA+3kND+9nojPkjrcVJLXhOCgHcRzFkGmhMRzySMusdzQ3GXWpWJ3RhxiEDAV4XfXBmYrKfBodPe8Vre6xL+742GRWp8HYAUvs3aS7cGs9nrLLzq1NGFxLO/5alrFKEGkVvLPN0cBGSNduyYaS0KTV72UWY/JoBZzrDMMFCOo5IL+zbozTeMKqEm/BVl6m/wzD1QZsmE6qRbd8Fy27+Gg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b74d70b6-6110-4511-e527-08df5e8f861a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 11:51:04.0936
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8kTnRwzGBrpNCXbS3L43Y9bQyK0raHtiJVAiBDez+yXnYFpcrNDv0kOKCZGnsvI3Vx207P/eY6Audx/b3DyVEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR03MB661511
X-Proofpoint-GUID: meEYZ4FqZ1ezIQ12yhxgjClwG5Bke8rl
X-Proofpoint-ORIG-GUID: meEYZ4FqZ1ezIQ12yhxgjClwG5Bke8rl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNCBTYWx0ZWRfXzNwTUElCi5z9
 jB+21pgnPGuxIRec4QdQqwZYuLAyD+JFNBZi3KCe24F7DvrgEZ9wmZL/wYJjM5J6z500aJ7xKXb
 hNzX5F+dvXap/5ol8+yYWnsGX1Xb/o8hfKIdGXG789h5/bTbH7G405Lcatab+/KToayM/J1k8Oo
 PzXcC150ynMnsXpoEqmztUtpDGPkiVyse/XCr0wV3lyPL6UViciD8bNKLy0Hes1/4XiBwYcOKPD
 KH9U319tTSPHrwTSfZhnG/6U/mymGWaD4pC8yb1CENjWIpoqrscvPNAHWN7Txxo8NxZzreRD8xv
 /+4gQsTlDNJmrC5q0cWs41Ay1S+y0VY5pR/ClB5Pxv4mFLNSeVPrYEgweH8XgUt46aceyAw2pJ2
 hScocOwnaIZkl8lw8Oadv9FGjArf665lRtYaqgwKO3N13YS6k/rYTJnI1NGgrqv76xP3HlFIlgZ
 DlBxY277NGRvJJHE9ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNCBTYWx0ZWRfX/SwZ70ZN/nLu
 FcQOWpgcmCXU3Tor0VK68ihnYZRZDxxuqMUoYKVXHFqJI3oj5x/C2ESe6UEdlTWNZ5nApj587q6
 eAHL0U+2E386yd6DKf3RQ5LwKeE89u7bdCDYC6084DHXopv1OW6C
X-Authority-Analysis: v=2.4 cv=JICuIMKb c=1 sm=1 tr=0 ts=6b27c12a cx=c_pps
 a=RSwuJLpHzOwHBpypAu37kQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=gAnH3GRIAAAA:8 a=ob7gVbocMz3sHfDai5MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 spamscore=0 phishscore=0 clxscore=1011 malwarescore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200034

On Fri, 18 Dec 2026 16:00:21 +0100, Alvin Šipraga wrote:
> PWM chips' .ops calls are serialized through a per-chip lock in the
> core. If the chip advertises pwm_chip::atomic = true, an atomic_lock of
> type spinlock_t is used. These locks were introduced in the blamed
> commit below.
>
> pwm_apply_atomic() may be called from any context, including hardirq.
> Indeed, of the few users of this API, pwm-ir-tx does exactly that: it
> calls pwm_apply_atomic() from a hrtimer callback which - on
> non-PREEMPT_RT kernels - runs in hardirq context.
>
> pwm_apply_might_sleep() is basically the same function, except that it's
> not allowed to be called in atomic context and contains a might_sleep().
> Internally, both can call ops->apply(), wrapped with the equivalent of a
> spin_lock(&chip->atomic_lock).
>
> This situation can lead to a deadlock. Consider an atomic PWM chip with
> two channels, one consumed by a user (P) in process context, and the
> other by a user (Q) in hardirq context (like pwm-ir-tx):
>
>   (P) pwm_apply_might_sleep()
>   (P)   spin_lock(&chip->atomic_lock);
>         // IRQ fires for (Q) on the same CPU
>   (Q)     pwm_apply_atomic()
>   (Q)       spin_lock(&chip->atomic_lock); // deadlock
>
> The problem is that (P)'s spin_lock() didn't disable interrupts, so it
> got interrupted by (Q).
>
> There are other APIs besides pwm_apply_*() which lock in the same way,
> and for which the above scenario can be rephrased.
>
> With a synthetic reproducer in QEMU, lockdep rightly complains with:
>
>   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
>   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
>   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atomic+0x35/0xb0
>   ...
>   locks held by pwm-dl/0/64: 1, on CPU#0:
>    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_might_sleep+0x46/0xb0
>
> Fix this by using the spin_lock_irqsave() variant instead. While it can
> arguably lead to longer irqsoff periods triggered from process context,
> the underlying PWM chip is atomic anyway, so it should be relatively
> brisk in its ->apply() op and the impact should be quite minimal.
>
> On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
> doesn't disable interrupts there (it's exactly the same as spin_lock()).
>
> Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
> Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
> ---

IIRC, we should have ways to see if we're already in IRQ (or user) context so we
could, in theory, decide what API to use based on that. But likely not
worth the trouble. So...

Acked-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/pwm/core.c | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
> index 4c6d716e5fde..f8fa9dd3e891 100644
> --- a/drivers/pwm/core.c
> +++ b/drivers/pwm/core.c
> @@ -35,23 +35,30 @@ static DEFINE_MUTEX(pwm_lock);
>  
>  static DEFINE_IDR(pwm_chips);
>  
> -static void pwmchip_lock(struct pwm_chip *chip)
> +static unsigned long pwmchip_lock(struct pwm_chip *chip)
>  {
> +	unsigned long flags = 0;
> +
>  	if (chip->atomic)
> -		spin_lock(&chip->atomic_lock);
> +		spin_lock_irqsave(&chip->atomic_lock, flags);
>  	else
>  		mutex_lock(&chip->nonatomic_lock);
> +
> +	return flags;
>  }
>  
> -static void pwmchip_unlock(struct pwm_chip *chip)
> +static void pwmchip_unlock(struct pwm_chip *chip, unsigned long flags)
>  {
>  	if (chip->atomic)
> -		spin_unlock(&chip->atomic_lock);
> +		spin_unlock_irqrestore(&chip->atomic_lock, flags);
>  	else
>  		mutex_unlock(&chip->nonatomic_lock);
>  }
>  
> -DEFINE_GUARD(pwmchip, struct pwm_chip *, pwmchip_lock(_T), pwmchip_unlock(_T))
> +DEFINE_LOCK_GUARD_1(pwmchip, struct pwm_chip,
> +		    _T->flags = pwmchip_lock(_T->lock),
> +		    pwmchip_unlock(_T->lock, _T->flags),
> +		    unsigned long flags)
>  
>  static bool pwm_wf_valid(const struct pwm_waveform *wf)
>  {
>
> ---
> base-commit: ec556da6a372f7799edc2053a39a5c9f5ba790b2
> change-id: 20261218-pwm-atomic-irqsave-4925c4ca9b50
>
> Best regards,
> --  
> Alvin Šipraga <alvin.sipraga@analog.com>

