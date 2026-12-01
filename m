Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796089690;
	b=s58yV8r4epjnCAd/FMkRcJKm7yDGoq8xDTDN+JpuHSUyW74S/9tJNkGR+HyGbJQCo4vl
	 mYSy5JrQIxzhWtStNrWDqzbaYLs597/BWgluAeLwB10tCEcJt7ZgxI03pAkjhMoEa4JtV
	 IfxfC3w9E8JHXgFS8VCvqAQsuxYm5w6fI1GkUdGPAf9Gj2/qvX55nbgJmLKs0szUDndUP
	 GmmzfMNHMTrSCQMo3i3KNLZcA3X4Vat6EsawfrF5vJpETWia1EjPwgiB4/txdQLMK/jmQ
	 VYVyBNGd93B4VHDpacal6vORw+llzyfKNzYQBDeBOabq6By3CCYgiwjqt6SDSwQagzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089690;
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
	bh=FBn+RASg+w06QE1fDioTZEaPc5n14Rr6fTzeft8t/6E=;
	b=2rzRPmxzecDlZy0ooE3fs6sJipa709QyVZ+4wmCAasLkiM/ePvyunaWxCVJ5BP/t9DYw
	 oZ/vFe5SrFZDTUlWM3PZ2f8cE6HdiKK9Mn4mqkCNfWRSCXnBG831OgyisvvMgmwfOXd3b
	 /hmNLnWXTkmk8ie2O63uhl+OyIKe32/dvF85gos7Q92HDWNI+rIpL0WeU0VqnjSuNRm7O
	 1xityKR4Su3/WtCM0+vKlGgb6Zgaq3OyL5MD0EzELHeaL8/dqltqh57AtbE6owZ6qpwwv
	 /v+52R/UvuHarKM0Pc8U+XrD8viTk0l6vRAsjsWyCqVnvx6Xj5FMTkuXDZ/u79lrTyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.104
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2104.outbound.protection.partner.outlook.cn [139.219.146.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0871A606A31A;
	Tue,  1 Dec 2026 01:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0871A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=U4p/BVFmUNWeEH5yJLzUPsON0QM9h18b3ZMHqmuvkK4NGNJIJ5fkNqAhBwqbGp06lcuY+zv4vgbbqqoVN8ZncrmH2BMA157bRmNiODwYiOLF/lBtyZoHBlGzQTHFNwebNtnoQgt1j3e5rRiwtwqw5Z5INch95VHHGeWhXJZmpI3FccyUtpwZ32cciDzjOZePG3GLaUq89FF09+MzRNypMvAJWu8wFpHcDUHvSHjWCoHggwlNI9uWxx3xUklr38vEWlXmdA4gMv1aN5c1ruxBEwiuje2ItxHK3RQBUpMATJQXHzItf679zcCtTBIfl64VC0AaHtdUk5aJ0O2zVkK09Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FBn+RASg+w06QE1fDioTZEaPc5n14Rr6fTzeft8t/6E=;
 b=nPp8QtXxJti2Yp/W0Tg578g3V/IqNH0a5OOwhrb1ErfnYbMc+u7iNsVhZZa6zK3Xe1EYtNOIYj2040/a9748WBZdWlxrszzS3yJuOslE3ExeiqjJxKXhneJGZBowFug4eQTyoGLFATBvPAIeEyBCY/NGBiT8o/Ja1l3V+IdreWUROfG9WfQzKaPzPjZ3MXlSz99z6VBvl1Sd4DB/HjAT6tWsDC034RC5Ha66aGKYR7RPLGb1kohXBZgq6i2QZeA7g6oS7GmgJqUiPyPb0Yknui8wVAwCqiueoBRlnQT+GoNskf2VpcFyPWi3q73yYyE/PSoSvS2vKD+ZZwmKO3P+Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::6) by ZQ4PR01MB1233.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:13::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Tue, 1 Dec
 2026 01:47:58 +0000
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 ([fe80::e7d4:256c:b066:850d]) by
 ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn ([fe80::e7d4:256c:b066:850d%6])
 with mapi id 15.21.0639.015; Tue, 1 Dec 2026 01:47:58 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: =?iso-8859-1?Q?Uwe_Kleine-K=F6nig?= <ukleinek@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, "linux-pwm@vger.kernel.org"
	<linux-pwm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, Hal Feng <hal.feng@starfivetech.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: pwm: opencores: Add
 starfive,jhb100-pwm
Thread-Topic: [PATCH v1 1/2] dt-bindings: pwm: opencores: Add
 starfive,jhb100-pwm
Thread-Index: AQHdX7pCpYlT5nIo80qENur7sW6aI7dGr5WAgAD88HA=
Date: Tue, 1 Dec 2026 01:47:58 +0000
Message-ID:
 <ZQ4PR01MB1202C0C7D3225AED372B225AF24D2@ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn>
References: <20261019110855.52420-1-changhuang.liang@starfivetech.com>
 <20261019110855.52420-2-changhuang.liang@starfivetech.com>
 <aw1RZa1FClc26M3j@monoceros>
