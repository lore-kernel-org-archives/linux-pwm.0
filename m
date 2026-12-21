Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846379;
	b=vFf9glYVObSRY+8KL1vLpCR4m4dkZk/XofiX6S0GUKkoVX7a2eX3KhpP5Sfa33LEPN9H
	 lyS+yyxicmFWsb7KIVRtBpYCKbww3kA1hicNsVlDKGaVjkQOq1hlg3+Z0mzosHp2v4FVE
	 G9Wwp3/vTNWaFunGx/5pNJAHSsr++xwNEm8es8D8PzXYkS0hXgkVCsGHGvzTDaPqpkx75
	 nmbx+/21Bw6D60w5f63SxYCSTiBOwwptSZ1ezqj8zz5guSzhG10QjAAHXaE+AaGrT6GjJ
	 iBSqrMza77k2owyhnQFJ3jNBBIrtDkxOGKjJHGcciEvI1ftaV3SfWe1ZmhPBOam7MTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846379;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i2s//a9gOA7OyQNWONeYHXAiD6N7v5pe+QKJCz3Wpi8=;
	b=v4i5epPAPGMlebxGcNd6TWt2jpwZQJwAsIxZY98vxF/ms/NVNHw08GuD1MGdN9d1Uvnq
	 hf+/G85LXetwee6Vgj3xGoToc4BhHAocL/bU7VFAF5hVwB6zDMGQcgDvRHUYCofjxkINn
	 +EEKREh97Whu8Q+TDwj3+/gY4Q6k+ZGiewZw6kKsbJCTOegufZ/nySmFJe7tlErseUkYc
	 fpEbNUyHQEqpcEJpQ8jd9jdUUOVOzyf1HhRQFTV6V/nIkgG5yXwWX1/Y5iJ7CqRtl+2/x
	 0syyS36Ef8fR6hU3pAEDMqa+699Z1tX4ZJjcHW57qn81ADH+HGpR0mlOeALPC18Pfsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Q71d0n3N;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FSGNI16v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314E0606A31A;
	Mon, 21 Dec 2026 09:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Q71d0n3N;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FSGNI16v
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7qreU2495625;
	Mon, 21 Dec 2026 04:45:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=i2s//a9gOA7OyQNWONeYHXAiD6N7v5pe+QKJCz3Wpi8=; b=Q71d0n3
	N8iVOYOB6tQEf+dYvNfhsM1XTuh2wsVTMGq6SR1VR4O0CBngYNA5XgjdBtSl/Esu
	uDJwnmETSFf4n0B9/Winsx3Fzenpw+NQ+D/Sf7MMY3xUre0uRSlim0eusqLSX45R
	c1LDxspcxfvaW6MqRbWTsS9TVZ9WpptJ6hnI9KTiB3wYz2JAHxeyRHeJqo+FZVeM
	AEBvgAWyPZtLwBrGPqpKnvxjbJHYhuskNDChCQSW8pndoqvXUltDB8uk+VoE+vyz
	l4DV/q8seFv+rC7a0y7abuYfQSHcN56OXKU+ALAHtpbWtXFfttlrfrtIEBLimelT
	eJSq6prqE0sIiVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=i2s//
	a9gOA7OyQNWONeYHXAiD6N7v5pe+QKJCz3Wpi8=; b=FSGNI16v872srSujAEq+6
	QvKduqijYtIRuPG8lfJ8FS/P4nJ8+QKxGZNw+0l2wX/LMziBkLxxMdoCDth22KbU
	Ygvyt+YYIulyeBtldsGVecMppCUFMzXeF1nNWfzYnEn1XOTv5nF8BfNXu4oiwWTK
	NgjKq/VskF+mz8W2DYmVOJQ+8ve4jd0+1moB4+R3fOXcEVpj/U7DobwSREmxZFaP
	C1SXkxEGhhuZ2QtVTWst7K9Vn8YMan/zgK2HOjUv2yQLtYBQs8EMrWnivMDVIlWD
	jB8MPrDhQxKIuW4hgPJR9v/BWHPlmVdjrDR3IAKOfg4YI5srw300x/+zBNH41zn4
	Q==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012032.outbound.protection.outlook.com [52.101.43.32])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jnqq78fxs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:45:57 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LNHJHytkd7hCPrs5JLDfiKOdz1Wxo7FisQoLBLA3fOXoo7q3Okcj1zSA3HoyC8o+vEsk862ELo6WtNoq9eX2Z+7m2x4+b96UCg69fxMQXuZLorrOfsMEkkY2S2W0pAf5O7n0xP4LOfKfC9WbOJCCTB4A65HunNIXKsER5G1ZrebTlw3S89+MD6lLxLpulzPkZmgStHM08qo8cG7rDs3sLnkveDQcUse3y8wFfK9rrbpuqWk/0TS0UMlGR9EmzNgOT1CYAQRqXe875R6WnhdZf5ono70LN0O0i6helEcyzhQoPSjZ6Ng0V+Gq9To/9QlVmZI4U5A6fPl+uUDh0rLz3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i2s//a9gOA7OyQNWONeYHXAiD6N7v5pe+QKJCz3Wpi8=;
 b=I9HK75loJslLqDqchIarn2lsLGq7b0+R6TZkk6X6I4IVH/PHdyqSycg7zoDX1g2dPC9eRMfp4Us/2P7XxiFuUk/mSXSGJXIOJxmEz4yguACn9g4Zw4tgaJrM91dL09gTBCfmSGmKhjmNJE4mWpe9l8mZUuQS2yKwVbL7i3n27mGfDo14It5bHDY0miUSOoMc5JYCXgAKUBkq6Hmk3kacP6Z9Tf693j7Yo/1a633D9gC9GiW+N6sKrKiPR80WM6bndK4xSm/d39Mxvexqd61yKQpoLN9DYKBal4BkmfJEaWJzloc8r554/dQXBxNSp7fLDni9lhgL/EiP5v3tRasHRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV1PR03MB989586.namprd03.prod.outlook.com (2603:10b6:408:3bd::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:45:56 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:45:55 +0000
Date: Mon, 21 Dec 2026 09:45:45 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: =?UTF-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@kernel.org>
Cc: =?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?= <alvin.sipraga@analog.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        =?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?= <alvin@pqrs.dk>,
        Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic chip lock
Message-ID: <20261221094545.905c1663dd0c4642@analog.com>
In-Reply-To: <ayjVtBhhDXiFiv4e@monoceros>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261220115059.b3ca24f37e62f09c@analog.com>
 <ayjVtBhhDXiFiv4e@monoceros>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0017.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::8) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|LV1PR03MB989586:EE_
