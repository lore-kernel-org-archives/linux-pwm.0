Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437978;
	b=tpUDdK59ACBlbJ4NIKBPp3CKX4hfn3/fF2kTWPZrosvCSfVUe0MDOxqZbkpuF2evObMq
	 tUwZpk/p19uX7QQQMwnTrNq0/om6LlcBQtHGAMJrrBcQmvuM1zv9ihumNSeOUOGMWkyU1
	 e/PYun4IgXkzi9Kr1RTFHEvNsVnKGyOdyCnsl26UqQb+0EKV4vPp4fkgtsIji5h1jjRHC
	 vRJTAugnQxbdUHEqLtETPTX5PPSv8oLSlEEcDrxF6CLzgtokm4xoMloWLYCTJak0yYbJR
	 NKLrFNW6VxuJZscAUti5Rrx8LRk3f+rrsd/FekbYnzkugF7HSQOFkdGo+GASULUl16w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437978;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=uJwitS6hqyfOKEZs5MmK9PxfAJnGWLjbb3h+Uq0pkTQ=;
	b=Eza4A1qEWwy1Yr0FV5gcgnuYJAp+3R5v2C0PzB1d5Eng/7oLgCu7nq67CTcacNwz0bil
	 uy0Gkk1tiZMQwPrD/FCFrJJOg/TWYEKYS0qPde/gzULVWIvB+ZsVficUsfPuvRUIeHCkk
	 8aKbHR01kB+gnY57lkiAPRw+Xf2Wxr6jzCTXtJFzAstpQIeS1QCxm8SVlCYKQzZ1GqlEj
	 /UYWNFo7gLr4P5r0/03YCrMShZ/I23bDPpXzFXZSi8QXn+rxtNyeGhnEgG98v7rvOlTWK
	 1nepY0JbqKTP8Z0qWAINlfmLe4Rm1A2Roa9/y+dQHH8HYgRoKKUrY/fmL4lXQMEr+dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=thASK7p0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.67
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012067.outbound.protection.outlook.com [52.101.66.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8146A606A321
	for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 16:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8146A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=thASK7p0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qfT/KqaX1O8i+5u5FEP+OsRMnNUTn9odSvvE2EbUXRk8oQZPY2Hx4k8MuboWHFju3RIV7rHmWvyvFGny2m+qMW3i8sq8TtFoC1ErEbaQ2T3GAauYJyit9MANmXKMhyluILd5uJCque3ukJIBQSfwWEHG1V2Kd3+58QhK8zGu0SZ59NcImd0HE8NSRHsv5nRBGg3RRC2R/CmtVly89fx/6sWW+PEfY2dHIVrInPhTpbPx2GabqKhhcDrteDvDdgndZgfxcc03La+bhNWi71m+VzuA6efZPh2cUhRHyefGqVd0ks5cKqAu7+fXV1tSWgvDBLxvBFl+8VKl1dauwM/iXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uJwitS6hqyfOKEZs5MmK9PxfAJnGWLjbb3h+Uq0pkTQ=;
 b=QgWE6LTRSQ2DuiiF0gIJSeLo3ygn+g5B5TdhOZQiB73yVin5DuKUFKJqMHhMhmov8jJznRIQ+9sZqDh96lKVJ0a21Us5rQNqZRGIOeYuSCzxyGLd9WPgt3uXezwQSrQCgZtxh4s4T68x8hT9q/47KXc4XHl8kAY1ckoFgMIA2wvQmfIuIM3n9PkRRLcenhBadPSTgTFAbhlYUWAf1jcZ4g3rDCsnM0lxVE8PBzJIqY2AK/AxN3Ky+0tUzWoY1lYC11wxwkX3qrOryuAzx0fJqwmPqV3CAihNJQMD7nAi3VrPuKaFsIqWRPh6s5nPz2Ce6gm4abtSLRzC288YpP+g5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uJwitS6hqyfOKEZs5MmK9PxfAJnGWLjbb3h+Uq0pkTQ=;
 b=thASK7p0e3HgXFtdtTKE6H1M1vTmhWm5nEYDD//6lx/Rk+2AfsRIE1fqbfRrGM6aPzJt5N5y4ydFEi8w+0XtzjgMjX66yTsFYGDlzmykqSgXDY5EKW6vlsI8QSOPYSrZJawZDugSuyPvethQ4cBtQc/LJEODf1fFF4Yc7tOjTSN6Wf2KhhWo1gpI83Syppo37VkevJmRnojKfYuzwCxpXSK7EGJqNhytM1xLO0LRFfx3qUYd/Hf/nRdPs1OPSJ53bsiScBJGGXu0fyYWAqF1UpoIE1F68XXvfQRkj3TWmiAOFx0OAOYeLMAT2x/0/Zl+nV05aCDPY1/bed4R0kuWvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB9516.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:19:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 16:19:33 +0000
Date: Wed, 16 Dec 2026 10:19:23 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	"linux-pwm@vger.kernel.org" <linux-pwm@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	Thierry Reding <thierry.reding@gmail.com>
Subject: Re: [PATCH] pwm: imx27: Disable clocks if PWM registration fails
Message-ID: <ayK6C_--S9lmfmHW@SMW015318>
References: <N7vSC00efTO42cuCOxhJ8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInKmNwVN5g2zY98k=@proton.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <N7vSC00efTO42cuCOxhJ8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInKmNwVN5g2zY98k=@proton.me>
X-ClientProxiedBy: SJ0PR03CA0164.namprd03.prod.outlook.com
 (2603:10b6:a03:338::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB9516:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9bc46c20-a71c-41ca-8b8d-a3a9d05022c4
request-id: ba9d62ca-fbe9-4230-b640-08df5b905ecf
X-MS-Office365-Filtering-Correlation-Id: ba9d62ca-fbe9-4230-b640-08df5b905ecf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|366016|23010399003|11063799006|56012099006|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xPN46RVUc28nwMTCYab0lM/XpizjLITgu1ep06nuxSo1fGq6Bzw145zBRjZ6CFuJB/XP466cZpvo62kJLHplXOB+QaFAIrBSrJGmrnX3WQdsI0Uo5xKpDyCH7y9Y6Mpq4gTzndH2Hz3Jv5uVPwpoFTUyYX8d7V+nzFoBWlhSYtVDyBzLLTeQz8CkNsaDi+N7dihFEW5hszo3DSJrVi7d31lzFXF191Y2dQP38aoWgyKDQj+gkGZWaV/UpfPEwbhNRUsM7LBc5EK+QANoZKiLDZlgqTndvZP05hWipLIuO7thJGrRNvhdUINi5vrgt8j7nLZUcEu5Z+TNxTqoyqvOMY42FkuB9Nfld21OPKlJfNVZDoLglgsIQOhxfleb9XBxvtKmajR/2gUVBQwXIs8lbsY5eOt6uENCILK1SDEneEQgXT39nd7aNSQ0mdi1CO/G3c2h+tUKpnzrMgdzDZ/ZvDaMdZawO17dWrXhixAydIp6jg6Uo0xUYLEYN4SvaaO7Oof/nASNeWHegXSa1PMuw9f1cgAvDF+B5CSP155y6BrCFtuXzwDx+WX9qJoWDOXzLusAGYFbPwfd+DugK9IygN5pDVCxuFoeSUKAMgxPy/+3LudL+Dp0Uhq598nvbxiyK76LYtHA6Baljon2G8RrC5O0PSZximiQjm2SYw2cmdA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(11063799006)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jjkz4uMy8DMAfGIHCXNJ+br+gPw75zBEVbogYKJ1QB0r+RpUEPi/VwcGomDP?=
 =?us-ascii?Q?teniZa9n62OOMvvrg+XZvFcSSmEUQOk8MnTKkgZZSZP+1DqeCEtBhKC25Laa?=
 =?us-ascii?Q?CXYFOUsEDnligFuoJxTLu2G2X2zurMb5vAB9OMwtl6bsqWhS+5l7EXIjR3jz?=
 =?us-ascii?Q?VTM/wD4jOvAzVeOnzNTH712EbKNRjbeFCZarPmq5kJ38Miy/fHMPXG73JAeE?=
 =?us-ascii?Q?oqh/Ppu55r3Rgeqi7sESvaTA7/WWUGW07sZ+QWPBXZ0qOBP4VB0Nj2GN4b+V?=
 =?us-ascii?Q?uTJHBfXsBp0knLwEr45U9kqrnDCdpt4tOiKFxJV6TrBHMCz4XkjFWEpf+y0+?=
 =?us-ascii?Q?aQIyYy0KMvSkZCTVEBBK+AjRhHF3+zeEHWxQTygyeDIxHOboiXpjaMTqz8zW?=
 =?us-ascii?Q?/8Jj6zFzKMgKmG5fjf1lJHETyejz7uSa4uUllWl8C1nFqwIy/hwroLYyesAv?=
 =?us-ascii?Q?hvnrCV/GGWbmF/7XZftkw/dwh+96oIRwybyH/BuWvLIDcocQwe4vgAd7SZF8?=
 =?us-ascii?Q?VwUolrQyme3ql77snTRoaiEDc//S3ll9kuZmtI9NzAIngHZU0fxSsu3Ixgp/?=
 =?us-ascii?Q?kCiITYNGXs/Bog1otLbr5lpfSpd0+sJfRyN6lVAD0ktS3/lk5eqlPHZZVDSm?=
 =?us-ascii?Q?hpeYjHwoTrjX4L7scEqUePvSLtqzLGw0HrAi5PutlegailUmX8+oD48YuRMC?=
 =?us-ascii?Q?OT4WPwjJxG/z7TQpeInje3ctZzs4GmGw2+3Ztk1K5Wl4WxL0CT+Mg9zvZ/gS?=
 =?us-ascii?Q?Hd3hcWUTg9NXL0Sg2J4KTrW1NwG2dx/K6UVzMrfd3e8QBPFCc4hUEAqxcNl+?=
 =?us-ascii?Q?1lvghS7e05McFHIbH0NeZwiQqVyz0DC4mCdvz+t2f9x6QRJtBN+8Uz+uUBYF?=
 =?us-ascii?Q?agiC4S5VymHk++/0yWhqqk6HIWodU0H7wfkmxmUAUtxSU2vr/FgPKEPUoVif?=
 =?us-ascii?Q?DPkstTQ1Pyy+zo/w0AR5kKdEkQxNs3ejK5mRrQoy5R+08I5+JE4BLCO/FrEk?=
 =?us-ascii?Q?+dl7KI2s7CY21a6cvzt58IOMatgMa6IkxHXd0/ugaTiUtXeNBotZfrI7l4/+?=
 =?us-ascii?Q?9owF40vbutvSxzD/C35S8QfMasfRqoPvtd6iqDJMx8Q47UseF+lByyY9qmBV?=
 =?us-ascii?Q?sTBLDBZPL93L2pskMWi5MQ0SBEhKg50pnj8RZhdB4MiNPifL3FHztu4tWiFl?=
 =?us-ascii?Q?SnfQu4yUjAf0EfhfJSe66pwemU+VQwCsUEu897+q+ruMK0DxlExoK66rCkaE?=
 =?us-ascii?Q?fkM8TkyyykXh6BjxuZf9yTy9f943v1VyiyJ+5wD//NyRTjguBj1McdVqPPW7?=
 =?us-ascii?Q?W7S7f3yjR6GXIkrdfnmJkBU4Qozd84RXsFi1xqb1ZFNhVRrIDH3dqSO9AHgy?=
 =?us-ascii?Q?JROlx7NiUHTI5iHr1vCjhoL7bB3GueOWDbQTTdbQAA3umz5ycuCKfkJoLhLI?=
 =?us-ascii?Q?w7oUdkE/ABTRV07mV2PtESQAthE7bCTPk+1DUcGixrVbGfAmtkqqZSAwReT0?=
 =?us-ascii?Q?CnwSnwcLYmKrRe1NkFNII5BsN6nnqAS21r1fEYDCY+Bgvz60X8f8QGx6RNjb?=
 =?us-ascii?Q?1J5TOOSqdr+zvub5mZfeZaJsvcSfvTkhMAgMPf2NV0/g8NjLnuQrJ3i5aud2?=
 =?us-ascii?Q?iYvRw7aiTc2JgayoCfno9dtetvBm5+A7gDUsWrqn+FEccNKn7DzwDisXkP29?=
 =?us-ascii?Q?qcxj3ZPumptRhs5cQQYJaZhMmJwuwcd6mrEg8CQFb5ybcz8Nz3bUgpggvaFv?=
 =?us-ascii?Q?tTUg9CUWOvBkypNR/vpEl0FU1hocKvr/NgB/t5oFo/iaE0UljpKI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba9d62ca-fbe9-4230-b640-08df5b905ecf
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:19:33.6393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QuJ4/2DjcvrKhMEXEwSIJT9UOPW8M+1G8Ncdy329mDGCRPxjAz5zKWVJ31m+bqvjM09iSUnLHxXX+bj8uZynMXrbXnL/jnBKez8w3i7KHe4x29ed4eTOj0EplFU6mLv2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9516

On Wed, Dec 16, 2026 at 01:51:58PM +0000, Minwoo Choi wrote:
> [You don't often get email from binast.c@proton.me. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> When firmware left a PWM running, pwm_imx27_probe() keeps its clocks
> prepared and enabled. If devm_pwmchip_add() then fails, the probe
> returns without balancing those clock references. For a disabled PWM,
> the clocks were already released before registration.
>
> Disable and unprepare the clocks on registration failure only when the
> PWM enable bit caused the probe to keep them on.
>
> An x86_64 QEMU KUnit test forced registration failure with the enable
> bit set. The test clock prepare count remained one before this change
> and returned to zero after it.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.

Needn't this paragraph.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> Fixes: 2cb5cd90f4cd ("pwm: imx27: Ensure clocks being on iff the PWM is on")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/pwm/pwm-imx27.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pwm/pwm-imx27.c b/drivers/pwm/pwm-imx27.c
> index 7c1ad15008d283d1e7c6d8d58489910833603301..9364f03188ee4f9d5221a3f516f7b01f819b1f36 100644
> --- a/drivers/pwm/pwm-imx27.c
> +++ b/drivers/pwm/pwm-imx27.c
> @@ -421,7 +421,11 @@ static int pwm_imx27_probe(struct platform_device *pdev)
>         if (!(pwmcr & MX3_PWMCR_EN))
>                 clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
>
> -       return devm_pwmchip_add(&pdev->dev, chip);
> +       ret = devm_pwmchip_add(&pdev->dev, chip);
> +       if (ret && (pwmcr & MX3_PWMCR_EN))
> +               clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
> +
> +       return ret;
>  }
>
>  static struct platform_driver imx_pwm_driver = {
>
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
> --
> 2.54.0 (Apple Git-157)
>
>
>
