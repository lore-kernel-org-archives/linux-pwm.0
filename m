Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697822;
	b=GOdAFcXuAJgvUDSo1Ao5E6Ft5hVNLei+/iIWB+ZlSyJlkTsAMgpQn5biBuFAxlpv6mea
	 Aj9BdxirchNf1x0aEoM/Zp+s4DdjjnGNIVGHDgojZ69fhlp5LSwTwA5lA0tWqP5v+zRi5
	 owPl0EV5GK+oVplOIX0jWxqBKoV924tDMNODiRjCItyRhgyo7dkWBtF2h9yG6W32sws9E
	 0PatZ+yIdB3yThUCE4JB/GJZem/vFBdXe7AWE758ivxVUdTz7EwkxZnHE1zKuYIOxXMWB
	 EPn4Q+2ek8YGcmjiyAi0LgJJvsg+IVxFDjo8y7u/E9tBRge/JNRBPq8emPMt4/CV3BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697822;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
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
	bh=VEUJZqElD9aIqhu5nYKbSbY7hvwxD09L/QPMFIyGeos=;
	b=V/0rtauEr/g3ePO7K8qilsSQd6VtyARQh/Vs9ZZ+Rvt9MOQjXwhKmaJ9WtZVmG0rgI0p
	 S85ndJdA4OvK8trRQ0+TEp36NOkr0RXdEt4fRMwHzU2QdLHjcZEmpYnb9bGveUK56mQmT
	 hg8kh9eoJIwchJBaHC74iiWSP/4z1dk94YnpTAAJt9wt5RrcUBDIo3oKo7uIjv4HDteL3
	 Fi/b7Iebfv83kmbkS2/dlYH20tAW69gf8jusVrCSsnAkFfQWyeE+PBcQaX5clscobhXjG
	 8jnSC847jYUo0Hecv/fRECxiuAeh9GAw/MlVZ14ucosA5MxBqH+F3MqUoX85CzEId6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.124
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2124.outbound.protection.partner.outlook.cn [139.219.17.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD291606A339;
	Tue,  8 Dec 2026 02:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD291606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dALmQmFKMlzk/A0zYrhjd+pY6vbe2T68pciKtBgCSzlp+syRZ0MG6423JF7kfDtyUMyDqD85O9ewObq30nEMySQDutb773GZnqn85zXk9ToYj4EwOZlMY4Jhde8qt7oy1WZXBpvo1RGlCQ9bRTmL1O6iY2ZQM7UeHoxViegF2HTTBTVPZU7cbQ5LeKWNzxPeSSsazOm487eTg0R6o5aC//ShOy4RH22H5ALNZfZsf3XhyNqssa0M6rWekD81eUqd8wkaSAQnQWD2JgKGLBsxUuIltb6P56jkN++3niPCy9/LWwXJN+NqbO+OY0MkJjYOgGiG09tqjfM2TN2YGTZoNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VEUJZqElD9aIqhu5nYKbSbY7hvwxD09L/QPMFIyGeos=;
 b=d+Utt2xMSmnTg10i1Tljl/p+IFcMa45BZllLLXBhj7l6SaEnnh3593hanhdS4/2+QK4y+OAvBdGAP6Y91taXFbm7eFLjfAz2f7ewGLK8yte6mr+1w9JoDixesc7dmGe9R8OuDO0Q1SdRa1FOYgMwHXSdAu9EZRtkdnMyOVvXH76m9c5Q/Q/GiFvp0Q27eAxGzXacp4e18TPiGDu6l88QdNiPZavKAVuqOBvS6p2t5o2L3gLq01hp830h/HwWbeJ5UhqO8X/0nuf8RiRWF/N/0sFSwIyv7BwIG8YQcksHReeqpGnMVxqPJ/BoW0pvPZJZYiDCqGc5cvQgO6UqOtDCmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1071.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:3::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 02:43:29 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0639.018; Tue, 8 Dec 2026 02:43:29 +0000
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
Subject: [RESEND v25 2/2] pwm: Add OpenCores PTC PWM driver
Date: Tue,  8 Dec 2026 10:43:20 +0800
Message-ID: <20261208024320.3435-3-hal.feng@starfivetech.com>
X-Mailer: git-send-email 2.43.2
In-Reply-To: <20261208024320.3435-1-hal.feng@starfivetech.com>
References: <20261208024320.3435-1-hal.feng@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: c15cd048-def9-4992-f929-08df54d50a5c
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|52116014|7416014|18002099003|22082099003|38350700014|10067099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|261009221227099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	L5eoP/H9H/z/LRJrccLQKhV8VBOFhRrugGejVBiogRX9rZZQ0aEGwdlL09tUUHuQp9daIisVOeJXNE5qrUs8Y+nG+1pkDbpC0n24hzRBmtoVckUe0GHkGPNDv20vRZwgVA3iMdy/0WJv6iZZiq2GfCuZRRhwcAVv2m1lyiDDHEi1ZaaTbN0OLGDHEVHV4LaSi5uUPUd3JeO/5AbDXWeUEZYQYLWKkgizSuxtQucbeD+YK2Ebfkz1wx3XtuulE+ZAdN6WQNm19NtGMQP+sxgYPyEefbfsRY64ra23YFqEJDpJIrzIjUKv2pxfFNS27/+dlnkIt0kC1lqqJfFpXnlYR/XH1fFGdUCXRmVyNErdXSr+WhFNtyCOhg8RBhvze/PwzpvaI8W9Z3wXiiyyfIiVM+f8QOLonhpbBr7EQ1GANUwRXLjII11/ML30hMGuLNeIcd5yCzeIsIUYguLp7pHD5az6y6+dG0+q8F+LPAdg/CyWQNP/hZS/pZRHtrUhJnrYmJC6T8eHKx3J1RH2/QZIz5DG1XZdVaxCSJyFJ1GpLa8rAAmEO8JRkJc8hLYL/OQT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(7416014)(18002099003)(22082099003)(38350700014)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261009221227099003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hfGS9l7xmXfTOnNzapjs0KA6kdJjmG3kMZPeZRDuXRg/QKzV3UAnr77BR1oF?=
 =?us-ascii?Q?TAwgqYNivBn9C+lybugK9E0zusReUcnsf+vuPu1rYXPCs7eYLVw8UwDqr68p?=
 =?us-ascii?Q?nX2+tRye5ILOMhoT00vNxhd8Iuqu1Uyr0lHBOJQVtjiJPX0oeQDEPIe0yqO0?=
 =?us-ascii?Q?LpEEw331qR1RPaVMvlpnYoj/3uQfZuDWFls3LHYBc4DHC/tcI4B0LDGFIx1u?=
 =?us-ascii?Q?9bdFszSdNM5/Tvi2x8a0lXL8+gmBGZaS4AdD3MNjkLr9C4fsBSxNTLG/srB8?=
 =?us-ascii?Q?j8DmQjBryPk0gowoRbiJbjwA7rnH8tSnnXA0SpHu/IBd3JhpkvfgBOrT4lRv?=
 =?us-ascii?Q?LVyz8F+Ws7aUS28uO+QIhEHlMIZzoiRFignNnnn03FzstO2ygfe3eofyQ4je?=
 =?us-ascii?Q?tKItotmSocMB70vjctqqBpe3navXRt4Hn5Wd2kfcS8+sHb0/6lVr3D8bWzEI?=
 =?us-ascii?Q?fkPCvfKpXpu+bz4SAvgHBTXnHxZK8UkJF+6lBzrzL3GXFJWe8rGdZJUS+mE+?=
 =?us-ascii?Q?Qb5NQNGBqlVYwW99+fFqMXp7ndvipr1suN4J722W/gb91xVsWsKpjtE1WG6c?=
 =?us-ascii?Q?YVmrwGiRzoL6CJLrrAJMoQesloq9kh3AondLyL/LucNjYd9ou0MuwC/JeN23?=
 =?us-ascii?Q?ii8PC41W26QMFkFp9OfcIRFxATd6wsYBx0DpvvWcKs1AU00+a2yKZ0u5mx9k?=
 =?us-ascii?Q?u0RixFXamhY0ouM7MA4dWNkIMcmxF3AInfjl4rL0JQmZQmZks8EOp7qaiEXq?=
 =?us-ascii?Q?bsOIWOV5W3AMqZdE4IaAUOK9BHMgxc6P/7N1lRXcyL4DK9/dHcblVHvWLL5i?=
 =?us-ascii?Q?MP2hTJd8oopTs3K63jEnVdF1dbpZwZAZUWXqipXJ65NorX9K5RqVhw+0Yq9u?=
 =?us-ascii?Q?TTLbkFULWMGrfCgX1x3+Y2wXhetjlmYWSiT3rLNPRMMgnduPm/pilfDU16vA?=
 =?us-ascii?Q?/CO5Nzuy3/uElXlZRwvdLI7fDOus7Uvchq6JpqVkCP6QfoNsnZ1PVezZ6D+8?=
 =?us-ascii?Q?1Wo+W/cSX0/KYCy/ZKg5FZzu8leGncMZCvQcjH1pFyZgR+zweUoJnYDALZEA?=
 =?us-ascii?Q?t4E0MhCyd0Oo39Ks3ZOBTPWzjXf7t9axJVQlXLLUoaWq2EJgtvls9h9weEZS?=
 =?us-ascii?Q?YyzLcc/dBsSJfzaRJH0ejFbQUaN44pZEFvVNRSSvhVRYCnW2DmGDpbetKYN+?=
 =?us-ascii?Q?JhDSf+0zRSLPpXZ6aCLtHsammlUtLf6pN6cPsSYtOU/rUWx8Rc8veG5iHAeX?=
 =?us-ascii?Q?bBGErbBde/Elwwlao4v4MZpYtqug0biqa6qS5j5OuLsjqi5z4GUZ3c3xly+7?=
 =?us-ascii?Q?n0gm1cIncBJOEIbuzSGh0AoBcUPiXY9XzYo8CV1nbwnSLHIRAiM7GPxaVfQr?=
 =?us-ascii?Q?z/jc0a05AxAv+frsd4ob252ueEg6X4uY6XcvetNsvSrSDPAeqfGFWJECdRA4?=
 =?us-ascii?Q?sMIWZ47m+m4oREIxuYQOd4iB66pLieI7lzVL8cmIevj+rmqK47OFe1baa+or?=
 =?us-ascii?Q?Sta51lTTt8GLdZ5TKaC1A1ZKf8G9yfPILkJp9asZO6V6JsCmAUDl4VxXIIkg?=
 =?us-ascii?Q?7dQfK914A3UMLg+b2xvWdGJyNmDbsObBl7GmjGDKEJFKbrQpdiOw5uwYpT4I?=
 =?us-ascii?Q?62t+CsTh/zm/C+6pe6o17nYpBEjKnnva1vlnJASR/ykSbH/edJA9EN5nbAh1?=
 =?us-ascii?Q?l9DObtXh6iXidPaj74/CjyiwcxPU+fHXweAsNHyGamUi0paCQQysdZoYBvqZ?=
 =?us-ascii?Q?yKG9eaj69vMbLEWbSmauBAwq6fRCs9w=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c15cd048-def9-4992-f929-08df54d50a5c
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:43:28.9861
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oKTFAqwHuyNdUV6yfv6Uvk0rH478SXdTAcIqqNDIZjbTMOKOJh14mIO94PvPYyJok6GETX3haySjUE/DKmzjRHFLMqITHtemtKMAsYfIzeE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1071

Add PWM driver for OpenCores PTC IP core.

Tested-by: Maud Spierings <maud_spierings@hotmail.com>
Signed-off-by: Hal Feng <hal.feng@starfivetech.com>
---
 MAINTAINERS              |   6 +
 drivers/pwm/Kconfig      |  12 ++
 drivers/pwm/Makefile     |   1 +
 drivers/pwm/pwm-ocores.c | 305 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 324 insertions(+)
 create mode 100644 drivers/pwm/pwm-ocores.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..b76e74b16cae 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21067,6 +21067,12 @@ F:	Documentation/i2c/busses/i2c-ocores.rst
 F:	drivers/i2c/busses/i2c-ocores.c
 F:	include/linux/platform_data/i2c-ocores.h
 
+OPENCORES PWM DRIVER
+M:	Hal Feng <hal.feng@starfivetech.com>
+S:	Supported
+F:	Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
+F:	drivers/pwm/pwm-ocores.c
+
 OPENRISC ARCHITECTURE
 M:	Jonas Bonn <jonas@southpole.se>
 M:	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 729776086879..138e7cd6e991 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -546,6 +546,18 @@ config PWM_NTXEC
 	  controller found in certain e-book readers designed by the original
 	  design manufacturer Netronix.
 
+config PWM_OCORES
+	tristate "OpenCores PTC PWM support"
+	depends on HAS_IOMEM && OF
+	depends on COMMON_CLK
+	depends on ARCH_STARFIVE || COMPILE_TEST
+	help
+	  PWM driver for OpenCores PTC IP core.
+	  For details see https://opencores.org/projects/ptc.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called pwm-ocores.
+
 config PWM_OMAP_DMTIMER
 	tristate "OMAP Dual-Mode Timer PWM support"
 	depends on OF
diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
index 5630a521a7cf..4d2d14c4852f 100644
--- a/drivers/pwm/Makefile
+++ b/drivers/pwm/Makefile
@@ -48,6 +48,7 @@ obj-$(CONFIG_PWM_MICROCHIP_CORE)	+= pwm-microchip-core.o
 obj-$(CONFIG_PWM_MTK_DISP)	+= pwm-mtk-disp.o
 obj-$(CONFIG_PWM_MXS)		+= pwm-mxs.o
 obj-$(CONFIG_PWM_NTXEC)		+= pwm-ntxec.o
+obj-$(CONFIG_PWM_OCORES)	+= pwm-ocores.o
 obj-$(CONFIG_PWM_OMAP_DMTIMER)	+= pwm-omap-dmtimer.o
 obj-$(CONFIG_PWM_PCA9685)	+= pwm-pca9685.o
 obj-$(CONFIG_PWM_PXA)		+= pwm-pxa.o
diff --git a/drivers/pwm/pwm-ocores.c b/drivers/pwm/pwm-ocores.c
new file mode 100644
index 000000000000..567239a330f0
--- /dev/null
+++ b/drivers/pwm/pwm-ocores.c
@@ -0,0 +1,305 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * OpenCores PTC PWM Driver
+ *
+ * https://opencores.org/projects/ptc
+ *
+ * Copyright (C) 2018-2026 StarFive Technology Co., Ltd.
+ *
+ * Limitations:
+ * - The hardware only supports inverted polarity.
+ * - The hardware minimum period / non-zero duty_cycle is (1 / pwm_apb clock frequency).
+ * - The hardware maximum period / duty_cycle of PWM is (U32_MAX / pwm_apb clock frequency).
+ * - The output is immediately set to low when the module is disabled.
+ */
+
+#include <linux/clk.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/pwm.h>
+#include <linux/reset.h>
+
+#define OCPWM_HRC	0x4
+#define OCPWM_LRC	0x8
+#define OCPWM_CTRL	0xC
+
+#define OCPWM_CTRL_EN	BIT(0)
+#define OCPWM_CTRL_OE	BIT(3)
+#define OCPWM_CTRL_RST	BIT(7)
+
+#define OCPWM_NUM_SAVED_REGS	3
+
+struct ocores_pwm_device {
+	void __iomem *base;
+	struct clk *clk;
+	unsigned long clk_rate;
+	struct reset_control *rst;
+	u32 saved_regs[OCPWM_NUM_SAVED_REGS];
+};
+
+static int ocores_pwm_get_state(struct pwm_chip *chip,
+				struct pwm_device *pwm,
+				struct pwm_state *state)
+{
+	struct ocores_pwm_device *ddata = pwmchip_get_drvdata(chip);
+	u32 period_data, duty_data, ctrl_data;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(pwmchip_parent(chip));
+	if (ret < 0)
+		return ret;
+
+	period_data = readl(ddata->base + OCPWM_LRC);
+	duty_data = readl(ddata->base + OCPWM_HRC);
+	ctrl_data = readl(ddata->base + OCPWM_CTRL);
+
+	state->period = DIV_ROUND_UP_ULL((u64)period_data * NSEC_PER_SEC, ddata->clk_rate);
+	state->duty_cycle = DIV_ROUND_UP_ULL((u64)duty_data * NSEC_PER_SEC, ddata->clk_rate);
+	if (state->duty_cycle > state->period)
+		state->duty_cycle = state->period;
+
+	state->polarity = PWM_POLARITY_INVERSED;
+	state->enabled = (ctrl_data & OCPWM_CTRL_EN) ? true : false;
+
+	pm_runtime_put(pwmchip_parent(chip));
+
+	return 0;
+}
+
+static int ocores_pwm_apply(struct pwm_chip *chip,
+			    struct pwm_device *pwm,
+			    const struct pwm_state *state)
+{
+	struct ocores_pwm_device *ddata = pwmchip_get_drvdata(chip);
+	bool was_enabled = pwm_is_enabled(pwm);
+	u64 period_data, duty_data;
+	int ret;
+
+	if (!state->enabled) {
+		if (was_enabled) {
+			writel(0, ddata->base + OCPWM_CTRL);
+			pm_runtime_put(pwmchip_parent(chip));
+		}
+		return 0;
+	}
+
+	if (state->polarity != PWM_POLARITY_INVERSED)
+		return -EINVAL;
+
+	period_data = mul_u64_u32_div(state->period, ddata->clk_rate, NSEC_PER_SEC);
+	if (period_data > U32_MAX)
+		period_data = U32_MAX;
+
+	duty_data = mul_u64_u32_div(state->duty_cycle, ddata->clk_rate, NSEC_PER_SEC);
+	if (duty_data > U32_MAX)
+		duty_data = U32_MAX;
+
+	if (!period_data)
+		return -EINVAL;
+
+	if (!was_enabled) {
+		ret = pm_runtime_resume_and_get(pwmchip_parent(chip));
+		if (ret < 0)
+			return ret;
+	}
+
+	writel(0, ddata->base + OCPWM_CTRL);
+	writel(OCPWM_CTRL_RST, ddata->base + OCPWM_CTRL);
+
+	writel(period_data, ddata->base + OCPWM_LRC);
+	writel(duty_data, ddata->base + OCPWM_HRC);
+	writel(OCPWM_CTRL_OE | OCPWM_CTRL_EN, ddata->base + OCPWM_CTRL);
+
+	return 0;
+}
+
+static const struct pwm_ops ocores_pwm_ops = {
+	.get_state = ocores_pwm_get_state,
+	.apply = ocores_pwm_apply,
+};
+
+static int ocores_pwm_runtime_suspend(struct device *dev)
+{
+	struct ocores_pwm_device *ddata = dev_get_drvdata(dev);
+
+	clk_disable_unprepare(ddata->clk);
+
+	return 0;
+}
+
+static int ocores_pwm_runtime_resume(struct device *dev)
+{
+	struct ocores_pwm_device *ddata = dev_get_drvdata(dev);
+	int ret;
+
+	ret = clk_prepare_enable(ddata->clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable clock\n");
+
+	return 0;
+}
+
+static int __maybe_unused ocores_pwm_suspend(struct device *dev)
+{
+	struct ocores_pwm_device *ddata = dev_get_drvdata(dev);
+	int ret, i;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return ret;
+
+	for (i = 0; i < OCPWM_NUM_SAVED_REGS; i++)
+		ddata->saved_regs[i] = readl(ddata->base + 4 + 4 * i);
+
+	pm_runtime_put_sync(dev);
+
+	return pm_runtime_force_suspend(dev);
+}
+
+static int __maybe_unused ocores_pwm_resume(struct device *dev)
+{
+	struct ocores_pwm_device *ddata = dev_get_drvdata(dev);
+	int ret, i;
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return ret;
+
+	writel(0, ddata->base + OCPWM_CTRL);
+	writel(OCPWM_CTRL_RST, ddata->base + OCPWM_CTRL);
+	for (i = 0; i < OCPWM_NUM_SAVED_REGS; i++)
+		writel(ddata->saved_regs[i], ddata->base + 4 + 4 * i);
+
+	pm_runtime_put_sync(dev);
+
+	return 0;
+}
+
+static const struct dev_pm_ops ocores_pwm_pm_ops = {
+	RUNTIME_PM_OPS(ocores_pwm_runtime_suspend,
+		       ocores_pwm_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(ocores_pwm_suspend, ocores_pwm_resume)
+};
+
+static void ocores_pwm_pm_disable(void *data)
+{
+	struct device *dev = data;
+	struct ocores_pwm_device *ddata = dev_get_drvdata(dev);
+
+	pm_runtime_disable(dev);
+
+	if (!pm_runtime_status_suspended(dev)) {
+		/* Balance the reference held while the PWM is enabled. */
+		if (readl(ddata->base + OCPWM_CTRL) & OCPWM_CTRL_EN)
+			pm_runtime_put_noidle(dev);
+
+		ocores_pwm_runtime_suspend(dev);
+	}
+
+	reset_control_assert(ddata->rst);
+}
+
+static int ocores_pwm_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct ocores_pwm_device *ddata;
+	struct pwm_chip *chip;
+	int ret;
+
+	chip = devm_pwmchip_alloc(dev, 1, sizeof(*ddata));
+	if (IS_ERR(chip))
+		return PTR_ERR(chip);
+
+	chip->ops = &ocores_pwm_ops;
+	ddata = pwmchip_get_drvdata(chip);
+
+	ddata->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(ddata->base))
+		return dev_err_probe(dev, PTR_ERR(ddata->base),
+				     "Failed to map IO resources\n");
+
+	ddata->clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(ddata->clk))
+		return dev_err_probe(dev, PTR_ERR(ddata->clk),
+				     "Failed to get clock\n");
+
+	ret = devm_clk_rate_exclusive_get(dev, ddata->clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to lock clock rate\n");
+
+	ddata->rst = devm_reset_control_get_optional_shared(dev, NULL);
+	if (IS_ERR(ddata->rst))
+		return dev_err_probe(dev, PTR_ERR(ddata->rst),
+				     "Failed to get reset\n");
+
+	platform_set_drvdata(pdev, ddata);
+
+	ret = ocores_pwm_runtime_resume(dev);
+	if (ret)
+		return ret;
+
+	ddata->clk_rate = clk_get_rate(ddata->clk);
+	if (!ddata->clk_rate || ddata->clk_rate > NSEC_PER_SEC) {
+		ocores_pwm_runtime_suspend(dev);
+		return dev_err_probe(dev, -EINVAL,
+				     "Invalid clock rate: %lu\n", ddata->clk_rate);
+	}
+
+	ret = reset_control_deassert(ddata->rst);
+	if (ret)
+		goto err_clk_disable;
+
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto err_reset_assert;
+
+	pm_runtime_get_noresume(dev);
+	pm_runtime_enable(dev);
+
+	/* Keep the reference only if the PWM is already enabled. */
+	if (!(readl(ddata->base + OCPWM_CTRL) & OCPWM_CTRL_EN))
+		pm_runtime_put_sync(dev);
+
+	ret = devm_add_action_or_reset(dev, ocores_pwm_pm_disable, dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add pm disable action\n");
+
+	ret = devm_pwmchip_add(dev, chip);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "Could not register PWM chip\n");
+
+	return 0;
+
+err_reset_assert:
+	reset_control_assert(ddata->rst);
+err_clk_disable:
+	ocores_pwm_runtime_suspend(dev);
+	return dev_err_probe(dev, ret, "Failed to init pwm power\n");
+}
+
+static const struct of_device_id ocores_pwm_of_match[] = {
+	{ .compatible = "opencores,pwm-v1" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, ocores_pwm_of_match);
+
+static struct platform_driver ocores_pwm_driver = {
+	.probe = ocores_pwm_probe,
+	.driver = {
+		.name = "ocores-pwm",
+		.of_match_table = ocores_pwm_of_match,
+		.pm = pm_ptr(&ocores_pwm_pm_ops),
+	},
+};
+module_platform_driver(ocores_pwm_driver);
+
+MODULE_AUTHOR("Jieqin Chen");
+MODULE_AUTHOR("Hal Feng <hal.feng@starfivetech.com>");
+MODULE_DESCRIPTION("OpenCores PTC PWM driver");
+MODULE_LICENSE("GPL");
-- 
2.43.2

