Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854521;
	b=KNyzvIEvQSrJ9zB5dpqfrvQNE+1Kd65VCh6H3cacuYWQXoz1CanJmmTGgFAhbxKNRnKA
	 utNbdb4BiDbpoHLs7XqjFuO+yytZQ65LPNvnm9x432YFjeheJuAwiwhHkpn9T+DryFAMk
	 PfDoeMcl5cdO8AqqG0IY9jFvmmhV/junq8vbvPxeJ9A5z/BvlgVya1y74dMECdaQ6uGKy
	 JK7OeQYf9E7C4A11kj3jCXChrThTnLLnxUGjp7E8PHV/TGVVY3OXDgcjI3FZv1QAJO0hl
	 jGjx2uSNzbUfr8ZmYRhsIeWayARULQeHFro/x3zjzSXOq1LX9FEAT0IdsoJKWVmHDnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854521;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=rNeK3/puay5+6uohdhWGwCyh4XyxYyFQvKkWkNi/Zec=;
	b=DkFA6A+ZJmdbZ8Ci5OHiOSaZxk23ZbtrMriUqCEZ4R79zYG8AswBNaZayi1bAHjuDJu8
	 1N3FPHyVkfFpnw+tHbTGK8GazC77ttQPT9/UyUEjyLPwk/LiKO+PKmmjigdoKROUtkHEh
	 Yv+e26m8Sjit4zMPPu32Hhpvp/EDbypewmAbDhfoD/hH3+xQ4RkqkDO/yCDXW+IYGQJ5S
	 lLPIEvRshtR7InnClA/q5Mq9y4YrixCukodTo1FNd92qqm8o7zE1DlT6sRRmGpXO1lJSD
	 rHxzArRlD5RJMJ83ONgni3Wvc8t4NYNZFU/CyByWQxG2SxUcPAnrtIHDl3lYdHHVeRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ARM5WkNo;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=HOX1pmSP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EC9606A332;
	Mon, 21 Dec 2026 12:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EC9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ARM5WkNo;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=HOX1pmSP
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBTSTO1011778;
	Mon, 21 Dec 2026 07:01:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=rNeK3/puay5+6uohdhWGwCyh4XyxYyFQvKkWkNi/Zec=; b=ARM5WkN
	osl+6GfpK4qlqFG63grTeRyiAjMvf4KQA4P9znuF9OBrXzh9BbYYAmaYdmRIYu1/
	npGEl+m2o+hdyrkkCmndcpPYj637TLbLpsjO/1TTUen37N26RSlk5zXCUEP8ZkRH
	6kJfvrarzAf13iYD1GOj8AULmIY/hQSLhU97tN+aHzv+bi0f6qpE9NIr04lQHWo0
	Tk0v+IqYIAQUK7U5X5wHGtZil6M9QDeizKMu+STcUDHfcct+qaZB/VeMa488L5Zo
	puQy6rlnBBrUbkLhVa0+6W1c8/ibtW2s7t6zc3gyxXaQlqDfzpKfPnObN4igTM3S
	+yGDAFKWByGhGnQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=rNeK3
	/puay5+6uohdhWGwCyh4XyxYyFQvKkWkNi/Zec=; b=HOX1pmSPlUndoyCUl5dD/
	/G98VBAj24+VvANohVthePz0aYbE/cm/TXpEoFPkQ/2pVHxLpbS36tzzdLZxwxqV
	9mtdIPulsVUZJxxx3sTBg2zRRF4YsC6seaDM9WdJhmi5pmDT5wME7i3AI7U37pQf
	UDXHkEZM9NsvzdPxWQVdsdIsMj3LVfo6hp/oc0RLp7k2s6vrDqrQauT1K2pg8F3z
	Hki7bsDSIC/NifiCNCKX0IirOoUtl0SuLqp3k9tF7759GnW/dNOhq9tic3W94+0C
	6nAeaVWxBUnFnIqYZiDqHDSCPfLKRfqbxGKQO6N770nAVf5Dob6EhnLdp9Kh0Drv
	Q==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpc4mwbe6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:01:24 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I9WvC9/lbmMBPEyQdkBCLs53fMmSNZo4ZTYSIciIz0lwcrs81PMsPjo3CzZxXCuUJ+SiGgt1uJrLEhwjce2tPwA5EO6At+KIDCiT/yXwmfHTreWbpE8r/z3Dvrr7ouSHjwuvObZ46P0gHV5RFjAuBFhKu2zXAZr7V6wkx8NJfug1BT1xVMwNAnKv8VDgG2WtxDjvcYu8jLnXwLCKh8KfjiiSsLoN9SbsmYIy8te5l0Tz/ro1eAcA0FD+6uxattxGYYMuEC1A836NAfqd+souMCGSyfTGsqcdETzqhWOGSmRb4y6/cJsTRi+nTJ2zYCZ4O6iRTnHVV2EaiscSJg4Ptw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rNeK3/puay5+6uohdhWGwCyh4XyxYyFQvKkWkNi/Zec=;
 b=IYb58iqW18bZFj2LLVQULZ2C1vzG6/jvVSsp488SeAyezI+BkRR/0ZKhhK7QR6XDYwBHKBtMQS5Lgb7EfFXxQDg81Ep0mFC7teB8jThWSzqNpXqIV2i0PhimvU0mwX1Oia5t/xNdEhLJuSxejvQ3mZYrjGI6zZY91sAPR842reNqcb9pALr8OlPa4u9jr2DeF4eBY55O9LkPqkCMGH+y695dm2uPISX/UbVE32a3aIahdAYx2m7b2+fyiGKWVluJjDbfCQ1/YbhkVM7251KNLkt2Lv9N9at62uGbGcqY72lWIUroltSg8PYyLjARJuvEw/7HGDi4BDLSO2z66NiXDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by DS1PR03MB7919.namprd03.prod.outlook.com (2603:10b6:8:21c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:01:20 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:01:19 +0000
Date: Mon, 21 Dec 2026 13:00:57 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>,
        Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <ayj_bRarMD-CXFA7@analog.com>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261220115059.b3ca24f37e62f09c@analog.com>
 <ayjVtBhhDXiFiv4e@monoceros>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayjVtBhhDXiFiv4e@monoceros>
X-ClientProxiedBy: AS4P189CA0027.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5db::16) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|DS1PR03MB7919:EE_
X-MS-Office365-Filtering-Correlation-Id: 00f3673e-5ce7-4f9d-7cdf-08df5f5a1fce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|261022113327099003|261021130227099003|261021123027099003|261021135927099003|261009223027099003|261102123227099003|261026121527099003|261026130827099003|261028144727099003|6133799003|56012099006|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	2sYSXWsZKJTuA1jg2czskn+v2VjkVvEJMLp2XBGNT9cbfaovhI9mHfhqf/jWvS7qDJ5JqkmMeMGobs4FUC+OA+xisjug4Qq+97HqYr8k3t6Y5qN1bRSzJ88KmU6WEc9U7ofbI+ckk09xrq+Xp4vxYUKmVUfEfsUEv10ygUFvXvjrQPu/08qu6u8LXLT6IQ+LOzSBDbRjdKCt94njjw24lhZCTNeYkunaa4vhrrp2Mh/GHVuEpGzPasWtx2Y6+fESAyljXYPJ5xDHfgxnsSrBFzz4sKLzPfHUS12HPkM139+09bF3YZ/Mg0YRINxtWB9k/2cGmhMzzRRkG//MMAUZ7FVDFCUz0yrWvsd3+Ho6PJZ6ZnF6FKZ9INllSbXa1PLladoIpKJdZluW8ew1VnxGA4Z+Re5/aOQ+zldUNQgGErGz2ExAb6BgJmY8ABLambS1kKgC8HDIyTk7T15CgvTeqXbjlmjatfKozjui4jA0O4Quih40kYkahROskLILjNwSj3+d4ck17WZU7xwhjoR5iD6B96HECS3Kss9SGvED/NVseNAbilH9NyenEPlYnRWFU+0Y7YZ4p7ZmoUV8UkaNEr9qa9RF2adCv2Es0EkuB6HeBWPfUEiosC7eXmrLS0Bh
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022113327099003)(261021130227099003)(261021123027099003)(261021135927099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026130827099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VW5GUVZ0VVVQb1lGUXNBVVdmUTFKbE5MUzFwZnFONjlHdDYzcTc5cU41UDBp?=
 =?utf-8?B?d3A5MHVmTzV1WWxyWUZWREZOUTk5cTJYaGQwa0x4WGc2Zk5hZkh4bkdMcDlG?=
 =?utf-8?B?NXZ4djdVSFhybi9XM0U0NlNwbGFZTW1RQ0xiRHBKbDl4Q2poNmN3VXM0MExT?=
 =?utf-8?B?Vm5CSnY2K3RtVnArN3dhVWdqT0VIbTFWWHMyNzRVMlNhN3l5U3ZFeWUrZXM5?=
 =?utf-8?B?WjQ5OE9oNDhyRWxZZGpzc204UlNPVk5EUVptSU5ZQnFEcW43dXk2QVlTQjdm?=
 =?utf-8?B?L3FNWC9CYWZlRTdKZ1haWng4SlViaVMrUGVMTzI3eEx2cCtsVzdmWjFHTWNR?=
 =?utf-8?B?YnRneHhSTHlySjlZc2M0VCs5L2IzeURaN3V3ZTU2NUdmaTdzY3BRSW51RHRa?=
 =?utf-8?B?MEtoUnZaekppS2poQm83eVVWTTJ6ZFZXWjd4YmdjVnQ4VVljNWRHL2hMRmtS?=
 =?utf-8?B?REZ5MWI5VDNPZENGQnJ1dDNBczdkRXdFa0ZLZVlTSFFaQ1NlbmducE5BUGo0?=
 =?utf-8?B?ZXBwZkdqTDdJQUF6QytLaWVEZnVTWDNScmVZVUNlUjhrdXBNL0dNLzNYa3ZS?=
 =?utf-8?B?Z0t5Y0hLbWJaaEtMenhTaXpDL2o4OWhkOWdwUjQvcUtFbTNFWksyZ1czSVJy?=
 =?utf-8?B?MVdJNlB5R3lvaWZ1OTBkdmV3Q1hpSmZkaEZYVXVpdUxPVEVWMXYxYnJKNWYr?=
 =?utf-8?B?MUtXcjRvbDcvV0ZkWVBhUXBVcWtHWUpGeG9qTlQzUkFrdldQQlJoQk5CZml5?=
 =?utf-8?B?MkVCdEZhTlRIMkxwODFLR3MrbWdFSXh5MkFmY3BXeGZJY2diNHZRdkowRW5I?=
 =?utf-8?B?UTU5VDh6eW5YclVBYmgvOUdHUWVyRW1wOTlHQVJUd0FIOTJLbjRjU3JtTEU4?=
 =?utf-8?B?dUlGYk9KR2FqWEcxMXB6MTJab04vZ0Faa2xoMXJEMnN3YXdhb2pidlRMSlF0?=
 =?utf-8?B?dm5tSEhrOVliSnBRcE01Ujg4QWZFbC9IbFNNaG4zNkdCMWRvcm9VNGJrdGE3?=
 =?utf-8?B?SFZnRVBKN0hyRFl2aUJRRlFDY3IvUDhaTGdkVVE1U05mcC92Mnpha05NMUtO?=
 =?utf-8?B?cTNRenlWWEdYcEJkR0RET0VvYzhsM0w2cXN6ajhBUnh1Myt5aWxYUVBmakY4?=
 =?utf-8?B?dEJFeUEzWlBEUFU3ODZ6cEllQVh3b0cvaVl6dFdqTE8wK0F6SUtNMjduYmxw?=
 =?utf-8?B?WmJFNmRQMHdmeWpBR3ZGRmtmQmNQVnI5RDBiUjV4Sjh6V1JIa3dQWWFrVkFJ?=
 =?utf-8?B?VjRwWHF5S3U4NFVHWitRZkNNaHE2RStvRm9mMENWR3NpckhzNUVXcmp0bkhs?=
 =?utf-8?B?b05FT0FiL1o1SUhCY3RpNW9QMmhuOVRFMGkwSzhCUG16MzBrSEQyTmNsaHgx?=
 =?utf-8?B?RUJmemhpOGxPV0hsQ0EyalZ1cVRXeG1JRmVYeDAzZm5oNy9vdHJxaHp0OE1R?=
 =?utf-8?B?MjJESGJleWU1d2VLZDlxMUh2a3c2dGJQMkgyd0kyQlVTbnJZZWRKM1VrRGFC?=
 =?utf-8?B?cnNTczZHNjU0T0pnYU1XRVI2cjJSSFlzUlkyNy9JSUFMZjFhak5DeHBwMUZZ?=
 =?utf-8?B?RElPNGlNZFRGQk80NU9ER1BxQVNjSTc3MmlGTlgwMFRFWVdYeGVxVnJPL1RI?=
 =?utf-8?B?WVNNZ1Z0SW9qcEREUG1FT1FmSG0rVUFhT3QxdGtBQmVXSFZOMjJqNnFUYktM?=
 =?utf-8?B?YkhnOFdKOXlSdkxMdnMxcGs1NzRka1NCSDJkb2poNEVEZTdvNWV5SmpXV01w?=
 =?utf-8?B?ZVBTcDBwZGo5V1JabnltODVuWk5lUWZERTBmMGJOWXRRdDFhaFBqRlVpTjh3?=
 =?utf-8?B?azk0NjdUQktQdkxXZkxEUUxwdDJUMzVjT0JBZE9rRXFNVDM4aXJJQ2tBVXIv?=
 =?utf-8?B?elRCNmhCeVl6MS9zQ2NGRlJJdTE1YmwrdFZaZHhTU0lxTzlNNzNxWi9FUFJY?=
 =?utf-8?B?ZDBjZjBiK2orZDBZMG1xVFpraW5PR0ZzUVEwTVNib1Vrb2wyWlZYR1hMTEd3?=
 =?utf-8?B?MWMrQWtHN3o1ZXlSeTkycXA5bjFNV1NLM2t3Uld4ODl3WmtEdXY5cHlrK0F5?=
 =?utf-8?B?c09Sam8rekgrVW9CVmVxUzJpMzFXNjdXbnpKYlROQWtFSy9sMzVWV21GZzN3?=
 =?utf-8?B?Yi9kVldZTG12ZWJqYjFGU21IOS8vT2VXUWhMaVY1bU95cnZ4YnRxTExxM2xS?=
 =?utf-8?B?cXdwc1VVa25TWjVNNzRkeGVyS2Z4UzRtUHhBS2Y4cVBFZHNSOERTMlgyUEdX?=
 =?utf-8?B?TkZPdFFhK2tCUlh3MzI4NUFGRnJXeEJCV0ptazlRRmtKbkdNRUZQNEV5Y3NU?=
 =?utf-8?B?c2wzTGh4Z1h3aFlHQjc4eVpBMjJuZml4N3VvK3Vjb2RyeEJ0YnpBUT09?=
X-Exchange-RoutingPolicyChecked:
	mgDqolrxCMhCnk+HZGGMRNLzCAawceL5f3aLAoILXSDMf6hwJaYbyfxbig7l5i5Xc/tYppIQmKtZyDfy/AgCF8K0XZUJ4pnr01w0uOqhpMeoUZIjoO33tLBxEi1f2m30xS9sto/KcAmpfNPqd7MuBxmjGHSHh7M0hTWd0j6fWUvsRre9K+typfFwupr0Ge7hZkVQrSa/thfKGLK/hkcSlDcgXZsVjQoUVCWZ+vIk8xLoy1qfSInn5KjGs+DI/UCXxjMmyxrTGagx2dA2Ft/g0nRBrYElONoMBqKbFvbyeoQ//JiwJKkbLD8kPIi1bNL2Eui1XgRmwxOk+ZVST8ffkw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00f3673e-5ce7-4f9d-7cdf-08df5f5a1fce
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:01:19.7588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fW3OkCBUeAFcIXdsVmXyX2WfCsVRiBSOwR+36/AG0nC/f9k8YFVfnYFyBZ9+b83bMU/9kwqXG36liqqHOdvRPyth0GLhZysNkZmfUL6VJT4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS1PR03MB7919
X-Authority-Analysis: v=2.4 cv=YdUodARf c=1 sm=1 tr=0 ts=6b291514 cx=c_pps
 a=QQ0Rro+ZityDt3mHPSrFtQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=pGLkceISAAAA:8 a=JWZwSkmMsIKCKmaZP0kA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: uWMwStClrd-ymlhk8SUMbhkjcO_z9L_8
X-Proofpoint-GUID: uWMwStClrd-ymlhk8SUMbhkjcO_z9L_8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX0Utw5wJb4/9s
 4nzBffby6jOOst9qSrZ4ydG+iR+vwIWHOCo3ZT3REIhkA9ZK7rFPoUpshFz1Op80aiZubgS0Nsw
 Z14NECgjMXkxF9C6RJybnlWlmBrzu8CtTzTUbpm1OIXGp+x1S1gf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX6kLu6T/1P169
 CMhJx1HBTmP4KGzrkeRJP4S/aORjyn+qRGRdp+SmfbapVAHtYaiIJf+NMReEaPeQ9hqdwQR2T7R
 1hePcZ3PLFgS02iFfD0Z37cwO/DKtMFxXALHm1cO/XCnqAOYFXw5cqsDFgbzj6WQPJLGsyDYo8p
 Msbn6GWgTBSHjAzOcBApMyq3ery4gj2TRxUQg74o8Cyf+SbvMqgTwJRNrPIApIo6X4l7n9pgDhH
 9Y9BiH1s6XIBxBshH8YsQoMPoIgM/QV6I/V2JSU7pfM30WaxiHHoGA2TO8uMt7cUUREMGz8bT1A
 aIBkYXsi6eRTxtRy73UQzS3m68vTF60xzbmHb96+QgGhv3q742ymiyyfe6Bq1s3qPUFV9zy7Nlr
 vqdUzUP9gO8tv61Qr63s6A66DJ1FC90RYP7m303vikHsJKEPM4e5ndEvIJzFuLsxg0NtndJpSbJ
 gemLQsM3VxnrGD2QOIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 adultscore=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

Hi Uwe,

On Mon, Dec 21, 2026 at 08:41:39AM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Sun, Dec 20, 2026 at 11:50:59AM +0000, Nuno Sá wrote:
> > On Fri, 18 Dec 2026 16:00:21 +0100, Alvin Šipraga wrote:
> > > PWM chips' .ops calls are serialized through a per-chip lock in the
> > > core. If the chip advertises pwm_chip::atomic = true, an atomic_lock of
> > > type spinlock_t is used. These locks were introduced in the blamed
> > > commit below.
> > >
> > > pwm_apply_atomic() may be called from any context, including hardirq.
> > > Indeed, of the few users of this API, pwm-ir-tx does exactly that: it
> > > calls pwm_apply_atomic() from a hrtimer callback which - on
> > > non-PREEMPT_RT kernels - runs in hardirq context.
> > >
> > > pwm_apply_might_sleep() is basically the same function, except that it's
> > > not allowed to be called in atomic context and contains a might_sleep().
> > > Internally, both can call ops->apply(), wrapped with the equivalent of a
> > > spin_lock(&chip->atomic_lock).
> > >
> > > This situation can lead to a deadlock. Consider an atomic PWM chip with
> > > two channels, one consumed by a user (P) in process context, and the
> > > other by a user (Q) in hardirq context (like pwm-ir-tx):
> > >
> > >   (P) pwm_apply_might_sleep()
> > >   (P)   spin_lock(&chip->atomic_lock);
> > >         // IRQ fires for (Q) on the same CPU
> > >   (Q)     pwm_apply_atomic()
> > >   (Q)       spin_lock(&chip->atomic_lock); // deadlock
> > >
> > > The problem is that (P)'s spin_lock() didn't disable interrupts, so it
> > > got interrupted by (Q).
> > >
> > > There are other APIs besides pwm_apply_*() which lock in the same way,
> > > and for which the above scenario can be rephrased.
> > >
> > > With a synthetic reproducer in QEMU, lockdep rightly complains with:
> > >
> > >   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
> > >   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
> > >   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atomic+0x35/0xb0
> > >   ...
> > >   locks held by pwm-dl/0/64: 1, on CPU#0:
> > >    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_might_sleep+0x46/0xb0
> 
> When you write about a synthetic reproducer, does that mean that you
> found the problem using some static checker or AI, or did that hit you
> "in real life"?

I didn't hit the deadlock in "real life", but I stumbled on it due to
some related work. I am working on an RFC to deal with a pattern found
in some subsystems:

  if (provider->atomic)
    spin_lock_init(&provider->spinlock);
  else
    mutex_init(&provider->mutex);

  /* ... */

  if (provider->atomic)
    spin_lock_irqsave(&provider->spinlock);
  else
    mutex_lock(&provider->mutex);

... by trying to collapsing it to a single object/lock like:

  dynlock_init(&provider->dynlock, DYNLOCK_SPINLOCK / DYNLOCK_MUTEX);
  dynlock_acquire/release(&provider->dynlock).

Why: because I found myself repeating the pattern in some other work for
the reset controller subsystem, see [1].

[1] https://lore.kernel.org/all/atcf1PFVcn5pdsVO@analog.com/

So as part of the RFC I thought I should show how the conversion looks
for existing cases: regmap, pmdomain, and PWM too.

And when I got around to PWM, I noticed it's not using _irqsave, which
seemed a bit weird given the pwm_apply_atomic() API. I used AI to check
if there are any truly atomic users though, which found the pwm-ir-tx
driver as a relevant example. But the patch, blurb, and its provenance
are human :)

