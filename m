Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832136;
	b=Doi3iv0UQ6rTx7E4zkgksFpZupbO1dAids5X6SgZVxDT01wBWNLOUnxc6JOuuJvhh8fh
	 HDFEK2fdBsTh1l9e5fGozMG4aqvkx8qGmDtBu7j2FNEB8Ldfk7pXtnR9757ckQ6lXTKBm
	 7Z95GoqCL4lUY7KhiWRJfEmpQxzNqWK5gf76EO5nhmlN/vjHjNeieGUoD+umYlJAcXAO9
	 Gq3U8m6vrr17qFthRJtzwaN92DGjuPdI+99obkLN10xnuSE+CeVElphKqdthr00FwIjOl
	 ctoc0GQLgO8UjW4eqddg6RvoUBe17dXciOO9TZ+Y4zs/xSRlzoo9mp1GU9qtyFoFnKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832136;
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
	bh=TNAJHt18nQiSsr8wXy7bC4dI2ly8PxL1U0V4Hs0Bixo=;
	b=zwXeAjwZANtoWUu6E5JR84A3Vbq2tw06IBsmTgnjAzvdSHLW4ruILKEpMwRdk23TDNct
	 eICHYey6+eSEV6jOicsqJKBooLsLMyTreLQhP7rC7k0n7a6/COTBAINvC88UZ3qA3RQGO
	 H9VijDQTc0CGePHWYh3mQ6MeF3LpuvPyXgZXjwVLZbozvlC6Kx2DBTth4DJSNJWm+j8us
	 Xt0PT4sAfMd2IC0C8Of1fipXDR01ug4PNZ41BLu4zK0gLuadbfNAxp51lCW6rq55m07fd
	 wF0MDUHUZozjHsgtheccYixEzgid5vk4zHD+JAwJAVcuRMMuQzp7ioqmiX0UOoDH4pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L3463Ccz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.11
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013011.outbound.protection.outlook.com [52.101.72.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7235606A32D;
	Wed,  9 Dec 2026 16:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7235606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L3463Ccz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z0YBDcqVWAryuaHKiAcASoO1U/NtUv7bmykPfe9/VcBFo+Y8W1ZGtJhuN4orqcPF0TH+DWsgTBrFGwarVoVXeUW83dqtyUxDt2IjnS4gUIj5bZnWnWoF2k4AW+Jy5/WsJxjiJ2UTrU6Nfzm9Elqx4jxBn6fIxq3/jWP78btUNW9dDrjbjP4Xs0lf3xgIx0pAI5UcPTPQVq4CuHbOyZjWnkHK6/K6z9B1514WEsKvFGdHAkcf6JDt35xgV+QsqdH+4B85UlOsr2p5GmhI2qghg6KT+W5etQMQ3zMBiTpEcWuPYCNtZ8cjD4a7nL2dq6xpHBK6xXAEMxnidAqUvnduLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TNAJHt18nQiSsr8wXy7bC4dI2ly8PxL1U0V4Hs0Bixo=;
 b=o9Y5ObqLBmzBQOyy4BDaPpwf7ca5+KZRZZqyzOzqvQcBE9pQ7HVXfu8YkGQGHEpvAWkwaCE87jjHw1micHUhi0OjFv/Bm8L9X1CQiIoulhNvTKDAvBi0k69zcIT8In/3n/zSBTGgX3E4oqtIhMCukph7A+ws9y1DRQa3fUyavMoVvmFj+inMDFIr8FJ5pvGK0+f0KTFM4fq83PdnF43Td/96jaeJbFfaIiZIxeKo83SgcXeKDXTTj1/MTfY9X9ggSXQ910hHBlDZkofFFErpuJlJUSRTgPwjJGyuEGmsH/+tc0bJN3CA5zbefuK6jPa43IIWrUX6DUASOddCQCGu7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TNAJHt18nQiSsr8wXy7bC4dI2ly8PxL1U0V4Hs0Bixo=;
 b=L3463Ccz//XOWT2/ahm/zbVJypktm693xhntzsJTi4ifIa04kclCjMkhsoS4Dnw51xcpBFOU2pvi1fMArw2TlPXSSP/qp7oDK5KVgsn3vkhkhPkKlfQf4Jy6LpYgfV1JF2VDYwyv/WXvka6waOoPUhtqX0qK8q5PJgaV+twjFAUO0Xl8rb06dy+Mon+gY1kbh613FxFwzqOtgwDNcv0E8ZeWq3pfBFia6q23R6JHTfRLdyYdDSTv8U/Iu0//x8hwxod41gujz4ZIJj+n4DK1VsnjoyDScg/9C+lZJJt4hP68rire+m1o1KSEr9jw9+iTxx5MHXi9Mv1kq5WQWYzVUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8444.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 16:02:12 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:02:11 +0000
Date: Wed, 9 Dec 2026 10:01:59 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Herve Codina <herve.codina@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v4 4/8] of: unittest: Test fw_devlink with GPIO nexus maps
Message-ID: <axl7d6nJY-NYcDCa@SMW015318>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-4-f3b591e01f1e@toradex.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-4-f3b591e01f1e@toradex.com>
X-ClientProxiedBy: CPBP307CA0005.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8444:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1ebd3cd5-e258-4927-8704-432cb9f57b44
request-id: e4e39acb-50d4-4496-31a4-08df560dc88a
X-MS-Office365-Filtering-Correlation-Id: e4e39acb-50d4-4496-31a4-08df560dc88a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|376014|1800799024|7416014|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	ZJezXSPm7x56HEmYoUOsUwKdaf12X0LrzcQUVlZ7LZi0f9ddYJVpH8Oq5WYHOjoojeVffaJnqdV6ub7ZSNYhXWbjE1u+cytSnSKJMDb5jVoC3eMUZJ/zoKE3Wgnl4RJQI5htDT7lS79YaVCjDJBPS3fK24n7y86mAuFztMxZpBgoxgH1U6AbH2ievII8jFgpmMN+jTFU43kAdZN02Iw/QJ+htIAvPkb59rOhfR+IHB2mVU2VxFttK5n37xi3JsB5EGcbkEqUVKV9zx0NEXVXTPvYudVKBXga2PC1Rl7GNMTCsRzNyRHsX2pq4/ej3sMjZ6J8c4PZO4FyvK9gE7NDUP4QcpDg83mvWFUReZ0yXyM0iclbnf6WUArjcMKLxRggg3lWrCsJxn3R+2YdYMGoniP4y8sg7GhqceY9krqyVZElbaySxQfNeXAmVctLEMKMyvxiFWBuvN/a8koez6L5T+xt3mtoK5J0m3dKcAbW5wHqc1/TRFUunjule2tQR7f68MiJDPQXG5E63rq3vEro4poWJO7Zyf0T7LrZ5sLC6dukr0y294OiYOQmjn31Uswb4u+VPylwUf7TpN+gUITtjwAxUJbWs0KJf/dSHnPZhHkxqd210qK8sbGMfTMCvCTJ
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(376014)(1800799024)(7416014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/ss8OLW7L8MEtRiluui/+22MGTtI2crtu9rg2LkZ58ERPF8wExJPq1o9ZpN+?=
 =?us-ascii?Q?/ATOkkw6udrI/KdNaIfYgMDDfGoiXDqJn15mmwAeCOYrsH4NP2CKfBAywFFu?=
 =?us-ascii?Q?WdH7mWjLdExgYqscm8f7yjlogvcOmiVWUsbdViN/T8IX4NQVfQuBvYV87soW?=
 =?us-ascii?Q?k5Hz358IUGkReofUKnf1+T5mGfS6N527o3pmVWYVUrj+qn6cOd0gt01gcZ14?=
 =?us-ascii?Q?FludruqoclHrKzQexb64yJ8FHHG5jrcarWGCYmbqq4gZho1LvTykogZUEQ//?=
 =?us-ascii?Q?HOidAZ66fHxkrhPW2609SBlAsSwFLHI8UqgQ06XPBketOHKHfC8V1QKAK3Hh?=
 =?us-ascii?Q?1AfsfyUhHR+Nebccaj1SLtAQNIUVXrEJ4UpZxcgmPk7pYJKpqUNxbFQzyI75?=
 =?us-ascii?Q?jblsTo8cv4f/lutMK8uuFnVTrkA0/OVKwybItmFrCrrtHSX+QbcrETcGhveu?=
 =?us-ascii?Q?3RcmC7+xtrIRmxLrriPSyQSSnSnrbOoTkhxWWS7dXz43shHrFE9zRVNxiesi?=
 =?us-ascii?Q?u8YhZ2Wx45D2pw03nB//5ZrVRX2t42ePCFTslKpl69f6iuIcRA48rVOZZN7a?=
 =?us-ascii?Q?XhT5/J8qUBNNkp4agA3hezZWWe3Hl2rUumrm1O6k15XLjJXOkmmMSN9etW1n?=
 =?us-ascii?Q?WpvgPQ48IyPzK9t1EYLBNlUEh+M4exFMga3kY9UfLgAzUISv97lqqOUkhWSB?=
 =?us-ascii?Q?08XGVGHAz6S+njuKVHzyolzGY1G+DB+ir4suXKE7CYUWUrp+0Fc/HWHkAyUQ?=
 =?us-ascii?Q?AweY+WWbSLelEVasmkFOzHQVM8gIalHj1sf4PA2rYt/4vNrcHxjkIi95AQ6B?=
 =?us-ascii?Q?XztZRZ2EDFmIRRunl73rX7+czoBeMxoD+YTr62KcYUfUIIXP9AmmS7SVyMw2?=
 =?us-ascii?Q?4zQKpUj31uwT+uklJ+YFuOdgribhi5Bxp5H21sO7m1LAB+DYPvLd3daAsjgj?=
 =?us-ascii?Q?q1+fb3NS99fxmDPgcrG6S5HDPMxwotu6frowFslIj9xVPxV721BSd1IdcoaW?=
 =?us-ascii?Q?0iXeJJkFDRqzOkdaJ/aIIhjPQQU/lrba6dN60peTs3oW4jw0oVits1pzR+Pq?=
 =?us-ascii?Q?x/Q/gT9BUZm93G2T2Rd5Z8tgLQBHDjlNGm/vt1cNK8s2tYSxPcUaJ9TE5dqg?=
 =?us-ascii?Q?QawuE5a9XeYGSgYv4ukPyAa0FWpVIjTkADOoFKgTe6ZsZXpFKHdlvmnXg4/V?=
 =?us-ascii?Q?v30TZOZfng5AQJTNDlyB2btef/DEzwUn4m6I3cQROQfgttelOxlbhT2TqZl7?=
 =?us-ascii?Q?uI0WUq/JY//jcUTvG22vmn4JDMCoOxxciV94cSUF2SHXOoOF33kY6vReYGM/?=
 =?us-ascii?Q?o5LUFMfcqU2nA2DTJtNLyRWkmySvtrkxC8fLYE3dxubSFRJ5bhCTBjcTA0CF?=
 =?us-ascii?Q?miwPJFI8ISC+msi8SembHwGRY8XkHyYqyJNBoB3JtAg7RMV5gMZPfbSP5H7f?=
 =?us-ascii?Q?pli9xMF/SLWtfNaRKs8oICgD7Q6LJ6XWyIN9fV7AveO42lum08uUzebxwAmn?=
 =?us-ascii?Q?JnhOkOgGZYevbwZcFEHhztVRuMM+wHzS7wWTPSdCOCe+Q31Yyy6SjVrpuXnr?=
 =?us-ascii?Q?Mm9HIicppTJ5zOygRiGHWeLZ60YG30gWm6Fc7bt0Ka4yML1sP+TlTw4mKs64?=
 =?us-ascii?Q?S9A5YHAYW9AG0+d4144IIyr/dI0p0NX2N/GxJnH4YRwLV52h4YA5qGXnKqAA?=
 =?us-ascii?Q?ZtPREDctjL1bIMzwGm1A1CstpY9deau4HCfNc8HJhcJzO+0fvLFTr4ZeHXnY?=
 =?us-ascii?Q?ZDJamJuSYYzcVoY9+fkASuiN2hIvbShyZZLWyZRc3EUq7x6nOGAB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4e39acb-50d4-4496-31a4-08df560dc88a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:02:11.1894
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x1c4LeCDp9gqEwclmIM/fR+ya81wPFTQunEbEgOaF0CAc5UDCg78FmoFaiQsfV8blciRr1DhjYyBL1CuU6ushtfo2ybhoCoBDo5LWYzLn3wC0//B1wwlW2JQdNM3Xb4N
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8444

On Wed, Dec 09, 2026 at 11:24:19AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> Add OF unit tests that call the fw_devlink add_links operation for GPIOs
> routed through nexus maps. Verify that each mapped consumer has exactly
> one link to the final GPIO provider rather than to the nexus.
>
> Also cover direct references and all GPIO property spellings recognized
> by fw_devlink, including the deprecated singular and unprefixed forms.
>
> The gpio-map routes its entries to different providers so that selecting
> the wrong entry is caught as well.
>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> Reviewed-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v4: Drop the fwnode_links_purge() before add_links: the test nodes
>     have no fwnode links at that point (Saravana)
> v3: Route gpio-map entries to two providers, use a middle entry (Herve)
> v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-3-17ac82dbe226@toradex.com
> ---
>  drivers/of/unittest-data/tests-phandle.dtsi | 39 +++++++++++++++
>  drivers/of/unittest.c                       | 74 +++++++++++++++++++++++++++++
>  2 files changed, 113 insertions(+)
>
> diff --git a/drivers/of/unittest-data/tests-phandle.dtsi b/drivers/of/unittest-data/tests-phandle.dtsi
> index 554a996b2ef1..f5d7ee072c90 100644
> --- a/drivers/of/unittest-data/tests-phandle.dtsi
> +++ b/drivers/of/unittest-data/tests-phandle.dtsi
> @@ -79,6 +79,45 @@ consumer-b {
>  				phandle-list-bad-args = <&provider2 1 0>,
>  							<&provider4 0>;
>  			};
> +
> +			fw-devlink-tests {
> +				gpio_provider_a: gpio-controller-a {
> +					#gpio-cells = <2>;
> +				};
> +
> +				gpio_provider_b: gpio-controller-b {
> +					#gpio-cells = <2>;
> +				};
> +
> +				fwdevlink_nexus: nexus {
> +					#gpio-cells = <2>;
> +					gpio-map = <1 0 &gpio_provider_a 3 0>,
> +						   <2 0 &gpio_provider_b 5 0>,
> +						   <3 0 &gpio_provider_a 7 0>;
> +					gpio-map-mask = <0xffffffff 0>;
> +					gpio-map-pass-thru = <0 0xffffffff>;
> +				};
> +
> +				gpio-compat-consumer {
> +					gpios = <&fwdevlink_nexus 2 1>;
> +				};
> +
> +				gpio-compat-singular-consumer {
> +					gpio = <&fwdevlink_nexus 2 1>;
> +				};
> +
> +				gpio-consumer {
> +					test-gpios = <&fwdevlink_nexus 2 1>;
> +				};
> +
> +				gpio-direct-consumer {
> +					test-gpios = <&gpio_provider_a 1 0>;
> +				};
> +
> +				gpio-singular-consumer {
> +					test-gpio = <&fwdevlink_nexus 2 1>;
> +				};
> +			};
>  		};
>  	};
>  };
> diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
> index 3d570c032e3d..efabf7e2baca 100644
> --- a/drivers/of/unittest.c
> +++ b/drivers/of/unittest.c
> @@ -10,6 +10,7 @@
>  #include <linux/dma-direct.h> /* to test phys_to_dma/dma_to_phys */
>  #include <linux/err.h>
>  #include <linux/errno.h>
> +#include <linux/fwnode.h>
>  #include <linux/hashtable.h>
>  #include <linux/libfdt.h>
>  #include <linux/of.h>
> @@ -710,6 +711,78 @@ static void __init of_unittest_parse_phandle_with_args_map(void)
>  	}
>  }
>
> +static void __init of_unittest_fw_devlink_supplier(struct device_node *tests,
> +						   const char *consumer_name,
> +						   const char *supplier_name)
> +{
> +	struct device_node *consumer, *supplier;
> +	struct fwnode_handle *consumer_fwnode;
> +	struct fwnode_link *link;
> +	unsigned int link_count = 0;
> +	bool found = false;
> +	int rc;
> +
> +	consumer = of_get_child_by_name(tests, consumer_name);
> +	supplier = of_get_child_by_name(tests, supplier_name);
> +	if (unittest(consumer && supplier, "missing consumer %s or supplier %s\n",
> +		     consumer_name, supplier_name))
> +		goto put_nodes;
> +
> +	consumer_fwnode = of_fwnode_handle(consumer);
> +	rc = fwnode_call_int_op(consumer_fwnode, add_links);
> +	if (rc == -EOPNOTSUPP) {
> +		pr_info_once("fw_devlink tests skipped: OF supplier links are not supported\n");
> +		goto purge_links;
> +	}
> +	if (unittest(!rc, "failed to add links for %pOF: %d\n", consumer, rc))
> +		goto purge_links;
> +
> +	/*
> +	 * The suppliers list should normally be accessed with fwnode_link_lock
> +	 * held, but that lock is private to the driver core. These test nodes
> +	 * are isolated and have no concurrent link updates.
> +	 */
> +	list_for_each_entry(link, &consumer_fwnode->suppliers, c_hook) {
> +		link_count++;
> +		if (link->supplier == of_fwnode_handle(supplier))
> +			found = true;
> +	}
> +
> +	unittest(link_count == 1, "%pOF has %u suppliers, expected 1\n", consumer, link_count);
> +	unittest(found, "%pOF is not linked to supplier %pOF\n", consumer, supplier);
> +
> +purge_links:
> +	fwnode_links_purge(consumer_fwnode);
> +put_nodes:
> +	of_node_put(consumer);
> +	of_node_put(supplier);
> +}
> +
> +static void __init of_unittest_fw_devlink(void)
> +{
> +	static const struct {
> +		const char *consumer;
> +		const char *supplier;
> +	} cases[] = {
> +		{ "gpio-compat-consumer", "gpio-controller-b" },
> +		{ "gpio-compat-singular-consumer", "gpio-controller-b" },
> +		{ "gpio-consumer", "gpio-controller-b" },
> +		{ "gpio-direct-consumer", "gpio-controller-a" },
> +		{ "gpio-singular-consumer", "gpio-controller-b" },
> +	};
> +	struct device_node *tests;
> +	int i;
> +
> +	tests = of_find_node_by_path("/testcase-data/phandle-tests/fw-devlink-tests");
> +	if (unittest(tests, "missing fw_devlink test data\n"))
> +		return;
> +
> +	for (i = 0; i < ARRAY_SIZE(cases); i++)
> +		of_unittest_fw_devlink_supplier(tests, cases[i].consumer, cases[i].supplier);
> +
> +	of_node_put(tests);
> +}
> +
>  static void __init of_unittest_property_string(void)
>  {
>  	const char *strings[4];
> @@ -4490,6 +4563,7 @@ static int __init of_unittest(void)
>  	of_unittest_dynamic();
>  	of_unittest_parse_phandle_with_args();
>  	of_unittest_parse_phandle_with_args_map();
> +	of_unittest_fw_devlink();
>  	of_unittest_printf();
>  	of_unittest_property_string();
>  	of_unittest_property_copy();
>
> --
> 2.43.0
>