X-MS-Office365-Filtering-Correlation-Id: a7dcae15-68e5-4ad6-9d0a-08df5f47355d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|6133799003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|261026130827099003|261021135927099003|261021121427099003|261021123027099003|261009223027099003|261021130227099003|261102123227099003|4143699003|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	t218Kja+IQ5WhyrJrYJ9/C5F+sS5hmepq8F8Q36VDEtdvMoU9o405yo+hbb0pAj58lVaJHD2P5Mc9MMrc/fKc5N4IMmyOKBIt5QoMKwJXEbvwzvhhposLazjZCxF/Lw0GBX9Wa44ySG6rkIpw93H1teqfgPxsvxWUUNTt8lLqJewm/oiPwpuqq8DI646XM7tCBlN5xOSqF1hMUcEW3JQkqCOoYN+ioJe2fqVNVOnTcrV2SXutgN0sHWvXJa5Bh2lKC9QQKQO2jKNmNOO5WKsqYdfi7VUoyESK428d1sOC1Q0Yi4i208lvMlvziKQGK3l7YjK0ImE9OXIWLydOCbovByhH52ualv9N/7zCUx3MpIKbjwKTN81B8gVoum6tl6NsbhJ1QOFcchZO9zi9ignHcYZmbnVfvCMmii4doyAtxGrOIdWDIrp0/wknwUIZ13QgomOwbfXT+JSLC1xUr0OSA8aAov2BhNjJZ7RLlO9g2szYQ27bpY33mk/SA7vfaDpXHmcGCLm45q1NaokgxdDICScsvYQg2++BuUI0ugz7KJd5wLvx6MXgoQRT8ALlFNG4Q/iWUw31PX2mP/s7/kKa2jNItWp1PKRBp7gjec33wYarLC8JrpSeVg5ynkNlA3vE0PE7hrxbPc0i0vx43KdBFONrMChclxyfy2eTd0KXEo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(6133799003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261026130827099003)(261021135927099003)(261021121427099003)(261021123027099003)(261009223027099003)(261021130227099003)(261102123227099003)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Sk92cjg0bTJwVEZWa0tYNENVMXA2UE01cElWSGFQWjl3Ymlrc3h5Nm5kclVt?=
 =?utf-8?B?QVpiSHJjSnlUVGN0YXNJVFZ5ZklQNHF3WFpaT2ZTV2NSd2hsRkk4NmtRVTN3?=
 =?utf-8?B?V3RMWEdiYjJ2SitwUmNZZlZnQ0JiSy9GRDdiKzE4Q3g4a3pSUTVPZlFvQmM5?=
 =?utf-8?B?N1NrcEFjRVZDZHZRb3JFdlZscjJ0WXpsbGwvTFU2bjR4cFFNbU45RmhaL2ZO?=
 =?utf-8?B?MUhpMUdhRllVOVVYNndkcEs1Y1REQVA2WnU0dCswU2p1YkhxQ285NW9YVFpP?=
 =?utf-8?B?Y0I2ZVFzL3VpV1VNbjJzL3NqMFpCTFRQNHNPeG9qQUFnNEMzWDJTckp5amJa?=
 =?utf-8?B?bDR0aXUreEtUOVl6d0lDTXM1VWpXRmFIbDdZYnMvQ1A5dDlaNWVBL0Z3Q0E3?=
 =?utf-8?B?YzYwRTJZU1JPN2RKV3RJL1orMkhhZVM2OFVDOTcxY2ZoUGRwTEFUZnh3UXJI?=
 =?utf-8?B?UkR0SncxSlBZL0c3K3djS0N5YU1TZG02WEQyQmZpbUNWWGprU0NZeW9NbWQ4?=
 =?utf-8?B?N2lDM0JVa1oybnYwWXJHdjNHM1VSV2VJUVZ4dzNxUHhrQ3JpbTFNQUltblVW?=
 =?utf-8?B?UW1mcVVSZUxJUVNXb1J1MEZ3WDJrMUlWVGJldms0Mlk3U3ZDZllzdlA0MlRD?=
 =?utf-8?B?NEpJUVFINEVPQWJuTkMzeHpRRzd3OGFvM2JobzhPTWJOYVRUTE5waWV3d2R5?=
 =?utf-8?B?SWEvVThhUFBKMHpPKzdHbkpZcFZJaU82cEpJNmFKaStPWngrUjN3OS8vbkJm?=
 =?utf-8?B?M0I1cUlQd1Z4NHZxd0NHWWxpTjZubXJrbVFiMWphQ3piKytPWXFBYUEzQVZk?=
 =?utf-8?B?bHFCVkdMeWdFRlZHR1dkb2NPVHllRXJOV3BjdmZuckU3YlpKM2VIaWs0RTAr?=
 =?utf-8?B?bE81a1JteG1pUDRyVytWWXJQeHBqY2JTdm1hMFE1WUNJTmtqU0tIa015SkI3?=
 =?utf-8?B?THBRc0xVY1JWWmVkbXhZZ216NEM4ekROdGYwZk1TVVVoUTFUTG16dTdZRUlD?=
 =?utf-8?B?V2dyVUtFNlVpUXNxdFdXb2ZrckpIZkJpQ1FlQ2RiVXZ3MnI0c2Zra1VmSTZQ?=
 =?utf-8?B?TkJkMENYYmFKd0lidERXeDhQRG5QVFp2bHpEYm9BSUFjWUhTcFdZb25paXVH?=
 =?utf-8?B?ODFxeWd0ZlhIR2RuVTlnclI0VldsZkJEZFZjOGkxOENJeG9SVlJ5dHJHNVdn?=
 =?utf-8?B?N1Z0M3hIR1Z6UXVGTVU0R0t2QWllWjViY2YvOXZCTlgzRmtCSTNqUDl6NVkz?=
 =?utf-8?B?VzErUXNGM1BaZXVQU1FHRU90RXBBMmdodnZ5QUdBaHR1MEtSWE5LSSsvOXhX?=
 =?utf-8?B?RzE2THVnYytrUENkME8yMHh6dGYxalBTTFlNVkQ3eTJFSkpPMVlXOFNnYVg2?=
 =?utf-8?B?L2RRaXRSOTRZMWhsbWJLTzZEcWRWanZGWUpsaUxkNThPUkU3MXoyeEVvNnM3?=
 =?utf-8?B?czRwdnEwSnozQ3UxVm5Va0YzbjgvNitBVDI0Tkcrb05ld0dYaVh0akxaOHps?=
 =?utf-8?B?THRPaUpiTG55dXZ3dWlrYTZOZkNxU2RpVU0vV2dZVHBQcGVQdjRvT3d1WHhq?=
 =?utf-8?B?SjhmOUwzaFU1dVk3RW9welFIRktYTnBtNzRUMnN6YUh3NVorUmRFelN4eFd0?=
 =?utf-8?B?VksvSTJRVTlGcTlnNjJMdExtbFhERDVRNjNlSTg1b3BWL3M0bnRTc1FMbVdV?=
 =?utf-8?B?anU1MUNyNDlZdjFzclJBcjg1L0ZZVTNYVS93bTUwcHlRN3o2Y3VLT3ROUWk0?=
 =?utf-8?B?RE4zT3F1UWZRM09nOGIyTTZBMk5XSnFjVjIzcFNPMXg1UEJsdEd4WnN4eExi?=
 =?utf-8?B?c2NRMjV5VG43T1FBN2FSVm0wSm5JaVdHcFRNd0RHSDZNU1NrRWVHajk0eFUw?=
 =?utf-8?B?WGdVcTJraGNFQjZoeHd6aGE0OXNJTk5zditiYUNMUjJpWWduVHlDcW44ajRE?=
 =?utf-8?B?MVFPRXZJbHVRZ3FvcHdqcUV4SVR6UUNadGs2bFduOWlnbEhHLzBIbXVtS1F5?=
 =?utf-8?B?c21ZNE1sbVRsaWh3VENac0JIUkJaNFRydk5pNTgwcmp2RHd0WEdGVWtCbm9M?=
 =?utf-8?B?RmJibTJLUElXT0lHTjRTL3VpbzVQbmN4VFljT093NXorT0ZsSGk5QitKNjg0?=
 =?utf-8?B?UUJFOUhTRnFpRndUWkpCME9EQVNCYVJXSTVvMFVFN1Q0OTl6WHF0OS8xYjRq?=
 =?utf-8?B?ZkY2RmZuTUUzd3d4c0tLc3RkOTdIUUxvS2d6SlhYOWwrUUI0czhHRW5uVi9j?=
 =?utf-8?B?SWdNL3QyTkE1dmkvU3Jsb1VqT1FGWWpOTVVQOTIzZzd2MVpPSk9FN2NwM2RR?=
 =?utf-8?B?M3lBQ3dyN2VpcThjWkFFRHBTbHBja2lqU0IyR3hJT2c2NXhiS3Eydz09?=
