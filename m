Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855397;
	b=pRJ0RJYC6Y6puOkpZ//HX1F5bBIJSRyhrmgcwLysYRVgfuW1RMnVf5M1i/rJiS+/Cxzi
	 CbkOPZoxeScEMnlj/htn7UOfAlptHG8V740k6fg9Ry2BKY8/skorTzc9DiXp6JIwHh/M8
	 cohzV05XlbX9pbyfw5LyvQusGOIenmE0xrygOv7IYbIZwxlpVHJvax/ujnWQnjVKXFr/A
	 ABuLb/yr12C2xq4fLMt0MoXHsBJeXAPqqyZOXCfKY8DiC56t7wE3oj6o1JhZIlsFIJHW0
	 4d4hl4gwYOG78qC/fUFanEaHSUJHnHsHNUIjmrZ9wt9Xh5yWMOLHKndwVehMl8dtztw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855397;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sB1kyABr5isAXhpIEh3gvDAnEncwDrsIvb0I/dOj03s=;
	b=gAl3hk5UgNApysEgnap4IsZMezXWdQxXdi5JHOGdBgEBIWLK+CMuirJjjCb74uU0jqQU
	 /SNyGCvRl9sDOGWn0wSj2haRyDgzu9oi5Aw2lRQuhPokQJc2UibK8pSki3MNqrM7VAZcr
	 YQy9Ri9fLY2iP75WvMG3zop2LSP7Ot/xROG3nAFr55pBfgIrTeG9FcHuj9+xwGNo1x0MB
	 l2eIDtaxVccwqlt0SYfyAi4TZshAwjZB1MLPd4U19xEzLrd4IYuvODLy1WVvvZNjKtiao
	 PIWGOwHVb8CJQee4Bo6E4/p5JIBZ4Sr1uhDP6VIuIQW15buhiLELb6HGFQ8ygB8snYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=YfPPC+zK;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OIdoo5vr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF78606A31A;
	Mon, 21 Dec 2026 12:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=YfPPC+zK;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OIdoo5vr
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBThgM2130042;
	Mon, 21 Dec 2026 07:16:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=sB1kyABr5isAXhpIEh3gvDAnEncwDrsIvb0I/dOj03s=; b=YfPPC+z
	Kypq7fblOvKwUPg5/oPjRJb+Lj8WUBALOju578xtPad/95mc4ptcFUEhG4l3VJBK
	w6B2biIJo4Rue0PzomcokBZKRpKUjwDieTx+HL15dWu1ull0xO8uVO3tnkTk53mD
	PUaOJf+//n/apjLlvMvlkTZCdC/KGwbG7vKmwj3DuQTmsCllXpE/xzCEbRxcKBT+
	FD8yEVFuM95lqeL8aIK+g0ETzHJ7XlTwyLtPTtZV0/COqXwUJNad8rAkEHr2a7Yn
	sosRq6RL1UZEHCD91nQqZRj8CiFGfVYxfFJNEOLhgCwsh2YfXHpmwSGb3QLCAy/b
	ZBGSv05AUoodQKA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=sB1ky
	ABr5isAXhpIEh3gvDAnEncwDrsIvb0I/dOj03s=; b=OIdoo5vrhZNIYYK4Z/Mxi
	rqTQESVkgNweTohZyIejupcj5h3ZOOJQ23T6gAhYTyW082cqZk6CnFaG9e4EDuet
	CH+Vf2y4QQls+GxXaEo7rGCPELWoCwohgZYd6YEJAb3DqktyyXONKUxHbvlaVPnZ
	D6COz/vMKO7hfSLzVXHiinvsaZ4EMgyAch79mbc44rRUEXe51yz8Uj53lsGzWabG
	zFqHqFW1VtOjCdiIQeoCa7zdIBpechmpSg7+fckAdF9FURz6pyVo5vluHuiWm4yW
	yDY4ZBSiU84IPb2XKF4/V8OjI6kUsaIZRCoiGZ/1ZYKF6+GiyAuzajj7Y6pm+hpg
	Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012021.outbound.protection.outlook.com [52.101.53.21])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jp94jduf6-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:16:25 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=auY0Dx2Pojp8x8JE3KkTV4x8GrO0V6XhGn2qzsH0PUvcftaLkFAxqg0JtKXniwjgiU9LBrYWU3WGIHdIcPZ1I8LN44ueTsnCpM6LgSO/S4/q7nDG0VTtReJA4k4yzZGxVadFAgzk10BeX9bINKvwszPd+fRP/vogGSO9V7rsjxft5E9L7HUOun+TMKb/2VbBzCry7ztbVvSp3ti6DRKEwF7Qz6RGSoxRsq2AWjBN7mFAs3qcYag0nE//BpR4w7mxGpw+ZvvQQ9Wt5QRdJPVHTJbjGTpG5NDVix8ZO4vT05ZXmbPd1wpmg4YI1C5CkkD5pkFU4oVT/IpNVkxa8gPrlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sB1kyABr5isAXhpIEh3gvDAnEncwDrsIvb0I/dOj03s=;
 b=EfpjuAfdBLMOgnEWyxAKuu9wpEZC4Uipb0Wm2XBO2imtin8IGXjJo5Ehx2A0zTd7wJ4kuVTF3VIhfeS2/44APf2CQuJZJSrZU2hrTzwWaKzHFceMUGsIUcQUlwBQ1R5JyzouFd3BB/7XZ2HE+Q9xv2YVUHzs0XKKbUd26MxEfziZ4/bei8D9drP+zmHp4Rm98ARwZETCO0GS+EO0HnXZyO3LHJ3ZPm7xnmlEszsua4PhWODrJ2kBi1QFty6jhUr1WNqHPRWnH8TR9WJi0gLa330Xz24sVuZCxmqffHDxKB6KC5UHKRt43llVNPJdK7ewKbhD9lbGvO0deveJIINZ4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by BY5PR03MB4919.namprd03.prod.outlook.com (2603:10b6:a03:1ef::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:16:20 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:16:20 +0000
Date: Mon, 21 Dec 2026 13:16:17 +0100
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
Message-ID: <aykVh8J11xxxQ1zX@analog.com>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261221104157.h6xlZXrT@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221104157.h6xlZXrT@linutronix.de>
X-ClientProxiedBy: AS4P195CA0022.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d6::10) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|BY5PR03MB4919:EE_
X-MS-Office365-Filtering-Correlation-Id: 84889fe8-916d-43d8-b8d5-08df5f5c38a6
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10067099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|4143699003|5023799004|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
 Sl5V73pyBk8eWyxbb3upYxrNmHgiy4lMLhIE1NIFGgSWFi7+fCs8xEYnT+EeIWbuESQLRLdWEtBWEmqyBSc4RY4u3Q0cOgF7Pk2OXZHaW2wcjohJ1wtMeEZ/TtWZ9qmZXyg/A2hH67esOyNISbCqlL5U/3eBzd3y2/iLh7hIqGsJ8RsA4U/Kn7UP0VjX4VBU+aKxmrVql5KFg+Q/Jk8yKuMPjX2kXVImuJkUtrzx1rTeuSH6UtpsrZLDEHUpDCodyPDsG6Vz7JZjAwUPCIJYNb9+2Sr4pQTRYboFzQwg1sKLFJ+GWgdPxP5g9zdXWrAL6Xni/2aL6lS35XnM9C+nmzchDFHLWMqrpR64JsErLs+AgVJybMeURfqyoAyK5z/fCSOWokASMnYXhitn7BKWqmTqMpFLRwVlTHtVnU3KQMdP54fhnDkcqA8p965FDBByUcuzBFL31Eig0Ac+Gd/GeRl4KWflyBirGD9WAfSJHn4MDBK8c2EpzWCB41gi33iDySedJycarEeVPTCUOEx719ztnkq6nNwdaNs6pA5CMshWu770ZRR1ZrLjH12LRPVRfE+Dy+GaYhb+FjMX54Zz2obAfHUvmbc7+VuXWpW9Otek7d/n5K50YI9aqtbyMqgeslXws+WhB8Ls/BBHPnCM3webYw2ky2fpzJ5nBMLPk0g=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(4143699003)(5023799004)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?NW9YV014UGJxZXFzZ3oybXNZaDEzd1MrQmREWEp0eVc5NzNudmM5RmNwMzN5?=
 =?utf-8?B?VUllRWhTVFdBVW9qRG1xZkhmb3kzZWw5MEVkajU5dnFpUzdYeFBCS2pXbWN1?=
 =?utf-8?B?aU5KSDUrN2cvRVdLdk5kNTdPUDUybXZ4QUNuakVzYk5iL01CR0JtQzYwWW5P?=
 =?utf-8?B?a2NlNGJiOUFMSzVlV2tIaWtudGt5QmNpYmFubU9aTFVPZG13V040TGlQc0JN?=
 =?utf-8?B?VzhsTmxZeS9QYnkzdzVCenhVT1hnYVVURGJ1Vi9kc1BsRVQ4VVp3WHJzQUtR?=
 =?utf-8?B?WTZvOXZCOGdRQkJkT29rRG1ETmhNMWM5bTMvbERsRFBDSXM0VkFycXREcVRC?=
 =?utf-8?B?ZVJZRElCek01VWdGakl3NGNCelRXeldYYUV3ZHcxOU41MTRDYkVqSHF4bll3?=
 =?utf-8?B?WTliUTRTRno2eis4U0Zqbklyd001TmtrZHEwZGdXVjJ3d0JoY2xQZUJvMW9Q?=
 =?utf-8?B?ZDM5RXRydURQR3dVQVZlMHhBS2FSUWNPa1dXMyszUEQyTnIxd0o4eGVOeEh3?=
 =?utf-8?B?T3RUYWo0cmY5THNtMmJSMjFkOUFzL1AraW1WVXh1VHBUeGdwNkloKzJ0NW9E?=
 =?utf-8?B?WEdEeUIrZ1czOWlMeG9FTzB1L1JWZElJUEgxSXh6aXlnYkhISzU4ODZWejdI?=
 =?utf-8?B?Vnp4SCtjVHh6QTdHWndMQjFYcVZLRlNVazREYVYxeFdWMmVNaFBLbU9SN0hs?=
 =?utf-8?B?N1p2a3c4L1N6ZHVTMGhkaC9Ha2hCd3g3TDg2TE1ON1RlSW1uV1NtUkhyZWNm?=
 =?utf-8?B?NGc4QUlFdFlIaEwzWlpRZCtWVVp4Wk51Z1V0M3NBZHZKd1kzdWpYem9tTHFE?=
 =?utf-8?B?czYyUGx4RE9JSCsyYldVd05zUlV4SHRlaytYUWFQYjNlbGp5dmFqV2lZWkh1?=
 =?utf-8?B?Yy9qRXJKZkVjbGIwUFgxMmtwY1cvTVQ2OFRoUndlMVhjWktLTzIyS3liV2xt?=
 =?utf-8?B?MTVIRGlKbVJieXVEeElkNWZlSXJuVmNDRWJxQnIwcHQrayt1NFVzOXZEUXhh?=
 =?utf-8?B?RDJJY2M5OTZmeTdNUVppYVBpNE1uSzFRNE1JdG1TNS9EangvN2Q1c2JsQWkw?=
 =?utf-8?B?YzF6djhCSmd4b2ZWVmlKVmlMUTlCeUJsL1ZaU1ZhS3p4eE5GaUNOOXBhZ2gr?=
 =?utf-8?B?NmlKTktUd0dKQlgxUExXc0V3ZXFEUUN2a0x3TXY0bVZCT0JuN0lRSWhhQXA3?=
 =?utf-8?B?RWNRYktKNW9qTnVWT0pLMDlVN0lnQnFHakpJaC9mRzZYaHNLaE1VTTNPYmcv?=
 =?utf-8?B?QjBReDdJQXpCWGdmaFlrbHFldlc2b0JkeWkwOXRXdmlHOC9JZEJKMG5lSzh6?=
 =?utf-8?B?bUtka2ZTb3hOWEFkWnhtOFhnZGZLcFRNWkQwd1dzWHNsZGdPZW1kaDZjZVk0?=
 =?utf-8?B?SjJpeU5GM1VtMGd3NnFEb09TZGU2NXNUZ2JMdk9UdDRFaWIyN2RiT3NwcUJR?=
 =?utf-8?B?UTRYZjk1bUZMbkRQRUNvbEpTRVVUcnlWQ21zNnE1UG1ib2I2OFhNb1lwcXZ4?=
 =?utf-8?B?QVQ0OFdjNEtjQVRzQk5zNE55QzFpU2lzVjhTdUMwekc2d2dhaTdETHVIYk5X?=
 =?utf-8?B?VEk1K3N5SzhzeHlZd3MwbkVad245V0J0YVN1SzFVZkoyUlBmcGxVNi92cGk0?=
 =?utf-8?B?alovdlQ1ZDJoSDlsMUlid015bEhIdGk1OXN6N3RYamxDZ21JWXRScWRpSDRo?=
 =?utf-8?B?VjRJTXJYa1ptTjJoUnhlWkoyQkUrV25EVDQzMGJnaFY5bVU0a0xTVTk0UTU4?=
 =?utf-8?B?bUFJck51YzBHbjAwWkc1UnU1OEpOTlFYNzJIcittMWQ4ZjFpSkJPdU5BV3Fj?=
 =?utf-8?B?Tml0elM4U3pkcGR4Ukoya0orZXJrTGlWZ3lHUmU3OGZqMXZPeXRoK3VCTmVV?=
 =?utf-8?B?SXczOEpDbVlHRjBCWGJvYjBhUVp3Zi9ZRW9oVjhyREtnN3h4bnZNL0lBRk1T?=
 =?utf-8?B?eUczSUhKdW1RaUVSMk1CeFBSMDR4ekU4cGNRUlhiYjZqbWZ4c0Q1RkpNS3VL?=
 =?utf-8?B?NFlydisxeTQvMmtKQXFObVJZVmZ3YXRpdDZJTzRQNjdEL05UQUJyZGY5Y1I0?=
 =?utf-8?B?L2tFVHFzdGRlaGhkQndWNUVyVTQ2RHBHS0lOSGloMmFKYWY1M3phd29zbkF4?=
 =?utf-8?B?ZzBmWHZPR09lSThidDRTdVFlMTNBd3pIaGVoQ0pGcjZJcWNMQVlwVENRbFpP?=
 =?utf-8?B?QXBGM1hGUWQwQ1l2TUZXcHN1a1VhVTNSUGxXblVFUGFLSmhhMHROV01BRU5D?=
 =?utf-8?B?U3c4OThVY0J2ak5yU0VVVGp4bmpqQUhyVnhURzdLbWErZjZ0eDRaM3VhK0d1?=
 =?utf-8?B?dFhudmRsRjF2OTQ1TUYxUzBHemZ0OVlPMWkzTkQ4VGhheGl6eGhUUT09?=
