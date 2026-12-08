Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698861;
	b=rdL6PilX/eEkjWQStsJlcK12ucoS3OICwsEnWXy590p9xp4PDgczwM6jgRc+DbH+vXRe
	 GeDecil8/SNeCGOVHMSKSYLZTjevrMtjnjJaBCA/nnwI8JOuaRPQekGlQI2eY7ENY43Dw
	 qdF+8S6SToQXBAYbnftJRRM/4q6Uu09c6/PIt9A+536m/oCfd/+sTyN2AgUlYM/h8bat+
	 8jo/y7aZqud96fR9zTzkz0E8/TM3m9auORkUCAMLaLsp4EkkXInWM/7VXS7CScORk9ogG
	 /Xzy7r4rYgTgtbyzCHQfzidsnfQ7L1BZstNhYOyTIAAn4iYhl7zxWme+hwZz2vsnr7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698861;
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
	bh=7QKXBzEiobZbIPRf02lXJBlM3PnJ+HV0iXCWyaai3B0=;
	b=sGUT8xgfLaS9kN7mjhlOdPfhN/V5LhWEfyHcg3bPTHoan7fCThKJhciXbDcm3UWLBfi8
	 5VyjHSrGRHzEj3xIEmx2uc+Sv3FSoTwVDUmNOlHx2cT4MSU6ShR10NXhJhe8n8qz4yxdS
	 oRhy2iuSG0nqjKlNzBdqRxc92gplRWVtkZuOzbqO3j22j+ZXZ9uOLJXgEEsjKBcX5s4Xk
	 AtDtSRChDc4hQ5rjEe1eOaYmsb200cL3ORGII99KuYBJqr0NIkkpXymAAWmznG1U3T/Pw
	 q7/3BIBifu93rLT5C7iZQwpChhJm0+iAkUkfVF3ZO//KVZjGZ2nmGwBTwF/dfrLZNVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2138.outbound.protection.partner.outlook.cn [139.219.17.138])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EFE606A330;
	Tue,  8 Dec 2026 03:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4EFE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SIqofs2xGitQH+oIJV6WfdPsewsayv+tWmA/O3a064CPeB2WC6mOyR4WtW9Fl3oMsaVKLkTgh7/AF8oozn6O5DoDF9cyFDL3PI/111Uta2FYOskuo2vOP8dbsK4SaINzaU3TCLRCMDx5xXh0SzQLiKXsI1RNHL9b2PyswIgIfVFtYpAXgX8aHYq6fSh9C5NXxjLo4adcTlS6245iTyiAFR2e9H2idXQb8p9KR5Ev8Q0MpvkCQqtNjKkxWBaLXtehooFKbVm6zh4KGevBQaTufvWMiOYN8bKOx1JXMb259LU1jYuX373ZyjwjLF7WhsE1dRuP6X4Ujw2pw4Zv8my9fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7QKXBzEiobZbIPRf02lXJBlM3PnJ+HV0iXCWyaai3B0=;
 b=SpF3UOv6zpjm9ZJ/EQG+nPKfV+bDcWcviX4go0/sp62h63UaQCNdPVOgEv5mUxs0OuIVnGx4vmz12gNA0ywGOI1P34fU5HP9O0vOR5WR+9vPhuyUHPf4KuMCxr8AKucM/77726Zt05SKoJdTSaFPTNuY1YT8HE8l+HZvO83k+A+VoHfKsqF17ycj6LFoe/Rl1hcT0R15s1vCqPsyHwNeI3a4joOU0jPqugrvC+/oCkQTDuJ6OciBPsArEvUP/LuAVVNMMv3JADss/E9Swg51XjCx4oDwR2dzuO70/hgAOaNZzMlhILt1T7o75N+yXpGPMiwgjb0dUoLfW/kAD/Nlfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB0992.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:d::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Tue, 8 Dec 2026
 03:00:50 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0639.018; Tue, 8 Dec 2026 03:00:49 +0000
From: Hal Feng <hal.feng@starfivetech.com>
To: =?iso-8859-1?Q?Uwe_Kleine-K=F6nig?= <ukleinek@kernel.org>, Philipp Zabel
	<p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor@kernel.org>, Emil Renner Berthing
	<emil.renner.berthing@canonical.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>
