Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090815;
	b=wVxEgMw1K9Nx7ELnzQmtPpnuEEGqnm2MvLf1cKBOpNutGY+6VcGRENXCwjyQq6CzMScw
	 CrqrwJ6WrMgafJnBBL8iPQR5HYzLhNkn+vYjJNAhMPZLV9tU188KVpVNmrFkih/QdEWcv
	 1h7I1kA6Snyfu2FNyvOQrDVBEmIYe0AXvt9VRncaZytoGE9sL3V80mvaWZNPiEDjMYzPT
	 UXMfLtACU58h9kOTVHEpRbuylst69mSVNCr0dPGVEWTBMzbKkNcu6YBciNy3oSSzmZ5pr
	 J15hSwHls/M/VDF/vcsfebJmJOsqcE7conWi/1KRLXjLcCZ5ua9X0VVagV3+aExPXBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090815;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=awElqN9KpO2jqU9dFPOCml9UCwY0bnyUc3ANNyycBrM=;
	b=KGUQwj/gWTIcDxvvUgi4XljL2aEsJymmw5yQTjJfe19TAlk2Y4VYMVcX2vX/3aCr2XM/
	 wB5hNULKMyMHO22E4GmvY+Vcu262sevbjdhhrwmYLyvOrbsWO6k9/bcrwOM6dSJMAPN6B
	 vruqlm+a07wM2YSzYDoyJ5VwCkvaU0gZunc94Den239Cb8dSR4Ujw2FyI7JdtLWsT0VWl
	 yQlJUDFsDc9V/dMmCZVL+w/Abk+cCwGBhNiQ9aWqtKHjgC+Tch+1rdVmQWqEkuS2jcv2m
	 yrFXCqG/LaWuikxsn7ORo0olezmmvjpcLNFJUlncfsvaNcJdnEvPbE+ZZ62d2ohouAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.114
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2114.outbound.protection.partner.outlook.cn [139.219.17.114])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC22D606A31A;
	Tue,  1 Dec 2026 02:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC22D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=A6fHFlD2UWzAMxIcyzhJKBKhP7dnl4Q6ZJlM1PXLgNpG4dTelIdSOvc18QmkD7fY321SauHjeAh25AKhCdeV67eHjJSZdLkguNA42vGTn5IkGRO7VjXdg5uDQ9G05BlSiSG5vvY7RZPB8WdGeGV0OoWUoOMVR8kBfs8E/0YUq/C/xclSdlie0epI5roQmtCvHi6UpIT0shTAi4YzljjxUZxsj3Q+yUol+4QDkC3WoU62W4wB2lujkt6oWPkYvNWsXRkJKOBXXT8A0emMNSd0Brv9aJgPYDN3R4ro88mOGjOroPyy3txsBSFjAy8hGvuDiMoKN1xo2ipwNvbA8ydKBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=awElqN9KpO2jqU9dFPOCml9UCwY0bnyUc3ANNyycBrM=;
 b=dZxPUdVzjfIK/FqsoSznA7qDO3s9NBaoCWxI/sUASE6fDUwlMaDWQ0arXUZkxlHWGRLx2mFHIq/005UiVjQkTAdMYu6mCp7Mqcnmk1m8iVJf3Sg03lNmarRNPYzmuKisq3Ho0nGZZkYXzNQr+rZuTs2Cu6COwCeFioD5sxFOyfUH1AnQjBTif8oqLpRZCB068gTQki40+fsKYAKOGXkixOxfGmzujP8DDefouMQjqmd4rTAMZbP1QAwL8qqgIB/QV5oUKRF0yIV8zJeDIGoEi39YcfxkWAIG5lZ6P12qg22zUnennsHoe1xj4KllbNSQOB3/M562KZpXB3zDdZIZaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::6) by ZQ4PR01MB1266.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:16::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Tue, 1 Dec
 2026 02:06:41 +0000
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 ([fe80::e7d4:256c:b066:850d]) by
 ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn ([fe80::e7d4:256c:b066:850d%6])
 with mapi id 15.21.0639.015; Tue, 1 Dec 2026 02:06:41 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: =?iso-8859-1?Q?Uwe_Kleine-K=F6nig?= <ukleinek@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, "linux-pwm@vger.kernel.org"
	<linux-pwm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, Hal Feng <hal.feng@starfivetech.com>
Subject: Re: [PATCH v1 2/2] pwm: ocores: Add support for StarFive JHB100 PWM
 polarity
Thread-Topic: [PATCH v1 2/2] pwm: ocores: Add support for StarFive JHB100 PWM
 polarity
