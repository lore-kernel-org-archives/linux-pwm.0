Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856238;
	b=kEinjTadye5uEAuxchjr18ldZ3nTr9RNMk2s1GZqbHr/5DT4SpZqi/QW8/kgw0tgClkC
	 bL4XZsNePp62IFJXl0N3AzoZpmbTwYF8LThw1xW6xsh8H0F037KY4iVrdRxhjWiUeNRqj
	 NCuzbfuCAUpUbz2UU+sJt9yOJlbdtxBV+hb1UHbNSS5wN3DPRN5KqfvqaXD5J+bL+qtqO
	 1LRg7IwvIYl/U69BpHDIwF+Rpu2Bqt7sZCYadG4DewT+6sProrPeidgF/eZ6e0pZ4TX1M
	 bJykAe34ZheTlfxxbViPGjUycYp7RJmQciTzDhhwdlznEipNhkpWY7sFCoI3y1vtDvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856238;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uB9cysCuiWB6gsqw43cwYs/4yFbeP+NtVN2J5F6LX2g=;
	b=aNcskcIwm7c0USUdKI9/wr3HiTLFFtvEU4Db199kz7PYTks9wqynpKsu6amYvUR7Hf0N
	 ODI/sUVTjcGe5UJxEFR/NTwyqPe/b0TN2YFG65pYxP+A8oWJGcITu8a7SpHwPIlmYsxJI
	 FpAdMF4AabchsG9ImdS0+mNUhalZORD36j+9Lzl+/hzIlKI67YPbqSR7LrzEIVefNlAkR
	 mLQLeowWVnxo5VWM99V49GveocHg6K3iAxH5CFRXP6hQaLBUUH9sTgLyuJ3sq2mrbGXlu
	 Z/jHOQU84M0XKdCgogA6LDbez7ned+zi5B0pi+VWCMVgpFajKoPEQ7bPlUAh7GQCaKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gGDFDq1Q;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=m64bdM5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AA5606A31A;
	Mon, 21 Dec 2026 12:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73AA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gGDFDq1Q;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=m64bdM5b
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBTNNm1011667;
	Mon, 21 Dec 2026 07:30:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=uB9cysCuiWB6gsqw43cwYs/4yFbeP+NtVN2J5F6LX2g=; b=gGDFDq1
	QdciAJtPrfc6SZfrC7YfutEdeAepQ+n/HHLaWOAgeQq2p3W3mYFWMOSwXsHfdH8s
	MRRDCnLtItr+VzNo06O7P/o55ro2p2Ybkyy7oZIF3fH0chONijiL6yniYvqdOLoj
	GuptZvaInrnTioeJW9OWhAMV+VypLbJFfPRRW2GMesXIIE19H61nsPzhBweKd5Si
	jNIwBusKjLvQXy7fY+Jq2YXJaCBeEPvLY4cQ9B2uzuuEQ1W4N3V4L12TJod3kMcL
	nJNu15kYenT0VuKpW4K91l2sOxwra+h6eV40+ExJgvXc54FPFpzeu/iBCLEc+SV8
	A0OnFMONf2Z3NEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=uB9cy
	sCuiWB6gsqw43cwYs/4yFbeP+NtVN2J5F6LX2g=; b=m64bdM5bX2OZtZ6MwLwPt
	nip+WoCn+AMii1aKaJvx9HHOPAcYSTGamcLQYGfTXzlc/dvE1O3KcbTYgAH9Vl19
	POLi+7ww+laECuAH7beQYU5Wuu94dqJKXdRXrgnrKFWQFphJ9ygXVbdDm/fw9RVG
	b6szDWdDSbJuSMxaC/rRe0lv8iur4K4voRKUxI2TpnLAJFNybdzsrhttUQjxg/b/
	dm/BgdHC1CNqLYEProqN9nE+CRQdpgqwddGwKrNeoYbuAm+NFEtxZZnndufgmT65
	PeFppEQiF8gGNp/9XijneE/La7ZEWxNDBVal5V4i1lsscu9kWZxyd8QpI5og1GkS
	w==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013070.outbound.protection.outlook.com [40.107.201.70])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpc4mwea8-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:30:23 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G3Cf6Um/jtLaunJH5AU4qN6I7BJZ4pFE47yJ1CaHUdky5l3LXQXSoUscFD/D6ZggTZ94h8TPoK5LgAK3pDnEvG7dFEeKqpgIM1PvYI69DjaGz/623dy4QUaNkKjxnMXrtAKjR/E/5m8/TG7v6Qr5kxFIQfele3w7rrN56SqY2sy8vXYeliSm+E0Cx/sEngCpH0B6Rei0Rcu8c0493/xsDemG/eT+y2ij+TueIn/TXzMdNHLzdcNpy5laOBBqj2GS0MHgjRWjZakYNBrC3AS/P9t5tPGABr6mXTTgf+TdWuuoJSWT9wcbk18CWlT2wDy5Ch9SRb6fSLNWKrLAEdIY2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uB9cysCuiWB6gsqw43cwYs/4yFbeP+NtVN2J5F6LX2g=;
 b=Mcb+Lciny6mF8wjjTVi1VXK4XsMkaFbY7qPPIwemUuZ2Cwps5VSptGFdmTfCDYsFdrJYIbn7HSWY+zxW0kSQWjgMlDUIAfgjkHMevaqEkzA/7bEgzjytmCNKVFOY22SyXQ/5af4qv+nt7q6rtn9ENa8E7+/A2QqXXJaZD4BbUgu1XXXbVwQcCL98WFC+iwcgzurJC0DeQWsziqdHMSJj3OUa0WrBnrapnV0/hhZ/yLfjBgAa1JD7rKd7N7HchmdUwhDoNgpZ3sJOeYHMQhn9WUBtjKIrvfQgyg6GVuboP3PVzQamCXJa7GQEnCMLjR1WkpSaE529sHdydz9HYoHFUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by BL1PR03MB6071.namprd03.prod.outlook.com (2603:10b6:208:31b::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 12:30:20 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:30:20 +0000
Date: Mon, 21 Dec 2026 13:30:17 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>,
        Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <aykbinbZmA-XUefF@analog.com>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261221104157.h6xlZXrT@linutronix.de>
 <aykVh8J11xxxQ1zX@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aykVh8J11xxxQ1zX@analog.com>
X-ClientProxiedBy: AS4P189CA0012.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d7::15) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|BL1PR03MB6071:EE_
X-MS-Office365-Filtering-Correlation-Id: 509a8969-4e71-4d1d-8ec0-08df5f5e2d49
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261009223027099003|261026121527099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
 JnAmIZmsVEZcrtHiiBG/WP9bsH2dyC+JuPun26id5cJulAbBcehPVyaXOjbgz7Ak6MfO927/9QQUwohFMewH4Gg4j+AFLp0JXvrBgiDm8/LgEtSDZ6yxx4CWju0U2DYfOzGHe3GJaScES1+oF2KAzNrVQDiIGRsGgqlmoWEDxbJE9tseMPChEgzfSURTLdRRvugcKP2ewGRiHyrRDe/I/l2jQ4fs79K107+SOWJ2wQAyHAlTAKbTiX9+A+15tiVE8lK4wfPHAJ2pWA+xUrOnnmc14Oos2x5sh4T2TOcW31g/F1DfBD16wWzAZJyjD4n1FCJl0VQ2yDzpFcYGT77zAOxf8n1GTANUlxqlDJyFPzTjkxy7u1xVY3yuVZVkEAajWtuPKGfBHuOU90rriI4bAlisai8VxpsHAOmfZCAdtVOuaQ+tAl4TsNmelGLUudBeZP2Kpxips9pfMj9QeVujGHlztSu7Qj+RQSOy2NWUj/zLULMyL+yObYHrvC4Oj1GnDlVH9EOrWXUXhIdOUtMAJ7dv57W26BgzZvUt2ugJYAZkwKKK/JOoo8PPWAXXP3NAbDRKkMNFpHVXXycKvqYC9+cBzwFXr3kGYji55qlD8LBQ/w98OYmov9mRWao8siAmgv3UaGq+0K4jJ5e1O9ZyTcGiCfaKnyBM/i2dnt+6Ti0=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261009223027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?OVB4Y1hVNGp2T1A0K3JMdklXSWpUWXpKOXAxc2taa0hLeXVIbWZFdWlkY0dO?=
 =?utf-8?B?bUM1b3B6TWlDWmE0Z3J0VFdUaU9TeEIwSUF4Q2x6UzFZV05nN2tCVGNNeklS?=
 =?utf-8?B?eHpYUTRxYTVGNDhBdmlZbEFPRmF6d2xwRnhnaVpxeUpzTWxxTm5HU0tXRlB6?=
 =?utf-8?B?aXhUbGVITEVsZjRaeTJLMGF5MEdnVjdMVFF2ZnZuYVdpVGVwcnE1UllvRmNJ?=
 =?utf-8?B?QnBOK2hLeGVHeVQxMzQvblJuUzV0bHE5dS83cy8vZFI1VmZtODhFeG1KbGNa?=
 =?utf-8?B?Y2Q0akhLWFhNRFFvSTNnaXZwMUdiMWxTZ1h1bHhFSnR5NzUrOE00SGRPa01y?=
 =?utf-8?B?Q1pWK1Z2aGJjL09Od0Rub0VnbE5DN215bjIwZGhud05nY3NsZmxkYVFJQlBP?=
 =?utf-8?B?UXkvc1VNMjlkaWNVUFkwWWJzZlAvWGJzLzlETW5VNzZNN25pbWt3eDJYWElw?=
 =?utf-8?B?SXRocUdRQ2hxcWl6L0ZxTVZMbnhSdVUvY1p1MEhLSlR0ZG9US1JhSzRmcFFh?=
 =?utf-8?B?OTlhb1B4SWhyTERyVlpNVXFkYTJaaUp1RzVqTkZERTdhblJ0Sm1Uc0x6ZGVW?=
 =?utf-8?B?ZDJDNHhGVTJURmdEYjY0bUlBZTdTMEpWNURVZG1tT3d6d0Z4Tmw0QkNmWERR?=
 =?utf-8?B?aWpCY1JFdERMQmJWdXVEbEdTRXRTOExBREFvMlZ2aGpmSEdqQTFLV1N4Vjk1?=
 =?utf-8?B?M3lCQTdkSGZqaHJxQ2Z0cXNvb0F2emRoUlF3QW5GZVZkcG1SdXlydmpleE5v?=
 =?utf-8?B?ZmxvN0NkSGQxbndTUFc3SEluSnFSeW5FRnY3NjdDTlFaR1FXOWxKaVMxRjc1?=
 =?utf-8?B?ODliSzYrRmpBRkR2bEVCVG1tWTA0SC9mZ0I4bmViOU5SL0NvaDIvaXFXUXFm?=
 =?utf-8?B?NDlqTUdvMmJsVlh3UTUybndQY0FpUVVhQWhXaE03a1hhdm1qa3hwbFBtODBs?=
 =?utf-8?B?SndIRkxHYjBpSWdJUURNRjg3TEpXUEtscHJaNTZSTWU4VEFUNk1EK3daYzF4?=
 =?utf-8?B?MlRHVCsvQkZ0Q01QWW1rdCtKdE9WanpxZTJzNFBiTnpINXY4bC91VHFZSFpW?=
 =?utf-8?B?OUdvcVNJSHpGQytzcUVyYzRiQUtjV012YThkbG81RE1tLzNRRzV1UGlaWGpG?=
 =?utf-8?B?RHgxbzVvanZTSGRWQlpiblpSNEVrcjZJaGVKWGVoaytSOGd0V1VvZUI1aFQz?=
 =?utf-8?B?c2tDeWRpZUVnRk0wSm92U2M5RFpOQUh4YTlsTG1LS0s4Qk8zUDZ0b2ZxUDFz?=
 =?utf-8?B?NHZWMUxOUUxsUURoQzhvUXg0QkxEQnU1Wmg4UWVFc0p4ZXFubU1OZk13eWM3?=
 =?utf-8?B?UEUvakFETTFyTVdra3ZoU3VZUFFZa0tvaS9qTEJMTXVHamg4VHVxbWdrV1dU?=
 =?utf-8?B?K0pqNFhuZjU1elU0NE56aWtrcFpPVjVhWlpGcGlSeWU3TXVGVDNwZ2hHQzZj?=
 =?utf-8?B?V2pFeVdPa3ZmWlBYTUQ4ZFF0RUwxNmtWR0xMVWdXNGFtME9IcEkyekpsNVlH?=
 =?utf-8?B?ZEI2U1FDdHdob250d2J3TmVUKzBpMGZQclZiTnhOS25JNHB5NGVkNGRpamFz?=
 =?utf-8?B?ZnU0emNqMWxrdVRQODJDRjhhL2RXN1JFc2xpZjZPRHFsWkhxTlkvUWphbTdB?=
 =?utf-8?B?cDdRdVFIekF1L0g4RU1oemJIVlcrYldBUnpXNnpNNHlPZlgzSDdBRUEvWTZx?=
 =?utf-8?B?WVJ0TVM2TXd6blhHMno2TTZISEVXMnFsVjQvaDNFUHBtVU00eXU0YTFoWGdP?=
 =?utf-8?B?MGxMeURpSEtzN2hUVDROdjlOanFERTJER1dCNVRWWk5McU5odnNUYm5GbTF0?=
 =?utf-8?B?RmR3cThtRVJWUGExNUJabTVWTHNhRHNpMWxoWnJxclNURHJqamwza2tOZ084?=
 =?utf-8?B?YjFFQXh3Uk1xUk5zWlNESGEwVmlQNFNuZVkrRXk3MkQzUVVLVzlKL2VmUW1k?=
 =?utf-8?B?Rm1UMEhTaVB1bkNvTWdaaEMvSHpHNnRzdjBWVzlrRzhUa0liYnpIZEk2UVBy?=
 =?utf-8?B?QnJWUlVhOEdLek5reVNaZElIZnhTMVNSV3hnV3lsNmRXNXFtejUwampVRXE5?=
 =?utf-8?B?RU01eWxpbU9Qb3A2a29qTktPdTNoWmF0R2h5UCtCNjZaZWxMTUxHcGcwOGxH?=
 =?utf-8?B?c1NFZDRxN3c3YUpZdDFBc09tdjZLRU91UUFoT250SzJxa3BhTlkxTmFnRUFU?=
 =?utf-8?B?WE5NdWJjd200MUlPTSs3Qndiekdpcis0eFMxdWZ4OUFZem5ra2M4eDFhQnVH?=
 =?utf-8?B?Uk1UdXlpTkErdmNGN0RoQmFiYmgvODhHd25mRUsxN0MyWFVvLzFoakhFUS9M?=
 =?utf-8?B?WkhzcUpvWTZUeDdTYlI1TFp3NTJmd0Y4T0xTU0phanFjWllqZHU3UT09?=
