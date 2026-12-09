Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793544;
	b=Xyy4R2xr7b81vUMIMTHnadSau4epvanPGBlBGs8LuILsXN31XkiIDsTiFuHBHhx576da
	 oHd8YZRGBSGMoQD8KHL1M50f91jNeh5ohib/VMbzj34eH8oviwYipVmIh7eWZfWHNzRIB
	 Qi3vNZ9+3movZYcz3U6VaRZ4I9FsSd9UsP8TcIwBCGFwos9itJ2jPEi9tCIYoYhF5I7cQ
	 ir2n/0LKDdpwt9tdwDpaLq8PT1jTTEO4spXzYAGfyBTItTV7VJKjbu7SDZIkPqpi5Tio0
	 g4GoUaXbiNrdn4AIxWzSBtClgI41ISSk5l5PNA45AiRrPmfwT3xo7FDpTZYWHRyN+7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793544;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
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
	bh=PutaU+409zMjc3Y3MxARuwDgmlBSNKq18rw2t1kTIRE=;
	b=c8WPtxc96YId0H7u1FzOaqbducnrkIR1ksmqThScBvx//qwAHUp3X1pNP6D10od96Cdo
	 RobPQ2aPyTS1CaxVQ3oZitOZru6nE7NpQcWnUqyuBkmPDwUgiPigSbVNMvG8VexF4IexC
	 8nkQEOIThrn2bG407f3qhlHdLkxzlhh9LL3wAGT91KjEjBiLRgsCF1tvc+oUOBSYYVTXv
	 T+t7kwQPGpmllr0dogBdIC+uM3u9QX05U3mN+h1qPyt8QXN3MC+3500naTmV1t4jMuDNd
	 QhqcVnihyHJc8SfUrDyRRXGBBZVyG7jRdzkiYQzeeztooILwGKranXRhQYqVTFUeayQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2n1YCXYy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.57
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010057.outbound.protection.outlook.com [52.101.201.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE19606A691;
	Wed,  9 Dec 2026 05:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE19606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2n1YCXYy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dSAGkAss3IGcUpc7MPByYjMG9malZIyD8IeUcbpvF/rYZwYQ1stnl7CNcvUJP3/rfPKX9rcB9isH0DdmEVEZYEj91F/7Fqb9KJv4Edk7XdMkKPrVXB2zkJe5yyHu1C3zvH2Le29SdSjjZpOMhZerc/mWUlHg+UK9XYqYZrgX+DvpAUPBYo+2hmJu2bxrsxvibwKwLV+opDpbiffd8jR4viRtPDf/hsdXERA5X5O/mR8R9J79fNMYKpx2rUo8icivDIALwKW/f9zApYaXbw+Pr6+1ObWJ9ClYp4w/sU30uvy0/IJgah5jDcPrWHphBDAeh8ARKFQfczL5CG1XXt1F1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PutaU+409zMjc3Y3MxARuwDgmlBSNKq18rw2t1kTIRE=;
 b=eT+TZpDJCh7HuP5gxF0W5ho53K3A6mY5vyU6Bk1AEh3gUHkx2OUOlZHayq9uZuhqw0knDglo88zDKWlIQn81uFjJ6+fZsYzDy4cMZqxjBb4ldMcalj0kw4P9RSjukiVlsDXt0HZo5SgshnQrX5D7xRSQg//PEca6tEE3bevy7xLphSD71tCkLcgfzntQ//5gNL1jTlDplrTMVsO9FiAwUUAD4+9N6bJPwiFQQ/L96i+BpRBrKlA0HrWK7KxUVSJbs2Cu5r6Z9tXbiozCqJguEvkDDLx6C8PDlj0nDVKkMprDXyhGFncnJJbKZbvi5EZh9Y93D4SuR24j5DwGfYwGiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PutaU+409zMjc3Y3MxARuwDgmlBSNKq18rw2t1kTIRE=;
 b=2n1YCXYyWIWqHf4aiYO+QeNb4jhVNZKqs2G3HOcAo3XWUgAf5Eht/2Zc3uJKyefb9JqRu+0305aA7jotY7WHWKudvSYz7QOM1dhzQm5NmHBsy7q96zUIND/IwK+pGESfY0H1KDRrQDXQ7VEKGe0/icr2RNWueEhiVUhcPfC801I=
Received: from MW4PR04CA0251.namprd04.prod.outlook.com (2603:10b6:303:88::16)
 by SJ0PR12MB6711.namprd12.prod.outlook.com (2603:10b6:a03:44d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:18:59 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::36) by MW4PR04CA0251.outlook.office365.com
 (2603:10b6:303:88::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:18:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:18:59 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:18:58 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:18:57 -0600
Received: from xhdappanad40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 23:18:55 -0600
From: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
Date: Wed, 9 Dec 2026 10:48:42 +0530
Subject: [PATCH v2 2/5] clocksource: timer-cadence-ttc: Allow deferred
 probing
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
Message-ID: <20261209-cadence-ttc-pwm-v2-2-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
In-Reply-To: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
To: <michal.simek@amd.com>, <daniel.lezcano@kernel.org>,
	<ukleinek@kernel.org>, <tglx@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <linux-kernel@vger.kernel.org>,
	<meherthanmaiee.vanukuri@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793529; l=3392;
 i=meherthanmaiee.vanukuri@amd.com; s=20261007; h=from:subject:message-id;
 bh=OJZ53PGTI36I0XsWJskCjsvb+TPTjdKRgA2sWznkE2k=;
 b=f6bxk27pVs1lQNVAexzfpohqtTeyawczo5MH38l67ZaId+AL1u56bQqqmUpwsBbvXylW+hqLa
 cgq65EH52JnAPsVhMCAu86cEZZcjPuW4VnSSLt9BDWB/Bs2D3espE3n
X-Developer-Key: i=meherthanmaiee.vanukuri@amd.com; a=ed25519;
 pk=m/+ON8/+ewj5VLb55p7J9gAopkLKj2mp7iobBZdhi0Y=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|SJ0PR12MB6711:EE_
X-MS-Office365-Filtering-Correlation-Id: b897a61b-a851-4491-ee08-08df55b3ee35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mBWbimATbzRJfqM38Q3/gX8Yn1qI2sokhUhA2pVTH+g8BzDToyB3Pn14PR2xzHpwLMpahlcJrq/8FhT9x4P/dSMrXuUWFAm2gSWJT/wq+5pX3FNWxu+Ffm/aFoisV8rRWOxc167o/O7xpz8Nq/AszzX6EpLGMRrVkXfLUVLarxjszZCPja0pQQYxGE9PKPwKmrTcnR11C08RI2XJtDMKXlsCaW0o0pBOrWiK1rQzZ3FlETeTG76lK9bloGM/+iIbCFC2qIsCLs6YEmTc6K8RdS+vXAV5p78auBaLPML5QXq9gc7EXR50Fv8mL6w4fC3R5MSDmM0qPKHtC5/CW3HiOjzLdVFCwqYeIWgkcAk+IpmCnWGbRjf6BkW4Ar2kn3rpTuCGpe+8k34yIzmXyg33MIIubIr2FZym/bCkWfhJUaDwW7xrYoC5KNZPWqsTEY9486+5Mfw+3Tx0v6bdtU3DXEpvSyrF6pAAP6lP7fKhC5L8l7Ki6memNin0xSMvgW4oGIU9VbigWsoeTTHbegjaBoYJV+zXNCR8yp20GvqPxiPD0YsWCk+LLlz+ZprUWqfJ/FW5ZH6a/pcg6uoDjPiWt1hPu+c6M4xlKolRvn2smbshtnSULynWxifHWcdaWpAfTUCcZy8TlsZSXyXJAnufiSQjuYaJw0K/RhKVtZXMOdUnUl81KEf8O7C0nLA5ruTgSiXnmrNuVpwSjwy8nOprZQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9iBsgD2A7pbes+sb9MdvCV/m9k1N2QzNRmBh1HR39hCKr3fkKvOfKVPo75frYV8KCIKfILMC3gQWI95Nunz8wZ8Gm7r/LTgV/u+H1TjkBhwC/HoJCI4aTuYzPwxe+SzSwvuywmfvnELHU25XFuIPkaA9MTCoPGfyW8stakEsZfEB0VIVVF5Fixxxg8dC5jwy2HDzRYAgzvVeDJ8obnd+kHaYOvA+hJDHSF1qwT3d/JDWgkmdMJUVcTH3XLKKkd2nvblX8Xvd7c+icdj/iXPKrzaVHvawqiFLba4ApIJa5EkGawjj+E5y4DBuVIkoZDAHPvV6yamEf/l5PlN6k72OLnkevNtRTKlkzUrnux5YTuvoE97Vlj/2eWtRH5pM2ROSoo3oV/a2W4j3rD5SD6/r/gNk57GCMnSgmuzaVJjvhRsFEcRnC68cLsNQ6a8kIfSx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:18:59.2546
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b897a61b-a851-4491-ee08-08df55b3ee35
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6711

The TTC timer probe calls of_clk_get(), which can return -EPROBE_DEFER
when the clock provider is not yet available. The existing
builtin_platform_driver_probe() uses one-shot probing and cannot retry
a deferred probe.

Replace it with builtin_platform_driver() to retain the probe callback
for deferred-probe retries. Remove the __init annotations from
ttc_timer_probe(), ttc_setup_clocksource(), and ttc_setup_clockevent()
so these functions remain available after initialization.

Move the initialized flag assignment to after clocksource and
clockevent registration succeeds so that a retried probe does not see
initialized = true and return early before the timer is configured.

platform_driver_probe() implicitly sets suppress_bind_attrs. Preserve
this restriction explicitly because the driver has no remove callback,
and unbinding could release the register mapping while the clocksource,
clockevent, sched_clock, and IRQ handler still use it.

Signed-off-by: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 8be13d344007..aeee95b3d876 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -312,8 +312,8 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	return NOTIFY_DONE;
 }
 
-static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
-					 u32 timer_width)
+static int ttc_setup_clocksource(struct clk *clk, void __iomem *base,
+				 u32 timer_width)
 {
 	struct ttc_timer_clocksource *ttccs;
 	int err;
@@ -395,8 +395,8 @@ static int ttc_rate_change_clockevent_cb(struct notifier_block *nb,
 	}
 }
 