X-Exchange-RoutingPolicyChecked:
	jU1vwY+eySFEpgctGADOMYX6EsQHq2I5CNiyZspyBMqjDxDdHwtSZxQD/f5tVE1mf62HFJB6TwY2zqzQI4jXU8UWra0NDldX6TEx/yDcJNyZ4LrWpoEnf3TF0SyzK9zxqHQg00h3qUopIpbzKF0Hod/SmqG/i5dKWrFtixkm9wRmQRQR+UCxG3xebuLMvaViR/X/ib6jKjVrOSjOQ6AllIp+wHtOhMg3eHsv428cMlNQtLuPLqprmwaBgdQu5SewM9IotRX6aQXIw5V/ckQxS3LkpM9n8zobw7Lchofa4Aa1eBgUdEKFvFVESKzdyi1O7122cYhwAeGGY58aqUU8bg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84889fe8-916d-43d8-b8d5-08df5f5c38a6
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:16:20.3259
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r0Hl74sjUhM5EeXUbCa63s7iyFbb+l44EfPkyLkkJgxJzzKJOpyw1RzCiNOzVJu1Cqqhhe5yeP3+k8TCxfd0zUVlKLHn0eQRm3RKZU6zeRc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR03MB4919
X-Proofpoint-GUID: My2XMLC8rs4kzll6Wc4kbQBXcHjEyooq
X-Proofpoint-ORIG-GUID: My2XMLC8rs4kzll6Wc4kbQBXcHjEyooq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX2HZYQqrBRRlc
 3isVT3v1T8EZzYcH88Y+uXCJs6kqh1l8/cC3dbOkC9Lo23onDrOKNXasYGCtTrmbEEFGhHFLerA
 u8poaM4oJ05fslJGWyI/0VMWEGEKT5rxchEqVSeTvXwaL4pB29UZ6PcsM9tWsICZAJdPYiXis3j
 3XdJP21T+5P+W9++wwFjBd+J+QfOXLzKO+Vb97jtmqPu8n+I+52HHZ/idlIWYYKrF0CVHQO5Nqm
 C2mlpDL8PzT5rMin/RT5nO4KAWV7XXRhT6yR4s/eS07zNizP54t6M1h63gTcVDPPg4dg+X77Utl
 pXHTUVYurmSSOwIU1haABNDEQI5UJozvRFFrs6CUeJOF3f/u5zD2pNfyRhXQg1T4fRWqDYaa2xb
 dp32Atl5TjrmwCwzUXSY52GxhTP2UuOcnYbE3TYB98+aPhcfqYkjiwZAvqBWu9R1jcjZHv2SYpE
 ZAnLd9wpIvB9rarv+iA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX8Gj+DDFrm0Rp
 j028ZKHVKUdR43pG13WEYVvShUOxrWy1+lzBLODCSj1Vso0AK3U3lQ0qn+AY66trdyYWbXONikU
 mkgHpg2dWL2z1VnFqhn8/TyKgzxcpS7jrj631hUTURSWe+g2sbqf
