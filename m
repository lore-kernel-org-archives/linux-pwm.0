Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697821;
	b=DomcPtuwT8dR1nscQG/20IrhvB6SuIT9EdvNEFBHYVPekaE/ErO3FexVgfNj2FOpB3Xe
	 hBlM4LDOcHUJjcfD9tjtdryJ6h8CGrBOsO9GII9ATDT1jAkQ781cm9ABxcModLsX8PpNB
	 Pw+j1njwAtW7KMRusImwohGAu+PXLGxdRNbGUlkNIzELf583YpwK84jtqo4V1dGrAK6wp
	 IKTtqHdv2e6azXsKvsPeIunP3GVtjYm1aqfyoKgs1cgjPxFJWgw8Njl/R+eSYlHj4lRkQ
	 36oWQlXVREn+AHrVYOSdclZWl1fzRHifoTLkCTU1Nq6Cp6kmHsOTFZaMKoBl/1pWerg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697821;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=ncePn9WplBjaAlp0gWiwvVPoTfvJ0bNTtEEq6ojAHFQ=;
	b=odOAxSeLGwX3Cd5Ko7+S5a77xAyR1wHPPEWWCUYqbDuT68fPMoqlIq1dfku1An2uYcH3
	 8q/Gr/dJJ3UIcVjLrBhOPPv6VhyRe61dYcWyGs/qT7c8R6PmEVvspmMHPHpuCrFEm5Zt7
	 r8U/1z4Co+PQYdgIaaxu8pZkmR0oK6pwab10Dog8N/lVnjOWSuL8UWbkG0UIHhMvdU0+u
	 xrIRS4gmc7lEOW9CFG/BB2KRDrRsmuX9xrY24eZodrzjGzxOI1zztG7lb+y8qjkrhVSFc
	 r/ntwNU0RPM/E4W1Vs4w+72ZwLSO2yEI1Lw9lhwD1k1BcJNakYEW3rXhSPTZtC9Abww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.124
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2124.outbound.protection.partner.outlook.cn [139.219.17.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C129606A334;
	Tue,  8 Dec 2026 02:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C129606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gGOMmu1PJXPsRA06wB6zM+zT8hnfNPYl7ij7lFTycFaxmw0qZg+UfctDdQ0qNYk1Ab5SZGWsd33gnjdcVtfotGTJgv/AWXJop29J53mnYAexWLrlIzQ7721qzVbZebRbKYtK6pJQ8pYMvBRGGAn9WzY3351VpKc+yglZaxLkZ9YGldB/fJcto6ZOpXWH6EWtH18xedTxqCVZDkii/RdEtLrkjjI66YXe85/G3awCvYe6veAa2sKtflKWSdIb4jmP7BJg+vvanZuGPG6xY5wI/ID5bUhzZWNxcHHHCUQChqFa9Myp+zZqFk4QxEbxedkOaAzPMFNgle3zsMsN10F+iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ncePn9WplBjaAlp0gWiwvVPoTfvJ0bNTtEEq6ojAHFQ=;
 b=XEvke4TeKlZl8Al/4/QLXikdJP7hWni3K1AwYgii5LYKYeTtD/k8MvNlVeKQo4ohWIFp6Ss5vvWsIu2HB5nkQMY1xAaPoz5nJzLPwkUpFVEthteTh9pdFyF26WLHspuapOZ0b5V5kfGNr1AqWHyqZxO5p8D7HfwHqgpqr6RvQIGHjLaUUfBCyw/UNSBStT7cqcqwy4gt2+FTz0nwszpoimH+g/YiVU2mVrLXK6dCauIHf+4kAPQexW72nTboXHs0flq7MzkcFeCYvlK/5WKkqkix7wJUz9ZTBdGAGNPqxdsxidS2ubur1OVkv9ZP0XmouYS1v5l09Zn0UDGkzjxQIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1071.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:3::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 02:43:27 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0639.018; Tue, 8 Dec 2026 02:43:27 +0000
From: Hal Feng <hal.feng@starfivetech.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor@kernel.org>,
	Emil Renner Berthing <emil.renner.berthing@canonical.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Maud Spierings <maud_spierings@hotmail.com>,
	Hal Feng <hal.feng@starfivetech.com>,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RESEND v25 0/2] Add OpenCores PTC PWM support