CC: Maud Spierings <maud_spierings@hotmail.com>, "linux-pwm@vger.kernel.org"
	<linux-pwm@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [RESEND v25 0/2] Add OpenCores PTC PWM support
Thread-Topic: [RESEND v25 0/2] Add OpenCores PTC PWM support
Thread-Index: AQHdhr3myck3MijyoEGfJd+EBJfwK7dSccWg
Date: Tue, 8 Dec 2026 03:00:49 +0000
Message-ID:
 <NT0PR01MB1102F09179D6A9E53BE5A85DE6562@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261208024320.3435-1-hal.feng@starfivetech.com>
In-Reply-To: <20261208024320.3435-1-hal.feng@starfivetech.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB0992:EE_
x-ms-office365-filtering-correlation-id: 4dc9aae8-7c2d-48b8-8fd3-08df54d776df
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026140227099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261009223027099003|261102123227099003|56012099006;
x-microsoft-antispam-message-info:
 n/EpVY+nFLvjDeqhtacrUuCMxH2jnxTxW1xVLtMQOAY1+PQgyTgx7BQ4jlkP7UTJzhaesj1B+LPvxX/bcNG023PrcmsniOmrkp4XMmtX2IqtbRyaWDU54tVnONdeVsNynQaHYztm+3Qk1/T7o5mmQJGJN6McnUJ3RvWg012EZKPDLlcDsVX4xqR0eIPCHQJoMQsvzEpE9k9lQ5Wzy08v2JcswW/wwLF6GRaJVRqh1hD4sL2xyi3GrGjrjf8idkYJEMyHBFm5l6r7IffnoSnKwdsRkXZVpEwitxBJQP26QFma1beIwcrrX3w6IP/U3N32SLbB4Q5n4fuja0UPEXhX2yBxqIrrzmVwFp+qIoY6A7ArXoGLUAMQldecIc/JgCtmbhJOc1hHzLINW3svToSPbNnr+kfR3/qe/MVHOZdFm4BZ3c/nfMQhtfTwbIOuR8PndVq5G9Y58LK4WKtKEmn+Qp0FP+vI6t3rZuqrqrRGvq7DqLMfpyDyxrEi30ArrdhjkyJEv9RsxAbbQxFUmLcqaNRER2QzDwE6NYGMNFoZdSZ1u4U7YkcL+NUgrN5Rp2ng
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261009223027099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?vgENSTNq1eWqoBf434ldc5PGtKAHGcxphRK1qUtTN0y3ZeSUPxw4WICNN9?=
 =?iso-8859-1?Q?cvgvHY3RGUMkTlUq2fSmJ1yJUqpUsZV4KMmdYOcM7cstz6vPNFKFhAjBVs?=
 =?iso-8859-1?Q?6Q/PO+7IEzG+nu+gxD+Rw45rfdvtcWvSlOAiRSaZOlOWcdaC3r0QcvHATv?=
 =?iso-8859-1?Q?bUTqBMgVb68/rDtwLk3/6fi57Abl+g9/UJH/qEH8KZYeMi57LVUVhpbe7g?=
 =?iso-8859-1?Q?db7gzaJeQGKnGYXX0tujv4wXozaypMrTTS3lapFU3F7l5tFJ3Ah9JCz+Et?=
 =?iso-8859-1?Q?SII1mqDZmE/zBIjMUwbh7SJFiORcWnj0EzNTCdGhGbyGM7xPQiCF/gjcUi?=
 =?iso-8859-1?Q?AhuFAymcIMTCzFrjKFT9gw0y9umKPA24Fd4NCQTCbSmKwjzWSQLk4rBKdU?=
 =?iso-8859-1?Q?2ptBW0yYfk9zDIPdnYmqWRpvE1lQ6o+16140j1Oi0NBFoZgIJ2b57C998g?=
 =?iso-8859-1?Q?bsUZFhrbk8JBgl4h7m9W0N8j/Ass3s9nlKI10CJHPllUrIaq71gNA6vjh2?=
 =?iso-8859-1?Q?qQZ8mufebeVaqfcPpSJuSjiPakdz10xTJ79S6iBGdPbdxs70vyuOe0GMVr?=
 =?iso-8859-1?Q?y/CPSwwsBwcC8M3Yj0QDRyKWjhefBR4BRcWiKxNb+gXo5tcXCZwvR/TyNE?=
 =?iso-8859-1?Q?YO75c/3dZcEBEO6TKzOMMUu/MVSjm9ZIsleYsypfFwCZ4X6yWh5FI54w+O?=
 =?iso-8859-1?Q?F3N3ysUlTuXPFaV9RWRA622nAXRGo0IN5slSPLCZiuaTWfZsDO5s1FbHPH?=
 =?iso-8859-1?Q?p4CfsioYRBeMy8v80EhhaKO1MxS38EAUnCsEDYn8SsopjLmKQ+xaqNmepv?=
 =?iso-8859-1?Q?C3Sxq4xrH0VvFnFB4Oi75Z6LZRWgh5UVkOxpl+WauYLUD+p1HDR7ZgWNuA?=
 =?iso-8859-1?Q?5ihFt4W3cDT1a2bQ08vDehjAuGrfrSCIGYJK0ZjJeK/DxHcewOFRb05Sir?=
 =?iso-8859-1?Q?3JGdzssrLO7d44VxDe1fFoBq9OWL/D70f0qEOPABMyQUg0LMQ3NxKfIzKW?=
 =?iso-8859-1?Q?DunODiowtUxq07KrjZ0f04nNXyj36Vt2GHO9aGmUF6RaEFKaqCTZ089LGM?=
 =?iso-8859-1?Q?U9R7OAVwWGoQMSQ60PWXB2qsJ6WsKtsKFi2QNJ6z0xtn/rXDFgf7YeUm+C?=
 =?iso-8859-1?Q?ZZ3x5C836vJVNiP6GsRU5PaDKAYv9zddipgnEHOQs3a/SVNPqkRNoh4eXp?=
 =?iso-8859-1?Q?kH6YtOA3zE6m/x0q5ez0anz/e17PEObDf6exgOZRzArsXwmLFllPhmDYOA?=
 =?iso-8859-1?Q?r6j/R69svg+gdBmKonXQ0qLIHlTDopqlCHzqwntYuwlvctmiUmZndoAb4D?=
 =?iso-8859-1?Q?tmMxb7JSsZoPZHrenbQYzWMSfdsvkjWqEntGvEgpKou3s7rZejdBSOM/sZ?=
 =?iso-8859-1?Q?Q61rkLip827TqBDwEwiSsBohSn9M3N2jmtjzzKfq/Rgr05SxhUfs0XkTlK?=
 =?iso-8859-1?Q?qVoeQtEUar8lhAolEcVOBfH15p22IdjpuDqxwJhe+vGI3Mq5S4THEVBKG8?=
 =?iso-8859-1?Q?Au7Y3uJf2QKdeUaDI9di6xfJybradG0PyBwhQABBlXN7+JiWHysUXvBfFq?=
 =?iso-8859-1?Q?CA5UhHgfS/jlu/v+SFZn5Q2GK/x7Qe5fLE96Y+Hi8XDyVfOADgls6DPmkH?=
 =?iso-8859-1?Q?OuPWlyvU/LvhJeJnB1MMeulwJO+naFzEg5Azza4XbJlCSGWMeLiMpzmJ2T?=
 =?iso-8859-1?Q?gszDbVYMH+WPGPIBmL8W/okuUB5mdbYpt8Y2UYO40hWSFVX/VtKV2HZ7W9?=
 =?iso-8859-1?Q?nzAXfXCRTw63tgKI7VD91rS8eUOHCRWdXBCm7HZGuN834ZBE19esr4VmOz?=
 =?iso-8859-1?Q?0qsgzipAag=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dc9aae8-7c2d-48b8-8fd3-08df54d776df
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 03:00:49.8579
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RGKbDVb6WYSSnmGweT5dUp2P6a526DLUVhi6pMgsPpK115w1/teTn63tJInyZtq7qK1u/Q2IrjXe8P6M5PejsVVYwZ319Ys7SHmiQ0X6vGQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB0992

