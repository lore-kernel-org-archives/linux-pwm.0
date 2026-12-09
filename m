Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793539;
	b=Jj+RFkb5zcIVKrP+8xZsrF4XjfnbzuutADY/kVTque/H4WWA1gfNSaAgdVxB8R1Fq8hM
	 EC/j7xcpobCfCS/nfdQBwl/ZudB1Q6KKtpkIT+TWzGQsuevOkTFTn8YjZCat6dKmx5JVV
	 9PIla5veWu9BxenfAzxICRiOVWQXYo3Vk0O60FBNgSqTn1gVehG9GbTAE4Ws27EefGcKE
	 EC0oSpuAbxD2p7EkSHkrha/lUzY4OeKuS57L63xbEMeHjlAQrNe1hOifNQ1Grraz/Ff4F
	 KGORJkVFDwQpZpyTGICZ2bwlLfxLKU/+sXIMAMmAl3lR1TrLGuNduYActFcHy43GNAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793539;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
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
	bh=T4c2TdZoLyMkuIIpag7lg53YbiNfK3LCXoTwalvUpQg=;
	b=gcafYxsEARspsOmZDUpcVxb2mYrbsTY9OtZKvLzyKPSTGu8ADPc8SIXOZFAI8V36ELUc
	 GLbNCco9/rCGUIMvtB2WUeoMc8wkV8ZT+KEFvMtTwLRu2PPR6dkp5Sns8MffzyqCLl5kz
	 ky08d9T76Eat9JlqIZe5SEkvNi1nlmE77lNDu7wEfYgFfGHLmkBbzMQUY+x1G7iGETYtv
	 y5p1u6SVWw7u6HWIzL+PXSQ7xOxmcAaEa0M419miKnICXdJtefklKxU2lIgpATY1+1Ou6
	 Fj3GeIOs8Er9LwCgj6FRsVg8RTorm3kOO4Ro7W/lsXj/iimGD6vGvtKAezIOw3uIz0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QUHdWApo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.25
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012025.outbound.protection.outlook.com [52.101.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81732606A32F;
	Wed,  9 Dec 2026 05:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81732606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QUHdWApo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iZIdUUWBUOd1cg5u3ODccLeTFlq3mVwJP1hQsHHJDKxxSHjUA2pcA/sc/wZEwi9BBgKmn+nAmdbbd3PSyKnAcACU9gfgk9qPD32LQE3beh3AiWM7N0558AuMkZ5k4C1RREp135M81o7k7yyTeuRaWMRgHvZ1IdVo55EbqI6NzPhQEJY6cpxyYW/i321msYTEcCNPFFkaE9wFRy1iyg0/NtefXDKRMxWK+5PogY16xtU7VyBqEQnp9Csfm/bqLalEbfsjLzN/YYjANP0ClQtPUrzm9cA/bZk2UE8Qrysx/MCyW7G5z/0E2ecxkpGQ78hh6TS2UfOMrFGEuOUhVYVZbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T4c2TdZoLyMkuIIpag7lg53YbiNfK3LCXoTwalvUpQg=;
 b=GFbt3FVdzS6M+GGAGu/9HJGmY0hwiF56UJ00/XoEvpVpzROUbuY/qsmmRAb+EMsP2w2trEYgavIv3jU1XpsBGSwL/SSe2idzDvr8hdOVMgF4MI/Js/PjjjvmJw5unEjTDczU5akXqZZ1ew6Q1AZIuYq88xaLlBUDdSKWkWWAjuKq7d+nMt3/oC4W4vf0Q6bUD+WDCbHzorh+fKxd8fgE7I5lHEu3nj5uCdU9w2RwQbPwuu1mSqjKUUt6ZVhLFt04vyi5ZJsU2H3aLkhheHLfu9VnVJ2e5sq1EQqXg7C/JXGZ1oBoFGfzC4hyGAib6qRhjk5zuuFb3DYQCIzFpPZjAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T4c2TdZoLyMkuIIpag7lg53YbiNfK3LCXoTwalvUpQg=;
 b=QUHdWApov6HqcCcu7apDSOe6qYjSX/skygP/6t5lHQDMp5LLdhMPy12vOGhJ/hxmE5E/h9ByNE+PxpRIyM9G25+7A361Ph0g9vWNy0F8Xs4IjqF5hbvCnKSvDJbFjJAPpW19exfLkD4FXcuAF+TLbm2bIoA2wWmDsEPC4MxsRjk=
Received: from CH0P221CA0031.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11d::13)
 by IA1PR12MB7520.namprd12.prod.outlook.com (2603:10b6:208:42f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 05:18:53 +0000
Received: from LV8PEPF0000005D.namprd02.prod.outlook.com
 (2603:10b6:610:11d:cafe::1f) by CH0P221CA0031.outlook.office365.com
 (2603:10b6:610:11d::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 05:18:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005D.mail.protection.outlook.com (10.167.245.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:18:53 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:18:52 -0600
Received: from xhdappanad40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 23:18:49 -0600
From: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
Subject: [PATCH v2 0/5] Add PWM support for Cadence TTC
Date: Wed, 9 Dec 2026 10:48:40 +0530
Message-ID: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIALDkGGsC/2WNyw6CMBBFf4XM2jFtIwiu+A/DokwHqQmPtLVqC
 P9uwbhyeZJzz13As7Ps4ZIt4Dhab6cxgTpkQL0eb4zWJAYlVCGFyJG04ZEYQyCcnwMq6qqyPVF
 RFS2k1ey4s6+9eG2+7B/tnSlsmc3orQ+Te++XUW7er37+q0eJAnOlq1yXJv3IWg/mSNMAzbquH
 yP8G8q+AAAA
X-Change-ID: 20261005-cadence-ttc-pwm-2cf98b4c696b
To: <michal.simek@amd.com>, <daniel.lezcano@kernel.org>,
	<ukleinek@kernel.org>, <tglx@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <linux-kernel@vger.kernel.org>,
	<meherthanmaiee.vanukuri@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793529; l=4003;
 i=meherthanmaiee.vanukuri@amd.com; s=20261007; h=from:subject:message-id;
 bh=p9MqQ45zgutN4JzkzFh4eBm7ZnsPJqSrG7QxIcfLXkE=;
 b=96V3DYUj+1s3ZKiUjltiiYyUFsv2IPmVIrnqSsp8IacUWVF14/+8OVA76vGwU6PqiYiop3J3p
 J5OKMOtgDZvCJ6ahFk1GmrmkNNN53A0p0T4gHvB+VR2PjzzAqwlfBKf
X-Developer-Key: i=meherthanmaiee.vanukuri@amd.com; a=ed25519;
 pk=m/+ON8/+ewj5VLb55p7J9gAopkLKj2mp7iobBZdhi0Y=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005D:EE_|IA1PR12MB7520:EE_
X-MS-Office365-Filtering-Correlation-Id: c53a358f-3602-462a-25e3-08df55b3ea93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|56012099006|10067099003|261022113327099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|6133799003|18002099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	z/mx9N62y7AStTzYRYUZpwin287663UjijhJj+LynQzU4udTaepHUvRFy+g8fzcoRsTu5s4pmfUPvhWhrbU8gb9IvDdPeaGH72flWFtbQL6w455QAEmdNCi5O2OJ1uYpO0Q1F0972AdWlj2VzOtZU2esS/Ky7+Xvg1KX96eMZlcQjYnvLJw4F8Nfetel5l6R1wBzSidL53ZXjtgR8OiUKjGmyX1pN2JpSWXCk+zEaiGTCGNyn8/ht7J2coSjvrFeTbKSWV0t9paTE5F5Aa42WGuwk/Urnwbh7GnnIs6ZfBO8zfUCqSdCAAlThlBrw4RxGBh76JkNLaOfWbMNNnRVVchb2ihYFg7niZGfrkxXeHwYcTc15CcZlZrFb6NQDhgkCLTUc6zRPQzLMQsAENJ/VdylJ+9nxn4Rh7Q/VpLcCCHJPRQLl7Q89WvRDRNgTp5lRgd6xrJyqjTLOYmFYJqK2EVryx139ld2sUu4KnCwl18+P5phG0MpsLp79XULtK8HzEY5+hZ4W7PMkB6pyiLYbnjrZ0gYiL4tFMutFUW3GeQGdFB+Y1GTGB4znmK+/CWSFtCrXaPcM67LASjZx5j8f5LbIFjXeuyXMx6P5Y3+Pbsej62L4+B9b7BaJ8agt7UiLFfG31E/xN2K6T+aykw5pZdaGpqcZCEpvyiCGuwkICs=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(56012099006)(10067099003)(261022113327099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(6133799003)(18002099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tPPmoJam97KBtb+VmaWV64H3Tl1MpXGnxp2/GEz+ge+m6RVCxaD6Q6ZR/PsQNcY1/IgyZi3w1LNBdWSC/iE2Vei+F7xZ6SJiWrcrGfbgd6qNVkR7CteO3XS6FVYb2X3jeI79KLyNkDbzjLSxLu78RGCYEXbDfqGxUIVcfAUQsJRkuzkg6/vfR6rQtkDaSMurDUOFSAlMshsA95Lf5xytgAtKqWroV0hVBzpAxcfqHpBT37oK6eDtzvwFs8tEpV+9HACo/zkTZvpzixWKzlTZF+3MyE/Z2rqH/ND3sTD2mmQJCOckJjCdFj+V+GuAH0N0+eEvIVb6Vh34lInY4UdltkObVTk6g25b/z7M76cPEQirhKQqvG1p1iNb6EVODDiiCpPJW1UimUpCzv4DWhK/iR8EUUpa3TB49WuMh2brsbFXkkEzIrbbQYR24rpPJ9Cl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:18:53.2480
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c53a358f-3602-462a-25e3-08df55b3ea93
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7520

The Cadence Triple Timer Counter (TTC) IP found on Xilinx Zynq,
ZynqMP, and Versal SoCs provides three timer channels per instance.
The existing TTC driver supports clocksource and clockevent use.
This series adds support for using a TTC instance as a three-channel
PWM controller, with the interval register defining the period and
the match register determining the waveform transition.

For TTC nodes containing #pwm-cells, the timer driver creates an
auxiliary-bus child device instead of registering the instance as a
clocksource/clockevent device. A separate PWM driver binds to the
child and exposes the three channels through the PWM framework.
This reuses the existing "cdns,ttc" compatible and #pwm-cells
binding. Nodes without #pwm-cells continue to use the timer path.

This reworks the earlier TTC PWM series by Mubin Sayyed [1] and
is submitted as a new series because the driver integration has
been redesigned. The earlier series called PWM probe code directly
from the timer driver under a CONFIG_PWM_CADENCE guard, coupling
the timer and PWM paths inside a single probe flow instead of
using separate device binding. During review of that series, an
auxiliary-bus device was suggested to separate the timer and PWM
drivers. This series implements that approach.

The first three patches prepare the TTC timer driver by moving shared
register definitions into a common header, allowing deferred probing,
and factoring out MMIO mapping and timer-width parsing. The remaining
patches add the PWM driver and timer-side auxiliary-device support.

PWM support is limited to TTC instances whose channels use the
shared internal/reference clock. Instances configured to use an
external channel clock are rejected at probe time.

[1] https://lore.kernel.org/all/20250115113556.2832282-1-mubin.sayyed@amd.com/

Signed-off-by: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
---
Changes in v2:
- Patch 2: Explicitly set suppress_bind_attrs to preserve the existing
  sysfs bind/unbind restriction. Update the commit message accordingly.
- Patch 3: Restore the comment explaining the clockevent IRQ index and
  wrap the clock-control register access for readability.
- Patch 4: Convert the TTC PWM driver from the legacy apply/get_state
  API to the waveform API, including duty-offset rounding, prescaler
  handling, state readback and constant-output cases. Update the 
  documented PWM limitations based on hardware validation and revise 
  the commit message accordingly.
- Patch 5: Warn when #pwm-cells is present but PWM support is disabled.

Link to v1:
https://patch.msgid.link/20261007-cadence-ttc-pwm-v1-0-52a95a8d98b1@amd.com

To: Michal Simek <michal.simek@amd.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
To: Uwe Kleine-König <ukleinek@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-pwm@vger.kernel.org
Cc: git@amd.com

---
Meher Thanmaiee (5):
      clocksource: timer-cadence-ttc: Move register definitions to shared header
      clocksource: timer-cadence-ttc: Allow deferred probing
      clocksource: timer-cadence-ttc: Refactor common TTC resource setup
      pwm: cadence: Add TTC PWM driver
      clocksource: timer-cadence-ttc: Add PWM auxiliary-device support

 MAINTAINERS                             |   2 +
 drivers/clocksource/Kconfig             |   5 +
 drivers/clocksource/timer-cadence-ttc.c | 212 +++++++++++++++++-----
 drivers/pwm/Kconfig                     |  13 ++
 drivers/pwm/Makefile                    |   1 +
 drivers/pwm/pwm-cadence.c               | 308 ++++++++++++++++++++++++++++++++
 include/linux/timer-cadence-ttc.h       |  74 ++++++++
 7 files changed, 570 insertions(+), 45 deletions(-)
---
base-commit: a90ee4305c4a5df72c11b31dacfdc76e00fcf78a
change-id: 20261005-cadence-ttc-pwm-2cf98b4c696b

Best regards,
--  
Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>

