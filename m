Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793553;
	b=1ks+zmUH7wHsLCRRgBrQmFhDN7BdSfRJOWFzA/4mU3oNVU/otmd4jQ9YuLT/UgLDEmhZ
	 mqAy9AjNE1AsJW7ohXgrxfVMh73We2v1fqjQrjI3caDbsM2VIN4mhXOl8LRf0DoFZRKb/
	 /Oofz7b68CKXJitpH3FuarEO65VP9CO+TMZ05J1drtXiE7gl8Z4mNRkaULL40a6vq8kVc
	 byjIdmxpw83gXGxJXfXXYAKxzIBOox8oFfdY5DZvxY8eaeK870IkSE4GMgt9C870ELi0t
	 8cBZhQK29DsSS3qTJLiug60aUzJjP2+IW9+Z1tntotz4ap9nMPDRR46m8vBbayD++jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793553;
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
	bh=guk7ihqySSDXcn7j4ouQT43Xa4DLUChYJVaRnemgwSY=;
	b=jdhKfkGYtWY+1gEL+lftxcLrlUb7vDKPqt5d0yRSOvFTOu7Cgz/xraj9NgyNpj3ayjGr
	 ZLTHTCTAjn0JgA2wvWihLcfCITpWMAMzIJlzjDFumzPtUIc6qTrx8EbPiB/tnqafb1pUT
	 XJV9xPPJoCHIir8oNC3dM9LVOuQ7fh2Z2IeMfBI6EqbfjeipJSzErDmiTcIKpWpAw5HD+
	 9DaZttrQrrkdshHCwL0+l8d5NheQWyxH+2f9y3WI3Lcuq0w0AwOF/2lCuvljjUilKtgNE
	 ramAGAC+PBCXIUnyzWMOjwXtcAoK2UwZfd1bwmCh7J2wjcHsKPvD44I1+xkntfSo/iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ERXj0jdo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.42
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012042.outbound.protection.outlook.com [52.101.43.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E65E606A32F;
	Wed,  9 Dec 2026 05:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E65E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ERXj0jdo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MM1QrxJbhoAkOyP4abYEUjRaGSd+t5Rc8SIsxPlVEDGCOrnupg5U+5du+ZTCO0KRkRn5Aqv74RN1Tf1qmr3jdGo9iCWgRVpenAA+KBpwNWWB/e/+IUvtWO0GP2mLQXGhmmEjIYqFGTkpl5jzZfbTDv2qp462dtIThW5VI0kIIMuGR7lIxmy48YOaNnTIHo1BNNgcBMiNoNPVwsF0vaA8LPl5tZrCVatQg/a8pN0cLkSlhn/gnFIbao45FuMBcvP29eLJXhUgBGCx+4+2MSGVaMRVeHtgLshQ69vYWYZHMjru+BxOz8X8cnaFpBdOUTTtCGXZ0jB6mRz4QctuShVpGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=guk7ihqySSDXcn7j4ouQT43Xa4DLUChYJVaRnemgwSY=;
 b=O6FTuKxQ5JBDJSzOcQw5NP0QonzCVYfBfon10/7NMmQ3GOuycksPq8xSUH04AtrSuH40JEECYbXOcZgGSRWrHF0J5YtfWDuITCFzaW7DddOBHytGUtNrrLfJuWRf4P16WonLGKbnA9Ui5yC00asPtvLL1KoP61+JZ/xuBKZ78yvGhmy8z+Tio1n/YU2HB47YHz5/1uoo4LUXTThdOeuX8coFDHKabbVuJM97py/LWF2XE/ItTX7Bt+Z/2tk0+/Uf3MG/c0K9DMNo+e0oghHJ/d3LnN3C6t0riV2Or9YYfIaru1Hr24ig1L7E036UZ6k8i88eTDLztzwsbIR5amRgtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=guk7ihqySSDXcn7j4ouQT43Xa4DLUChYJVaRnemgwSY=;
 b=ERXj0jdoqaWzVK33hVtIdxSrUJwEthOVzXeC4AwGBYey0rZnpDwhNGO1ro/ocxBnboiAKEvi9yFH3/YzOHNEGNuh5XM9paMDx5+cbRAXy5pc0jAmp3bD0YHdyV9pOI3ENxFrg1lAIT2cqEu701caJOyMthuUpwPxWy4R3SBG6m0=
Received: from BY3PR05CA0015.namprd05.prod.outlook.com (2603:10b6:a03:254::20)
 by PH7PR12MB6935.namprd12.prod.outlook.com (2603:10b6:510:1b9::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:19:07 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:a03:254:cafe::41) by BY3PR05CA0015.outlook.office365.com
 (2603:10b6:a03:254::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:19:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037B4.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:19:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:19:06 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:19:06 -0600
Received: from xhdappanad40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 23:19:03 -0600
From: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
Date: Wed, 9 Dec 2026 10:48:45 +0530
Subject: [PATCH v2 5/5] clocksource: timer-cadence-ttc: Add PWM
 auxiliary-device support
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
Message-ID: <20261209-cadence-ttc-pwm-v2-5-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
In-Reply-To: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
To: <michal.simek@amd.com>, <daniel.lezcano@kernel.org>,
	<ukleinek@kernel.org>, <tglx@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <linux-kernel@vger.kernel.org>,
	<meherthanmaiee.vanukuri@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793529; l=6189;
 i=meherthanmaiee.vanukuri@amd.com; s=20261007; h=from:subject:message-id;
 bh=ZWALC0XtLXPRClrKOPxFxmvEx1WaXXnGdgJkQLw12Dw=;
 b=xETUIvffkXOHQipFDGLtgvndCjdQKRnuTmYlIg3LMMJHmk4npUINc09T0YyJSk2Q5X4TVjvV2
 zCFq7M7BUwVCdBaFSx/64l0hX3P+PZbp7OaTEwlZzr1wWBunqSQxbd3
X-Developer-Key: i=meherthanmaiee.vanukuri@amd.com; a=ed25519;
 pk=m/+ON8/+ewj5VLb55p7J9gAopkLKj2mp7iobBZdhi0Y=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|PH7PR12MB6935:EE_
X-MS-Office365-Filtering-Correlation-Id: cc997d31-b472-4509-49f8-08df55b3f318
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261026121527099003|261021121427099003|261028144727099003|261022075727099003|261102123227099003|261022113327099003|261026140227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	eZr5tK0s29jWqyI0yr79PIhaZYRSFn1tAxuHIetnlsEbK9aLhm02F3HEPN/h0KUs9KdEjJgxknA8p5qLG3ni0sYx99a7rNRBTdJGBvLhTqYCixgQEsFXucxW5UupuAcacpwG22nj5nggJBzI92tl1hWhSaw6VHh9t5roQB+7FtIbzw8blt9pYvdRQrLlRHYC+PWkHL6sH5WRHlcT1MqDkHfrWf2iMlaGMiSCdGFN6sjfXomi3qrkZCGUyO6xDKhU3Sc69YsOX0L68MqLEqqIAkqSyiSKBpJnK34h19UjAW3OFQ/Eyey+RP4bsVc27q51EuFg5m5BuMsMgSKHEBnPsoF7UyOIg1DzmSV60sfNOMiLVgAi7OXcbTcRFeoWcR9fErC2FQliG7BFyT5IpuBlg8ebvmdIrLRrJGh6GtGImFjCQFACAkhK6JEgalCZzIV0gX8jOGma2dJ5qmI7WCorP4QI8n7fIJPX6VkzOe0zcu740STZIbu/hkFcg8wA2/att5W2QKCNpegLYmIgzVRJWtuL6Xlbo+tDX1wAC5pZ25nHEBq8XWpsyLkirCY7F0i+TBWtMIFoIe4M1vMp92Aj1CpxQZyastS4sZ1J6h17GyOtpAX0zwb3CpKT/G/pIjnew0fKJDh6rD+nHrkEKU2gzoSuQAr8E0HNxkhDJ8VB5fGPHkR4MtE/0OdUPb32gkbdd0WfENX2/lXFl8sDp0y2aQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022075727099003)(261102123227099003)(261022113327099003)(261026140227099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tXxa5DKaVAp3udkzGsTg4w3pgG53MdqFAIw7txTeFtMyg7RBMq64+kKxzdZ3YDHLw+kuwjoRQSLtxYQdsT6YVM1QZntxTUjW4hloQiZJQUdqmlFuzaGvePwNPKSgrCriKJvcTnth7NoUIdsrlzXm0CCJ4LYikf/OmYzCCAcejJRLW2hYGoG3LMh7taje8uG4RBQ5ct90nWzymG2oSPt+LbAxRlc/3z2O8OBOhTlNdNvex7xbBnCFKkwVUsHppmU7SO3HOvA/hKWXSqfpHsViBYTZQbbC1xRAXIgzuLKwNxZNp08VOTBvzjzVCKx45VHK1wkKPe2VlYETiLzpGTJzCcS3sAexyqxLpOj+FPWUS7xrX2SfrGPgGbFUpvEKNBYW/LzgEtO0PkQmNXbNPLbeFjHictYyYKkng/b1x5oo4nc4Bt7cut406Yie/WhprIr/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:19:07.4507
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cc997d31-b472-4509-49f8-08df55b3f318
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6935

When a TTC device tree node contains #pwm-cells, create an
auxiliary-bus child device so the Cadence TTC PWM driver can bind to
that instance instead of using it as a clocksource and clockevent
device.

Propagate the parent device tree node to the auxiliary device so PWM
consumers can be matched through the device tree, and pass the mapped
register base, input clock, clock rate, and timer width to the child
driver through shared TTC data.

PWM support is limited to TTC instances whose channels use the shared
internal/reference clock. Reject instances configured to use the
alternate external clock source, which would require per-channel clock
source selection and rate handling.

Select AUXILIARY_BUS in Kconfig for the auxiliary-bus device creation.

Signed-off-by: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
---
 drivers/clocksource/Kconfig             |   5 ++
 drivers/clocksource/timer-cadence-ttc.c | 127 ++++++++++++++++++++++++++++++++
 include/linux/timer-cadence-ttc.h       |   1 +
 3 files changed, 133 insertions(+)

diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index d9c76dd443f8..098cc40f68b0 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -201,9 +201,14 @@ config NPCM7XX_TIMER
 config CADENCE_TTC_TIMER
 	bool "Cadence TTC timer driver" if COMPILE_TEST
 	depends on COMMON_CLK
+	select AUXILIARY_BUS
 	help
 	  Enables support for the Cadence TTC driver.
 
+	  When a TTC device-tree node contains #pwm-cells, this
+	  driver creates an auxiliary-bus device that is bound by
+	  the Cadence TTC PWM driver.
+
 config ASM9260_TIMER
 	bool "ASM9260 timer driver" if COMPILE_TEST
 	select CLKSRC_MMIO
diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 5efcedd70af7..65a3c58cd361 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -7,6 +7,8 @@
  * based on arch/mips/kernel/time.c timer driver
  */
 
+#include <linux/atomic.h>
+#include <linux/auxiliary_bus.h>
 #include <linux/clk.h>
 #include <linux/clockchips.h>
 #include <linux/clocksource.h>
@@ -476,6 +478,124 @@ static int ttc_init_common(struct platform_device *pdev,
 	return 0;
 }
 
+#if IS_ENABLED(CONFIG_PWM_CADENCE)
+
+/* Auxiliary-bus device wrapper */
+struct ttc_auxdev {
+	struct auxiliary_device adev;
+	struct ttc_shared_data sd;
+};
+
+static void ttc_auxdev_release(struct device *dev)
+{
+	struct auxiliary_device *adev = to_auxiliary_dev(dev);
+	struct ttc_auxdev *ta = container_of(adev, struct ttc_auxdev, adev);
+
+	of_node_put(dev->of_node);
+	kfree(ta);
+}
+
+static atomic_t ttc_auxdev_id;
+
+static void ttc_auxdev_teardown(void *data)
+{
+	struct auxiliary_device *adev = data;
+
+	auxiliary_device_delete(adev);
+	auxiliary_device_uninit(adev);
+}
+
+static int ttc_create_aux(struct device *parent, const char *name,
+			  const struct ttc_shared_data *sd)
+{
+	struct ttc_auxdev *ta;
+	int ret;
+
+	ta = kzalloc_obj(*ta);
+	if (!ta)
+		return -ENOMEM;
+
+	ta->sd = *sd;
+	ta->adev.name = name;
+	ta->adev.id = atomic_fetch_inc(&ttc_auxdev_id);
+	ta->adev.dev.parent = parent;
+	ta->adev.dev.release = ttc_auxdev_release;
+	ta->adev.dev.platform_data = &ta->sd;
+	device_set_of_node_from_dev(&ta->adev.dev, parent);
+
+	ret = auxiliary_device_init(&ta->adev);
+	if (ret) {
+		of_node_put(ta->adev.dev.of_node);
+		kfree(ta);
+		return ret;
+	}
+
+	ret = auxiliary_device_add(&ta->adev);
+	if (ret) {
+		auxiliary_device_uninit(&ta->adev);
+		return ret;
+	}
+
+	return devm_add_action_or_reset(parent, ttc_auxdev_teardown,
+					&ta->adev);
+}
+
+static int ttc_probe_auxbus(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct ttc_shared_data sd;
+	struct clk *clk;
+	int i, ret;
+	u32 val;
+
+	ret = ttc_init_common(pdev, &sd.base, &sd.timer_width);
+	if (ret)
+		return ret;
+
+	if (sd.timer_width == 0 || sd.timer_width > TTC_MAX_TIMER_WIDTH)
+		return dev_err_probe(dev, -EINVAL,
+				     "invalid timer-width value\n");
+
+	/*
+	 * PWM support is limited to the shared internal/reference clock on
+	 * all channels. Supporting the alternate external clock source
+	 * would require per-channel clock and rate handling.
+	 */
+	for (i = 0; i < TTC_NUM_CHANNELS; i++) {
+		val = ttc_ch_readl(&sd, i, TTC_CLK_CNTRL_OFFSET);
+		if (val & TTC_CLK_CNTRL_CSRC_MASK)
+			return dev_err_probe(dev, -EINVAL,
+					     "external clock source not supported for PWM\n");
+	}
+
+	clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to get timer input clock\n");
+
+	sd.clk = clk;
+	sd.rate = clk_get_rate(clk);
+	if (!sd.rate)
+		return dev_err_probe(dev, -EINVAL,
+				     "failed to get clock rate\n");
+
+	ret = ttc_create_aux(dev, "pwm", &sd);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to create PWM aux device\n");
+
+	return 0;
+}
+#else
+static inline int ttc_probe_auxbus(struct platform_device *pdev)
+{
+	dev_warn(&pdev->dev,
+		 "TTC configured for PWM, but PWM support is disabled\n");
+
+	return 0;
+}
+#endif
+
 static int ttc_timer_probe(struct platform_device *pdev)
 {
 	struct device_node *timer = pdev->dev.of_node;
@@ -486,6 +606,13 @@ static int ttc_timer_probe(struct platform_device *pdev)
 	u32 timer_width;
 	int clksel, ret;
 
+	/*
+	 * If #pwm-cells is present, this TTC is used for PWM.
+	 * Create an auxiliary-bus child device for the PWM driver.
+	 */
+	if (device_property_present(&pdev->dev, "#pwm-cells"))
+		return ttc_probe_auxbus(pdev);
+
 	if (initialized)
 		return 0;
 
diff --git a/include/linux/timer-cadence-ttc.h b/include/linux/timer-cadence-ttc.h
index 05b7edd88626..58cc7db72693 100644
--- a/include/linux/timer-cadence-ttc.h
+++ b/include/linux/timer-cadence-ttc.h
@@ -16,6 +16,7 @@
 struct clk;
 
 #define TTC_DEFAULT_TIMER_WIDTH		16
+#define TTC_MAX_TIMER_WIDTH		32
 
 /* Per-channel register offset stride */
 #define TTC_CH_OFFSET			0x04

-- 
2.34.1