X-Exchange-RoutingPolicyChecked:
	DtXw89W0pL4nWDtZ4NzAsMZAGOS9OmBnAatXgNpwUY+v+Lo0Wr1navjgxP8+gcX5dXydXhscy8Of2X8DLNStrWvWrDIxJ6ounb4/sbUKVrMm9HClXLjevShZ8lhE/rdBrCfunDfo6o2tcNym0yHIqowPmyAULEcPKmYJYxNYDQFdDmNkBydoAMlewYJ7C7kWV5Cl4XDp7Lm0zjQCIv9x/OWKuNl/v11qZc3mRy1dZ5UyIJeQPIjaMlm5f+GZCJKC1uBcNw91lucjTD8M1WmWIP4SD9FRiEePSAsxgYuubwnl6EgoJjTIRLt8oT35WYFT6XtWKbVGCERFH4gD1ZfFvQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 509a8969-4e71-4d1d-8ec0-08df5f5e2d49
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:30:20.2188
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EwQpqA4ua+r5HyhKnNH40nUQTNsqJKJtPuxgZ7q5UY4IkHwbVG5JM1AiIi8Sn/sCJHR67LgR2BTTpR+T5PSK6V+MOp6qdUeUbDAj12Wmqxw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR03MB6071
X-Authority-Analysis: v=2.4 cv=YdUodARf c=1 sm=1 tr=0 ts=6b291bdf cx=c_pps
 a=TIrfisv4RLRSz7TGcqIxpA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=q5erDPdlwyRtk-jmaagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=QYH75iMubAgA:10
