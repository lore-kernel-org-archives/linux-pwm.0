Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793541;
	b=kHsSX8ylMk5rFTwpL01CWvrdXpEOSgSpNChaxcjjeaMBuuEmfQI/PIeLs9dAM1w/y4BJ
	 OzHIRocVKqKqMMU6HYI0FNt8Nyr4+MGJMgmANhtU2frX9iMG80pmABGq+ucAVFLV3auk/
	 APruOhODfR1Wh0xVcbTRyzy37cmiKJVwjB6oxDNfvjzEVyEYwylkDSZTz4WlZezneUplq
	 jnNdjkmYod42BE27gJrXVC4fyN7AzRtBHd5T1c+75EZ8DGl+N3dSSCqhjwGG9PrStjLjG
	 T1jQcCgYMoF8Om8FYGRqe21V+onawHML3mqxoNdt9pb9O3VuML6XigSNIng5d2ntaIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793541;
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
	bh=qjDUOyfCeG04VvRPAlBztosHf8PIbZwXPZwoOMRybWA=;
	b=5oJ6n/b2F9+snFqNDMG3JuvrzjbOcVwoxFu1Yfz9vb3uq0lNHMYRWd1W/uBuSDRc26ld
	 W0nGgdYY+sLZETATs4JXUisxDjpG8Gw3GCCI5JbR2vOsGJsUKYadAMG+9L3y6Tur3VBqA
	 o4Ko3Cv3ugPfb6nmyfSpjWhXbdHbcq38PM6N9bQHGnstY89pBcMYaY+Pv0A2Kxi048LM7
	 e2bUCUBHrp66V6B92NAboEMEX1J6egjVjCR/80dUwUXtG8v/bpvhSIw/ofKKMGx+qHEye
	 BvAi/7i3gtDETyRIjBrbGg36Whxfx1vDuMHM1PMcNhysrXvD870e67dyvcfPGmvGWZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pojLt1TV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.65
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012065.outbound.protection.outlook.com [40.107.209.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E6A606A33C;
	Wed,  9 Dec 2026 05:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E6A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pojLt1TV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zf7DgnHKN/1Fow/ICskKDS9ndTjDwSsvhQLH9mfSnFXAx3Y7XEzeq9ul2MjZoNu7h5AT9Q4OJCHKBBkICGT95yl0BokhbCnqZUL+Jw+c5Rd2gD6K5ME6j4inf3DdaF2bSwuTjFHLj0p7H/47mGFJOMpC/1u7yIyZeRDFntauvQFL0oH+3eCvjHHDG2VEldxD1jeIVlw1573F1kzgX98GgbolyMdrrGHnfFsaOcIr0bw8P7CcBgmNquHBVHrUZRRKfyRUuOC00sk3evoW+zcXFTyK84cuEMj8QN4lIATDwrZvTMBJPfZVgbEezBiVARJuUU1egB2FZ9oRRzS8cmKkgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qjDUOyfCeG04VvRPAlBztosHf8PIbZwXPZwoOMRybWA=;
 b=BI+mP8k6IV6iU/PF+o4MjjQHgGWIUf0OHJ2TvF16/TFnNFWhLxwWPM6ypcdTDd2BgA5JeiSwzOY9oxPiiBmY7NpGpJE19uUKNjKMGyLG226FlBLHn32jDv7vry8ZoV72yyndvUs9kwN1EBVKRhLOZdyJlHvZVUyd8+v7RECJlH4+nE+2zcuDAq6YX2ZppUkyyFCehhfAyaCAcLZr5Bp/TWYyqGK+vEj1q+OvPyKHAyr69CXCG9Vvq02OlDUUa0wZaogi2wVCPIzLY3+1mPNRwDHFAt+q9SdjlmfIIq5F2J1zgnD6Af5Miwa2E8S+S1T0H+0vI6gxhcr09p0MxUt2zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qjDUOyfCeG04VvRPAlBztosHf8PIbZwXPZwoOMRybWA=;
 b=pojLt1TVbXpay2WohXSJyO+/NLVlFEbEvyKXaQagzixKvM8dhEXpcLaqmMtR67XtF7eFh0ojNqki7Hscsk9xpqcYLSoIJRBRhnYkSgtiuW9MpCNmhOrXl2zcJ6bbWiX4CUsTcph1uoO66/QKPuyYxs51hOBk0xF/cGX4vuPy9Hw=
Received: from PH8P221CA0011.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::26)
 by LV8PR12MB9668.namprd12.prod.outlook.com (2603:10b6:408:295::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:18:57 +0000
Received: from SJ1PEPF000037B8.namprd05.prod.outlook.com
 (2603:10b6:510:2d8:cafe::3b) by PH8P221CA0011.outlook.office365.com
 (2603:10b6:510:2d8::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:18:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037B8.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:18:56 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:18:55 -0600
Received: from xhdappanad40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 23:18:52 -0600
From: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
Date: Wed, 9 Dec 2026 10:48:41 +0530
Subject: [PATCH v2 1/5] clocksource: timer-cadence-ttc: Move register
 definitions to shared header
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
Message-ID: <20261209-cadence-ttc-pwm-v2-1-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
In-Reply-To: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
To: <michal.simek@amd.com>, <daniel.lezcano@kernel.org>,
	<ukleinek@kernel.org>, <tglx@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <linux-kernel@vger.kernel.org>,
	<meherthanmaiee.vanukuri@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793529; l=3663;
 i=meherthanmaiee.vanukuri@amd.com; s=20261007; h=from:subject:message-id;
 bh=ELQML08KwY1xhEmLjIG6zMlOcrq6/pcu3ISZalL0C5E=;
 b=TtzyNpV+n+0TUAf+VwxbGzWioGaD0uQxUQkJg/HhCeeCm47gx/8HFunqlvXscJ6TeRfdFXth9
 qclm6TCtBKzBmc/tkGGDEg4du4oGpeoF5X721fy3OL4QwfgllCJ4sVl
X-Developer-Key: i=meherthanmaiee.vanukuri@amd.com; a=ed25519;
 pk=m/+ON8/+ewj5VLb55p7J9gAopkLKj2mp7iobBZdhi0Y=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B8:EE_|LV8PR12MB9668:EE_
X-MS-Office365-Filtering-Correlation-Id: d58add45-5099-4f88-f3ec-08df55b3ec74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|10067099003|261009220027099003|261009221227099003|261009223027099003|261009221727099003|261009223327099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	q15hyvVkFAzE6QB6V5LuBgPvbyD9LN23fNgVB5gH/HO0d/164zlZmrUu5AcBVp75VHPXYbqlOp5R0nBpt8eM0IzrUlahD+vcg9lCtUdrC7pSQga7M2LeciJRSILFP3EdQDm03kE8PI3gX5L8kkCy1w5IktmOJn46p2ctnHR8p4NBbVUPUFVO8bR5Y37QyXgkGgd9sittUI3qsTz/fT43TPboeJ0sBH1VF61tgBnjqipMsMb3bec/it76Ox+f9/8vAe0Hlb9nptMxBHau8sua34VtmrIHHOGr3lZyTZKnf6ZgoQjGD/C0GJdx96VsOJcDG8dIXiwCS7itXEjyv7/ky7ohwd8/RFqvR//qbrWMoU8evUZcGoBVS+ebQb2/0Q2yv0xwQWLIIX9Gb2vgiGHWAo0khaCFAaDk+cAlFRkQgBcXPJPRH8/sJ+iDr0UMDUmZMeFMwJMSB5ycIiRIf7QFnivkgBNNDky30YC9Fefw412WnnNtC6ljjetdcb5LWs0xflH+mg+QG1CFGFDkvRm4wyMu5UbDD0e4hjA0HbQ84ApCmoi7iVf8JTXQb41WCVxHCNWGojwTLL6mj2Ps0s10HWbGa8OksIiQWYO5LoQxZEvxRT+ocZ8xr1tjyz2ZLlmLf7BPQloGOKNmAktTJqs9sgr0UoZlz2Efyk9QzG4xBSjbjK0HciCIKSIQ2DJZM77JLssD3naABKAtWoe8gKHGWw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003)(261009220027099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009223327099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pEzGGwl6THd8fmWhyQGItuIuAI4CvnB/nv1NQ8QRvMb10NXtzmd5mpAtm1YZ5RR72XrMZ2K3BrWHaB6Regdj5JyB3ZxDdcyTbBdgcJ563oTgS3kBXRx7V7WyTi0MNGqp9yZrkNkRlVQEj0KR6ZQ1zTswzo2jelPeKxfDkQLcxsQ0/5/1uzI95yvZtO8R4gYU6IiVLTYp/miPTv2wmmEXws70cktxbAvtGhqd6Ny2Fc71rp5vXtY3WLjBsCdPW2WEwqwuDHit+qMZxnhQzBu6WtghhBeY33WNVtUb0UG7tJOdKGN+xOIvV8XXHKhrOYLMHobCQdIR2w/fbZ6kMPBhckjK7hhYY9TUl1Oc6kHmg1UtH7JUkvq3xFqG1srJW9Mrug5+2VUXFNk+vcPmGy40OfhOq2WpQD2BG0zF25jHkMcBUMHNSOBc7TqTpJpGyRI3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:18:56.3113
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d58add45-5099-4f88-f3ec-08df55b3ec74
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9668

Move the Cadence TTC register offsets and existing bit-field definitions
from timer-cadence-ttc.c into a new include/linux/timer-cadence-ttc.h
header. While moving them, convert bit-mask definitions to use BIT()
and GENMASK() macros.

The shared header will be reused by subsequent patches adding PWM
support for Cadence TTC.

Signed-off-by: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
---
 MAINTAINERS                             |  1 +
 drivers/clocksource/timer-cadence-ttc.c | 18 +-----------------
 include/linux/timer-cadence-ttc.h       | 28 ++++++++++++++++++++++++++++
 3 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 65e8a4b5c90b..b25ad0c18ffd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3922,6 +3922,7 @@ F:	drivers/edac/synopsys_edac.c
 F:	drivers/i2c/busses/i2c-cadence.c
 F:	drivers/i2c/busses/i2c-xiic.c
 F:	drivers/mmc/host/sdhci-of-arasan.c
+F:	include/linux/timer-cadence-ttc.h
 N:	zynq
 N:	xilinx
 
diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..8be13d344007 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -18,6 +18,7 @@
 #include <linux/sched_clock.h>
 #include <linux/module.h>
 #include <linux/of_platform.h>
+#include <linux/timer-cadence-ttc.h>
 
 /*
  * This driver configures the 2 16/32-bit count-up timers as follows:
@@ -34,23 +35,6 @@
  * obtained from device tree. The pre-scaler of 32 is used.
  */
 
-/*
- * Timer Register Offset Definitions of Timer 1, Increment base address by 4
- * and use same offsets for Timer 2
- */
-#define TTC_CLK_CNTRL_OFFSET		0x00 /* Clock Control Reg, RW */
-#define TTC_CNT_CNTRL_OFFSET		0x0C /* Counter Control Reg, RW */
-#define TTC_COUNT_VAL_OFFSET		0x18 /* Counter Value Reg, RO */
-#define TTC_INTR_VAL_OFFSET		0x24 /* Interval Count Reg, RW */
-#define TTC_ISR_OFFSET		0x54 /* Interrupt Status Reg, RO */
-#define TTC_IER_OFFSET		0x60 /* Interrupt Enable Reg, RW */
-
-#define TTC_CNT_CNTRL_DISABLE_MASK	0x1
-
-#define TTC_CLK_CNTRL_CSRC_MASK		(1 << 5)	/* clock source */
-#define TTC_CLK_CNTRL_PSV_MASK		0x1e
-#define TTC_CLK_CNTRL_PSV_SHIFT		1
-
 /*
  * Setup the timers to use pre-scaling, using a fixed value for now that will
  * work across most input frequency, but it may need to be more dynamic
diff --git a/include/linux/timer-cadence-ttc.h b/include/linux/timer-cadence-ttc.h
new file mode 100644
index 000000000000..4f2b85e0ff78
--- /dev/null
+++ b/include/linux/timer-cadence-ttc.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Shared definitions for the Cadence Triple Timer Counter (TTC).
+ *
+ * Copyright (C) 2011 - 2013, Xilinx, Inc.
+ * Copyright (C) 2026, Advanced Micro Devices, Inc.
+ */
+
+#ifndef _LINUX_TIMER_CADENCE_TTC_H
+#define _LINUX_TIMER_CADENCE_TTC_H
+
+#include <linux/bits.h>
+
+/* Timer Register Offset Definitions of Timer 1 */
+#define TTC_CLK_CNTRL_OFFSET		0x00 /* Clock Control Reg, RW */
+#define TTC_CNT_CNTRL_OFFSET		0x0C /* Counter Control Reg, RW */
+#define TTC_COUNT_VAL_OFFSET		0x18 /* Counter Value Reg, RO */
+#define TTC_INTR_VAL_OFFSET		0x24 /* Interval Count Reg, RW */
+#define TTC_ISR_OFFSET			0x54 /* Interrupt Status Reg, RO */
+#define TTC_IER_OFFSET			0x60 /* Interrupt Enable Reg, RW */
+
+#define TTC_CNT_CNTRL_DISABLE_MASK	BIT(0)
+
+#define TTC_CLK_CNTRL_CSRC_MASK		BIT(5) /* clock source */
+#define TTC_CLK_CNTRL_PSV_MASK		GENMASK(4, 1)
+#define TTC_CLK_CNTRL_PSV_SHIFT		1
+
+#endif /* _LINUX_TIMER_CADENCE_TTC_H */

-- 
2.34.1

