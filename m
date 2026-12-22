Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797934896;
	b=sYHP4sQK3HY725cSPiOa8odR/iNkxyesai+r2VCId/l+rELXzDuyOA3czM/5cbw4qxKv
	 DbMIATUOXdCHoie2NJdbLkugVvvsieNiN0VkhGxaNby12INaJdtdqlcKrKWt+izoAnbg8
	 w9xugh9T8K+Rh1e8UXD63xu8PUUebopz+gNCipTjyA4RVFzkRXxNbrC1W+e7u11sWVke2
	 FHKBKNPdkZNthEDltf6PjaYPVMdyebXx5u3nGq3woeo+rCDSMB2UpRVY7NNeswCRKPPqZ
	 u8h5g1CKFRo1fMpuC42uchK1ElfxuxS67d+d5kUk7qD5lkSYV2K/0K+ZV3HuDFVYj8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934896;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MkhcQb6dF7NZSPKpdPknilZlzeWh4pVL8lUGFd8u3LA=;
	b=d/djlwFXFjfC0zaxK2z89X+cy3UN+Q4ubtcop4AbvOqUgXoQ1Zc90hYvPMOc2FVvCCqT
	 D3FjsGCNvAuvJbx9oRDp5hm04CaCCWcxSkrAt04CBMTBFqL8ADFDRYJClH2mQG9JwmN6W
	 2xWtNNVGbEDvT9z2R5b50MxH5CAuRJD4u7QyPxgxcEKwUUeAOsU/DZAZu6R4vHHHDCxDl
	 LWP4vcWMV4w6KJah9pwNga48uktY82bydN3PpvjzHQD5m2lA4KB5xN7TOb/kg050JBvsZ
	 HxNq4TvCJYfhMhe5mirCka8m+nlU+IQL2l0YhpX9LRSS3H6lNJVRBT+yp9+PZREnXZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=DDdnbDAM;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=kJBRIqEc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1698606A31A;
	Tue, 22 Dec 2026 10:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1698606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=DDdnbDAM;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=kJBRIqEc
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9AdNm3612428;
	Tue, 22 Dec 2026 05:21:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=MkhcQb6dF7NZSPKpdPknilZlzeWh4pVL8lUGFd8u3LA=; b=DDdnbDA
	M8nhGSiJMfVV9sSU5lTX3lE73nYCsT5u7zx+VR/iSfAybYUBgr1SDIgXxly7eTO2
	C8/lg9KNagru5eOR+LHBQNcfeqZyrcYS+lFkdai3roli0PovvHURXTa5q5iUMOuJ
	By5Jfmo/H7dywKbku1Rb/15SWDpSDv7kCkqSEBdK7KRohQjbdCFMKz9CYNLXYhTy
	lKHIl/9VOQ5vIH+0DLTyAAtA2aew3Y6o6mXjZuyeN7RH6FyirLlkA3MDKFN4wbzV
	skKCyavcD6ceKnvQCLcx+Nxxz2XFx4MWpYUfjSi4x8OmAGEyEyTW7gnyrRkTRXEL
	fkJn5sVhfA8n2pQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=MkhcQ
	b6dF7NZSPKpdPknilZlzeWh4pVL8lUGFd8u3LA=; b=kJBRIqEcUOucFzlXEV4r9
	CXhi8Sl879j4ftDglsVguPxNfPJMX7TG5zJWejyTaSg9SWD45SDX7Tz2EeOuuwDu
	nLk+AegodmKaOA/zzG+AGhX4InWhvZuBG9v1l8Z6p9TTrwpnfQ6AGoB29B7KfsMT
	XQKAQy0tEi6cY6vSzeQjj5w4wKK40UYc8ad6wBSv52jOdujxRZgjw2/FusrG8eSy
	ny7xedSvT2TQPxcQ/TSTp/hdvoo7n/9m2ctXW91bShNSQ8eswp/a2tPaZxd/eder
	GQvs3g+AeyC49QbkANy5HPxIHNbhUBZt51CC3L+qZnROslFBkgnkWDzULy4ICLMI
	g==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012064.outbound.protection.outlook.com [52.101.48.64])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpy3meg9j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 05:21:17 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JGGrUOGSOgaHzJqxmo34HILKVCfm5mkpdT2iE1YcDuJZ0uQS7RgnEG0TFW8sXLajPkkpmG7vevlkjSHh7uacmxVFliobRpLjbCcu4xuIiFDInjVOYWC6/IaWCQUr3s9sUgQy6RI9m3VwAMUM5oqzj8ENYapWT9PEGMRUZ71IORJaMHDnISzzJq/l+Oo9tD1OWkjVLUjlVX2Q77GzNc6tmpoWiUYhgK4+dzxGkBQa/WI5e+DfTc4ozk2SwwBK99qo/Mjcbgb7lq7r550oAMmOCAGavw4M60YdVRIz5FVoXRumuRFqMGh+fJATumHJiwVw56rLOi1Gm8m59Ae+9e7Wfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MkhcQb6dF7NZSPKpdPknilZlzeWh4pVL8lUGFd8u3LA=;
 b=c1VgRPXRfHJR/OW/HtQKQZZKg56yjB6vTBVlmVc0z23oR7mUTX7TqIZjkZuGl+xJkvCHlRBB1TKff6VUHYUIJ267IXSEn+FD6sLziEKZYV3diWAeH/P7uAoK++2EMYPRz5kDFRGnzoqNYXB2mqSmtGQcHlTGiLEUwtZYGkGN1uBmsaIC6EPIrm1WM2VbIC69sal/p0feXN3CRyG72Nx56KwdKmPPDu1fdWc3AFa5tRASSsuCzHd1sd/XFx2r1B9q8IZ83N9ddLkWIp1aHKAci0T7f9gVKuCqOyjxq9GpmlG/ssGGIPtpsCj2Tbx688oSm+knh2yHrTLsp10vO+aIeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SACPR03MB474839.namprd03.prod.outlook.com (2603:10b6:806:542::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 10:21:15 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:21:15 +0000
Date: Tue, 22 Dec 2026 10:21:10 +0000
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
Message-ID: <20261222102110.8835455028174b23@analog.com>
In-Reply-To: <ayj_bRarMD-CXFA7@analog.com>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261220115059.b3ca24f37e62f09c@analog.com>
 <ayjVtBhhDXiFiv4e@monoceros>
 <ayj_bRarMD-CXFA7@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0092.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3f::11) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SACPR03MB474839:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ad48a70-4197-4bdc-6186-08df60154f41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|6133799003|10067099003|261009223027099003|18002099003|22082099003|261022113327099003|261022075727099003|261022105027099003|261028144727099003|261021130227099003|261026121527099003|261026140227099003|261021123027099003|261022115727099003|261021121427099003|261021135927099003|261026130827099003|5023799004|4143699003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	mOwcNjd9wCblj6YAOMRiHNmLHgfiNO7RGAvR6xMCYSDzNxPMZYuBES4M6mhXgMpWUHAxjTdH0w/TfP9I5w/GAzxrd9L73q+0AZ9tyqmdm32SL54Kid9Xr5gr4I7SRr21oYmpwXutOhpIuIU4qI9tL9vBFxB2YUuth0DwFYekyreSY64dtexz2PiDXjGVnHjXVYIomDi8qfndHdPSf/XtBPvil9aSPd+kjEWLm5GaOhATtlzrQ6FNITDFMHU1aR8yuJmOJTTpWFgNtwJPan196K2jFou1gi+yg1y5dkVWKjoRe5CjLxGQEz1VdGoGYSN8sdcsIDikDQwZkKzU9SQhJ7gTp7PXaFaTS8yQkwqcyGiJKoNG29VH3qXVWUjLuFTHfS2S6H1vUnTj+/0LZkpOWbJGkinP9AlvUbKNf97F291AZ+GYAxCWh4Oq2oL/IL/rtcquYLcT6hIR1V/J3A309wmGG3e6ivf5nCOcb4p6DE89BobHwpoWhlxM6FysTCoBunIMbjuQ4Cfg1wFJGP/3afStc6S9rS8e+k+xDJAy79rrUPvU6gV2c9ZCNG63wZOTOI1UywhbCH6zBAI6c3Z/t+R7hYlAWZB9OHJzxUPxtOKiZNdSNCvMTehxInpU5OcE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(261022113327099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021130227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022115727099003)(261021121427099003)(261021135927099003)(261026130827099003)(5023799004)(4143699003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cDhqcmt4VEVVY2lwalZHdmdNRHpyYXFKN0YrVzJKcTI1eFBPYitjVmdleElx?=
 =?utf-8?B?aW5VOW12ZEM2YkJhZmVWZDBHUS9BSGRGQ1gxYXNHb2Y4UmlhYU96SHd2dmFw?=
 =?utf-8?B?V0RyKzJiUm1PZ3ZBWkVhWnNENGlTcGEzc1haWS9nWUxBNHQvMjAvMWJEa0s2?=
 =?utf-8?B?aHg4T2ZpR3lod0d3eHVjSkdHQWpqMlozWFZQbFFRQzJBTlpud1UvcmVkOEtj?=
 =?utf-8?B?bkx5QnBkc1Y0S2J5azVmYm9vNllqRW5MWG15ODh5S0lhNnROWE9OZ0Y5MkFB?=
 =?utf-8?B?a1d2NCs4ekJSVWhubHA3NGc1S1RrbmRqaU5zaDhJQkE3aERTcUgxRWpraktP?=
 =?utf-8?B?MWtOTWhnVS83SWpVS1lCMzY2TUNhUlE1RFN5WllQMUhxaDllTlBDWTBnU0Zk?=
 =?utf-8?B?dVU1dWxXMjRTZ3hZVHh0Smc0Z2tobDlXSlY0UTBQWWJxc1Q4TVB1SXluZWFu?=
 =?utf-8?B?M2FLcElKK3hvSGxVZmd5ZnY3U1l0WHlvMGJUcldoK2xIWXlVd0IzOXFLdG5z?=
 =?utf-8?B?STBIampKV2xpQ1YrNjJ6WS9xTm1zL3V3Z1VxQUdUUVVON0dZbjVGYy9TZEty?=
 =?utf-8?B?K0ZlY2dwZWM5bGVPUnNFamkvZ0FQTWRoeWpESWM5ZGEyN1NXVkMrT1krU2RC?=
 =?utf-8?B?TDcvaS9JWURSWVdmV0d0VS9kU2gzSXZmdG5oOGhRVVZtVkRCWWlVM0tHaG1p?=
 =?utf-8?B?dHM3RytnUmhBa01lZkFVVzVFd1hOc2o4NHRTdEZPUmFLbStJbk5ndjFucDRh?=
 =?utf-8?B?NXhKS09hZ01iQjNtbXpMQmlHVFY5QlRLUWJSd0hEbGs2T0FtOGdFN1gyb0lS?=
 =?utf-8?B?Q2lOV3lsL2tibERGb2NPN1h2S0NkNDd5SC95eW1EY0JpTkNXS01NcXA3WGVT?=
 =?utf-8?B?QXBQcFZXYjZzV3NQS2I2aEdkRnNMSFhENllWZWJ4SnRweG94aG81dXdpQWhH?=
 =?utf-8?B?R09GWEVSVm1QaGFtOXJ4Tm9nLzBWc2dIMm5kYUhzWENWYm4wVlhuK2wzTCtu?=
 =?utf-8?B?Zm5pYWsvM2hoS3hsMGxQdlpTZGFuZzBUYzlpdmxwSnBOR21mcmltdThxdUFP?=
 =?utf-8?B?ZnRUcXhTZ3VBdjhiR2J4eDdFMGNZTnJJeGxxelRweXMyQXN4Ti9MdUR4WXI0?=
 =?utf-8?B?UDhNVEtiZUx2VCs1RU9UWE9vN2tNNERaYkIxWGhqWmdsWU9mQS9zeXFaTW1X?=
 =?utf-8?B?cXY3Tm9SWU9mT1NpMzViRzIwNTBKaWROczBYRGJTL2ZnNWl4dmxGSzcxTTNK?=
 =?utf-8?B?YUNhYkMzNW5KNG0rekNETXZ0YnR6cXFtWE5ycU5JcE1EWm44OERieEhKcW8w?=
 =?utf-8?B?R1FkY3RQd3hVVEJxVjZ6cXZ2OVk2V1luaTFvV1JtYk1LcWVXeit6UGRvM0k4?=
 =?utf-8?B?aXRaOGNJOWFWbmpnaU8zU0NRY0dUdGc4OFMvd0FaRnBBa1NHNUhKaFFUSnNv?=
 =?utf-8?B?Um8xUWxPUGhFcXplQ3BabjQwU003aDZueTF3Q01qVFVOa3NwR1RJTlE3aDQ0?=
 =?utf-8?B?Q2syOU03WjQ1M3ZLQTVpV3dEUnJpN2dkYmkvQXFvZzhyeGJZSFpkajNaejBF?=
 =?utf-8?B?VWxSdXFETHJmUHAremN6T1d6N0M2amttb0ZtQUkzM0pPNnJ2WnlrT0Q3UlNt?=
 =?utf-8?B?MDMxekl1c0RhVFhhaDEwZ0ViVE10VFNmUk9YalNkdzBTOGdwYjd6aHVXUmdL?=
 =?utf-8?B?NkJidmdFemR6enV4aEdYc2pNdkFZNzROL3FVQWNXK1V1YTlRTWRhTWVRb1la?=
 =?utf-8?B?TjhzaC9LTTNVWjVhSWdZK2p6MTVteGRVUFpUNmFUZlR5cEJEZXoyaW9hZC9v?=
 =?utf-8?B?Zk9SYUhyYVFzQ0VpZ3JCNTdNQnVFYi83NEVpaFNrQ3NWSGtBSlBuTHcySlpr?=
 =?utf-8?B?OW5pbUxiVWhnQklNUDRHY1FMbDF5UHhLNytiV0hyZ0oyYUtFZGtWbmpkOUk2?=
 =?utf-8?B?akFUd3UxUzUzcnh2RW1kUXJUM1FPWGFnQ0lBOGJ4ZXhYMlRWYnhYeVhIVEhO?=
 =?utf-8?B?QmRBYUY4Yms4dFhsdWxDajlCME5qR1lJK0J0QnRzZXJMajRFV3pwclpPbHRD?=
 =?utf-8?B?VW1GZ3RETXBkL0JpUy9GQkRFcnJqN0FCcHI3WllYTTBlZ3pIdlcvOGREdHd3?=
 =?utf-8?B?c3RQNW1CclBqa2xQdCsrdWVvZHFhMThZRlZBWkxZcmNxU2pQaWtJWUg3Yng4?=
 =?utf-8?B?SHZXWU1IYjhlREwzZ3VXaHhDTXlsQzlaaE03MXBGYVBaQzd6T3NJbjAvMU9k?=
 =?utf-8?B?RU8zU3N4RGFLR1g0UEdKNzdRZmdSbG4ycUFWcFFhdytmUW93c2MxWWFuTDFL?=
 =?utf-8?B?ckh5Ym9IbFI2c2hDRUtVNWdQTUlsSlo2eTI2SjZsR0VyQThFZ0lXT3lKc2Js?=
 =?utf-8?Q?OnMAJTkVw9MPYk2v1RDkxiMi14tCARi5qH+fOpbyfUm0E?=
X-MS-Exchange-AntiSpam-MessageData-1: EQYYqhkfdX42wQ==
X-Exchange-RoutingPolicyChecked:
	erKhF44AFWsOZLbV5cIHVCnxV/WucMgRZHiRCAZlhIU5L2sxPutUqePlRufjW8RX8T8S7OV41GVN18EBh++iW71041z3zLCzM9H58iI8Sb/tD++C266MK33c6kQVLSreCcDUA7iyR59AB6BcXWctbX1jctUOpIdFaRnyB4/I0VnFR/bt+9OlZX7lqLLXMeX5MjDDoK/996wgRn2FlhBMUMDFPNNkfFpo63qADvA/yXsvxcyN8iud/hUIkZ0h2vYjpNIf+nHz3zzm1ozI2gdpBK18mZOpixSrepAeTUmfZkgGDY6zvTkC8cu+pzzjgLPHS4yMhGuSvg4QWFCG5vWiHQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ad48a70-4197-4bdc-6186-08df60154f41
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 10:21:15.3558
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g/YxU4hPFOMq4guqMZr8dwAN2TTrwljbvSkiwk/02tejRWsbbxb4ANQ7OOolzDlWhik0WDDL8K/Y77dNHXKteg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR03MB474839
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX/PNDayiO2yEf
 L/maFaTeClFuMZ9r8QbFzXCG9QyLFzzpyA20k1bARc00H5/Bf+ehK2KJYKRj0AP8Mmndh5Vl0oW
 W8QoRGsgfBfsTWkKO7ul8EgYSeru+7QWxuhHWaAkLgsWaMW3hG8AoVj2M7zDVXLPCnvffcmFhSU
 jEbd1ACwK2HFFKr82/W3hVNZhYoOCCy5AhFOnz3as6w7bFD/+1L4mkfGqEfEYUGy5trmBV7xk5C
 WBurFpanTGLLpk8wLKfKgw3wrDnYI7UMCvhFi+cTSvmFLWr2aFVUCUdDbiw8ftjfft7LB/xOKnO
 J6bgki3vKWgfZgfP0PMeV6aGgOFI9rSVUXH4fuQgO5aZyW2yLoyoekSwrjGC3nhk70bqCC1RavD
 Oj/SEq681g/c7KoCDW39lXp9RlDjRg/XSIbzMYhLpANlIw8zvyLblpHWckodzXQXIAAoZhp9Suo
 o2ORTqKzFU0dwNtA72Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX/wD0a6l5RS9I
 m0IF+fZvSEdX8f6+i3AAAY1ITUEsiFtNr79DPO6a8CnBaxKv2RuW1Ocptutj9gjEmhywFUT5qSc
 c3+9/LWEhtUHfWQI4FHpXKh/oQuhLL36fa7sKr+IKXpUu5fBWM21
X-Proofpoint-GUID: ZuLDcqTVdOT7W2RBLZr1FL05FMlx05b8
X-Authority-Analysis: v=2.4 cv=e6KT2qp/ c=1 sm=1 tr=0 ts=6b2a4f1d cx=c_pps
 a=bXuiN9e40kCijJrvSl1c5A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=pGLkceISAAAA:8 a=-K1S8L23FPbXc81eekkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ZuLDcqTVdOT7W2RBLZr1FL05FMlx05b8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220025

On Mon, 21 Dec 2026 13:00:57 +0100, Alvin Šipraga wrote:
> Hi Uwe,
>
> On Mon, Dec 21, 2026 at 08:41:39AM +0100, Uwe Kleine-König wrote:
> > Hello,
> > 
> > On Sun, Dec 20, 2026 at 11:50:59AM +0000, Nuno Sá wrote:
> > > On Fri, 18 Dec 2026 16:00:21 +0100, Alvin Šipraga wrote:
> > > > PWM chips' .ops calls are serialized through a per-chip lock in the
> > > > core. If the chip advertises pwm_chip::atomic = true, an atomic_lock of
> > > > type spinlock_t is used. These locks were introduced in the blamed
> > > > commit below.
> > > >
> > > > pwm_apply_atomic() may be called from any context, including hardirq.
> > > > Indeed, of the few users of this API, pwm-ir-tx does exactly that: it
> > > > calls pwm_apply_atomic() from a hrtimer callback which - on
> > > > non-PREEMPT_RT kernels - runs in hardirq context.
> > > >
> > > > pwm_apply_might_sleep() is basically the same function, except that it's
> > > > not allowed to be called in atomic context and contains a might_sleep().
> > > > Internally, both can call ops->apply(), wrapped with the equivalent of a
> > > > spin_lock(&chip->atomic_lock).
> > > >
> > > > This situation can lead to a deadlock. Consider an atomic PWM chip with
> > > > two channels, one consumed by a user (P) in process context, and the
> > > > other by a user (Q) in hardirq context (like pwm-ir-tx):
> > > >
> > > >   (P) pwm_apply_might_sleep()
> > > >   (P)   spin_lock(&chip->atomic_lock);
> > > >         // IRQ fires for (Q) on the same CPU
> > > >   (Q)     pwm_apply_atomic()
> > > >   (Q)       spin_lock(&chip->atomic_lock); // deadlock
> > > >
> > > > The problem is that (P)'s spin_lock() didn't disable interrupts, so it
> > > > got interrupted by (Q).
> > > >
> > > > There are other APIs besides pwm_apply_*() which lock in the same way,
> > > > and for which the above scenario can be rephrased.
> > > >
> > > > With a synthetic reproducer in QEMU, lockdep rightly complains with:
> > > >
> > > >   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
> > > >   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
> > > >   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atomic+0x35/0xb0
> > > >   ...
> > > >   locks held by pwm-dl/0/64: 1, on CPU#0:
> > > >    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_might_sleep+0x46/0xb0
> > 
> > When you write about a synthetic reproducer, does that mean that you
> > found the problem using some static checker or AI, or did that hit you
> > "in real life"?
>
> I didn't hit the deadlock in "real life", but I stumbled on it due to
> some related work. I am working on an RFC to deal with a pattern found
> in some subsystems:
>
>   if (provider->atomic)
>     spin_lock_init(&provider->spinlock);
>   else
>     mutex_init(&provider->mutex);
>
>   /* ... */
>
>   if (provider->atomic)
>     spin_lock_irqsave(&provider->spinlock);
>   else
>     mutex_lock(&provider->mutex);
>
> ... by trying to collapsing it to a single object/lock like:
>
>   dynlock_init(&provider->dynlock, DYNLOCK_SPINLOCK / DYNLOCK_MUTEX);
>   dynlock_acquire/release(&provider->dynlock).
>
> Why: because I found myself repeating the pattern in some other work for
> the reset controller subsystem, see [1].
>
> [1] https://lore.kernel.org/all/atcf1PFVcn5pdsVO@analog.com/
>
> So as part of the RFC I thought I should show how the conversion looks
> for existing cases: regmap, pmdomain, and PWM too.
>
> And when I got around to PWM, I noticed it's not using _irqsave, which
> seemed a bit weird given the pwm_apply_atomic() API. I used AI to check
> if there are any truly atomic users though, which found the pwm-ir-tx
> driver as a relevant example. But the patch, blurb, and its provenance
> are human :)
>
> I figured it's worth sending a patch outside the RFC because it seems
> like a genuine fix. The reproducer was AI generated so that I could
> convince myself that the problem is real, in leiu of real hardware. I've
> attached it here if you're interested but it's nothing special.
>
> I didn't cc: stable here because I'm not entirely convinced that this is
> an issue in any real setups right now. At least when I grepped the
> mainline devicetrees for pwm-ir-tx compatible, I didn't see any
> concurrent in-kernel users of a neighbouring channel on the same PWM
> chip. But with the sysfs interface I suppose it's still possible.
>
> > 
> > > > Fix this by using the spin_lock_irqsave() variant instead. While it can
> > > > arguably lead to longer irqsoff periods triggered from process context,
> > > > the underlying PWM chip is atomic anyway, so it should be relatively
> > > > brisk in its ->apply() op and the impact should be quite minimal.
> > > >
> > > > On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
> > > > doesn't disable interrupts there (it's exactly the same as spin_lock()).
> > 
> > So on PREEMPT_RT there is no issue, or on PREEMPT_RT this patch doesn't
> > help? I think it's the former, right?
>
> Yeah, I didn't want to get into the weeds on the details here because
> the patch blurb was already getting quite long, but...
>
> On PREEMPT_RT it is - at least in theory - en even bigger issue if
> pwm_apply_atomic() is called in hardirq context: not only does regular
> spinlock_t sleep, so you have to use a raw spinlock, but the requirement
> trickles down to the PWM chip drivers too (i.e. they also need raw
> spinlocks). And I can see at least two atomic PWM chip examples using
> normal spinlock_t: pwm-gpio.c and pwm-atmel-tcb.c.
>
> In practice I think it's fine though. Most hardirq stuff is threaded on
> PREEMPT_RT anyway. And looking at the users of pwm_apply_atomic()
> in-tree, I think it's not an issue in practice:
>
> (1) For pwm-ir-tx: It's using an hrtimer, which on PREEMPT_RT doesn't
> normally run in hardirq context. See:
>
> static void __hrtimer_setup(struct hrtimer *timer, enum hrtimer_restart (*fn)(struct hrtimer *),
> 			    clockid_t clock_id, enum hrtimer_mode mode)
> {
> 	bool softtimer = !!(mode & HRTIMER_MODE_SOFT);
> 	struct hrtimer_cpu_base *cpu_base;
> 	int base;
>
> 	/*
> 	 * On PREEMPT_RT enabled kernels hrtimers which are not explicitly
> 	 * marked for hard interrupt expiry mode are moved into soft
> 	 * interrupt context for latency reasons and because the callbacks
> 	 * can invoke functions which might sleep on RT, e.g. spin_lock().
> 	 */
> 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !(mode & HRTIMER_MODE_HARD))
> 		softtimer = true;
>
> 	...
> }
>
> But if you have an hrtimer with HRTIMER_MODE_HARD then it will still run
> in hardirq on PREEMPT_RT. That not the case for pwm-ir-tx though.
>
> (2) For pwm-clk: It calls into pwm_apply_atomic() from its clk
> .enable/disable ops, which the clk API also says have to be atomic. But
> even the clk core uses a regular spinlock_t here:
>
> static DEFINE_SPINLOCK(enable_lock);
>
> So if we were in hardirq context on PREEMPT_RT, calling
> pwm_apply_atomic() with a regular spinlock_t through the pwm-clk driver,
> then the first offender would actually be the clk API not using a raw
> spinlock, not PWM. So I think we are fine.
>
> Suffice to say, unless there's a genuine usecase for using PWM in
> hardirq on PREEMPT_RT, the issue doesn't exist. And if there is, then
> the PWM driver API has to require all atomic PWM chips to use raw
> spinlocks too, and so does the PWM core. Which seems like something that
> can be done if and when it is actually needed.
>
> > 
> > > > Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
> > > > Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
> > > > ---
> > > 
> > > IIRC, we should have ways to see if we're already in IRQ (or user) context so we
> > > could, in theory, decide what API to use based on that. But likely not
> > > worth the trouble. So...
> > 
> > I think you cannot. (P) above runs in user context and so would choose
> > the non-irqsave variant yielding exactly the deadlock this patch should
> > fix.
>
> Right, and I think it is also frowned upon to do stuff like that, here's
> an example from Linus [2]:
>
> [2] https://lore.kernel.org/lkml/CAHk-=wht7kAeyR5xEW2ORj7m0hibVxZ3t+2ie8vNHLQfdbN2_g@mail.gmail.com/

Nice reading. Actually there was some nice debate and Linus even states
that using this kind of checks in core code makes sense. Still does not
apply here :)

And by looking at this more carefully I'm actually not 100% convinced on
what we're doing (I'll reply on the patch again).

- Nuno Sá

>
> Kind regards,
> Alvin