Date: Tue,  8 Dec 2026 10:43:18 +0800
Message-ID: <20261208024320.3435-1-hal.feng@starfivetech.com>
X-Mailer: git-send-email 2.43.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0010.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::19) To NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10)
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
X-MS-TrafficTypeDiagnostic: NT0PR01MB1102:EE_|NT0PR01MB1071:EE_
X-MS-Office365-Filtering-Correlation-Id: d81948e5-0f84-4693-df6d-08df54d50959
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|52116014|7416014|18002099003|38350700014|10067099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	wDyqzimaAEmU8HMhWNtkZez/5kqwVSK38rU20IBNHV3vLhjb2cabhXtst5f0lEqeygr3N7j0I3FosmdY1fKYnKgQjeea/JcfSLTLVUMg3UuDGzTzBtSkD2kHDuv3XoDFaX6td51xPuCQAtHwAaF2J4HyC5i8gPnoUBpRMw+s3JFuVcPKbHK/W5ugTrLg8KKjdqFH7Z/HU0jFYGUptLlT/d6eKkw/kFSFM9loUN5iB5knPJqLkXc7TX4ezFIgEJHVzsqpSCeGidIitmQvhu8Ot3Hgtv4EcadEzVeRVgl6vSBT6bOwUcxKdd+5gE4NbOVV/MRpnYwU66BHJ2aHZJkPsUqle0ymYH8YbdiM2tuu+FzBGsAXQvR5k3oUBs031KWKzV5Hx/yDhUmOH7cEjuXJf0n353JQ4cTk9TSIdw0AQEhveFLlb1emmzr+tpl8hKbZoJ2gE3/zHzenZks3dVqNnbZCpRFIjgnXqHF+c/griqsp5IiLCGIEN76tZyjwBmmbADXNk0AJ66wbKWaptoKjFyKpRDkLmhME8WyKVHtb4fzrzNmO//26PNbu7awr5YAh
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(7416014)(18002099003)(38350700014)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Qvbseh17G3bKqjDzTh9nb4nYzhd4Q/8gQNz3sisn5nqcgMK215dZFmBHL4IN?=
 =?us-ascii?Q?t//3J47myJaFcBMHWJt0U9CGQGe4TJO8+dUGJZJKj7gCmwJ/isOeAt0bYrxj?=
 =?us-ascii?Q?jTYN0EgyQSCwTdTaRTO+dSdRCedyChqHr41zH09tfptsaPA09haEqQaSZgIU?=
 =?us-ascii?Q?zR0IYw5C1hBOfmTfQKUpdW0OLt63mcTMKc2kLJs/gkYkPDDHVAaLI4IyDQuY?=
 =?us-ascii?Q?831Q8yj74SMZ+jdMAfr193qVIQ1AN388KJo4OdhjiNgKRDWY9t6KysMTcbC3?=
 =?us-ascii?Q?Aah3GtSpZOwMGPrLgbnQGNbWTpJlNbfhp+ea0U90o+sMK1e4B4DIY0RX9eOM?=
 =?us-ascii?Q?gtQVTRgQn6sLUhl94IhyiuPCP7VsBLOztv8y8z3BsnWSkmod891w/PCnLpMi?=
 =?us-ascii?Q?R3p80+jDFiA0neExMZcN5fQ8IW89cLhJ0WBchJv4NkaHc6lIlCbJrQvAgMGq?=
 =?us-ascii?Q?KzzU8OzDPgHRxXqecTjKmHwfbHEc2TzNrtXHRsQOtJXrctSoBSH8E3moIMea?=
 =?us-ascii?Q?d6OkaRklLCKgupo+tS+WcgskFRnpCA2zQFVUppkx+aoe3urcLk16okS+cQeL?=
 =?us-ascii?Q?Jx9GLADEz0bI/d8n9dcCa21ULd1FDXpLp8ccN6FmOQSAXlRtJqpP+KUFuP7Y?=
 =?us-ascii?Q?6fFCxWbw/cy2bWItxXnAwLl6N09J3epOoO319OJvz/ehMX4vi+PJZLNOchGY?=
 =?us-ascii?Q?n+2vKOSAc16WFW9lFCtwxOy97aGUnyDpx3ilPyn4SUzycyDBIbeHTTbeP1gj?=
 =?us-ascii?Q?vHO6zjp2t/r0D7Ya1nyIVkSPS2AhxY6AvrlAqMj7t6HFy4GaRp7cOBdxAzzi?=
 =?us-ascii?Q?/grLnjKKLDI9j2Oa0oa8gSj2ApDT9u1cTCQBMQAf5eArNHFgGPM/C6BQ2VXg?=
 =?us-ascii?Q?CK+mC7v+L0BgsnTcEA25UBWT9rXjE5eHdfigCZfgEz0MTD75thdz6Es2oxq3?=
 =?us-ascii?Q?R1GkG4GfN2ZEpgCl1I4RbVvuBWXxjLAuStxexV2JClQWMb6I327YqFuMUc8M?=
 =?us-ascii?Q?xd1NxNLPSVrbw+ges7DdWFZQRMGhI5Ab/RQf6z8/DngnFqF/e088NEZljrKw?=
 =?us-ascii?Q?bn+8W47/4/OacrlDRu+sbmdKUCqIT325+PbycKGpOgas3WqSm3kuvyAgRrDu?=
 =?us-ascii?Q?HstF9yadTr9UGeaU1RDyIJ8B+zmt8nwQBewcQ6hOGYz6NZ8Us1zHSS2YaBB2?=
 =?us-ascii?Q?ro6lDR0wNz9zdKpSfXi+YbGoYkhnB29qbTbo0IjpGMYH5XpOZbzRB9YHH3/A?=
 =?us-ascii?Q?plo8AAvgfTWu+iz+ldVLAOXIIl9i3vyvLO7+8KhZQ3vo8Vou/Ip2QjFq/orj?=
 =?us-ascii?Q?+6B47pz6kKQhwWpUpMqKmJ+/qFYLDVDfckgPSdUXJy3uMxN7zo3GRpeJbmg1?=
 =?us-ascii?Q?atXxrhfAJ4PspXa+jbDK9SCP0+Kc/DDDFivEXIym42gO6eB3i1coA8eOxlh9?=
 =?us-ascii?Q?QXdQIMOjJwQ+aNDCPGCmibR3Jlh7FwjZienrEMzUj/eWSgwzVfvwl1mTJYSm?=
 =?us-ascii?Q?7vEGOS7LFv0Q0yu4xEOy2/wZLpNnYO0cwl9ggQAaz9xqLYpymqbgXYcYEXHB?=
 =?us-ascii?Q?wEnrA7B9pmpfJ/05LYUn84Ye53nhtzBKAqglAmz1yQgyk1h82utNLddlJSl5?=
 =?us-ascii?Q?zTB7PRG11hEVBMx3cu5zyQYLjGCl7wn39MKocF6+RadeHWbmY1lMr9XZ8UUo?=
 =?us-ascii?Q?wwxPcfgWmrAupaGR5fMoZHf9We1VgtpwhvNzgv2LQyewMxzVMAGuFtLGYuSK?=
 =?us-ascii?Q?8zQrDMyTc18re1qyy8MGNM7sDyupfNs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d81948e5-0f84-4693-df6d-08df54d50959
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:43:27.3348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8fUSUUzHwl1Ps97pRzoxLgqzUXBeG7R0Mdmj68L6a8LsUQqG/o1OzaL52XBbdwhYsekvXi1yGDUFSU0DxICHxrUBauISjPaXhsWLnRvS2qA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1071