X-Exchange-RoutingPolicyChecked:
	ONucklwjsFnVDX5aSd44QIbcZiNYcTrs5CqNONiOyecrf0nDzXgdZO58GSRfV/cKfI/pe2+4tECWKHlcIylJMxa5vc+fIeTBW3dyolWFcPtpgkgDS2FjYwn44Cbz6MZYujQa86Ln1i2lzJNquw/sfpAU1gHfUmfJQdlvHb+zQo4EkQ+Wlh3dY7k+quXfh/cz+WKkcfgwjW/HBlBmZPJWnktYUV8rcSEtMmNSLLwN9fakm6pSmiQDPQNPj9+NtlylDtGvCs5U69CXbo1xA1c8xLeYkuVw4cs0QG1L8JO1Uf2rMmqyO637VZNM3WVMZZWffW0KdnOAhlxdfFGO1uL09g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7dcae15-68e5-4ad6-9d0a-08df5f47355d
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:45:55.4116
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q6aGNLVnPWre86Yi4SWTrKHdwa0dUlY5aWL6l0xAH4n6cYcscUdCgoPDpocwoTcUlhQqR9UPzYlXp1hEaDf35A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR03MB989586
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3KBw9xhwNm7/
 YNH+QhoCEHh+hVY8HHLocYwI2zbrG5ayJhQDWpUoBWN+8uUga5I6Cdi21VHibYtaiF+mZjO83yM
 sxt2DqrYJyAB1RwLzmsMKP5NIOvMvm348aVOjQq/EVX0JjL4AHiWKWWSLV6b8xAx/SabY1wBWrf
 +03KlTwngndMgllYoYlL1GL1rX7rrnN4o45jvHi1SsIppPcDryBcRhHaDJlhtaAc19ORctD6RLz
 ued3F5pTZPVSaWWEQSgqWfdAn+sW05qISu1yTVsB5aab/slkquQMI7SjIQ1yZIsg3V6ymRdDt0H
 /7Xzz3KNwCgJG9SA9RG9edVGZaS/SdTXp1cI4maJZF+TaU3nfFIX0ZYTaeshbz3fMT0z0mpa0Gi
 eJ48dau1qCCyO7JPd8rXrzMlA4wOKZxlP55TMY8YgX4rm5WFpKgtIf+VJNyLedQchXnQBCmjeey
 j6jNCKGHs9h+nZN5BwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1ZRJWN7jCG8a
 MpwSNcxjX8U6mWKySMHbXdr80unSXVHJbY6oT037q/9NsRiH3SobKcdZD9A4oTcZvEfGg4yiqb3
 zAyN/qaIDJLGfwB0iMwrTs2wIny9D+5HmPFrk7UKKXlQEFq+/ufy
X-Proofpoint-ORIG-GUID: JXS1_JuxKoKFEWTICUgDo3ll2i6lV657
X-Proofpoint-GUID: JXS1_JuxKoKFEWTICUgDo3ll2i6lV657
X-Authority-Analysis: v=2.4 cv=TJnQ2Fla c=1 sm=1 tr=0 ts=6b28f555 cx=c_pps
 a=KOMCkPMYLpCa0saNKAKAdQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=J07iZdsBp8Nu1jdfCr0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 clxscore=1015 malwarescore=0 phishscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On Mon, 21 Dec 2026 08:41:39 +0100, Uwe Kleine-König wrote:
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

What I had in mind was:

user context: irqsave
irq: what we have today

I just checked and there are:

in_task(), in_hardirq() (and for some softrirq() variant)

So, unless I'm missing something obvious, I believe it could be done.
But again, I personally don't think it's worth it.

- Nuno Sá

>
> Best regards
> Uwe

