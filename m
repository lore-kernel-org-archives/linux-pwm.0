Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832361;
	b=LsK5gnKzbfwAT4F8ayrGGPJmGBz8hIgFgpPvUhd/z3j4mEfiOUs3lV2zZsfCVs/xcUYV
	 MaXl8d2urpyH4txmD0RL/nl9Gv+/GTrtPWQjOs49jl3evPosJ5lMGXHyNgZ3szaIr+xpB
	 RcCUhEng0MSIHMi+gslLOyCDvRjM8EsKD8N4LJI3zw44KnluAjziPXvlDovJc6cSmKch0
	 Ha97JjzevUUYRC7irJj0LYFcEsttabduQf4qOA81OosOjpRCD8VZ6XN1TTZHqM028WlMI
	 DZYv2hao3384VMDTE4EkH8nl+mzlQRQEgnnIgUOWdRos4jJu+XuW24DdA6209gV+3xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832361;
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
	bh=oyCzwQ93eXmOput1XZZE6+E0MdfDYqtclf6IXUl2wp0=;
	b=DowS+fHu34COFxvGV4Y/I8TgTdrwc7FrDNxOwvccUvHjEjgSBfnRmQfC/Dmso8QIvVTJ
	 LXdPvZQngNqB9/anQ/RS1qzX1VI310xv85lqNpRWf8Gi/h6vAYcMhRRsf5bWMf1J982xD
	 IQjPInOqmUjpwxs4wqAkvREvEKsU5/Y6+MQFOxs9CIBvNDF7bpdP+HfM0+NSgo5C1VbLm
	 H/2ihg1RONR0q02gN56W53nx6JEHMu8NNUzn1PElKF9dJ4Y+5gv0+85k7YKEg3OLqlQl7
	 KLOlgrl+lfowj5Cg6pghUcmSzMLRKkF6qXRazd/KsiNp4qPk/ev6SHGUZo4omVm2lxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aDwzGJgD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.31
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013031.outbound.protection.outlook.com [40.107.159.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAB5606A6A1;
	Wed,  9 Dec 2026 16:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FAB5606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aDwzGJgD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aJS++7a1ZpME29nhEoCnxb2ODo0bs+aarRxQWDhnX884KsmszRYsv2t2UmT8/+xCzq+cLll0/oEsOPksXdDE6ae7dn9HLpmaqGVjZrr06dmd8WN6TYfiuD8LYG4Wp1tgWqd7n8t+ZVkRvbkbpEfKG2ASmlt3qK5eBldp86Jkix82yxktwTsXgcCIi7MCBC50RlMjlDaaJpFoiCbhFhKNVVbMekqMXEwdCOhyl1NPxzl3vZkG/fn1nuNxg1PLdclkwkzlajRzj3q+RlF6CRcqQCacY14LMMONTUIMjSrCZJUrB1B4oiCcRa5lZ8f2MfQ2ZwBzTyLNZRHu+BnOfGmfsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oyCzwQ93eXmOput1XZZE6+E0MdfDYqtclf6IXUl2wp0=;
 b=fo12Vaqz1fMwsEJpIwfxP/pZk3q0UeR1LpZAzTXJ26+BAeTsPMsCguwnvKmunooAurqZ2YGQNC5C1iLcAMvgAJ/8rUoA01k5ttjoWi6hOARrSmQ14C0jiWPmvBpgPN80aPqdJmHbdVs0SVEJ+aWeqqgjyDI5dB/MjfepnN/lVDy5VkGnmpPMwlML16Kin/zK714nr8NYuzAkyBfGrufqwxu3CPyIPnvSRVo1T7ssepo1pN+lb8M5WWWIbIG85nr+lY70hwjtI6s7mJl7PyVtzWhteNOw2tkR3UeSODPtTDNetr/rv/wkm76h4sS5iwubovhrFlaEbYMmSeO8+wzzHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oyCzwQ93eXmOput1XZZE6+E0MdfDYqtclf6IXUl2wp0=;
 b=aDwzGJgDWLLtvlJXo4Bxfh29LmXOGYkT3u7oJIP+IuV8kBDR28vVOvLK2zHwd2cKNYKxirZa43mLbI2VVBuzf+dbVvp/tf4M8uWbFyFgvDOfLOwS7Fr7EW57Krkc3xYbOcKugpvjvzxCX8Iq7NqXZhcUJQSVhP3Cj5C1ELwvXG/MC4ii40t9tKbEBSF7ZqmxczKmMA6rMTv3MAxA/rK/Y8mDtBZtOVBlhY/CzGLOhL3noRPCyiQ7C0im8t5dstESWWwP+bZCDIaojsiZ3tnWm3XQH0H8bQl3ieXmq5LOppB2EBmeXkHDpfeOElJ/K000c1ZB72D8jgy2BBP3IMbrmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8325.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 16:05:57 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:05:57 +0000
Date: Wed, 9 Dec 2026 10:05:45 -0600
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
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
Subject: Re: [PATCH v4 8/8] of: unittest: Test fw_devlink with clock nexus
 maps
Message-ID: <axl8WQAkoTzFpvCN@SMW015318>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-8-f3b591e01f1e@toradex.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-8-f3b591e01f1e@toradex.com>
X-ClientProxiedBy: CPH2EPF0000012F.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::609) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8325:EE_
X-MS-PublicTrafficType: Email
client-request-id: b7f67fca-80e7-46c6-963d-e91c1b0961af
request-id: f7980845-3210-48d8-5118-08df560e4f65
X-MS-Office365-Filtering-Correlation-Id: f7980845-3210-48d8-5118-08df560e4f65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|1800799024|376014|366016|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|261021121427099003|56012099006|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	JGkjezPb1DK5QU9HU9i1tQA/6+V0+AZHSvn9gS/q4QoPbP3lOYle8GCMd1pzbsjxeQZCjsbHRWmub51GokTX1ulzwno+xP4IA2MonCiOYLjD6w51tL6duy2BmmDfEIHIaT9+tP5TcLhZgfce8yA/GRnWsz2Qq9S5u6IcKkXm7VIxjXxccaaZXgqcxqKUr/ClTgZh/GIVLEmQtF/0INyqJpZ+zNm3ucGDls57lrzwcQHuqAo3nBrvDVjzMjNRFqAjXlPjALghBYEGxg/X5nvP6naQTiEDEMdH/bnn48VFWLoZP00QWGV1Rtb1znyEwB/FbDgyGrdcqgktECgrJvEI+i/PVC43j1hglV1y/17gPAuNESnjXbG6IeLvmUwx3gnRERcYqa+osBG/O/ffAfXp0ijaHeKeftG4MZKTMSbOwmLJVsgRG1WZSLj3zO29k1MCrN3mdGZyN+qu/qYQvfds9O3YC1cHlijJL6L4wQYKCj4E0tJ2h8aV0E4VGagkz9df5wuQUvyfVL+1SXm6FeF1XKnJoS2cZIQbF11sN/3Hv5elfHwcdadeX8yvL/U/rmVw0U0VNirz6ovVYcZvp2u2AvxgkakJ+UpU9vZaGhZfzpU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(261021121427099003)(56012099006)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tmwBlBo4zT2ev0jLMp1wU2azXv5ZNySIf+K5V5BDludxLAKvcH9I1ByZiCFh?=
 =?us-ascii?Q?4wc5jqpuvRtyxvpvx07Q0RNzfS6Q7u3as8gU0JaYdmNP84trtyDTOr/vCJa5?=
 =?us-ascii?Q?7s+ok+yXw2ic868KsVm0IOCuYHb9e//T94cGqt/J2hvpW4+rbdGdhnGkPAtr?=
 =?us-ascii?Q?UWQj2q8rJBrgoBUA8z42WN1JDvg9TMLRKG20tNQiIGCtb0UdhOeeqPWxURCO?=
 =?us-ascii?Q?r9dC/JD1VanW+r6xESIpUGjF/p3w3gR9LH88ocs9IA5gL2QNgxssNIOKJ+ug?=
 =?us-ascii?Q?+hZWx93GOfpr7He5jb4ML3opGROW9CLZMBdORjWVLfH/E5QZyYEz61rf98cF?=
 =?us-ascii?Q?JkdJ0/LeKAf7LeCu3JvNb80o2F6+Bypq5f5fKpumocRcRw9UH8EGHt7hOjzS?=
 =?us-ascii?Q?d0TuHDsIRS+teuq5kYu0YIR7jyi30bMWO9fF+AzeVV+vrc4cRxBsbO3sYaBz?=
 =?us-ascii?Q?//FdbQIac/lUXfa/PHpU/jJWe2MlcJoWYA7SphaTcuVzoM9bzeGkHLtLj/cB?=
 =?us-ascii?Q?/CtKzPwRfojVkIBiY4EmjJAFecEroikqDhUafznWGETtnNlSZ4tgKvGLqn9+?=
 =?us-ascii?Q?z+l+2p6P2reihTKkLnw4qhB6A3NXHaLtsPEsStRNHek5Dmp09BiImh7ZFNxU?=
 =?us-ascii?Q?qoW6vUmvReA6xIwpzQxopzaqhjO700OEezmPCgfwQwW3OaqCETxbq5NfV6YD?=
 =?us-ascii?Q?4nPTqaKgA8O1Qn4npiOulN6mXYFgBNoTSiPlhBXW0rofyqCoB3NLWtZli3Sc?=
 =?us-ascii?Q?rN1HsTrN4vm1KkJ0ueCQRW5JDftHaoB96Quh1bh6mnHNcmseKuGSiorPMm6+?=
 =?us-ascii?Q?NlnwIc2x2PQaPuD+nHL4+6deN/LB200x1pM54oQNRYAUJuvUI2w8hvS9WIkr?=
 =?us-ascii?Q?qNQa1/h9r3V8iAYFVDAGcHRUN+Orrw6poHLr7Lm4neuab+6SdsnC/qw8EPr/?=
 =?us-ascii?Q?tl1vILnvMQ9a6KGk+l+h9sd0CsUpCZyZQR0m5zyEPznh6CUrUtQF+flV96Wn?=
 =?us-ascii?Q?9IifpJmngA2/qaVLXMrZGKZASVDubERRm9yYJHcPaKOHUgzIRsC9kiTRLdYc?=
 =?us-ascii?Q?oEzBdpVyvql/1KT0TIibj4xZQrZgtm0IJpxVYLrhPF8yFqG4Xs7QeODct8Dh?=
 =?us-ascii?Q?PDrxtx6iLh4SudthIC2w2cQolFMwCNktvS88Vhwl3V0z9FU7Ao086yjwex9g?=
 =?us-ascii?Q?gvHgcstUtd0Z5HVKTuonngtOEGNbtAz4Lgyjdv8iy5TtvQv0upb8XhM5ucgj?=
 =?us-ascii?Q?/nYG7NAP/8mef/BfIjdXiYKaNsDKQLhfWOUIXl8rfNFGQ2qF/cYBTkzFY9iO?=
 =?us-ascii?Q?07mgF0c9SkAvg26TfYS07kxG/D3/lDPsH2wA5qOS5FPK9P9Ch8c/YtRNPw0J?=
 =?us-ascii?Q?1KZtzfJPY0RQdDW0S32L0t12SJFVmUwTLQp3XQRJFtr3lzKjmIgZ1MrZ01qZ?=
 =?us-ascii?Q?CVwhYp5X0LM8tuh/JWfVJ0o1Z5J+MO12cDo4Hz7Jh2GRaJJjAzwvnC/tN8CN?=
 =?us-ascii?Q?Md8HRYXDax1pW9YX5FbQpywbg3fAON9ENBB+QPWMFMmbw8Jngdgs2nVryN+r?=
 =?us-ascii?Q?oRYWAxBRfJEW31n6UtzunkFuYrJ/bjIO4MvUfKVhq0G1FKr1Mg+yVFWwaKus?=
 =?us-ascii?Q?Zifcm74+eK7xRoEIMQQkQwewx2G5AozbKrrDlg4rugxQu/v2E5e6EYQTeGpv?=
 =?us-ascii?Q?2pFEYEFqksNLqfFZysWFWPxyz5ejvy9utRLu+wQDFdX1P0k3bej7sggFxilk?=
 =?us-ascii?Q?1vvHWoD7Wi2/fMUNDuMa0JGMJczNHXopUV/eyrPApegzgaqPBSYv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7980845-3210-48d8-5118-08df560e4f65
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:05:57.4282
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SMuRx63do9uNKvcvUnVZiw5Au21ZLt2AXuV0uhuiP6z2xvrRUHSv6W5l+oOFurD/gg/BfjTIjhFwO0jlj8iyng/NpNWt0hvXeqsNIfxk6x1CBfhyAvd6ggYFsy2WZvqf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8325