Add OpenCores PTC PWM driver which is used in StarFive
JH7100/JH7110/JHB100 SoC.

I will maintain this pwm module in place of William.

Changes since v24:
- Acquire clock rate exclusivity with devm_clk_rate_exclusive_get() before
  caching the rate.
- Read and validate the clock rate after enabling the clock.

Changes since v23:
- Drop the Tested-by tag for the dt-bindings patch.

Changes since v22:
- Drop patch 2 since it is already merged.
- Drop the starfive,jhb100-pwm compatible from the dt-bindings, as the pwm
  module of JHB100 SoC differs slightly from the OpenCores PTC PWM module
  in polarity handling. The support for JHB100 SoC will be added in a
  separate patch.
- Move the polarity check later in .apply().
- Add comments for keeping the reference when the pwm is already enabled.
- Rebase on linux-next.

Changes since v21:
- Allow non-zero duty cycles shorter than one clock tick to round down to
  zero.
- Drop the .free() callback to preserve the PWM hardware state after
  pwm_put().
- Update the comment.

Changes since v20:
- Fix 0% duty cycle support.

Changes since v19:
- Drop the oneOf construct in dt-bindings.
- Address Sashiko AI review comments for the OpenCores PWM driver.
  In ocores_pwm_apply(), handling disable requests first, then calculating
  and validating period/duty for enable requests before taking a runtime
  PM reference or touching the hardware registers.