Thread-Index: AQHdX7pDOfK+1ARHdUyS7bijb0uImrdGs+0AgAD901A=
Date: Tue, 1 Dec 2026 02:06:41 +0000
Message-ID:
 <ZQ4PR01MB1202587451397D59F4A8C7BFF24D2@ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn>
References: <20261019110855.52420-1-changhuang.liang@starfivetech.com>
 <20261019110855.52420-3-changhuang.liang@starfivetech.com>
 <aw1VmgUFapOeuVfL@monoceros>
In-Reply-To: <aw1VmgUFapOeuVfL@monoceros>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ4PR01MB1202:EE_|ZQ4PR01MB1266:EE_
x-ms-office365-filtering-correlation-id: 857017d5-c622-4636-350c-08df4f4fbde2
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|56012099006|10067099003|261021121427099003|261026121527099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info:
 pvfEqT8GcZJ6N/dvQImH6FkDmFczbgQ0w7WL38YPJ4N3PA4zcD8PzmVNkwbbB3zkcA911PJVwrDHOVrsVbZtYnt9D79t3Q7+vmZKhnbDvwlG6MfT+IQYV4Pf3zxNWjAANK18BheW21o+h6+Pb/5KcSQDvU0IB+B7yDOHeaKw+poqdsOCG5egzkkW/F37BdrkdQZ8ot1xOQF9cr/1DSRNZQi4Q+3ENE1J9NNwhQkKQuN7LYcdQKaA+tE3RIQ6gZSr2j8HwKpSfruGbzlZahFe6VFjlg/uOSMvmvwKnzdEG98tsDrJWaUA0ME5WKY6FuGsk3sSdFvIn4oGr18pw8VUdL7li+94wG7aFL+5Ve+PO/izX7bMfCadmfGyl6Gz4m2PFzPp/0q5USOG1Ar+X0A1bUoI3dhkYKAvcxTEnQx5DKLFBGS81iXASdndDJ7j80IvOa6zJhXUtFp4HbdhcQWnyiZreFL2wnfPyh6ZUwt/cIoo1CM4Euru6E1BlzGFRZSB6tBQp/CMDaY4fvKyOtIRBKClp6F21UYxR9WFvXLGSDtW9MQPnhqVGMtCQ5PmLkOg
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(56012099006)(10067099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?QOw+MruKCxF9O4Zn8r3V6oMqGA2kW1l/x3Qj1fyVqENDbIM+P20RGcH4Qq?=
 =?iso-8859-1?Q?sglKcF3sQLyO3OlcO0yKtnlorVDYiGUtXgZ51M2dQeMIvL+Ohwxx6JIQbx?=
 =?iso-8859-1?Q?UWTQcyhIzZ9LAkG7JpxA+Cqd3nrptqYHFk3v+eFod1EbIVZTd5bekUBixv?=
 =?iso-8859-1?Q?O+GFycUDzsT86hmBiq0nROlGXOXjQmaEHvNZ7C3hWlAdzqhWDk0rRacSrG?=
 =?iso-8859-1?Q?tYxnaWr5Hum9yQGyUuTXIhiS0uyy9ouOE2ij4g1DV17zGFZ1tfHfX1Pf4G?=
 =?iso-8859-1?Q?NBaANmXjk1RXfFChQ/gO9K3FPuE+96M2yDxAZaG+aC7lYcLSbWlxLFZJnl?=
 =?iso-8859-1?Q?nf9VQSgxi7HIWN8px/urUN62eXkK3ypzdAtY+iiD+zESkYO6q9oBT9q/cl?=
 =?iso-8859-1?Q?y0S3isGgLTk2kBigDuUZ9Omy8/xIkYBKxpqV92TO6YBHy7i4OtHCisKwro?=
 =?iso-8859-1?Q?PIQnVy7C2guA3t43EkviHCLldvJvkxpv5BgwBirO2RuwV3OrzRzmHButn2?=
 =?iso-8859-1?Q?nMnn3YvExgHAiS0YfB/sb1yJFEuu6K2P56ro0RFkp2T47T4FYLvsIm0GDF?=
 =?iso-8859-1?Q?4kPXqLmJw8CDMQ7crWCtp0rDDcVrFgywOHns/2WRI6TK4/iMK4V4WDYnwt?=
 =?iso-8859-1?Q?MMCVXcXrsIo0BBQ2M2jTMxV50klXGi7w//O6r5FpmYE2zykctb8+uMV4vs?=
 =?iso-8859-1?Q?c1j9O+nxwPv4w5qnB4Gi4xWf1QoTTXrR/8duu9DRsgNDXwtp0ufnRzXS7s?=
 =?iso-8859-1?Q?qdj9AmPGsgA53Et8LhvbW9SW3yIM3aGGMqqZAPAc2IWCfkRfgph5DVst2b?=
 =?iso-8859-1?Q?6/zXtWWfLDZQ2t5wDMywIHJuWvlwveYcIohcDn5saEy4nPFbeOCwcXQAdD?=
 =?iso-8859-1?Q?B2t76FT8Ew1Jkzpn7PVSUFkGT4NifnQtvfO20q7Kh/UftK018KRtJe7iCN?=
 =?iso-8859-1?Q?8Pm0Npazhmfyf4tCetGVTxhp/UXZy7Q6KkA/eSRitXLPzf3L5z+NbyCt9U?=
 =?iso-8859-1?Q?gq5vXa4j8gPvWME9y81uGA+e0YjkOKab2jrcQ71Uqq/2OEqNN/w2FExlbA?=
 =?iso-8859-1?Q?nkHsUxprFGXqcRk4ZxMyahW3vX1++5VY/tSfVYFYLhIKzGMRkTRQLAEijf?=
 =?iso-8859-1?Q?M2PGXAtSdwr1jLqfuiFhOMM/FNZMXGqcGpgFXuIfcZgDlTKegcR/Wr9G83?=
 =?iso-8859-1?Q?c8WV7TNQ/TKiDP8MZBL/N4KSKGDjD7vgqydSNYi60re4WQJiAx08OI2dI7?=
 =?iso-8859-1?Q?6n/7Z1qhSVSsouVZ5YO3S3fxEXZ2vb6GRg4/fvq7nyTYkc0EqDM8aQDbmx?=
 =?iso-8859-1?Q?s1ZxeISciWDpze4msk60uBhRqj0UztDkD0LLPREHLU/7ZAU41d7453Nk2+?=
 =?iso-8859-1?Q?JRxsm1a8Ns3nTxnnfolg/JS/MMjY3rap8HwuvKBcrZveW85djmXXA6uMcq?=
 =?iso-8859-1?Q?sgPwHGyl/JL/DwOylhLZtXsR9ZrZm0jQUm+6H7NvoNKiwJPP6ZmCq87x/w?=
 =?iso-8859-1?Q?XEK4WO/6mcYAZdR7NGkLhuHxC0nq5DL7Ln/C26CQ9oXJ0/ch3GEiiWnfnv?=
 =?iso-8859-1?Q?hH6kVyM/t1hzuySBv/AtdEuTog4eXCDQd3WU+cALtOYot6x2eZaOsUL1LQ?=
 =?iso-8859-1?Q?5+HlMn7pr3v1d1PjjMYuh8vX3D33AFhaeSyPwHrbYFNK9Gtf8DZ0ciaerE?=
 =?iso-8859-1?Q?pDX324KYtKIrFrmTwKuWc9dv64qM4GECPIPFg+EpP438T7d2xmV/u5Pva+?=
 =?iso-8859-1?Q?njL4U2Y2A74oOmEfFeRqypdUVkRvBsLvVJXdVWiAFre7K/nZ8tLAtI6gkn?=
 =?iso-8859-1?Q?Xop1nErjsrQxpF2BtrQteN0/vvTZoig=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 857017d5-c622-4636-350c-08df4f4fbde2
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:06:41.5946
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jUZHDU1scySGXNrG8mgXe8LQ10q7HByIZHZxPtCVT1gAp6LllDm/zUFFOIv3wx3IjRg1jpSs2UcFt2NHbYzpuV5R7AV6rPkIHm+Dw7Eox/8OBNJ8bPa/HmpVWYTeWkMH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1266

Hi, Uwe

Thanks for the review.

> On Mon, Oct 19, 2026 at 04:08:55AM -0700, Changhuang Liang wrote:
> > The StarFive JHB100 PWM is based on the OpenCores PWM v1 controller,
> > but its polarity has been changed from inverted to normal. The generic
> > opencores,pwm-v1 hardware only supports inverted polarity, so the
> > driver currently hardcodes PWM_POLARITY_INVERSED and rejects any
> other
> > polarity, which makes the JHB100 unusable.
> >
> > Add a per-device OCPWM_FLAG_POLARITY_NORMAL flag to describe the
> > polarity capability of the hardware. Devices without this flag keep
> > the existing inverted-polarity behavior.
> >
> > Use the flag in ocores_pwm_get_state() to report the polarity actually
> > supported by the device, and in ocores_pwm_apply() to validate the
> > requested polarity accordingly.
> >
> > Finally, add the "starfive,jhb100-pwm" compatible with the normal
> > polarity flag set.
> >
> > Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
> > ---
> >  drivers/pwm/pwm-ocores.c | 24 +++++++++++++++++++++---
> >  1 file changed, 21 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/pwm/pwm-ocores.c b/drivers/pwm/pwm-ocores.c index
> > 4c7e87cb009f..1c69b856bd80 100644
> > --- a/drivers/pwm/pwm-ocores.c
> > +++ b/drivers/pwm/pwm-ocores.c
> > @@ -18,6 +18,7 @@
> >  #include <linux/module.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> > +#include <linux/property.h>
>=20
> The driver compiles fine without that addition (on arm64), why do you thi=
nk
> you need it?

The patch adds a call to device_get_match_data(), which is declared in
<linux/property.h>. You're right that it also builds without the explicit
include, because <linux/pwm.h> pulls it in through <linux/of.h> and
<linux/gpio/driver.h>. I added it to not rely on these indirect includes,
following item 1 of Documentation/process/submit-checklist.rst.

So I'd prefer to keep it, but I can drop it if you like that better.

> >  #include <linux/pwm.h>
> >  #include <linux/reset.h>
> >
> > @@ -31,12 +32,15 @@
> >
> >  #define OCPWM_NUM_SAVED_REGS	3
> >
> > +#define OCPWM_FLAG_POLARITY_NORMAL	BIT(0)
> > +
> >  struct ocores_pwm_device {
> >  	void __iomem *base;
> >  	struct clk *clk;
> >  	unsigned long clk_rate;
> >  	struct reset_control *rst;
> >  	u32 saved_regs[OCPWM_NUM_SAVED_REGS];
> > +	unsigned long flags;
> >  };
> >
> >  static int ocores_pwm_get_state(struct pwm_chip *chip, @@ -60,7
> > +64,11 @@ static int ocores_pwm_get_state(struct pwm_chip *chip,
> >  	if (state->duty_cycle > state->period)
> >  		state->duty_cycle =3D state->period;
> >
> > -	state->polarity =3D PWM_POLARITY_INVERSED;
> > +	if (ddata->flags & OCPWM_FLAG_POLARITY_NORMAL)
> > +		state->polarity =3D PWM_POLARITY_NORMAL;
> > +	else
> > +		state->polarity =3D PWM_POLARITY_INVERSED;
> > +
> >  	state->enabled =3D (ctrl_data & OCPWM_CTRL_EN) ? true : false;
> >
> >  	pm_runtime_put(pwmchip_parent(chip));
> > @@ -85,8 +93,13 @@ static int ocores_pwm_apply(struct pwm_chip *chip,
> >  		return 0;
> >  	}
> >
> > -	if (state->polarity !=3D PWM_POLARITY_INVERSED)
> > -		return -EINVAL;
> > +	if (ddata->flags & OCPWM_FLAG_POLARITY_NORMAL) {
> > +		if (state->polarity !=3D PWM_POLARITY_NORMAL)
> > +			return -EINVAL;
> > +	} else {
> > +		if (state->polarity !=3D PWM_POLARITY_INVERSED)
> > +			return -EINVAL;
> > +	}
>=20
> This could be simplified using something along the lines of:
>=20
> 	enum pwm_polarity polarity =3D
> 		ddata->flags & OCPWM_FLAG_POLARITY_NORMAL ?
> 		PWM_POLARITY_NORMAL : PWM_POLARITY_INVERSED;
>=20
> 	if (state->polarity !=3D polarity)
> 		return -EINVAL;
>
> >  	period_data =3D mul_u64_u32_div(state->period, ddata->clk_rate,
> NSEC_PER_SEC);
> >  	if (period_data > U32_MAX)
> > @@ -218,6 +231,7 @@ static int ocores_pwm_probe(struct
> platform_device
> > *pdev)
> >
> >  	chip->ops =3D &ocores_pwm_ops;
> >  	ddata =3D pwmchip_get_drvdata(chip);
> > +	ddata->flags =3D (unsigned long)device_get_match_data(dev);
> >
> >  	ddata->base =3D devm_platform_ioremap_resource(pdev, 0);
> >  	if (IS_ERR(ddata->base))
> > @@ -279,6 +293,10 @@ static int ocores_pwm_probe(struct
> > platform_device *pdev)
> >
> >  static const struct of_device_id ocores_pwm_of_match[] =3D {
> >  	{ .compatible =3D "opencores,pwm-v1" },
> > +	{
> > +		.compatible =3D "starfive,jhb100-pwm",
> > +		.data =3D (void *)OCPWM_FLAG_POLARITY_NORMAL
> > +	},
>=20
> Please also set .data =3D (void *)0; for opencores,pwm-v1 to make the rea=
der
> not wonder if that entry was forgotten to be added.
>

Will do.

> >  	{ /* sentinel */ }
> >  };
> >  MODULE_DEVICE_TABLE(of, ocores_pwm_of_match);
>=20
> Best regards
> Uwe

Best Regards,
Changhuang