I figured it's worth sending a patch outside the RFC because it seems
like a genuine fix. The reproducer was AI generated so that I could
convince myself that the problem is real, in leiu of real hardware. I've
attached it here if you're interested but it's nothing special.

I didn't cc: stable here because I'm not entirely convinced that this is
an issue in any real setups right now. At least when I grepped the
mainline devicetrees for pwm-ir-tx compatible, I didn't see any
concurrent in-kernel users of a neighbouring channel on the same PWM
chip. But with the sysfs interface I suppose it's still possible.

> 
> > > Fix this by using the spin_lock_irqsave() variant instead. While it can
> > > arguably lead to longer irqsoff periods triggered from process context,
> > > the underlying PWM chip is atomic anyway, so it should be relatively
> > > brisk in its ->apply() op and the impact should be quite minimal.
> > >
> > > On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
> > > doesn't disable interrupts there (it's exactly the same as spin_lock()).
> 
> So on PREEMPT_RT there is no issue, or on PREEMPT_RT this patch doesn't
> help? I think it's the former, right?

Yeah, I didn't want to get into the weeds on the details here because
the patch blurb was already getting quite long, but...

On PREEMPT_RT it is - at least in theory - en even bigger issue if
pwm_apply_atomic() is called in hardirq context: not only does regular
spinlock_t sleep, so you have to use a raw spinlock, but the requirement
trickles down to the PWM chip drivers too (i.e. they also need raw
spinlocks). And I can see at least two atomic PWM chip examples using
normal spinlock_t: pwm-gpio.c and pwm-atmel-tcb.c.

