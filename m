Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832084;
	b=thAxuqY8OhcJZ2qtsJ4Ddqrt9G4693RUJdMY6sG8rIQbi4Q9KA098fJzlyElrbwNA1e0
	 2nsxLxLVukRKXfAcr+tJwMW/nZ3dITrUP0LUh4ybC2UH4S+0j0dZ79qEJkzhaMZRVvVoR
	 nKvj44jK2hBPySCtp8pFOZK69QHW3Y0YjjC/LtsKRPgKLEwsVuoHW9lwZyxhES2m9VJ1P
	 sSE1BfNaoEenF6BrZh394qx39qx5vN1PMCJ5eVNeeyuFdR3gmxqJlfNDeU8Jrw75VS+FD
	 bWOCvrsZQ+w3X374g9J+yeDs0VetYDYAmHQ3kK35UenlFS/hwHyGFrxMPVkUP8BKYCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832084;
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
	bh=+BhoryeW6hGMFLhKKfEy7vsOcrMz/NBg+mng4D/b+3I=;
	b=HGbGT0KlijbHvK3BodLNxRgdkTRxDgB55XKTo/MVPcq55TPXgfcSfKOFf9WQR75MdE/a
	 Np9EO1Fk5TEvfclfLvW30kghh3hg3KpxLxp19BPKHrgQVjZBKvaRgVWAaIiwbF7kVov6Y
	 mdDOfDSYyvZU479HIYUnhIw65ZS+mmeKFcxKjldFu0XDVSSn9ZWo/dvrXo1ldOYn0uSzq
	 xvy/+cp4luW+bOfPN1xf70vg7TqM3MYHoi6tFNTtd99LEQux5veFl/JT5KW2pNEBVUCEA
	 lmxM2Z+jCWsYZKwsIncHAj6Vf6Oja2L/ZrDbQaM79kRIxAsZO2JucieR42SW5/Le1jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UWQZlZ0Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.45
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013045.outbound.protection.outlook.com [40.107.162.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6460A606A31D;
	Wed,  9 Dec 2026 16:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6460A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UWQZlZ0Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Th15xvTuHCCx6PKxcljPS1B/Ok134RWAP7QoQ7b8ARrge5DvdJVMCkJTihYGJHaScP122zhQvrqmL0OiBYsIulU4hSQxWda4PJ6Zq2FGKnRNNj84FnLlboqY5GIh/kFSkhqah4bc7DNVVimrvso5MACgUaPTAmvRsbYajCgImxdWZU0e+teqbvPOF1x+eSBJp1+euIw1vwTtGGy9eXgWNbWq7CtzYDXNCEEmdlf+YpVCvG7VFG2YcQIYF6VAcCoEokvaQFAIsQxgQczDM8v3t9uxsP6Tuj4DHG8PkTrHh8AXJ2v3z9OgZ/RpKNpHp7XXjnZ8CqJL+eS0yqpHDIiOJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+BhoryeW6hGMFLhKKfEy7vsOcrMz/NBg+mng4D/b+3I=;
 b=nLB/DTPiIZ/+ZLhqaNtjV0t70i/cxroFh8Z8v6EM2eEw9D8oLBIDEhWgGZjIpBVHWzeEfDx8kKOCboEHEXSu0pylwr8bqWPDAFBuoN6aQP4GKvD89/ixfArQUeaUGEnv84GOJWPlZUWiT1iBwga48AdAxjwGv7FbNxdEOWBtOfNfesBjN2h3OLfEidutjrBDN04TdjIEAcapaLl1eB9DLpWRPwC8cMCYgYGEZEquiA4XCNNO3CtDzK8ZTNQdH/b7crdsvjmexdktDzbwQeBtwe6eJLnzf2DCbTRwXIYDKiZ7C0jPnj6MX2yL1VVNuO3ElCsuB2JF5bWzpjZywAPiow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+BhoryeW6hGMFLhKKfEy7vsOcrMz/NBg+mng4D/b+3I=;
 b=UWQZlZ0YiZM/TKzNdtXN5K0NPwlmUBVLvR+bODPVzptZp86nAZ/kdude8PrD/hhgzacmMtuzgKuDBJuI/nltKfMNOj9gDZc+reoGfNsB8HSLL0EM+65KEGIKx4ShlsmS5X+3Ih3n6Gfs0cjeAFAhQuHOb+tY/L4TuPYD3/PyvOX1SBvWtdSIHHXJpNyyEeUTpSjCgIlWtTPrzIt+xbinPw4DRpYpe2mQluEKcj/2XWtTf8mU18JVkRa5PLm5zSCa/ehjZrozh2mETYifKmO1IgizKmNiokw1iqTX0ORLp6/xSHVZE87C6BPCbBd9Hd6rQrEWbrismvFLYfef+FMZSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8444.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 16:01:20 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:01:20 +0000
Date: Wed, 9 Dec 2026 10:01:08 -0600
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
Subject: Re: [PATCH v4 3/8] of: property: fw_devlink: Report unsupported
 supplier linking
Message-ID: <axl7RAn-CYvFnmsZ@SMW015318>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-3-f3b591e01f1e@toradex.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-3-f3b591e01f1e@toradex.com>
X-ClientProxiedBy: PH7PR10CA0004.namprd10.prod.outlook.com
 (2603:10b6:510:23d::22) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8444:EE_
X-MS-PublicTrafficType: Email
client-request-id: a3d3f73c-5f43-4370-a5da-c26063cbfa2a
request-id: 99782990-2ee0-4363-71f2-08df560daa4d
X-MS-Office365-Filtering-Correlation-Id: 99782990-2ee0-4363-71f2-08df560daa4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|376014|1800799024|7416014|11063799006|4143699003|261009223027099003|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|56012099006|10067099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	zmAT4Oapc49xvGQdy7wxqIhoa/sccCylgBAgno9yQX/r2iN/RAsGQ/f5BuCQAUdmqQBEqppVnTy6Dn1s8uOKX3DzOpfQz15/b0qTx1dL+1AS+K/iDicgl+KTYOTl59y+aS+qqn7+F7rTAqNkW6Na39h+sqyuqq8btTSaXiI1tz/RGnXgFMPZaJSuOz/vBYUAxHBNC/lDbTTAIa6Nn5nPic1D7oKkFu/2tMTIHhOeX1RgjCFxuGJI8P84gZJ4A8y7XlkuK3fDN2leUuKURcIh2Kov/xl1gJg1NTRg3JMopfTR1reyI7eg3UnsuB63NM4b9ZZ/hYfiMmxxapBWouT5gXKCTtvcso3j/wtyhFlkyheMB3aL0jjwOn2CsCetmLnib9tExe2rrruJ7kclEnaS1ryyJUAVy579z1HPu0orKxb/zKl6zBwC1kuzsLqWfzckHf1o1gw9z4xSoz9p9IOC+nsVyInoZ5JKPHB1HwDWVeMkO4H1Zh1PO1Q3JP/P+fuKhbcWbgryNxPfv+CYtTJH3ZOe+/tZrN8WRYeF5J66OUy63TfPfQoKTckFx8xciaDCoEYCoR9yJDON8X5YoQDl2xBiAn1zMUPvMlSQg5bKi7dKlmDeBHjRlcmIdzswPvX+0BPhsz6110JSzDsmUq3OiXlrU6wlqOxenkLho7Qm1rs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(376014)(1800799024)(7416014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nwycCnMiliOY150SAoh8eZJMJR+3cWjESVvDapydqPvtmi4fLTjydTELCiLb?=
 =?us-ascii?Q?K/rOO3dKWj8r8xeXkAjl31ictjL8M8zBz3WK3CkRjvUJNHIImZ1PGebR5ZOr?=
 =?us-ascii?Q?7mtcfvkOdrjMfX1DwALpT3dw8NYKHo2Hu3gn6JxqGqEMvuOBRuu/OmSv5t7I?=
 =?us-ascii?Q?fawnQvTdLRzhBA7/fN4Xa5wamRTWExD1dcQCkQ79vB3xLpCyCRHZSoDcYz8A?=
 =?us-ascii?Q?5nmm+XwTW+MUUgpGRCVW57ZZpmnltyy5vwW1eJJLrO8SAqhAMmtXoIXY34BV?=
 =?us-ascii?Q?lrbNT8F1CiPUv9SoUIri1meZN6MY3RFRng9QBy+yos2RBgD298SWHBrsL07E?=
 =?us-ascii?Q?e9rdX+/ieBU6Ywa7tvisT7Uk/yOrgkdTPjgVZGSSEI/3q8v04k5Qko6010d7?=
 =?us-ascii?Q?Y/QyMvpMOMEJ6zWGD+oekW8wELmvfwNdcknLOogiS2FfzOFnC2GsApVadnCf?=
 =?us-ascii?Q?ABxpQ/RuJeVcR2z8qqZNgXXAHe+63ZLC/fEr8DIkhb+4G8V/75wGUc/THOYQ?=
 =?us-ascii?Q?Hiq9whRSJ9fXHHdB2ueWkcfnOpYe62fh1dlhW4kNX7VMHWudnTgLrI4Nu5Nq?=
 =?us-ascii?Q?WUbCPYfnQFxyBMeifEwZmZaqQ6MXR2IStDyj+Neiav9vBF6Yo6OY4ExfdXQp?=
 =?us-ascii?Q?8BpmD8T/tpSLsEClncU3nMu7wRbKNmfq/2X+IFV7fhB9mgpONohx8H0pimBe?=
 =?us-ascii?Q?bJRlaygmoCGCy5VlLSl8X2ptQM9JRM/LkXDExZw4PSzMZE/ZUjK3zEUwE8gF?=
 =?us-ascii?Q?sPemrSoIlyXxltA8hsJmosv37McJgwR97+Hg7C+brE2YkamFF0/8GpnpuMII?=
 =?us-ascii?Q?EyU8EmN9nf4o1PmCI1TajSwHE87CxnEOFKAIjaufUBf1Q7eve0reVKKF4n1b?=
 =?us-ascii?Q?zO+/FbCVTbnbd+48/kQSQ9eI+mURWC9eZxrr0isHPoLayYa2hfv4jjpraHa6?=
 =?us-ascii?Q?DgnZvW4di7F/QKss9v0yRFoyynxuhfL5ZSWa2LnZ9AsRMeAfkiqelHsD8sKW?=
 =?us-ascii?Q?vtaZlKqM6LgBmyBtl7tw8BGUmK6oQNPkDS2bY+qfxys29pYYm/0pbfU0leef?=
 =?us-ascii?Q?mLEyhM03u6RldusfvRLQLfOxRYvol0jg/Fn3LnMqKgY1l+t5dd521j2uZrDJ?=
 =?us-ascii?Q?ch37uK3r8QmC/4H6+UWu3jj8VttOxiGZXodNUIDuZ0ctUdyU8VdAseep2gzf?=
 =?us-ascii?Q?gaB4wSbEk780IHfbKQn1wswjNFmmWMxaALJ/ePHO3g+zsxe/bXOL2xkNFpNJ?=
 =?us-ascii?Q?UvEqZ1U1HqUZVOniZ+wM3YCe6JQr4bVgfTWauvFK1UHfbiPrheIuDuARFgnj?=
 =?us-ascii?Q?hMl+zwtfG2ORAHiyBDjeyU1+iVJDUDARLRw8Ic72YwJ6DIuA9Pwkd9OD3W0P?=
 =?us-ascii?Q?x5l1zbhHCfs7cZXvpDPRSyQ+B/2KR1hb8XR4E2/uQfxQcsUqxVkxB5m5cRV2?=
 =?us-ascii?Q?CItpHDOT1HJOWOHEh5vBer75W0QeBXhS0XPJ9EOgIHerNjUF36cStoZ2J/Xf?=
 =?us-ascii?Q?Z7JLrfq4cycHmCfQMtPsBgYQXySyZQMFxd0TesbXE4+IrRAVZq9QLP6KqVqa?=
 =?us-ascii?Q?ZbAHl5Sivb1b6bfFz8CEACMubZMFBm7SksGBjLCxkwAFWYK9t3hNLxPow/ME?=
 =?us-ascii?Q?89hWCI/gBRF1kvjOb9DF1fiGsaJOMTnM+Rp/HzU2f9YhAMdOftXa5uGvKwyJ?=
 =?us-ascii?Q?jfWw8aXtyz1uUJk/BSAlUVrR1M7WUdpy1bjFQKh6cXcSHV/S1bNv9NzovY53?=
 =?us-ascii?Q?MZhp6oC1k6mcIbaR+3mUKiJe4JzrbMcnhcVcKaTdrZYZUHSG7wHO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99782990-2ee0-4363-71f2-08df560daa4d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:01:20.3897
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wZhWZeYpz/tdlImZYKkg8yCJIc8mxYedlpFK7j6xnvk6EjhFRGs3TYHlJH4pdSgP71GWYjnUZZF0ir+wxA3oBrOrJeAcT3Ui71BXPpY4GdAzAm6rnQ/rH6iMVmLWOTi0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8444

On Wed, Dec 09, 2026 at 11:24:18AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> OF supplier linking is deliberately disabled on OLPC and Intel CE4100
> systems. The add_links operation currently returns zero on these systems,
> so callers cannot distinguish unsupported linking from success.
>
> Return -EOPNOTSUPP when supplier linking is unsupported. This allows OF
> unit tests to skip link assertions on these systems without exposing the
> private platform-support predicate.
>
> The driver core ignores the add_links return value and marks the fwnode
> as processed regardless, so its link creation and retry behavior remain
> unchanged.
>
> Reviewed-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/of/property.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/of/property.c b/drivers/of/property.c
> index 3237361704d6..34609b8339a4 100644
> --- a/drivers/of/property.c
> +++ b/drivers/of/property.c
> @@ -1714,7 +1714,7 @@ static int of_fwnode_add_links(struct fwnode_handle *fwnode)
>  	struct device_node *con_np = to_of_node(fwnode);
>
>  	if (!of_is_fwnode_add_links_supported())
> -		return 0;
> +		return -EOPNOTSUPP;
>
>  	if (!con_np)
>  		return -EINVAL;
>
> --
> 2.43.0
>