In-Reply-To: <aw1RZa1FClc26M3j@monoceros>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ4PR01MB1202:EE_|ZQ4PR01MB1233:EE_
x-ms-office365-filtering-correlation-id: cdcdabc7-aefe-44ca-9b21-08df4f4d2051
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|261021123027099003|10067099003|56012099006|261022105027099003|261022113327099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info:
 n/3vDAkh/ZSZRAd68YuEE6MdGSa3F3gxKwfNbyRSyTgd6pSpr8Fxb8TBwy12vI2Vke8MJtajHrGqjQYcjz+Uzs6R9tUJHc5FQ/Ximu4zHxu8MqOi168ERKI+0KpDF3SMzVmcxJmRQN0IVBeC7ImTL35aHl804PSlfk2RRSR6EpNGax6aKKXXdj/xHCNC+2omWVbHP+XJBJAoQdxCZl4PvNHIOA05DorYRfaISHeM84RO2JU0fm8jPh7Pi3g7+Y5gJfBZai/2C7yDPOzc1I6dIqjfM9fgvlqcJ6ki6S/nFS7cCUZpm9QouNW5GkyJpakwUhwFq+TkeHEmgnownPJVAzjAYtLiar6nPsejPj8EpRrS5d5lVQFejBmg6lYeE3IlVzWW8pL+pExVCDfCVpQc0BalP/cogPMx77+b/GRX8CVaFve4WMJ1E2lVA9za6ZtxcBZhUsOmQFBdcM0dssjvXDliE+oV7+l7DUhoq4zg4y69DlMSGA0506yDnDlmhSeYNsX0grRvh1vO4GXxwYdb+xVmtonM5HVB9dutapWtQVlgOewDa8s5+Hr+93C688hs
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(261021123027099003)(10067099003)(56012099006)(261022105027099003)(261022113327099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?eVZgQCbh+BoQJlimcwq4ulXAOhYS55ZnCn59Us9B5f9m8F+lfl4anUY5gf?=
 =?iso-8859-1?Q?5LPKDHpawg+w/lpeXcDqjFJJpmXyvvcsWNl4J3ADo7S2TQ7CwLTbGXEfj+?=
 =?iso-8859-1?Q?+sle+AYxuzelOj1SY0lKcIXDScnQ3l0hrouh05tKqi2FlB2y1v6yE311lI?=
 =?iso-8859-1?Q?HNBNG6WeS0rChD8b8K/X9M+NIJ2ca8dXcoWtyW7yrZJmp3fERnt5k7hE3t?=
 =?iso-8859-1?Q?f7yDMOz9E3V/CxHLpTJD4Tb7mXW1OI9KoF1TJF7UVcE4yvfMjAHLQdpRZz?=
 =?iso-8859-1?Q?mW+BWYBxdgPjQ12jAkl7SwgIP2LtKOiz1rFDJul6NESOABNNPAF9iDyk8Y?=
 =?iso-8859-1?Q?NqqNmrkTM3Ia9dXW//4XEB9vATRLWdkoWzCy4ZeRC2UHQxTmaPV9UqyxqP?=
 =?iso-8859-1?Q?1bfIWL/fWA5Nvi3sVBFUuI78n4x1PKPmiCdymrw/sWXza14vohamY076zp?=
 =?iso-8859-1?Q?bEb47xZtiWCeuj1Eu0FMToN69OB9UiPoTG+FmgJhGvHD3lstNi9Lin76I5?=
 =?iso-8859-1?Q?o54fIuffpLK+ZWsSwFVUmU1hLOMk+V+6Q91PQBLaAiG4AEy8GCBzFpmUde?=
 =?iso-8859-1?Q?paPWX4VAAc+4zW1qCT7wNeP6Uyiy7w4BeeQl3pIm1q9ItZxC+xCzMVgAWv?=
 =?iso-8859-1?Q?G3xLL5f2Ya8eBIy9Smk9MJZKk+XP5f82oLZkc4YlZgYdHYbZyGr78TiqZX?=
 =?iso-8859-1?Q?rzwhB8LNKTqsutXa8Ue+qDU0qol67N9qBuwPzdZIMLaCmHG2NpIKn5ZmNC?=
 =?iso-8859-1?Q?YlPq8YdgyoRUChaYK1dp1llqr4nBubxmYmswQsla/xY01vZ/uZqAXwuV7/?=
 =?iso-8859-1?Q?6JeNLySr1INz87YIG9Jclsp0662WX89XblT6zLanAzJjnAHMSjqmd9InU+?=
 =?iso-8859-1?Q?KAy2+dDmIX4IjNkbR9opP4PD1noXzhcL+Vva/v9/zUCScwEGgEOhHACP4v?=
 =?iso-8859-1?Q?AMJYhFHaxbKtT2GEts+SR4lM+FvnPefWQtAaz5juUZsmRejvbwBIjyOtg+?=
 =?iso-8859-1?Q?FGGSpmxEcBp3kmn+mWmDlc6jINeVPrtFV/m+VjoaJ2psRyXoKkMRlUelJK?=
 =?iso-8859-1?Q?vdlt5leI3jjRaI56Zq3fueldaa1OLR7nj5x0ChaGE0urO/MTjrW6zseuKm?=
 =?iso-8859-1?Q?tfnj7+EZFuVEb1XpMzofuXm0wBtr6aWB5yBHntcXpUHTrtnipvWCyPZdnj?=
 =?iso-8859-1?Q?wIDTqXzuu8TdGAFG8AUKcCTmavBvnoEC0sKPFJ1No4SEcBqUQyfyawTJ2p?=
 =?iso-8859-1?Q?6zCD/nunmA9HGnFtVVcheF7qwXEJS8OFwvcS4ph5R5fBT6Wliu0Vxa6mvL?=
 =?iso-8859-1?Q?Dw4EUfg5p1CgbjZeQE9TTEnxvXbcwEGXC4IVLdVkm8F6LFgClo9VSXJk+d?=
 =?iso-8859-1?Q?WG4OQzQa5vvRJCfWTctlqY593MK5VSQOFTU9ZhQLlrSL1mjVX8a8xJ5cxZ?=
 =?iso-8859-1?Q?As6noAwSem3eqfwSBYf9fYStg429Ep9m2JXupEl6pWhb+gJfhIhJD5MjBR?=
 =?iso-8859-1?Q?nKZkQ7eC/WTmGnwdzKUNb3PHkn+vkrGbV0vx5yTzSfVUCHByzIoI9hAKM5?=
 =?iso-8859-1?Q?4xXL6n06cuy+xiiUS9Ha6a9yfaYdq68Tj4uQ/Wg1zKFSAg7BWpJLC5+c/2?=
 =?iso-8859-1?Q?0kM5h/SKaqoJvj7FF3ryRlGw+wrurXNdOjr2OiG8NAioiQc08UAOy7niSk?=
 =?iso-8859-1?Q?k1D0+IS9C/YR3ZB6uJhXrqWvkOcSz5EatN16P7Dx7sZYU6r5MJFsgMDFe9?=
 =?iso-8859-1?Q?Aq69JvEIMCE5U7ajqBBm9HYe6zlhjMkp3ujvwKxhJ6hI8EbiQBUithxryo?=
 =?iso-8859-1?Q?WAfZo3EzuCbyqT+npuJVmk+xuSj/KzU=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: cdcdabc7-aefe-44ca-9b21-08df4f4d2051
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 01:47:58.2995
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xERozP5uDBAUBxeo5823DYehLQSbs2zuHXaw3ChIJPWx1wxPIOshuGUNLYU/q1XzKlJ2rkUBzM4cVUw/dqeoQy/n+W/CLfWWgxOtkjhgnnvFr9QhXw+JNP7rQ7xZEYaj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1233

Hi, Uwe

Thanks for the review.

> On Mon, Oct 19, 2026 at 04:08:54AM -0700, Changhuang Liang wrote:
> > Add a new compatible string "starfive,jhb100-pwm" for the PWM
> > controller found on the StarFive JHB100 SoC.
> >
> > The StarFive JHB100 PWM is based on the OpenCores PWM v1 controller
> > but with a modification: the polarity has been changed from inverted
> > to normal. The generic opencores,pwm-v1 hardware only supports
> > inverted polarity, so the JHB100 variant cannot reuse the
> > "opencores,pwm-v1" fallback and must be described with a standalone
> > compatible string.
> >
> > Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
> > ---
> >  .../devicetree/bindings/pwm/opencores,pwm.yaml       | 12
> +++++++-----
> >  1 file changed, 7 insertions(+), 5 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
> > b/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
> > index b15468f97b59..a7798310d350 100644
>=20
> I tried to `git am` this patch series, but it fails to apply and git
> wails:
>=20
> 	error: sha1 information is lacking or useless
> (Documentation/devicetree/bindings/pwm/opencores,pwm.yaml).
>=20
> Indeed I don't have b15468f97b59 in my linux.git.
>=20
> Please use a known tree as base for your changes and ideally use the --ba=
se
> option for format-patch to document that.
>=20
> > --- a/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
> > +++ b/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
> > @@ -19,11 +19,13 @@ allOf:
> >
> >  properties:
> >    compatible:
> > -    items:
> > -      - enum:
> > -          - starfive,jh7100-pwm
> > -          - starfive,jh7110-pwm
> > -      - const: opencores,pwm-v1
> > +    oneOf:
> > +      - items:
> > +          - enum:
> > +              - starfive,jh7100-pwm
> > +              - starfive,jh7110-pwm
> > +          - const: opencores,pwm-v1
> > +      - const: starfive,jhb100-pwm
>=20
> The starfive,jhb100-pwm variant isn't v2 as it is a modification that Sta=
rfive
> implemented for that SoC only and opencores isn't involved, right?

Yes, you're right.

Best Regards,
Changhuang