In practice I think it's fine though. Most hardirq stuff is threaded on
PREEMPT_RT anyway. And looking at the users of pwm_apply_atomic()
in-tree, I think it's not an issue in practice:

(1) For pwm-ir-tx: It's using an hrtimer, which on PREEMPT_RT doesn't
normally run in hardirq context. See:

static void __hrtimer_setup(struct hrtimer *timer, enum hrtimer_restart (*fn)(struct hrtimer *),
			    clockid_t clock_id, enum hrtimer_mode mode)
{
	bool softtimer = !!(mode & HRTIMER_MODE_SOFT);
	struct hrtimer_cpu_base *cpu_base;
	int base;

	/*
	 * On PREEMPT_RT enabled kernels hrtimers which are not explicitly
	 * marked for hard interrupt expiry mode are moved into soft
	 * interrupt context for latency reasons and because the callbacks
	 * can invoke functions which might sleep on RT, e.g. spin_lock().
	 */
	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !(mode & HRTIMER_MODE_HARD))
		softtimer = true;

	...
}

But if you have an hrtimer with HRTIMER_MODE_HARD then it will still run
in hardirq on PREEMPT_RT. That not the case for pwm-ir-tx though.

(2) For pwm-clk: It calls into pwm_apply_atomic() from its clk
.enable/disable ops, which the clk API also says have to be atomic. But
even the clk core uses a regular spinlock_t here:

static DEFINE_SPINLOCK(enable_lock);

So if we were in hardirq context on PREEMPT_RT, calling
pwm_apply_atomic() with a regular spinlock_t through the pwm-clk driver,
then the first offender would actually be the clk API not using a raw
spinlock, not PWM. So I think we are fine.

Suffice to say, unless there's a genuine usecase for using PWM in
hardirq on PREEMPT_RT, the issue doesn't exist. And if there is, then
the PWM driver API has to require all atomic PWM chips to use raw
spinlocks too, and so does the PWM core. Which seems like something that
can be done if and when it is actually needed.

> 
> > > Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
> > > Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
> > > ---
> > 
> > IIRC, we should have ways to see if we're already in IRQ (or user) context so we
> > could, in theory, decide what API to use based on that. But likely not
> > worth the trouble. So...
> 
> I think you cannot. (P) above runs in user context and so would choose
> the non-irqsave variant yielding exactly the deadlock this patch should
> fix.

Right, and I think it is also frowned upon to do stuff like that, here's
an example from Linus [2]:

[2] https://lore.kernel.org/lkml/CAHk-=wht7kAeyR5xEW2ORj7m0hibVxZ3t+2ie8vNHLQfdbN2_g@mail.gmail.com/

Kind regards,
Alvin