On Wed, Dec 09, 2026 at 11:24:23AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> Extend the fw_devlink OF unit tests with clock references routed through
> a nexus map. Verify that the mapped consumer has exactly one link to the
> final clock provider rather than to the nexus.
>
> Also cover a direct clock reference to ensure that it continues to
> resolve to the original provider when no map is present.
>
> Reviewed-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v3: Route clock-map entries to two providers, use a middle entry (Herve)
>     No clock-map-mask: only clock-map applies to clocks (aacc54c67869)
> v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-7-17ac82dbe226@toradex.com
> ---
>  drivers/of/unittest-data/tests-phandle.dtsi | 20 ++++++++++++++++++++
>  drivers/of/unittest.c                       |  2 ++
>  2 files changed, 22 insertions(+)
>
> diff --git a/drivers/of/unittest-data/tests-phandle.dtsi b/drivers/of/unittest-data/tests-phandle.dtsi
> index 1fd465bb8f79..8f86fcee4093 100644
> --- a/drivers/of/unittest-data/tests-phandle.dtsi
> +++ b/drivers/of/unittest-data/tests-phandle.dtsi
> @@ -81,6 +81,14 @@ consumer-b {
>  			};
>
>  			fw-devlink-tests {
> +				clock_provider_a: clock-controller-a {
> +					#clock-cells = <1>;
> +				};
> +
> +				clock_provider_b: clock-controller-b {
> +					#clock-cells = <1>;
> +				};
> +
>  				gpio_provider_a: gpio-controller-a {
>  					#gpio-cells = <2>;
>  				};
> @@ -98,8 +106,12 @@ pwm_provider_b: pwm-controller-b {
>  				};
>
>  				fwdevlink_nexus: nexus {
> +					#clock-cells = <1>;
>  					#gpio-cells = <2>;
>  					#pwm-cells = <2>;
> +					clock-map = <1 &clock_provider_a 3>,
> +						    <2 &clock_provider_b 5>,
> +						    <3 &clock_provider_a 7>;
>  					gpio-map = <1 0 &gpio_provider_a 3 0>,
>  						   <2 0 &gpio_provider_b 5 0>,
>  						   <3 0 &gpio_provider_a 7 0>;
> @@ -112,6 +124,14 @@ fwdevlink_nexus: nexus {
>  					pwm-map-pass-thru = <0 0xffffffff>;
>  				};
>
> +				clock-consumer {
> +					clocks = <&fwdevlink_nexus 2>;
> +				};
> +
> +				clock-direct-consumer {
> +					clocks = <&clock_provider_a 1>;
> +				};
> +
>  				gpio-compat-consumer {
>  					gpios = <&fwdevlink_nexus 2 1>;
>  				};
> diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
> index dd41205e2981..e99a57638ef1 100644
> --- a/drivers/of/unittest.c
> +++ b/drivers/of/unittest.c
> @@ -764,6 +764,8 @@ static void __init of_unittest_fw_devlink(void)
>  		const char *consumer;
>  		const char *supplier;
>  	} cases[] = {
> +		{ "clock-consumer", "clock-controller-b" },
> +		{ "clock-direct-consumer", "clock-controller-a" },
>  		{ "gpio-compat-consumer", "gpio-controller-b" },
>  		{ "gpio-compat-singular-consumer", "gpio-controller-b" },
>  		{ "gpio-consumer", "gpio-controller-b" },
>
> --
> 2.43.0
>
