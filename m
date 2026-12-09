Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.84.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796832290;
	b=ZIVSOQUERJafBbcW+Z0vlm2O0F6R6UEWs1cTg9aopB5ReeKXyKj9EZtWDYC+SpN62khI
	 Vw/ig5eyjf+c0ig0OLva4JjSnYvkACHgJkCjFQRObHWIU9TGe6eDCoNCJx5fQxnsjsH9d
	 QC8BFDXnJaPrub7u0RnxSMOzELd7giTQwYuYCPIWAG0qYfAc5JylqT5QFGpAHSMlJA2Oj
	 W/fbLmwSfn3Iy+00XvHziZR4tM9xgbRfKMEaEN6GvBLUy6Y3zhv6XRHEp29qHdpzvqAC6
	 IpPDYx48Y6ET/1rIwedC82AaDStmmA2ipXMHr8tLrNPR0rymQJllst9chxTkWcKjUrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832290;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0bse0BSlbKGL2bslI78JR1bZZzU7CgH38ypRiNL5/lA=;
	b=P+7M0UHLtELtjK3W9GCQjuWLv08ubFtElw4iFqRltWuTcCBgmRBgHMMt9xjACLz1NEGD
	 qsARQiCVqe7ILJ0zKY0IHOXYEdiNVw/twtpV6UxMcu75F5hO92E8AZs8JIKq0wMeNHROI
	 o2jDMhm26DD5tiargOVC7s5HHp9TaUY3Cb26DC4SSGdd+STlTJd3JcJT9WrqEPLQqrV2k
	 9EXfo0fJnYTCwaaAEujYgFpFs+3XDO/t632V1BP9PQlskEAGrcbfvp8MfCjsCBAzUjLDZ
	 FMBoT/vp2VOLQqZCjww4KQMequhhUHf3iPrVOtleCNPPHKX5Dh/GKdf+dCGrNuR6XgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZdOmBBiI;
	arc=fail smtp.remote-ip=52.101.84.28
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010028.outbound.protection.outlook.com [52.101.84.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5AF606A31D;
	Wed,  9 Dec 2026 16:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E5AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZdOmBBiI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dTln3j2H2LhpYGHkPZUmEocjNWjGLwvSH4wT3qcHrVkHMDdYYJIhNanKHD81Z3qvtheFvIzQQ43RXDRGdNU4YpIJyIi6o7j8ege9i8LGjnc7bFrddUHl7bQliYOLFSmAXej1I6VAG2BtuX3PRrlZoGPwEBR/tiJZoxTs1dn8lWdiL7Gu/dszlkGnLUnhyzWLvdmO0mrs+m6x2zQ69d4xtS/H2nLrjMuNjmg88Of3oso532jJpZ1lMcIi+wOiM2JR9i7z0CBseNmkHFvjVeHjEehbTR0SRoQKFpunRHYYt9o45YKgDS8r4f49xxTlTQFWLXZMEmVMpOdRdrgxMwMp0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NSd0mKYhjN0y7RQ/3WKQadtrmw8R16hx1EwxWtBC59A=;
 b=Rq/oANtRKsK8/uJ8lkd0OLcSIjmpL5RmbwKjemJS0Ewk/3gA5CKexAmn+mrong/L9g/BIs83fdG1y6u+xM5IQK1s01tvDOErFKrAr4pQVAChxa8tJqxwpmrFMSKucGWMTaT7Z0nOqhP344FhVjWl7ultnG7TpMlApUfDvUWVZccW5SCBu30FtdvlhdWjk7G9uPV0LK1uWf4nedoSkriIzZUIemz7z2+F7v8zgz6Ke3WkylSLRYY32CX5kaWT9NZFW+PjQTugusBpM1mbyfQt5FpiW5fzBn/0GwpLHnQVVmX2o0ai/kD8F/HsMsYCZxKZuKg2hVHgploKzr3iiQ91RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NSd0mKYhjN0y7RQ/3WKQadtrmw8R16hx1EwxWtBC59A=;
 b=ZdOmBBiIFMnP2eRrLHSmx459bdSsC6/FReXtXaJoK6zO2uBDVy8IR9Hd7SKUuEHOOcaQTn28rrHgW8mip+M/Gx0FYvSwgex2jaGIvpo32YAWrzraXtuFFY4n4XOaE3uK4kJKe8AAklXG6Egw312HFnfjWgV630/8N5jVQEl29r3ZDenaddGllwdJpQbDoHabFWB2V/WjErAD5n1HysJljQWnueytJwQ2KuYlurMZdUSmSzIjx/A1RVjWOuknxesVs+x/j7Egrg9y7/2pIa8rZSLwKFgz8UPa1zGEe6pVlgxG2BC4Mf2LFQK432IJsPCgjdnvWcbywxAD7iC+HAM5Xg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB8016.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 16:04:44 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:04:44 +0000
Date: Wed, 9 Dec 2026 10:04:32 -0600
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
Subject: Re: [PATCH v4 6/8] of: unittest: Test fw_devlink with PWM nexus maps
Message-ID: <axl8ENg3McUBXWUJ@SMW015318>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-6-f3b591e01f1e@toradex.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-6-f3b591e01f1e@toradex.com>
X-ClientProxiedBy: CPBP307CA0015.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::9)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB8016:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7ea0b3d5-2190-4c99-88be-33babc71393a
request-id: ce8b32ea-5ecf-4ca5-5439-08df560e23fd
X-MS-Office365-Filtering-Correlation-Id: ce8b32ea-5ecf-4ca5-5439-08df560e23fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|7416014|376014|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	rbpk84dU9iDRv9ofhEA55u1/gH4UrrkZ0jITAQUPix3Ew27GS/ywRZllsw2JIfQsWTG/6gFceCiV3Ugc0iswI/Zs4zS6Qrk4dAzFVAY6UW2gqPi8whX3Mizr02AaXysllRgA3Yl41tgtttoo+S1yLjTIcRNW6QaXX4e8bYWi0jQ5AZD60bdts44mVU4iBtirDhkZNBr1MSyppzmhNocSfu0kAj3wsFNBpY0AFis2Z/mloJCPxBW0YIUu1fkdWQnVvqKQK8trQ3JMxfiFQAL1HMQZc+92ZD+2xGompwZeDW+UNPqPBNlnoL4XDUTVuZd0Xcx8wGmAGASOo6dn7eY/qYmaQT753YMQizhV+h7MnHIgsuxFfZr7B2Y3Er3D7iayYJq+zDQ2NY3mTGkPZeekq6eyKa2F5l49rRSoJ4/USvDMpyFC8prH8AzbyvIs5YUwJrpK1Q9o0rXJo4JfI1zpJ2A+Elw0sNtiRR5AJmuzW9UdeFfep9g+jvSR6dMit5eaydbFu6MatDVOV8vVim5UhMlwoGTWecAiMeJhM7nqUGjqxQYYb/zxge7Ls+Aa/VFW8y8K+2DGWY025LA9c7C8/zDhYshWZjzAZB98Pm/oneRCGnOTPPZJSpaBc86R+iCf
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?5F6RfK+Ud5o6UIRHqDNIquZiZhb9DG4ufIod2dyUvC1SAK/Gb+5HVoYCN5?=
 =?iso-8859-1?Q?tePdqtV2CH2446FFdVytSHGiEMb8oprHJ0WLbad5Yn0hXO3vFuV/FO7W76?=
 =?iso-8859-1?Q?99wAH5YsRsyTu+wK7rN3ek1wjmWWa67iwo9lXCSeETvwRaX848jgNYkb22?=
 =?iso-8859-1?Q?UMJUagf4372A7pEE0ec2EQt5J+CpvfSn1Aq3uyml31REGDyVqkGo35c5rH?=
 =?iso-8859-1?Q?APXn91Rlr9S5KsLLTC4Cvqr9HolYc/zWAZyaGwntLS1ENOC1a39xHLuDn5?=
 =?iso-8859-1?Q?yexW1ze06nmvGpTz81gmFBaDz3l+4D1ZIX/Trac3XQ5rQ9XcnExSc+uGhn?=
 =?iso-8859-1?Q?cJlwAtdl7KzivhsZmqJhxihYiXHpeavcUe8H+GCIokT8L1Dh6rEP/8OY07?=
 =?iso-8859-1?Q?JnNLzQltzNm72JIr/ZJ6qN0sd802p5sL6V82JHDMliQ4wKD9CaDJt2MoH4?=
 =?iso-8859-1?Q?v/7ohxN4116iKHPXNuJLeaq6uugh69u8YwlwnGl850wD8tgOGswtgMsyg6?=
 =?iso-8859-1?Q?L9df6j1ucQhomX4W5RtRi21Ejf1nTbIwDLMkJVyKNQHuHOh2A/qlhTZnsV?=
 =?iso-8859-1?Q?J3T95ruzCPeSUVXG1gAgDMgJg0q1JdsLIQW0TsgqKkAKTCbxEJKWka5Hx/?=
 =?iso-8859-1?Q?wvBwAbf9zrhzSIlyJtk4+bNqwP1X0u5F5Mg9k3XBz0T8GeZxQd6oEgxPrC?=
 =?iso-8859-1?Q?04WdFh4mRBxp62rjKjJUy6EAUZ7BdQMZ4K8tUjQzqQBKjCfRwGM8780nT9?=
 =?iso-8859-1?Q?M4pdxR3R+6X5OvbxOFJRaBEL2xt2ji8f9l7+qA+G6zd8sKRnb6xfOXLnLf?=
 =?iso-8859-1?Q?H7EWe4xq9jpLT94QBOD/nlUPiw/C1/qFLYbGTXfXmpm9Gmdwlr6MOiEeEZ?=
 =?iso-8859-1?Q?Y1/GYL57c4vqQlm8vOwy/kD54sMIOVt7qdzf/vX/ozAfYTjZodR8UMfUkw?=
 =?iso-8859-1?Q?wf8sIRqmge+yFWz6bErZKyq6S1YhmbzaWq7pZNmp+kS9u3Cew7juwj4Dp7?=
 =?iso-8859-1?Q?jKq5hJLRVfmrS1hKGZyKgbCLqPtLM3sherQpGbX+ibkAXCjGlAHQzAKGPA?=
 =?iso-8859-1?Q?x5svvuXFpYHSQmLVpKoSv0E1VvLsV4kXQ1sRX73xYahMvc8JeKuZ9cAf8a?=
 =?iso-8859-1?Q?EELjAl7rzIsoN8hFCo7sBim/sr26AdwNk8yYCCcHPpNRMcm9oCAmoK9GQV?=
 =?iso-8859-1?Q?XQNdIlSnnQxLIaYtn61EAaeRhPWoUiiW926Lu4YVJl4YJM/Ay7MQ25TppB?=
 =?iso-8859-1?Q?oysZEo6/X5UjYwOVky4Uhjya3AU49/ObrSGF32mB1XKh1uzaTHTMPFgkvD?=
 =?iso-8859-1?Q?Zt5tDN8b6FP9vgjSmBh2VU3A7HknnR+P+iZ+goCYny9sq20AqVnMa0IEyl?=
 =?iso-8859-1?Q?u0nbetcyfsFb7p8XR3vDejzILJYoc2j/Rm8S/6FlLyp8NVpoIZWskOabcw?=
 =?iso-8859-1?Q?rWiPH2zR/KFn7F7lDsWBBls6sk4toDB27sgPRCyvA0V6Sb5yTUSyavFqDm?=
 =?iso-8859-1?Q?RsbQunP7gyOl+gpSBWPOukIjaxnXYkLuZPAAZaA417FQJQG/Vqw5a+ygtL?=
 =?iso-8859-1?Q?K7yiKtuef+0t6sf7ujJY96VP91Kg7BRcOLrZwgBhgApfx4qYqBSFq4tCnd?=
 =?iso-8859-1?Q?Yk2V1A1cam+nj+s6uKOosgJK3CXynzR1k10HJ92zTlHLJP0Xn9BGe8+QLw?=
 =?iso-8859-1?Q?wAVdJexWCMNl3LWmY/AbV5ZIH4FkLCaBFKk8UaGgyxco1M/kBDAWFto9ar?=
 =?iso-8859-1?Q?r+GkRXEF4elFdA9cTObukTjDCP/TJyb5dII1g/r/7P0DHTWvHbulLudfCB?=
 =?iso-8859-1?Q?Wxn9/BsHfAXRwqYieeHBnu9TkuaU9EO0lx0YMzfLz859Q7/0b7R7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce8b32ea-5ecf-4ca5-5439-08df560e23fd
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:04:44.5988
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JzS69TywGm3B+kAGrE2XXPNkLlGGQL8UyLfdy373a5Cqve33aCO/dvbejjU2ANLETyxc9JIFgjaMwgUVlI9ZTZ/eGBxGKWU2sT6TfM2BTkVvxrxknzTZKtkhQeIbGVaM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB8016

