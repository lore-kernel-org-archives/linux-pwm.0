Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350090;
	b=EJgBQpvc0osHkkUJ9lXEMXnoRkcBoclNQpDQ8bSvBvBBa/iQhPyFrYS3EJBVGbAOX+6L
	 aHLBOM2YesdNz/F7Bi+v9ovfkhferuQJb6kwv54yvhyQyaiPRh/O07TWDTPP+5dxvpjcY
	 pY5HQKW4E4tNJaAcaEsZH0CdDCb5sWyK/xr2AB+0Spz+DJbJN8p0UFmQJE65OaiP9BIbP
	 gAQiUBSBHBLSDsxT/+4A+bePqr/3s/q22yfE/BiNmZoiJ0Sne4iz3AnBOOcMdbzkIPcUc
	 pnc8WaBensB1s7s/K39GMWFF8K9mFkEMhAkRwXEGLT7x7Zk/qmItBhsL581FVSEKRHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350090;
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
	bh=gYCtGAS6uwOid+7Z0uTZrW6KLosN7bzh9diOEP8zw+w=;
	b=XVU+1ve2j2sU23wGetaWh4vym0VcO1agFEc9Gv5p6Ie4jlsdbweVcuuPS2EPTA9rDTuh
	 IRFASpMmP/pQhxqIJ2Rn/U+COuqk0GyisV+EAzo726WaN0r2CUNnOSrX2UifU6blz82/0
	 2dN6PFiqRufd5F+/UDG/6BMIII58KMKtf+ZKiwnikwD4x9TSZ+FVevLU9uT8Ylnitl05i
	 1HPIwPQRPq1ugYo4aeT4+AmGTbuY4A6B8adCoulZvLNdTBFlKS6sFOdXURBfOB0Q5lohr
	 okFDfYn0kqDOwc9TaION8/pwANaCW6x4AZ6P60XbQ5/zfmxbjzGSJtRMT9n8LVOQs3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lNsb2zBQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.36
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010036.outbound.protection.outlook.com [52.101.69.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31F3606A31D;
	Tue, 15 Dec 2026 15:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lNsb2zBQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mzxsre7a0iezxfbrCnp+3BKU7Wu6KWtS70lLy1w35pgunBIh/0MPDt7kysw2X44LVIkAijcf3zDZFruntOhBaLPWCi57Q23i54of2S+EoIOiJKjt6k2RrEfZ64rDYD2QqqdPm7FzpSjzqr6fmG2d8MM7TFpymqfphdk5plkRx3PL62NPTUjJbKcLTqQ88nqxRuvfKEhLvJwE7Qtj5LAQFmqg3N8HOzyCBH4z4z1EJQ36lpnhcLM5gV2PNTKmD5vwGF6JahUqc399Nker+fEfkuoJN1MSVPKS3iKMS9Wmu2nz2hi+p7yQyx2OThaKW0te0/TG0bftcu1Jv7FzxKWPJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gYCtGAS6uwOid+7Z0uTZrW6KLosN7bzh9diOEP8zw+w=;
 b=wbCggfCCUMX0XA++8v/07E/ZBmda9uIvyWxEXIqvUw5zyeVXfR09rljN3riVsmTUymAbv2qnVG9dalHUJhA+wJ9LoMpVyhDSVg/kA5lncAWHUBol3f8A0GPOg2u8LQ4DlNmoOKs9qpejwdnaNRKUF6jMX8psQHFPcwLts9FADRINXoZReRbzAsCcxCuf6grrUNiK1qb6Yh1p0MYi3wCWs2hoc0w2JGwPB3TISfE4I0ifprFXZ5nAe/THpRNjqssA9M++t0g3BQ5sEaHUgAO6ZihRH3s8jfbWO4xCQS8F7LfMVxH9Rnf8RYfxTxxKo8NDTtl2zSm7farYmB1YHi3T9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gYCtGAS6uwOid+7Z0uTZrW6KLosN7bzh9diOEP8zw+w=;
 b=lNsb2zBQ8OMJvd/OrkvlV+1KANu+8wyC5U2nUA8UiXeTHsMvfM/GjOTk0a4PRHSY2CJzTo7CQ5BMjOi1OlxoidEA/r1oD8xVzSDMlNt4kljFnIo2SCxHCmniYaixjRTksUQAweIytc+7c44mdWHXf7jV263cUDsIWrFCMTOANHfoWI0ObCLVHaNFsvzDNNTuhY0a2XHDdm3CuFYiVXZnjD9J6EKfJogFBilBl66HWutC6qlHzJuUZwcNUCbMIzD2ewyewpx4w17w27w+i4tDPlmdufRj1JfwoD++HaokxMcxcb8aKoFsm/fqAF2u9kgx+/U9GJiNJGLyFtKb6y79tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB7671.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:54:44 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:54:44 +0000
Date: Tue, 15 Dec 2026 09:54:34 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yi Lu <cod2643377464@163.com>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>, linux-pwm@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pwm: mxs: Disable clock on invalid period divider
Message-ID: <ayFiul4x7Xulta1j@SMW015318>
References: <20261215054055.376-1-cod2643377464@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215054055.376-1-cod2643377464@163.com>
X-ClientProxiedBy: PH8PR02CA0019.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB7671:EE_
X-MS-PublicTrafficType: Email
client-request-id: b22f0097-a8b9-45a5-85ae-e0bf4e081059
request-id: 456bfa41-3af7-42b7-37b6-08df5ac3bccb
X-MS-Office365-Filtering-Correlation-Id: 456bfa41-3af7-42b7-37b6-08df5ac3bccb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|19092799006|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	gi8eozQ/xXhiUQEijwvn4/tS0IH7AAWJ2VryplAjU21jzaEKiJo8aWckgqaPXTxxRA0BkFg7I3LeFfUKjmLZe1Xj8kp0SNoce/Dp4+nWv+afaHvujVxHrLbXg2pGW5uLTJtyjsFn04gYxUCv16tgLHf/IMr0nDLcNQfZbmng4Z2/I9xtZnk9STtvIyLqR7qwXC6UvPaBfcCaYjkuC79vqt4uzae8nicdvXWxG7qzT4sPRMOpTkz1splegLMEmIX6PHUFRwQgvh9vEw24GxiK5vIfjbZ2RXfUVv1mMp7NRYLmgd/egRrKOc5lg9Mnxw67dZUoCUDcqHlsXZDoTilHkRSfDsBoPIXW8vOCJSlKMaZsY68YhW9f+TVmr9O8NpFkp3mALJfekmWct25GFeMI0hJTbfuLlsan6v/JcIllnTBxzB+xJzXLh7Q3RBN7P3Uq7v4ohxl+UyCpVbZhRZyjVrZMQMjuZAiSMI9A888qCPSPJjRJxGloI/1Q8jNVXGdaiWzYGVVu7GtbxwZbJ0tfUMUI0AJ0kLiJ6z9y+9H66tcYb8s9scuQfV7aT9nCeXy29BN8yIGeu4xmie2Jpyepl6Ylzanh0VqJCfqmFP77Eb2KBrqIUb0+SdJ9c0VX1xnH
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HX4V6G6EolwFOEDAla7GgM6edIv8EmTBXBcwWKS+T88MuQo/pJesLbIyMIQB?=
 =?us-ascii?Q?q36oRjousbOiVyFHHX/sV81TcLGF+YRt2K65dedyML7YGJ20/L7MlXEkLUCC?=
 =?us-ascii?Q?9eZWXjh+dZlaM424geyW8OnyK6Ygv8+YPxrXf7wZ0U3WgNS0UO1XJPvxD2oq?=
 =?us-ascii?Q?V5OWu2Hmf2JvQ5H4xqGwT14AgAkIBtDfMz8oCgkNdk6k4eXaxO+1l3hMon4X?=
 =?us-ascii?Q?3dsP7wkCAuBFSsn7Id15UlBiCP+Aqq6zYLbx2i1EUp2Q+3bBDjLrN9QCqtXz?=
 =?us-ascii?Q?lCu9CoK8GE2JDjRq6i4y7dxyn69Oua6tyPAXnwZVFluvwDIvavoa0j+xT9hF?=
 =?us-ascii?Q?oh/jVxlupwsOndpzwSIrZIOLn4Toi1tIherKJFP5aztv96o+Y9ZRPzMDO6aS?=
 =?us-ascii?Q?EcKIpv4dLmfiCGbJB/X/scK/YL0TluUaHxTeGgW11kXaof6IgJ70a3Yvci/c?=
 =?us-ascii?Q?jeQxQ/7nABJ/KvsHjP7k/dCrmK+48itIHBAPbUNWUw+BE8Oc28UDOokBjSoI?=
 =?us-ascii?Q?tCAFbuPQ+FQQHV63BURg77uLTwjwiUKeI+52bK2ZR6W9wCGEJufajaWcYIKP?=
 =?us-ascii?Q?BOWRHHmcAJiUvjaac4cY2D6xvoiwnISIG6SU9m7SAawLc3OBhrgxlH1Pg2or?=
 =?us-ascii?Q?xr63dSb5wixgMr9ljeDjfAPPAS0VZun6ZzOt11TaXkNTXOEVJIDP1dtw9Rgt?=
 =?us-ascii?Q?4UaFci6NdFZTWhvE0GFwEnZkyaroNM1SYAEu6X+mL2mO/LUGP4oltXUfqwP1?=
 =?us-ascii?Q?lctiXMYzhrjj3A+9f/sxq/g++dZY0GkthywTMqOWxzU3bFPzzz7XXO9P/cq/?=
 =?us-ascii?Q?mFX07P8ZWjj8pqSraMPUE/7ag6ABHE3AlnsJv2h3IFHP0N/MQnHyeB1CY8IG?=
 =?us-ascii?Q?O7XneGOXAlnCE72CQ0cgyxOlfUxoHgovSO5vARHJD0ZhJdcRvtqAIMxVTUbC?=
 =?us-ascii?Q?ZLBxan8TLdDYbCl7qkihljF3ILSZCqIgpjG9ojO1kxs6dhqHK3n3FQzpoeP8?=
 =?us-ascii?Q?D3Of7PPD6Ghh/ob5MNn9OEzupILkIxramWJ3vpfjy7ZKEtQDIZwmb8gKkF59?=
 =?us-ascii?Q?+obW6d8bPPde925kk4tqZo2q6zUyXlgu2PXwGrG5Rn+O6+b9t0FDLcgABa/e?=
 =?us-ascii?Q?jgBsyg/xekuAX65O3m3l0q31VHOgTlk5S9axH/o/v2TrCNW4RTOJ6f2n16Bz?=
 =?us-ascii?Q?V+2UEKHXc7yJuA93ISbuMXGB6xAD0XiHYxT5TE+UsjT8GheHXwc061OYaMgZ?=
 =?us-ascii?Q?RKlmmFGCyn56cziFQ6Z8Edk0wsWpLXZEqCVO7R1ZeG5w2SJ3wD2/Y4/D0UN9?=
 =?us-ascii?Q?eLvdyYbhj6NG7PE0RwIHIvAu3byKRF/E/yDkAFuJC87LLH4LaqLRmnuweHhx?=
 =?us-ascii?Q?CpZ4giIEmfqI54IeDnO2c4AJOCRb4hUAMEu9KANY35wRovTXcIrVVJOEwCjD?=
 =?us-ascii?Q?CsXeAI6KIyFpXi1gl4U9O76QGECicSgVGyQFUlPQlxyeJ6UKM8Ksdlf6A5qO?=
 =?us-ascii?Q?6BPyVusrkwoj8/GCqCsVGvH5qMpMzc+QNGuZoKZUVVIG8klaVYs/Ni8WlbG6?=
 =?us-ascii?Q?4EFop1Q24AFPiTBBgbb6eJwtjH+8VJvmwf+quWPaySf85/pjCToHqh6OLM5U?=
 =?us-ascii?Q?jnWlnrhjLnEU8qmro2L4zUtSOjfK+FM7MsdF2ZRyAH8trzN4KSTfDC6eIonO?=
 =?us-ascii?Q?EWR+q7eJO+GTVxS84p4e1nci9kftIvzFIiDU83eSI5bj0q7f6PqxFg3LsJj6?=
 =?us-ascii?Q?WdwtXitGn8JYe3d2R1KqkZJAKork3Ou62BpOwQ/ONx+m8jH/Bq32?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 456bfa41-3af7-42b7-37b6-08df5ac3bccb
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:54:44.4450
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fFW2KsOcRCTKTAWm6RoZkkAJWAYr2Hqc5Scn3LVtp+ixIftaRM4gmVpzJMEyXFYu+fMUTKzim9EeuqeF7IIcn4+5BiDI8jfxny5B6ekwkKbm/wdmKow3X5W3VkDx6lfK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7671

On Tue, Dec 15, 2026 at 01:40:55PM +0800, Yi Lu wrote:
> [You don't often get email from cod2643377464@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Yi Lu <amatri@whu.edu.cn>
>
> When a PWM channel is currently disabled (!pwm_is_enabled(pwm)),
> mxs_pwm_apply() calls clk_prepare_enable(mxs->clk) so that it can query
> the clock rate and program the hardware registers.
>
> If the requested state->period is too large for the maximum divider
> (PERIOD_CDIV_MAX), reachable for example via the PWM sysfs interface,
> the divider search loop returns -EINVAL without disabling mxs->clk,
> leaking a clock enable reference on every failed call.
>
> Check !pwm_is_enabled(pwm) (which remains unchanged until the PWM core
> updates pwm->state after .apply() succeeds) and call
> clk_disable_unprepare(mxs->clk) before returning -EINVAL, while leaving
> the clock running if the PWM channel was already enabled prior to the
> call.
>
> Fixes: bf29c2ff82fd ("pwm: mxs: Implement ->apply()")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v1: https://lore.kernel.org/r/20261213074652.408-1-cod2643377464@163.com
> Changes in v2:
> - Drop the redundant clk_enabled variable (Frank Li) and check
>   !pwm_is_enabled(pwm) directly to match the clk_prepare_enable() guard.
>  drivers/pwm/pwm-mxs.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pwm/pwm-mxs.c b/drivers/pwm/pwm-mxs.c
> index e1a3df6..ece42da 100644
> --- a/drivers/pwm/pwm-mxs.c
> +++ b/drivers/pwm/pwm-mxs.c
> @@ -78,8 +78,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
>                 if (c < PERIOD_PERIOD_MAX)
>                         break;
>                 div++;
> -               if (div >= PERIOD_CDIV_MAX)
> +               if (div >= PERIOD_CDIV_MAX) {
> +                       if (!pwm_is_enabled(pwm))
> +                               clk_disable_unprepare(mxs->clk);
>                         return -EINVAL;
> +               }
>         }
>
>         period_cycles = c;
> --
> 2.43.0
>
>
