Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793547;
	b=Rwqsk+qImxgpvkRxoGmTtJW8rsV778sUjUKljn//S6XtEePBDahtrIrtGVLMxu2Mw7QQ
	 UrqEeaUkY7G4lHgI6nNQK57SM5TPT13j1I85ehiP6gYkfHNlTSVkoWulJPBfALH78N1EP
	 zgfRgs7ir+EnZDqOCc+TGcYssVQ+ep5bJAr4z5aChZufj/YbiMJePWJRXuF52uM+wedzQ
	 ad1xFUgMCTVb1YBAqwh4GMZOQYsEAixyxubTr2usfp59DmBFZv1nD9QY+zcDf82Ftzxgq
	 DKFhgQuwLnOyANIfFN/i1zUc1ux1rwBzEAlJzQA6563AJ9cgK29KWCNtA/CHqoo5W2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793547;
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
	bh=FKh8F/5Nu4wPGKItlJKNIey6gxHXaoO65Al0tXIUx38=;
	b=kaS6b5ecN8o3A0s/10ctBIU6ccx1FvycTxlwOrU2Mv9bOfxyA3CUzu/cfl1GJ2dvcOUJ
	 vifFti13vCAMxOpymd/9/tJn09j9asaAEXTKCjmcTY11nfMTGxjdwOjnWAf0xHbGg5SV/
	 PyevmwPYew+Ct7J4fRV6druTRGHiT00/dd90BnYpunrz/RlRPy1zOuZ0HG2sXRp6qaoqE
	 9iBN8mTtQ2X0Jp4aEuIYJDAts7ejXKFm9H0hJHfgIPwOW4buA1jRiBqnSh1iAk3mhlp5J
	 W/nAwFQDxby5VJwuVq5DH4el1Rtw6pMlpiZdgKATLdkyOm/w7RZMFq3Aka5/epdfyng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hNEfb71O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.69
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010069.outbound.protection.outlook.com [52.101.46.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CF2606A31D;
	Wed,  9 Dec 2026 05:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hNEfb71O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jxCD23ie1NxHr8nstCVFWb+aaEvVtHRQJgfl70bFgWUfV9NuhnvH8d8O1K1+GKTfdnUdCYmAmzzY88NiCpeKsJKFwM+dbajDoOezOqm3FnEFCLi65OO17vdM7PGD3mc/UzuG9y6Zlt1MycyRLCE5JJVgmQiZmZGKmMuACT5n0IDYiXYxA77ODCAvQ72XOECb8id41JwblFRHYp5pH2vEVpFDXP6frlmyUfJms0rGfgZ0bNJtenEqpmKGPqRgfxZSJ65xmFKhdkZSX0BFMIErsPKdA9lGEfWkeu7OfMik2qs/Y38NS8DLK8llwvp/q1VjgLJFMDli8javv+tBCMr0BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKh8F/5Nu4wPGKItlJKNIey6gxHXaoO65Al0tXIUx38=;
 b=x0uYH/ZCb8GtrR50ZUXWaxo8R4Le0bY2WxubRAXzAJ5wZCCVoDZo5/n6hUzUxJTRj75e5hl3UrDo/aSoRLgmZBvJm4ewRpAGKFhHMV7WhatK2inL5qZchFTGIpCYP8XnKHkqKrURIlhlxgbrb+pyfXjql5cLexCgPQ61+e7k1x5DeeqtTZso2jIH46AVvSwJdgpqWaLOziqi8ftJnrdX9FB/WynuFYBmgegrZDOWwSEVuAnipHgfWFFhzYqzY38urADupsKVY5W3srunyhV//uPLIzWxPUl5TTBJt0VVeqgCALG65EHmyGrggw2MPKdS8YcMMcq1zZTT+yfy3IIoXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FKh8F/5Nu4wPGKItlJKNIey6gxHXaoO65Al0tXIUx38=;
 b=hNEfb71OgfRpXwmcLX4nu9ma4iOM2tmnBEgDDWq+UpL/uuxneaXhXhLd5Emn0tsTc9JLOeH+J7UDE6ZiaO+KwScNthcQutBVvh3x3NXElSUwQjExYAxBc68tBC1RQuBcObfteDnltmWCpeXJGPNzi/+c17ILfo/HDzeO7KT5quQ=
Received: from MW4PR04CA0259.namprd04.prod.outlook.com (2603:10b6:303:88::24)
 by BL3PR12MB6569.namprd12.prod.outlook.com (2603:10b6:208:38c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 05:19:03 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::21) by MW4PR04CA0259.outlook.office365.com
 (2603:10b6:303:88::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:19:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:19:01 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:19:00 -0600
Received: from xhdappanad40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 23:18:58 -0600
From: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
Date: Wed, 9 Dec 2026 10:48:43 +0530
Subject: [PATCH v2 3/5] clocksource: timer-cadence-ttc: Refactor common TTC
 resource setup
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
Message-ID: <20261209-cadence-ttc-pwm-v2-3-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
In-Reply-To: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
To: <michal.simek@amd.com>, <daniel.lezcano@kernel.org>,
	<ukleinek@kernel.org>, <tglx@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <linux-kernel@vger.kernel.org>,
	<meherthanmaiee.vanukuri@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793529; l=4756;
 i=meherthanmaiee.vanukuri@amd.com; s=20261007; h=from:subject:message-id;
 bh=eeLdeoH4XECRp4yFndE6JyN4+RfU/7cO6aSF9pqltzM=;
 b=LxmMcLCMk79FcWO1ZpPeqJc6d/9vZkDzRePD7gz1l/kfPwN8hd5sHPHsxqI8JpS9exXkTcvyq
 y2AHMHNazylBDjV+txAsql/41xAIhI7Q2q90ctUveNgWBoUQV3hZ1JF
X-Developer-Key: i=meherthanmaiee.vanukuri@amd.com; a=ed25519;
 pk=m/+ON8/+ewj5VLb55p7J9gAopkLKj2mp7iobBZdhi0Y=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|BL3PR12MB6569:EE_
X-MS-Office365-Filtering-Correlation-Id: e86a2455-58a1-4397-d3c8-08df55b3efbb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|56012099006|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|22082099003|18002099003|11063799006|10067099003;
X-Microsoft-Antispam-Message-Info:
	q2hhisos/a8wkmp/vNArdvuuUXbL5TSftoafsTm/9oY76bO1wAEBe2DxkLh8vQ9/w0t9IGVPJBY9DZI3lCkx70j9la3e6udmrrtMhyrMj3rriSk8zlSU6zmsd63fSRea78YzROU4wwqSDabYJgK+byRS2DN/BrxGnHjNkCT5hnigEINO3XWplc0HdbsDepC4/7DOOqx7mp7rPe5X1L7imto3bQGC6fBXv3kB5r2m+AXp2SZNBJBr4p0qSjH464xIJ+ixXDv8bEk0MYfklcp7OloeNbpjw3MBQK+dGzjfcPdW0nexZZG4rDKrw1yeTHZ77TOTAxoUunBvvOr8GOtJsHRSq/qp3HmlfgE63kC6yg+N0V05CF63ZhBWSFWW1A2MT8/dBWyw8TCIQwhJdmUbqoS1uYiDiOG/QAk9T7vEgjKOIiNu3XoMYbcT85bn9KpBBljh0r8KXDXGIYrphYc2XlzvCATLPycfQJTFePeTk8fsUInNPolLA1gL8mzokgmTqlbahI3Va7BqiTRUQjjvK3oWUvcsWO87h/I0FOr+edaYs1KtS8ksHLYNm+BY5Lk2AmPDf9qcJwJrQHJ4RU9xyL4aFn7f/NP9KX0YgtkQN+qyNjKHgh1ubD3NocObKTiQgiEP282pz8TY9RpFn5/6Ph8+tjx1XygExJNIl+u+mKKh8QnvsZCAuwSDIuMN+BJ6M69AEdgKYhp00oMxgneKgg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(56012099006)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003)(11063799006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gnAfn0d9ZvYzBne/XkG0BZFYjrpgXF/1JDvEDFMC5JC426zzelIqlUTy3P9BP5nFQuMWbTIl6EWm+5NiMBusPUpMc52jCQjIx/U3Q6JkZ/KmidIVFA1Mu3f+u61PkvO4XUtLyUykIvvfZuXHz5CBw726riqVn6JE41a3A+DPjFwAC7G1DYepgrgtSE61o/N7vDs37LHZXwh8Grj3JIUvvBZqoXID8MFXj7+YY8repHNJ9kBSeVcEiVsq9GIcTk9UDdlMp7Os1nK3nOiKB5loajYW9QsOKH9HTYIGSQrzkfKjM6Dgs3CoSZXJgMAIPX7VmG4+1RUbopeI4VkUi84v4om6xQ8/UdAmXbnKkMPbFhwA23nDXuBDwdo+7b2rH2RkdQQC/tPyQVMelWW18PZCRj8m1riGxAKKlsYxDj/18kL5f2PR0GFhDw8hNe7F+Bid
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:19:01.8116
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e86a2455-58a1-4397-d3c8-08df55b3efbb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6569

Factor the TTC MMIO mapping and timer-width parsing in the timer probe
path into a helper.

As part of the refactor, switch the timer probe path from
devm_of_iomap() to devm_platform_ioremap_resource(). This is safe
because each Cadence TTC device tree node has a dedicated,
non-overlapping MMIO resource.

Also replace the hardcoded default timer width and channel stride with
TTC_DEFAULT_TIMER_WIDTH and TTC_CH_OFFSET, and switch to
device_property_read_u32() when reading timer-width.

This prepares the timer driver for later reuse of the common resource
setup by the PWM auxiliary-device path.

Signed-off-by: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 51 +++++++++++++++++++--------------
 include/linux/timer-cadence-ttc.h       |  5 ++++
 2 files changed, 35 insertions(+), 21 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index aeee95b3d876..5efcedd70af7 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -8,16 +8,16 @@
  */
 
 #include <linux/clk.h>
-#include <linux/interrupt.h>
 #include <linux/clockchips.h>
 #include <linux/clocksource.h>
-#include <linux/of_address.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
 #include <linux/of_irq.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
-#include <linux/slab.h>
+#include <linux/property.h>
 #include <linux/sched_clock.h>
-#include <linux/module.h>
-#include <linux/of_platform.h>
+#include <linux/slab.h>
 #include <linux/timer-cadence-ttc.h>
 
 /*
@@ -463,38 +463,46 @@ static int ttc_setup_clockevent(struct clk *clk,
 	return err;
 }
 
+static int ttc_init_common(struct platform_device *pdev,
+			   void __iomem **base, u32 *timer_width)
+{
+	*base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(*base))
+		return PTR_ERR(*base);
+
+	*timer_width = TTC_DEFAULT_TIMER_WIDTH;
+	device_property_read_u32(&pdev->dev, "timer-width", timer_width);
+
+	return 0;
+}
+
 static int ttc_timer_probe(struct platform_device *pdev)
 {
-	unsigned int irq;
+	struct device_node *timer = pdev->dev.of_node;
 	void __iomem *timer_baseaddr;
 	struct clk *clk_cs, *clk_ce;
 	static int initialized;
+	unsigned int irq;
+	u32 timer_width;
 	int clksel, ret;
-	u32 timer_width = 16;
-	struct device_node *timer = pdev->dev.of_node;
 
 	if (initialized)
 		return 0;
 
+	ret = ttc_init_common(pdev, &timer_baseaddr, &timer_width);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "failed to map timer registers\n");
+
 	/*
-	 * Get the 1st Triple Timer Counter (TTC) block from the device tree
-	 * and use it. Note that the event timer uses the interrupt and it's the
-	 * 2nd TTC hence the irq_of_parse_and_map(,1)
+	 * The clockevent uses the second TTC channel's interrupt.
 	 */
-	timer_baseaddr = devm_of_iomap(&pdev->dev, timer, 0, NULL);
-	if (IS_ERR(timer_baseaddr)) {
-		pr_err("ERROR: invalid timer base address\n");
-		return PTR_ERR(timer_baseaddr);
-	}
-
 	irq = irq_of_parse_and_map(timer, 1);
 	if (irq <= 0) {
 		pr_err("ERROR: invalid interrupt number\n");
 		return -EINVAL;
 	}
 
-	of_property_read_u32(timer, "timer-width", &timer_width);
-
 	clksel = readl_relaxed(timer_baseaddr + TTC_CLK_CNTRL_OFFSET);
 	clksel = !!(clksel & TTC_CLK_CNTRL_CSRC_MASK);
 	clk_cs = of_clk_get(timer, clksel);
@@ -503,7 +511,8 @@ static int ttc_timer_probe(struct platform_device *pdev)
 		return PTR_ERR(clk_cs);
 	}
 
-	clksel = readl_relaxed(timer_baseaddr + 4 + TTC_CLK_CNTRL_OFFSET);
+	clksel = readl_relaxed(timer_baseaddr + TTC_CH_OFFSET +
+			       TTC_CLK_CNTRL_OFFSET);
 	clksel = !!(clksel & TTC_CLK_CNTRL_CSRC_MASK);
 	clk_ce = of_clk_get(timer, clksel);
 	if (IS_ERR(clk_ce)) {
@@ -516,7 +525,7 @@ static int ttc_timer_probe(struct platform_device *pdev)
 	if (ret)
 		goto put_clk_ce;
 
-	ret = ttc_setup_clockevent(clk_ce, timer_baseaddr + 4, irq);
+	ret = ttc_setup_clockevent(clk_ce, timer_baseaddr + TTC_CH_OFFSET, irq);
 	if (ret)
 		goto put_clk_ce;
 
diff --git a/include/linux/timer-cadence-ttc.h b/include/linux/timer-cadence-ttc.h
index 4f2b85e0ff78..37ac775d6d50 100644
--- a/include/linux/timer-cadence-ttc.h
+++ b/include/linux/timer-cadence-ttc.h
@@ -11,6 +11,11 @@
 
 #include <linux/bits.h>
 
+#define TTC_DEFAULT_TIMER_WIDTH		16
+
+/* Per-channel register offset stride */
+#define TTC_CH_OFFSET			0x04
+
 /* Timer Register Offset Definitions of Timer 1 */
 #define TTC_CLK_CNTRL_OFFSET		0x00 /* Clock Control Reg, RW */
 #define TTC_CNT_CNTRL_OFFSET		0x0C /* Counter Control Reg, RW */

-- 
2.34.1