On Wed, Dec 09, 2026 at 11:24:21AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> Extend the fw_devlink OF unit tests with PWM references routed through a
> nexus map. Verify that the mapped consumer has exactly one link to the
> final PWM provider rather than to the nexus.
>
> Also cover a direct PWM reference to ensure that it continues to resolve
> to the original provider when no map is present.
>
> Reviewed-by: Herve Codina <herve.codina@bootlin.com>
> Acked-by: Uwe Kleine-König <ukleinek@kernel.org>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> ---
> v3: Route pwm-map entries to two providers, use a middle entry (Herve)
> v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-5-17ac82dbe226@toradex.com
> ---
>  drivers/of/unittest-data/tests-phandle.dtsi | 22 ++++++++++++++++++++++
>  drivers/of/unittest.c                       |  2 ++
>  2 files changed, 24 insertions(+)
>
> diff --git a/drivers/of/unittest-data/tests-phandle.dtsi b/drivers/of/unittest-data/tests-phandle.dtsi
> index f5d7ee072c90..1fd465bb8f79 100644
> --- a/drivers/of/unittest-data/tests-phandle.dtsi
> +++ b/drivers/of/unittest-data/tests-phandle.dtsi
> @@ -89,13 +89,27 @@ gpio_provider_b: gpio-controller-b {
>  					#gpio-cells = <2>;
>  				};
>
> +				pwm_provider_a: pwm-controller-a {
> +					#pwm-cells = <2>;
> +				};
> +
> +				pwm_provider_b: pwm-controller-b {
> +					#pwm-cells = <2>;
> +				};
> +
>  				fwdevlink_nexus: nexus {
>  					#gpio-cells = <2>;
> +					#pwm-cells = <2>;
>  					gpio-map = <1 0 &gpio_provider_a 3 0>,
>  						   <2 0 &gpio_provider_b 5 0>,
>  						   <3 0 &gpio_provider_a 7 0>;
>  					gpio-map-mask = <0xffffffff 0>;
>  					gpio-map-pass-thru = <0 0xffffffff>;
> +					pwm-map = <1 0 &pwm_provider_a 3 0>,
> +						  <2 0 &pwm_provider_b 5 0>,
> +						  <3 0 &pwm_provider_a 7 0>;
> +					pwm-map-mask = <0xffffffff 0>;
> +					pwm-map-pass-thru = <0 0xffffffff>;
>  				};
>
>  				gpio-compat-consumer {
> @@ -117,6 +131,14 @@ gpio-direct-consumer {
>  				gpio-singular-consumer {
>  					test-gpio = <&fwdevlink_nexus 2 1>;
>  				};
> +
> +				pwm-consumer {
> +					pwms = <&fwdevlink_nexus 2 1000>;
> +				};
> +
> +				pwm-direct-consumer {
> +					pwms = <&pwm_provider_a 1 0>;
> +				};
>  			};
>  		};
>  	};
> diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
> index efabf7e2baca..dd41205e2981 100644
> --- a/drivers/of/unittest.c
> +++ b/drivers/of/unittest.c
> @@ -769,6 +769,8 @@ static void __init of_unittest_fw_devlink(void)
>  		{ "gpio-consumer", "gpio-controller-b" },
>  		{ "gpio-direct-consumer", "gpio-controller-a" },
>  		{ "gpio-singular-consumer", "gpio-controller-b" },
> +		{ "pwm-consumer", "pwm-controller-b" },
> +		{ "pwm-direct-consumer", "pwm-controller-a" },
>  	};
>  	struct device_node *tests;
>  	int i;
>
> --
> 2.43.0
>