-static int __init ttc_setup_clockevent(struct clk *clk,
-				       void __iomem *base, u32 irq)
+static int ttc_setup_clockevent(struct clk *clk,
+				void __iomem *base, u32 irq)
 {
 	struct ttc_timer_clockevent *ttcce;
 	int err;
@@ -463,7 +463,7 @@ static int __init ttc_setup_clockevent(struct clk *clk,
 	return err;
 }
 
-static int __init ttc_timer_probe(struct platform_device *pdev)
+static int ttc_timer_probe(struct platform_device *pdev)
 {
 	unsigned int irq;
 	void __iomem *timer_baseaddr;
@@ -476,8 +476,6 @@ static int __init ttc_timer_probe(struct platform_device *pdev)
 	if (initialized)
 		return 0;
 
-	initialized = 1;
-
 	/*
 	 * Get the 1st Triple Timer Counter (TTC) block from the device tree
 	 * and use it. Note that the event timer uses the interrupt and it's the
@@ -522,6 +520,8 @@ static int __init ttc_timer_probe(struct platform_device *pdev)
 	if (ret)
 		goto put_clk_ce;
 
+	initialized = 1;
+
 	pr_info("%pOFn #0 at %p, irq=%d\n", timer, timer_baseaddr, irq);
 
 	return 0;
@@ -541,9 +541,11 @@ static const struct of_device_id ttc_timer_of_match[] = {
 MODULE_DEVICE_TABLE(of, ttc_timer_of_match);
 
 static struct platform_driver ttc_timer_driver = {
+	.probe = ttc_timer_probe,
 	.driver = {
 		.name	= "cdns_ttc_timer",
 		.of_match_table = ttc_timer_of_match,
+		.suppress_bind_attrs = true,
 	},
 };
-builtin_platform_driver_probe(ttc_timer_driver, ttc_timer_probe);
+builtin_platform_driver(ttc_timer_driver);

-- 
2.34.1