> On 26.12.08 10:43, Hal Feng wrote:
> Add OpenCores PTC PWM driver which is used in StarFive
> JH7100/JH7110/JHB100 SoC.
>=20
> I will maintain this pwm module in place of William.
>=20
> Changes since v24:
> - Acquire clock rate exclusivity with devm_clk_rate_exclusive_get() befor=
e
>   caching the rate.
> - Read and validate the clock rate after enabling the clock.
>=20
> Changes since v23:
> - Drop the Tested-by tag for the dt-bindings patch.
>=20
> Changes since v22:
> - Drop patch 2 since it is already merged.
> - Drop the starfive,jhb100-pwm compatible from the dt-bindings, as the pw=
m
>   module of JHB100 SoC differs slightly from the OpenCores PTC PWM
> module
>   in polarity handling. The support for JHB100 SoC will be added in a
>   separate patch.
> - Move the polarity check later in .apply().
> - Add comments for keeping the reference when the pwm is already enabled.
> - Rebase on linux-next.
>=20
> Changes since v21:
> - Allow non-zero duty cycles shorter than one clock tick to round down to
>   zero.
> - Drop the .free() callback to preserve the PWM hardware state after
>   pwm_put().
> - Update the comment.
>=20
> Changes since v20:
> - Fix 0% duty cycle support.
>=20
> Changes since v19:
> - Drop the oneOf construct in dt-bindings.
> - Address Sashiko AI review comments for the OpenCores PWM driver.
>   In ocores_pwm_apply(), handling disable requests first, then calculatin=
g
>   and validating period/duty for enable requests before taking a runtime
>   PM reference or touching the hardware registers.
>=20
> Changes since v18:
> - Address Sashiko AI review comments for the OpenCores PWM driver.
> - Fix runtime PM usage count handling on probe, error paths, PWM release
>   and driver teardown.
> - Reject period or duty cycle values below the hardware minimum.
> - Restore PWM registers across system sleep resume.
> - Return the real error from devm_pwmchip_alloc().
> - Preserve bootloader-configured PWM state during probe and keep runtime
>   PM active if the PWM is already enabled.
> - Use synchronous runtime PM put before possible teardown.
>=20
> Changes since v17:
> - Simplify the code. Make it more readable.
> - Restructure the driver to register the pwm chip for one pwm channel,
>   because each OpenCores PTC IP core only supports one PWM channel.
>   Drop starfive compatibles.
>   Add patches to fix the dt-bindings and device tree.
> - Support runtime pm and system sleep pm.
> - Disable the pwm module and reset the pwm counter before updating the
>   period and duty cycle.
> - Improve the descriptions.
> - Update the dt-bindings maintainer to Hal Feng.
>=20
> History:
> v24:
> https://lore.kernel.org/all/20261107031251.98972-1-hal.feng@starfivetech.
> com/
> v23:
> https://lore.kernel.org/all/20261014110429.52762-1-hal.feng@starfivetech.
> com/
> v22:
> https://lore.kernel.org/all/20260810030714.48100-1-hal.feng@starfivetech.
> com/
> v21:
> https://lore.kernel.org/all/20260701074442.7714-1-hal.feng@starfivetech.c
> om/
> v20:
> https://lore.kernel.org/all/20260629063601.63917-1-hal.feng@starfivetech.
> com/
> v19:
> https://lore.kernel.org/all/20260615155759.129210-1-hal.feng@starfivetech
> .com/
> v18:
> https://lore.kernel.org/all/20260515054723.25024-1-hal.feng@starfivetech.
> com/
> v17:
> https://lore.kernel.org/all/20250106103540.10079-1-william.qiu@starfivete
> ch.com/
>=20
> Hal Feng (2):
>   dt-bindings: pwm: opencores: Update compatibles, examples and
>     maintainers
>   pwm: Add OpenCores PTC PWM driver
>=20
>  .../bindings/pwm/opencores,pwm.yaml           |   5 +-
>  MAINTAINERS                                   |   6 +
>  drivers/pwm/Kconfig                           |  12 +
>  drivers/pwm/Makefile                          |   1 +
>  drivers/pwm/pwm-ocores.c                      | 305
> ++++++++++++++++++
>  5 files changed, 326 insertions(+), 3 deletions(-)  create mode 100644
> drivers/pwm/pwm-ocores.c
>=20
>=20
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

Hi PWM maintainers,

All AI review comments and maintainer feedback have been addressed.

If there are no further concerns, could this series be merged for v7.5?

Thanks!