Changes since v18:
- Address Sashiko AI review comments for the OpenCores PWM driver.
- Fix runtime PM usage count handling on probe, error paths, PWM release
  and driver teardown.
- Reject period or duty cycle values below the hardware minimum.
- Restore PWM registers across system sleep resume.
- Return the real error from devm_pwmchip_alloc().
- Preserve bootloader-configured PWM state during probe and keep runtime
  PM active if the PWM is already enabled.
- Use synchronous runtime PM put before possible teardown.

Changes since v17:
- Simplify the code. Make it more readable.
- Restructure the driver to register the pwm chip for one pwm channel,
  because each OpenCores PTC IP core only supports one PWM channel.
  Drop starfive compatibles.
  Add patches to fix the dt-bindings and device tree.
- Support runtime pm and system sleep pm.
- Disable the pwm module and reset the pwm counter before updating the
  period and duty cycle.
- Improve the descriptions.
- Update the dt-bindings maintainer to Hal Feng.

History:
v24: https://lore.kernel.org/all/20261107031251.98972-1-hal.feng@starfivetech.com/
v23: https://lore.kernel.org/all/20261014110429.52762-1-hal.feng@starfivetech.com/
v22: https://lore.kernel.org/all/20260810030714.48100-1-hal.feng@starfivetech.com/
v21: https://lore.kernel.org/all/20260701074442.7714-1-hal.feng@starfivetech.com/
v20: https://lore.kernel.org/all/20260629063601.63917-1-hal.feng@starfivetech.com/
v19: https://lore.kernel.org/all/20260615155759.129210-1-hal.feng@starfivetech.com/
v18: https://lore.kernel.org/all/20260515054723.25024-1-hal.feng@starfivetech.com/
v17: https://lore.kernel.org/all/20250106103540.10079-1-william.qiu@starfivetech.com/

Hal Feng (2):
  dt-bindings: pwm: opencores: Update compatibles, examples and
    maintainers
  pwm: Add OpenCores PTC PWM driver

 .../bindings/pwm/opencores,pwm.yaml           |   5 +-
 MAINTAINERS                                   |   6 +
 drivers/pwm/Kconfig                           |  12 +
 drivers/pwm/Makefile                          |   1 +
 drivers/pwm/pwm-ocores.c                      | 305 ++++++++++++++++++
 5 files changed, 326 insertions(+), 3 deletions(-)
 create mode 100644 drivers/pwm/pwm-ocores.c


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.43.2