X-Proofpoint-ORIG-GUID: cjvbTirFKjwXR4KidLw5M20hoebygYVY
X-Proofpoint-GUID: cjvbTirFKjwXR4KidLw5M20hoebygYVY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzI2BrYYsiFWJ
 q/AjxI7WhrwodPsp5a63+b3j8gFw2iiiVctBO5C1vLxzT5tosoUQK8gQrWk1D0+29ZXhbVXRtzK
 TUxagCG1OIJhAug/v5Ks7MLb2C9uctbi/ALc5Zm92I+rATDseI19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5xJtW2QjhfqS
 xPbb1p70Nqv0rT3cIp8aybkuSkfxl2jhhj4k77/nCHdRqPSXDTPmpbTIiC/dvgTQWnX6UROafGu
 FsZMznX9nAzlRHYV/E2Tf2TCqWW6/lAHACzCUQFu685J4WcvQ+LR7TTKTNCqyvrCbDVVDUNKIBv
 w167L7D1ojJ/6LtxuZj3EC+TjdX9B/V0ycyyxf/WI6ADFU9fqB2mxaXYR5MYb5qR191ac9l00QE
 bxlaGTkqenACJDVZozK3jltT0Aw8N/SrecgwiJl4Eiusq6SWuAiv6b5+Q6N8mbDpvpXzAz3vxxg
 2Ksc+JE/pVg612Ep++P9sNGUboQPxZX4uVbN4nt7xmKr5wvJebHcwwZNZGUip0k7PK/lkIxItY2
 CPOQN59aXDibL9+1X2wHXHECsS3QPmPrPrzE77aMbtlOajEFWWkZ4kt+tJMZGncW9ANdJtOcHhy
 ZJ7rQ5RqK/WVNXBCjDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 adultscore=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On Mon, Dec 21, 2026 at 01:16:17PM +0100, Alvin Šipraga wrote:
> And this patch is about the _might_sleep() path not disabling IRQs at
> the PWM core level, and getting preempted by the _atomic() path. The

Sorry - s/preempted/interrupted/ - to be precise...

> non_block start/end section is for the PWM drivers' ops, which AFAICT
> are well behaved and don't block. Or have I misunderstood your comment?
