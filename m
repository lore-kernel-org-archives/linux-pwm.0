Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793553;
	b=WAXJlaL1RsimlDekKFw3lNha40jK5m6R8ZIFSpQmVJEORn/nvqPah/VGtlBPOQYYeU8P
	 fbQ6LD/YJD73yZE/cNubTxlfEGD3L7gzGMoGE5dvbwCqAHfpZK/TGvT8nbJQTFFQbSl/F
	 ReSMPPaBzdmhVr/BuyYrmFEcuosrf4Ja1QCyemBVzSG7m6ETqHvn7kCOTZSUIqs43grTT
	 bdtQXt6xhMv2eGz1teHBxCLF3mQ6rc/TLtsWXGz+JrPV+FMwhi7VAw6ina0mC4wFgEf7G
	 lX6Mv2A1H8lz/MQyyoXXtW3+rmKt0a85/x5K2lgRxM4/icuPtn611KQbj1Led5yAZGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793553;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/qkOcEjNYYpWNzEZapJ/dcMq2n5QwH3TpWQ2WP88gyM=;
	b=b86pdKhLSaoRWM+E5wMzFokHY8HcjXJbpMmIxWX1nft8y3miznGJRrXHqIF0GmQVqIyl
	 swFsv1f4/SY4b3Pn2HhePS6NuuYw1n9+HYD2rqxd3RZryjz+Suge31E2fGsvHf0sCeduB
	 FkneqKCF++P9zd5hUrOnfC4m4iNKISqvbUbJ3pp6do+UAqQ+5OmStco1YPmtOk+tFhf4z
	 duw/q8iQsne+k7VnivAePN6hQWTcP7TFZLoFNh5TWIufSEjCG2RYYUWBl0tGKvuW3qxiF
	 GQeIbnY0Wu6jxwl4VmAdFabo4qicVavXcrVElaB95a78WP+iuFAFNaMqXghbJvep8+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0HpUppbN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.38
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013038.outbound.protection.outlook.com [40.107.201.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B97606A33B;
	Wed,  9 Dec 2026 05:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B97606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0HpUppbN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QAOP82NAGtL1jfGX9VfIIYQcBeAQzyJh5ksq9E2BJJ2q7j0zk3/EgksT3BxWGGjMPSG69+2SXP6/S9ygVDaXNnChSSG/BcFkM5j0G+TM/v4xZbicgrV5lMNjDRwEEt5x/jYOlrZmfrMwMZ3i31JNZjG2RKC+D2v33PuS5/7vDU14LnZyY6DCK52W7m6mDbjhCMY7reLF5NdQPhfXbXlY6V7KpbLVgoDwBvFWhBsk7Iud1LzuvVGs35c1aDsgrjk8VF+mKNzcIYV8cUnK9VGDQVtavC5BmwtXMwP1rWma+8wxOYGvgvUAw0pFO77YlNXqFP0isk3BFxRxLISyPvcVtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/qkOcEjNYYpWNzEZapJ/dcMq2n5QwH3TpWQ2WP88gyM=;
 b=JJUhaIVrCBuO/tiTWMgZn4bxi3+qa7/BAtIobsBaNfRe1/1V8Wv66awUV3Y4sDrfnhamNvRf+sDKd8616mt4gA+mOzCZTaDl9rLXt1IxMOYrIz2/pYVuk/zxu/VqUK23noY+UqG0rk5w19TX97NQi51Ee1goTbHiLzwc9gZOnsPGU5RJ/U1Z+wjG2F11oqCCNFv9tHOWycjJK9w3waabOnpDGErrkD57JDffdayZBQYxWJLbKxD01rOoaaMpxyFN+qOsH4iog6HJHugRLItAHg1JsnsRsumz8lVgQHTSdfpDgPFgEHUgi9b7N/jDbMVmG8NiBM+CHEYqKZNBDekbkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/qkOcEjNYYpWNzEZapJ/dcMq2n5QwH3TpWQ2WP88gyM=;
 b=0HpUppbNvCMD+GqManxcQQWVSSoot8PSTcAqEbjO6v8dWazbyAwW0zA701m5Sv/UV/V13avsor9asyEvXP8bp/+l4PwzESR1l95KQfkQfUqyW+YWMZBmh2OIufkg2XXjLYCWWcyFGPnSfpvVPb+xjJZPA8rt73d30A3qhrRBSgc=
Received: from MW4PR04CA0259.namprd04.prod.outlook.com (2603:10b6:303:88::24)
 by BN7PPFA42F4F89B.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dd) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 05:19:04 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::a1) by MW4PR04CA0259.outlook.office365.com
 (2603:10b6:303:88::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:19:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:19:04 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:19:03 -0600
Received: from xhdappanad40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 23:19:00 -0600
From: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
Date: Wed, 9 Dec 2026 10:48:44 +0530
Subject: [PATCH v2 4/5] pwm: cadence: Add TTC PWM driver
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-cadence-ttc-pwm-v2-4-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
In-Reply-To: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
To: <michal.simek@amd.com>, <daniel.lezcano@kernel.org>,
	<ukleinek@kernel.org>, <tglx@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <linux-kernel@vger.kernel.org>,
	<meherthanmaiee.vanukuri@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793529; l=15276;
 i=meherthanmaiee.vanukuri@amd.com; s=20261007; h=from:subject:message-id;
 bh=qZYiGmWoawct3kwIVAjiIdszrdt0TRGswjRePWZExM4=;
 b=JByyphajSC/h3sAyeFtnfffqAlgM1xTlYU1ohHSPwfk/K8fGLIkV4eM8I3MgYWoWHDurEE4pC
 TK5gocoHMBJCkattzc6ZtWr5hrX/h4b/APBqou/Od6LtMBbBmjQjEgS
X-Developer-Key: i=meherthanmaiee.vanukuri@amd.com; a=ed25519;
 pk=m/+ON8/+ewj5VLb55p7J9gAopkLKj2mp7iobBZdhi0Y=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|BN7PPFA42F4F89B:EE_
X-MS-Office365-Filtering-Correlation-Id: 59fb63c1-341f-4c2a-7ca9-08df55b3f151
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|22082099003|10067099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|18002099003|56012099006|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	1r5c2Hum/5D89rL4ssZuANoU/YOgDCFuL3W8hurTRIT6gzfjTbnOiVUFNyS97GhcxSwp6VD7T0ETyDKYrQ4h7dHkHzhKDNaqnaJpWYKdNClKYnDiNNXXFgDUyAa088xQS2+eW7yhVppmKVjr5473UCiVKn9rmYVb3BFUpmNn8JvxfUyqqFwCFlvTCLBjPoWsT9aflT0EmF4DcKbtH5cU0Po3zTWHGHUX2eq1U/OJa6Io35Md3+htPW6WkHKkScZpVD6eDDsNftM1GaNJEs7GBXoqTb4A+OMEOhS7tUMqfHJHTJnOaEq37HUlqD20cang89sWW3nIorVatQr20pzlP8UfZXGT9lZ9xN/Imy9uMTP673v4eGrw2KFT8C8HhHMNBbWf5lPt68kUdeJ+Wo/TmDF82uQLOSnDw82zSO4hpmj282xHGMESWW/UAo++CqnOVAUmIfrhmkpNEYnfKvFe2sttVmvT3jAjk/6uMeT/Yr9WoyTsgaRv3gwWMsQJi2IpAcDKOZXYN2NPQvAemHugBe5fESC4LwvNEp/A1e8K8Y9GkyQqVIl0Mk4sTwGCXq6CEMZVHxQYZq24n8WgvTE4GtAkED1prqPKnAL0G7yGqAn6QdYstnN73o4i5aE1+J+Qp/W5wxoMVrRS/rwffFRc9bsohabv1+14yyHQ8JNH6z3XDa4TOwyzsdU/0AWNX4CjeKSmAAX4WMdOd1MHXgQ6lA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(22082099003)(10067099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(56012099006)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LLSZcJJ5H+RWC9AlWijh9aCGdKGiJ4G7iDxRee3si3e5ASxlRzazOVj3YFjJIIxcqJZtHYREtXIr1uo/fZcGs8LAukGuGAqHMhDvEIgHoCTrMJ8L+itwO3SmKhiY3ab9f0PRBFZm+3+60tMAscptbfVs55R1pZhNHuoyj14yIFW0VzXk2DG9GvXQql5+e1HHMAS2VW+zTlR3sBa+5f+7JeoJz33UgR54prKRDRi/pRz0hqrALb2llCokQUos6bJQ2Yc2fwEoUpvDNLt2eTnBBwksplIdVEmVSsk9aHZh1fzkOkwQbYim6TLvEgxUJDLhJze5/Oq3ZNOvHSLLlXb/By3mZJQ6J7Av9eOgiqUC8ITlSfBNxfp3vB9kP9Pjf6ZuObOj32baDFhnlCLLKOneLeAh2hfwHj5jZRuCf3e5VezHhPX4+nNRMxryfqsZQhRm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:19:04.5259
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59fb63c1-341f-4c2a-7ca9-08df55b3f151
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFA42F4F89B

Add a PWM driver for the Cadence Triple Timer Counter (TTC) found on
Xilinx Zynq, ZynqMP, and Versal SoCs.

The driver binds to auxiliary devices created by the TTC timer driver
for TTC nodes with #pwm-cells and exposes three PWM channels per TTC
instance.

Implement the PWM waveform API using round_waveform_tohw(),
round_waveform_fromhw(), read_waveform() and write_waveform().
The period is programmed through the interval register, while the
match register determines the waveform transition. Use the smallest
prescaler required to fit the requested period into the counter.

The hardware supports only two rising-edge positions: at the start
of the period or at period - duty. Round unsupported duty offsets
down to one of these positions.

Add the PWM-specific TTC register definitions, shared data structure
and per-channel access helpers to the shared TTC header to access the
parent-provided MMIO base, clock, rate and timer width.

Co-developed-by: Mubin Sayyed <mubin.sayyed@amd.com>
Signed-off-by: Mubin Sayyed <mubin.sayyed@amd.com>
Signed-off-by: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
---
 MAINTAINERS                       |   1 +
 drivers/pwm/Kconfig               |  13 ++
 drivers/pwm/Makefile              |   1 +
 drivers/pwm/pwm-cadence.c         | 308 ++++++++++++++++++++++++++++++++++++++
 include/linux/timer-cadence-ttc.h |  40 +++++
 5 files changed, 363 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b25ad0c18ffd..071290662523 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3922,6 +3922,7 @@ F:	drivers/edac/synopsys_edac.c
 F:	drivers/i2c/busses/i2c-cadence.c
 F:	drivers/i2c/busses/i2c-xiic.c
 F:	drivers/mmc/host/sdhci-of-arasan.c
+F:	drivers/pwm/pwm-cadence.c
 F:	include/linux/timer-cadence-ttc.h
 N:	zynq
 N:	xilinx
diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 729776086879..a267a15a9685 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -196,6 +196,19 @@ config PWM_BRCMSTB
 	  To compile this driver as a module, choose M Here: the module
 	  will be called pwm-brcmstb.c.
 
+config PWM_CADENCE
+	tristate "Cadence TTC PWM support"
+	depends on CADENCE_TTC_TIMER
+	help
+	  PWM framework driver for the Cadence TTC IP found on Xilinx
+	  Zynq/ZynqMP/Versal SoCs. Binds to auxiliary-bus devices
+	  created by the TTC clocksource driver when a TTC node
+	  contains the #pwm-cells property. Each TTC provides up to
+	  3 PWM channels.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called pwm-cadence.
+
 config PWM_CLK
 	tristate "Clock based PWM support"
 	depends on HAVE_CLK || COMPILE_TEST
diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
index 5630a521a7cf..f116b9629eee 100644
--- a/drivers/pwm/Makefile
+++ b/drivers/pwm/Makefile
@@ -14,6 +14,7 @@ obj-$(CONFIG_PWM_BCM_IPROC)	+= pwm-bcm-iproc.o
 obj-$(CONFIG_PWM_BCM_KONA)	+= pwm-bcm-kona.o
 obj-$(CONFIG_PWM_BERLIN)	+= pwm-berlin.o
 obj-$(CONFIG_PWM_BRCMSTB)	+= pwm-brcmstb.o
+obj-$(CONFIG_PWM_CADENCE)	+= pwm-cadence.o
 obj-$(CONFIG_PWM_CLK)		+= pwm-clk.o
 obj-$(CONFIG_PWM_CLPS711X)	+= pwm-clps711x.o
 obj-$(CONFIG_PWM_CRC)		+= pwm-crc.o
diff --git a/drivers/pwm/pwm-cadence.c b/drivers/pwm/pwm-cadence.c
new file mode 100644
index 000000000000..7889bc79df90
--- /dev/null
+++ b/drivers/pwm/pwm-cadence.c
@@ -0,0 +1,308 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Cadence TTC PWM driver
+ *
+ * Configures Cadence Triple Timer Counter channels as PWM outputs.
+ * Binds to auxiliary-bus devices created by the TTC clocksource driver.
+ *
+ * Limitations:
+ * - When PWM is stopped, timer counter gets stopped immediately. This
+ *   doesn't allow the current PWM period to complete and stops abruptly.
+ * - The output may remain at its last level when PWM is disabled.
+ * - When user requests a change in any parameter of PWM (period/duty cycle/
+ *   polarity) while PWM is in enabled state:
+ *	- PWM is stopped abruptly.
+ *	- Requested parameter is changed.
+ *	- Fresh PWM cycle is started.
+ * - The rising edge can occur only at the beginning of a period or at
+ *   period - duty. Unsupported duty offsets are rounded down.
+ *
+ * Copyright (C) 2026, Advanced Micro Devices, Inc.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/clk.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/pwm.h>
+#include <linux/timer-cadence-ttc.h>
+
+struct cdns_ttc_pwm {
+	const struct ttc_shared_data	*sd;
+	u32				max_count;
+};
+
+/*
+ * Hardware representation of a TTC PWM waveform, shared by the
+ * four waveform callbacks.
+ */
+struct cdns_ttc_pwm_wfhw {
+	u32	interval;	/* Period in counter ticks */
+	u32	match;		/* Waveform transition point in ticks */
+	u32	psv;		/* Clock divider: 2^(psv + 1) */
+	bool	use_prescaler;
+	bool	enabled;
+	bool	inverted;	/* WAVE_POL is cleared */
+};
+
+static inline struct cdns_ttc_pwm *to_cdns_ttc_pwm(struct pwm_chip *chip)
+{
+	return pwmchip_get_drvdata(chip);
+}
+
+static int cdns_ttc_pwm_round_waveform_tohw(struct pwm_chip *chip,
+					    struct pwm_device *pwm,
+					    const struct pwm_waveform *wf,
+					    void *_wfhw)
+{
+	struct cdns_ttc_pwm *priv = to_cdns_ttc_pwm(chip);
+	u64 period_cycles, duty_cycles, offset_cycles;
+	struct cdns_ttc_pwm_wfhw *wfhw = _wfhw;
+	unsigned long rate = priv->sd->rate;
+	unsigned int shift;
+
+	*wfhw = (struct cdns_ttc_pwm_wfhw){ };
+
+	if (!wf->period_length_ns)
+		return 0;
+
+	wfhw->enabled = true;
+
+	period_cycles = mul_u64_u64_div_u64(wf->period_length_ns, rate,
+					    NSEC_PER_SEC);
+	if (!period_cycles) {
+		/* Requested period is shorter than one tick, round up. */
+		wfhw->interval = 1;
+		return 1;
+	}
+
+	/*
+	 * Use the smallest prescaler that makes the period fit into the
+	 * counter. This gives the longest period not exceeding the request
+	 * and the finest duty resolution.
+	 */
+	shift = min_t(unsigned int,
+		      fls64(period_cycles >> priv->sd->timer_width),
+		      TTC_CLK_CNTRL_PSV_MAX + 1);
+	if (shift) {
+		wfhw->use_prescaler = true;
+		wfhw->psv = shift - 1;
+	}
+
+	wfhw->interval = min_t(u64, period_cycles >> shift, priv->max_count);
+
+	duty_cycles = mul_u64_u64_div_u64(wf->duty_length_ns, rate,
+					  NSEC_PER_SEC) >> shift;
+	duty_cycles = min_t(u64, duty_cycles, wfhw->interval);
+
+	offset_cycles = mul_u64_u64_div_u64(wf->duty_offset_ns, rate,
+					    NSEC_PER_SEC) >> shift;
+
+	/*
+	 * The rising edge occurs at the start of the period (WAVE_POL set)
+	 * or at interval - duty_cycles (WAVE_POL cleared). Select the latter
+	 * only if it does not exceed the requested offset.
+	 *
+	 * Use match = 0 for constant outputs to avoid a one-tick pulse
+	 * at the period boundary.
+	 */
+	if (duty_cycles && offset_cycles >= wfhw->interval - duty_cycles) {
+		wfhw->inverted = true;
+		wfhw->match = wfhw->interval - duty_cycles;
+	} else {
+		wfhw->match = duty_cycles;
+	}
+
+	return 0;
+}
+
+static int cdns_ttc_pwm_round_waveform_fromhw(struct pwm_chip *chip,
+					      struct pwm_device *pwm,
+					      const void *_wfhw,
+					      struct pwm_waveform *wf)
+{
+	struct cdns_ttc_pwm *priv = to_cdns_ttc_pwm(chip);
+	const struct cdns_ttc_pwm_wfhw *wfhw = _wfhw;
+	unsigned long rate = priv->sd->rate;
+	u64 period_ticks, match_ticks;
+	unsigned int shift;
+
+	*wf = (struct pwm_waveform){ };
+
+	if (!wfhw->enabled)
+		return 0;
+
+	shift = wfhw->use_prescaler ? wfhw->psv + 1 : 0;
+	period_ticks = (u64)wfhw->interval << shift;
+	match_ticks = (u64)wfhw->match << shift;
+
+	/*
+	 * Round up, so that passing the result to .round_waveform_tohw()
+	 * yields the same register values again.
+	 */
+	wf->period_length_ns = mul_u64_u64_div_u64_roundup(period_ticks,
+							   NSEC_PER_SEC, rate);
+
+	if (wfhw->inverted) {
+		wf->duty_length_ns =
+			mul_u64_u64_div_u64_roundup(period_ticks - match_ticks,
+						    NSEC_PER_SEC, rate);
+
+		/* A constant low output has no rising edge. */
+		if (wfhw->match < wfhw->interval)
+			wf->duty_offset_ns =
+				mul_u64_u64_div_u64_roundup(match_ticks,
+							    NSEC_PER_SEC, rate);
+	} else {
+		wf->duty_length_ns = mul_u64_u64_div_u64_roundup(match_ticks,
+								 NSEC_PER_SEC,
+								 rate);
+	}
+
+	return 0;
+}
+
+static int cdns_ttc_pwm_read_waveform(struct pwm_chip *chip,
+				      struct pwm_device *pwm,
+				      void *_wfhw)
+{
+	struct cdns_ttc_pwm *priv = to_cdns_ttc_pwm(chip);
+	struct cdns_ttc_pwm_wfhw *wfhw = _wfhw;
+	unsigned int hwpwm = pwm->hwpwm;
+	u32 ctrl, clk_ctrl;
+
+	*wfhw = (struct cdns_ttc_pwm_wfhw){ };
+
+	ctrl = ttc_ch_readl(priv->sd, hwpwm, TTC_CNT_CNTRL_OFFSET);
+
+	if (ctrl & (TTC_CNT_CNTRL_DISABLE_MASK | TTC_CNT_CNTRL_WAVE_EN))
+		return 0;
+
+	wfhw->enabled = true;
+	wfhw->inverted = !(ctrl & TTC_CNT_CNTRL_WAVE_POL);
+
+	clk_ctrl = ttc_ch_readl(priv->sd, hwpwm, TTC_CLK_CNTRL_OFFSET);
+	if (clk_ctrl & TTC_CLK_CNTRL_PS_EN) {
+		wfhw->use_prescaler = true;
+		wfhw->psv = FIELD_GET(TTC_CLK_CNTRL_PSV_MASK, clk_ctrl);
+	}
+
+	wfhw->interval = ttc_ch_readl(priv->sd, hwpwm, TTC_INTR_VAL_OFFSET);
+	wfhw->match = ttc_ch_readl(priv->sd, hwpwm, TTC_MATCH_CNT_VAL_OFFSET);
+
+	/* A match value beyond the interval is never reached. */
+	if (wfhw->match > wfhw->interval)
+		wfhw->match = wfhw->interval;
+
+	return 0;
+}
+
+static int cdns_ttc_pwm_write_waveform(struct pwm_chip *chip,
+				       struct pwm_device *pwm,
+				       const void *_wfhw)
+{
+	struct cdns_ttc_pwm *priv = to_cdns_ttc_pwm(chip);
+	const struct cdns_ttc_pwm_wfhw *wfhw = _wfhw;
+	unsigned int hwpwm = pwm->hwpwm;
+	u32 ctrl;
+
+	/* Disable the channel before reconfiguring */
+	ctrl = ttc_ch_readl(priv->sd, hwpwm, TTC_CNT_CNTRL_OFFSET);
+	ctrl |= TTC_CNT_CNTRL_DISABLE_MASK;
+	ttc_ch_writel(priv->sd, hwpwm, TTC_CNT_CNTRL_OFFSET, ctrl);
+
+	if (!wfhw->enabled)
+		return 0;
+
+	/* Set polarity */
+	if (wfhw->inverted)
+		ctrl &= ~TTC_CNT_CNTRL_WAVE_POL;
+	else
+		ctrl |= TTC_CNT_CNTRL_WAVE_POL;
+	ttc_ch_writel(priv->sd, hwpwm, TTC_CNT_CNTRL_OFFSET, ctrl);
+
+	/* Program interval and match registers */
+	ttc_ch_writel(priv->sd, hwpwm, TTC_INTR_VAL_OFFSET, wfhw->interval);
+	ttc_ch_writel(priv->sd, hwpwm, TTC_MATCH_CNT_VAL_OFFSET, wfhw->match);
+
+	/* Configure prescaler */
+	ctrl = ttc_ch_readl(priv->sd, hwpwm, TTC_CLK_CNTRL_OFFSET);
+	if (wfhw->use_prescaler) {
+		ctrl &= ~TTC_CLK_CNTRL_PSV_MASK;
+		ctrl |= FIELD_PREP(TTC_CLK_CNTRL_PSV_MASK, wfhw->psv);
+		ctrl |= TTC_CLK_CNTRL_PS_EN;
+	} else {
+		ctrl &= ~TTC_CLK_CNTRL_PS_EN;
+	}
+	ttc_ch_writel(priv->sd, hwpwm, TTC_CLK_CNTRL_OFFSET, ctrl);
+
+	ctrl = ttc_ch_readl(priv->sd, hwpwm, TTC_CNT_CNTRL_OFFSET);
+	ctrl |= TTC_CNT_CNTRL_INT | TTC_CNT_CNTRL_MATCH | TTC_CNT_CNTRL_RST;
+	ctrl &= ~(TTC_CNT_CNTRL_DISABLE_MASK | TTC_CNT_CNTRL_WAVE_EN);
+	ttc_ch_writel(priv->sd, hwpwm, TTC_CNT_CNTRL_OFFSET, ctrl);
+
+	return 0;
+}
+
+static const struct pwm_ops cdns_ttc_pwm_ops = {
+	.sizeof_wfhw = sizeof(struct cdns_ttc_pwm_wfhw),
+	.round_waveform_tohw = cdns_ttc_pwm_round_waveform_tohw,
+	.round_waveform_fromhw = cdns_ttc_pwm_round_waveform_fromhw,
+	.read_waveform = cdns_ttc_pwm_read_waveform,
+	.write_waveform = cdns_ttc_pwm_write_waveform,
+};
+
+static int cdns_ttc_pwm_probe(struct auxiliary_device *auxdev,
+			      const struct auxiliary_device_id *id)
+{
+	const struct ttc_shared_data *sd = dev_get_platdata(&auxdev->dev);
+	struct device *dev = &auxdev->dev;
+	struct cdns_ttc_pwm *priv;
+	struct pwm_chip *chip;
+	int ret;
+
+	if (!sd)
+		return -EINVAL;
+
+	chip = devm_pwmchip_alloc(dev, TTC_NUM_CHANNELS, sizeof(*priv));
+	if (IS_ERR(chip))
+		return PTR_ERR(chip);
+
+	priv = to_cdns_ttc_pwm(chip);
+	priv->sd = sd;
+	priv->max_count = BIT_ULL(sd->timer_width) - 1;
+
+	ret = devm_clk_rate_exclusive_get(dev, sd->clk);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to lock clock rate\n");
+
+	chip->ops = &cdns_ttc_pwm_ops;
+
+	ret = devm_pwmchip_add(dev, chip);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not register PWM chip\n");
+
+	return 0;
+}
+
+static const struct auxiliary_device_id cdns_ttc_pwm_id_table[] = {
+	{ .name = "timer_cadence_ttc.pwm" },
+	{},
+};
+MODULE_DEVICE_TABLE(auxiliary, cdns_ttc_pwm_id_table);
+
+static struct auxiliary_driver cdns_ttc_pwm_driver = {
+	.name     = "cdns_ttc_pwm",
+	.probe    = cdns_ttc_pwm_probe,
+	.id_table = cdns_ttc_pwm_id_table,
+};
+module_auxiliary_driver(cdns_ttc_pwm_driver);
+
+MODULE_AUTHOR("Mubin Sayyed <mubin.sayyed@amd.com>");
+MODULE_AUTHOR("Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>");
+MODULE_DESCRIPTION("Cadence TTC PWM driver");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/timer-cadence-ttc.h b/include/linux/timer-cadence-ttc.h
index 37ac775d6d50..05b7edd88626 100644
--- a/include/linux/timer-cadence-ttc.h
+++ b/include/linux/timer-cadence-ttc.h
@@ -10,24 +10,64 @@
 #define _LINUX_TIMER_CADENCE_TTC_H
 
 #include <linux/bits.h>
+#include <linux/io.h>
+#include <linux/types.h>
+
+struct clk;
 
 #define TTC_DEFAULT_TIMER_WIDTH		16
 
 /* Per-channel register offset stride */
 #define TTC_CH_OFFSET			0x04
 
+#define TTC_NUM_CHANNELS		3
+
 /* Timer Register Offset Definitions of Timer 1 */
 #define TTC_CLK_CNTRL_OFFSET		0x00 /* Clock Control Reg, RW */
 #define TTC_CNT_CNTRL_OFFSET		0x0C /* Counter Control Reg, RW */
 #define TTC_COUNT_VAL_OFFSET		0x18 /* Counter Value Reg, RO */
 #define TTC_INTR_VAL_OFFSET		0x24 /* Interval Count Reg, RW */
+#define TTC_MATCH_CNT_VAL_OFFSET	0x30 /* Match 1 Count Reg, RW */
 #define TTC_ISR_OFFSET			0x54 /* Interrupt Status Reg, RO */
 #define TTC_IER_OFFSET			0x60 /* Interrupt Enable Reg, RW */
 
 #define TTC_CNT_CNTRL_DISABLE_MASK	BIT(0)
+#define TTC_CNT_CNTRL_INT		BIT(1)
+#define TTC_CNT_CNTRL_MATCH		BIT(3)
+#define TTC_CNT_CNTRL_RST		BIT(4)
+#define TTC_CNT_CNTRL_WAVE_EN		BIT(5)
+#define TTC_CNT_CNTRL_WAVE_POL		BIT(6)
 
+#define TTC_CLK_CNTRL_PS_EN		BIT(0)
 #define TTC_CLK_CNTRL_CSRC_MASK		BIT(5) /* clock source */
 #define TTC_CLK_CNTRL_PSV_MASK		GENMASK(4, 1)
 #define TTC_CLK_CNTRL_PSV_SHIFT		1
+#define TTC_CLK_CNTRL_PSV_MAX		15 /* 4-bit prescaler field */
+
+/**
+ * struct ttc_shared_data - Data passed from parent to auxiliary device
+ * @base:		MMIO base address
+ * @clk:		Input clock
+ * @rate:		Input clock rate in Hz
+ * @timer_width:	Counter width in bits (16 or 32)
+ */
+struct ttc_shared_data {
+	void __iomem		*base;
+	struct clk		*clk;
+	unsigned long		rate;
+	u32			timer_width;
+};
+
+static inline u32 ttc_ch_readl(const struct ttc_shared_data *sd,
+			       unsigned int ch, u32 reg)
+{
+	return readl_relaxed(sd->base + reg + TTC_CH_OFFSET * ch);
+}
+
+static inline void ttc_ch_writel(const struct ttc_shared_data *sd,
+				 unsigned int ch, u32 reg, u32 val)
+{
+	writel_relaxed(val, sd->base + reg + TTC_CH_OFFSET * ch);
+}
 
 #endif /* _LINUX_TIMER_CADENCE_TTC_H */

-- 
2.34.1