X-Authority-Analysis: v=2.4 cv=JICuIMKb c=1 sm=1 tr=0 ts=6b291899 cx=c_pps
 a=oYvfaNmKcCZhiE/ts8qH8g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=G-OAazm4TS1hUuGntgEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

On Mon, Dec 21, 2026 at 11:41:57AM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-18 16:00:21 [+0100], Alvin Šipraga wrote:
> > With a synthetic reproducer in QEMU, lockdep rightly complains with:
> > 
> >   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
> >   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
> >   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atomic+0x35/0xb0
> >   ...
> >   locks held by pwm-dl/0/64: 1, on CPU#0:
> >    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_might_sleep+0x46/0xb0
> 
> So the intention is to have an atomic user without any sleeping locks.
> Why is there non_block_start()? It has been clearly demonstrated that
> lockdep would catch any of those.

Ah, indeed there is, but it's only toggled with CONFIG_PWM_DEBUG:

int pwm_apply_might_sleep(struct pwm_device *pwm, const struct pwm_state *state)
{
	...

	if (IS_ENABLED(CONFIG_PWM_DEBUG) && chip->atomic) {
		/*
		 * Catch any drivers that have been marked as atomic but
		 * that will sleep anyway.
		 */
		non_block_start();
		err = __pwm_apply(pwm, state);
		non_block_end();
	} else {
		err = __pwm_apply(pwm, state);
	}

	return err;
}

And this patch is about the _might_sleep() path not disabling IRQs at
the PWM core level, and getting preempted by the _atomic() path. The
non_block start/end section is for the PWM drivers' ops, which AFAICT
are well behaved and don't block. Or have I misunderstood your comment?

Kind regards,
Alvin
