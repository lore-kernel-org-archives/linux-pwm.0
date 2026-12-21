Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876272;
	b=2Om4YOqpFU2LFt+wusjkI5xizvibeeddQep5i2Ok8IVTDdJCFNbxdkBXPAgbF4fvUkF0
	 VJRIxefHYqs4y3ZZsic6LTEn6b6qdtN6urgcCkGI82zByk58u54t9eQ8kccmbqNrDRVif
	 cvxOXIzXLihgX0+tMnvDW68jBU3KWF8gPxL7qPXtg9hSkWEhAtpdw9B1jQrqCPAP6oN6m
	 v0fSfckPYtEeFS7C0KPJfxsZlRjvFp5z72DsA9+kQz9MSb1iAaW2BoYOQcHHY1/bD+PV5
	 892fMlnKVz78rpf+pOj8B7m2ixGZ6XhVaanhIrB9Ee345KrpKeogoOz/D3olfxGxDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t1RDPMDf0KZTvn9UHPP1xaplZmXHTLDhg18sJ/VNmcY=;
	b=qS0OCu2MWzEW3u2IMOknLwwClMBGYf0nDwQXSLYXZ7WmFMnLWQkkskeEj75rhY++PF3E
	 iVRrAdizjmzw8nvwwI1CSB+yELMexSJIInYS+x+JvCF3Hn4GZEcHGY5QVFzcDWAYz6bj5
	 UxNzr7tyqDPHavtFYw0smB+dcN78OCkHahghhHKQdcvp5kSRnrL3+zaLsWTWOeSN4aqmo
	 eJHTStCS7FMSytF1w6N++PUAX0pCy99XKkaNq950V1MXYuBxlBNkIOd/sm38jNMMnHY1Q
	 U9XN2T4dD1Cunp+ZG5N8wQso2Uls5qK1FDUIxY7nDiz699MdNAOlyMvb6A2A0i+Vvyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVxX6KaL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c32hvkmZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A52606AF6D
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A52606AF6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVxX6KaL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c32hvkmZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFRBRP1570098
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t1RDPMDf0KZTvn9UHPP1xaplZmXHTLDhg18sJ/VNmcY=; b=gVxX6KaLoQqs+nQw
	93yJOr+/rCGhh1PNEck6kEWDEcaZJwucPqjKs7k4h7G6nt4raWfOr0J+Rft1K0tA
	UBd/s19KFelY0lME2k7RnQ9xWZx31M1h/+KYnp9ymXGroAC9VYpBkqipT+hQTXLA
	ABII9Rg9cb3vF1Wly0aOyPWc4K6qevKp5srANg9FcpMIrKf5hGJ4gyfcea3+oKJ2
	Bz0apLJZZ0/1IuWQe2PC5vVJkB/0I1rIHEZFcS1KmAiqvIoQhvlZNz8w/YxiS42t
	NRbnh0In11NpgzxJ/xEv5lMRkuiE+cHR6HfqSMGYnm/Jm5b0x3Ew6EdTm0qNpVji
	9AXX/w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rjc80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:31 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so330505ad.1
        for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876271; x=1798481071; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t1RDPMDf0KZTvn9UHPP1xaplZmXHTLDhg18sJ/VNmcY=;
        b=c32hvkmZo3iizHkvU9o7wNHcXdvICPSKuSq4Kl7/vn+O0gAIM+kugcWZpwCwa4vCv5
         7yzgu2Rf23phc5KlYer/ca/a7D2JpNWiRTJEAl8+U53u8dMGZUVdXHbL9tD52gg/IlJe
         tjA8k7ciP2XUK1UcBf60aLM55lXb0H/JGInzIvAHxCjKjJLtxWp3F5/ZUHHDRWa8vCwm
         TH/VEYyINkkkUVupgAWYlTlukKPBFUQGOTrGFTCBgyBxwY8x6oaSLy4K7anQk+6cqOaM
         TGHE0dB7Ud15OO9ZU2NzmThjY9JoBFte7AEqagYw1h3x05PTmBrD5BGneXvVKutVKhwo
         Gykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876271; x=1798481071;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t1RDPMDf0KZTvn9UHPP1xaplZmXHTLDhg18sJ/VNmcY=;
        b=gwPkVL8FSzYu+DBGE05qK62RXMDJ0ef0UWK6Z/QzatTdQJ0/nYs5wrXy4jRJb21GbC
         uamU/FcEye0Fg+FpZGzY7MOcZS2bV51uObXwarPvyhPx0MNU9eXl5DyFQJfv38wre57N
         HUKKNfvBABDTuKGGErOsSJkzVzuPFJTphU5c3j6B4DqILnM0KcaxbeWHOYTuvQ7XuEhx
         Qu+vB3/pIVfRa+agVxvLTpkxjwTg3B+ngO3nV2Y8uax87rLRiQaW+lD+7IhdJxG8md0Y
         A4ftaMlQQj2Bmftu2P4hL2XmCxFoosub5eHp3OYEe+aRXi8n4xkHfnjEJAJoFMzH+QgH
         m5Gw==
X-Forwarded-Encrypted: i=1; AL+hErEpEiJNXlvGqpan3pGbDHp2HGeYTg0gLudEUvbHvE3q22JnNugHYLEJ7TIz0gaur0yOzqFaE9azr3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxgFWABw1R1ersm+5oh+aVgpFu15NgoZ+mQ8xFFlhXyMW+Fyfu
	R3Ponos9H1YtXAIdNdSJPp6aBqy1QoWts5Y6ISYUOix7Nk44HRAHP6Gal3OZIqSSwp3OeOKPk3F
	Tw4PGUsyJjy/zeCLVRZGGFHZDEoKx6AFkC4wZEmUoJVW3zY2VJdBkHdIsZ5ceMNU=
X-Gm-Gg: AZFdTZf7m5Yu4CAX8AZYP13lxZ14aINwyWeZP3hIi98sy/4fYQXszDfeQ5nldkmLXa5
	1Eky+yLWYSFdIQQawh35lLDw0wj4pL8FpeJVL2pEcml2D5V7rUYNRY8VpfSqpHr8zthGWSvxt58
	QVV6/QcgsIbENMWXt69plqlO5AKRZD4y8SIf/BzZRJoEGZ+4lj9QfxH/R1hR1noqQCn50lcZaTf
	FldG9QTtds0El2/YXqBg4Jl19EtruOzOK3oJP4Tp5FvWH5n21XaTg/92BS9kk5zZ57u28fIsLCe
	l7pNrcNVHtXsT8MWxkyuReAo80EmZ19zCbvkQVxHk/ZxFTOsML1JQfad0Iarhsjo4QnMHdTDCns
	5WgmBtmIz7ZrHYN/vTXKjTu+MxIRNxAPH/x51lQrmScPnSbI5qT9viQ3gQch+qR9IKbWLmM5iID
	apy9xhTrUy
X-Received: by 2002:a17:903:41c8:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f58ccb4ecdmr60129635ad.23.1797876270532;
        Mon, 21 Dec 2026 10:04:30 -0800 (PST)
X-Received: by 2002:a17:903:41c8:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f58ccb4ecdmr60129355ad.23.1797876269894;
        Mon, 21 Dec 2026 10:04:29 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:29 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:12 +0530
Subject: [PATCH v2 2/4] pwm: qcom: Add support for Shikra PWM controller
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
Message-Id: <20261221-pwm_qcom_shikra-v2-2-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX+oXVOqW5xiAj
 cpmT+DXAHtLaKbgdvsFFI5azQ464L7PzY6uThJqyw+/lIs87Ui+uDRpGxvn5paveQenpfqg79vR
 90j0I4s3VmRuPlUwmCMWIsjYYMTPENdN/DTzH29Zn+LwI2tgmBPlOF9i9lywxqZaLCEmJeli9Zb
 AyucouDd8vfkHWieQBXJ/rEbiLDH8XW5btrecBO/tsfQ0oLlFl3jsUGmSz8cucVrykY9jWx0/ei
 sjbOcsyi1fYstio0SNJ8Q5zo9RlQ/Z1zj4SGwdn94B1/gmPUPC2pfe3E6Mn1ZLX7rKC5W/HnQ4z
 Vn9fAE9QX1zvgCDOSrKA0v2nT0cpOdoBFw4/iEk6eHrklqHKIIPeyA1Rg35HxAkKBhxVi0Gl4N+
 yGNrYuuA6SX3fkJ4Xzbt9joui83XjWuZE/VRG1jBXluhtf+coBabIx/kCA4rCIq9ipfqqr0ihy4
 Jb4btdaDMvgLISrDVWw==
X-Proofpoint-GUID: gYgl6sKZCE6Pf9yT2zbuegDlFaZqpY4W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXzlwtinAdzrlm
 oUb5J/UfGYrngEgzmAQB8NGxeVWuN62/+FsQG00SSOiXUlgc6MJB+VzNV74qMEIAYqeev/vxZ9T
 tHqodzaw9ynlK22urejFA2B5gpdduDk=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b296a2f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=st7G0Xfr3qg1GZYSwYcA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: gYgl6sKZCE6Pf9yT2zbuegDlFaZqpY4W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Add support for the PWM controller found on Qualcomm Shikra SoCs
using the PWM waveform API.

The controller provides ten independent PWM channels, each with
dedicated registers for configuring the period, duty cycle and
polarity, along with a shared register for output enable control.

The hardware uses a shared core clock to generate PWM waveforms,
with the period configurable from 2 to 65536 clock cycles. Manage
the AHB and core clocks based on channel enable state.

Since the hardware lacks a frame reset register, the period can
only be programmed once per PWM request. Reject subsequent period
changes until the channel is freed and its configuration reset.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pwm/Kconfig    |  13 ++
 drivers/pwm/Makefile   |   1 +
 drivers/pwm/pwm-qcom.c | 541 +++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 555 insertions(+)

diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 27c8a82b2687450c55b7112f2ad6e3d763fef660..3ae2d0cc654d73ba344547149fe57cbf3b2ba0aa 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -566,6 +566,19 @@ config PWM_PXA
 	  To compile this driver as a module, choose M here: the module
 	  will be called pwm-pxa.
 
+config PWM_QCOM
+	tristate "Qualcomm PWM support"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on COMMON_CLK && HAS_IOMEM && OF
+	select REGMAP_MMIO
+	help
+	  PWM framework driver for the PWM block found on Qualcomm SoCs,
+	  which supports multiple PWM frames. Each frame can be
+	  configured independently of the others.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called pwm-qcom.
+
 config PWM_RASPBERRYPI_POE
 	tristate "Raspberry Pi Firmware PoE Hat PWM support"
 	# Make sure not 'y' when RASPBERRYPI_FIRMWARE is 'm'. This can only
diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
index 7e2c34cc4f6a955b04edcdd08721264d0d477f2e..a7e0095b573448cb643b19f4da2e6f02ada4bc39 100644
--- a/drivers/pwm/Makefile
+++ b/drivers/pwm/Makefile
@@ -50,6 +50,7 @@ obj-$(CONFIG_PWM_NTXEC)		+= pwm-ntxec.o
 obj-$(CONFIG_PWM_OMAP_DMTIMER)	+= pwm-omap-dmtimer.o
 obj-$(CONFIG_PWM_PCA9685)	+= pwm-pca9685.o
 obj-$(CONFIG_PWM_PXA)		+= pwm-pxa.o
+obj-$(CONFIG_PWM_QCOM)		+= pwm-qcom.o
 obj-$(CONFIG_PWM_RASPBERRYPI_POE)	+= pwm-raspberrypi-poe.o
 obj-$(CONFIG_PWM_RENESAS_RCAR)	+= pwm-rcar.o
 obj-$(CONFIG_PWM_RENESAS_RZG2L_GPT)	+= pwm-rzg2l-gpt.o
diff --git a/drivers/pwm/pwm-qcom.c b/drivers/pwm/pwm-qcom.c
new file mode 100644
index 0000000000000000000000000000000000000000..8f527e4cc9798b6a5406b606bcb23be844c871fd
--- /dev/null
+++ b/drivers/pwm/pwm-qcom.c
@@ -0,0 +1,541 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Limitations:
+ * - The controller has a shared output-enable register (TOPCTL0) and up to
+ *   ten frames, each with its own register block and its own period, duty
+ *   cycle and polarity configuration.
+ * - Period and duty cycle are counted in cycles of the shared core clock. The
+ *   period is 2 to 65536 cycles and the duty cycle is at most one cycle less
+ *   than the period.
+ * - Changes to the period and duty cycle are latched into the hardware by
+ *   writing the UPDATE register.
+ * - The frame reset register is not implemented, so the period of a frame can
+ *   only be set once until the PWM is freed again.
+ * - A waveform with an offset is only supported if the active phase extends to
+ *   the end of the period, which is configured as inversed polarity.
+ * - The AHB and core clocks are kept enabled while an output is enabled.
+ * - All outputs are disabled at probe time.
+ */
+
+#include <linux/bitops.h>
+#include <linux/clk.h>
+#include <linux/err.h>
+#include <linux/ioport.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pwm.h>
+#include <linux/regmap.h>
+
+/* Shared registers */
+#define QCOM_PWM_TOPCTL0			0x0
+
+#define QCOM_PWM_FRAME_STRIDE			0x1000
+
+/* Offsets within each frame */
+#define QCOM_PWM_CTL0				0x0
+#define QCOM_PWM_CTL0_POLARITY			BIT(0)
+#define QCOM_PWM_CTL0_ROLLOVER_CNT		BIT(4)
+#define QCOM_PWM_CTL1				0x4
+#define QCOM_PWM_CTL2				0x8
+#define QCOM_PWM_CYC_CFG			0xc
+#define QCOM_PWM_UPDATE				0x10
+#define QCOM_PWM_UPDATE_FRAME_UPDATE		BIT(0)
+
+/* All per-frame 16-bit value fields (CYC_CFG, CTL1, CTL2). */
+#define QCOM_PWM_VAL_MASK			GENMASK(15, 0)
+
+#define QCOM_PWM_NUM_FRAMES			10
+
+/*
+ * struct qcom_pwm_frames - Information regarding per PWM frame
+ * @cycles: period (in core clock cycles) last programmed, valid if @freq_set.
+ * @is_enabled: whether the output is enabled, in which case the clocks are
+ *	held by this frame.
+ * @freq_set: whether the period has been programmed since the frame was
+ *	requested. It cannot be changed afterwards.
+ */
+struct qcom_pwm_frames {
+	u32 cycles;
+	bool is_enabled;
+	bool freq_set;
+};
+
+/*
+ * struct qcom_pwm_chip - Information regarding per PWM block
+ * @regmap: regmap covering the shared control and all PWM frames.
+ * @frames: structure for all frames of each PWM block.
+ * @ahb: AHB clock providing access to the PDM block.
+ * @core: shared clock providing the PWM frame rate.
+ */
+struct qcom_pwm_chip {
+	struct regmap *regmap;
+	struct qcom_pwm_frames *frames;
+	struct clk *ahb;
+	struct clk *core;
+};
+
+/*
+ * struct qcom_pwm_waveform - hardware representation of a waveform
+ * @cycles: period in core clock cycles, in [2, 65536]. 0 means disabled.
+ * @duty_cycles: value for QCOM_PWM_CTL1, in [0, @cycles - 1]. With normal
+ *	polarity this is the high time, with inversed polarity the low time.
+ * @inversed: value for the polarity bit.
+ */
+struct qcom_pwm_waveform {
+	u32 cycles;
+	u32 duty_cycles;
+	bool inversed;
+};
+
+static inline struct qcom_pwm_chip *qcom_pwm_from_chip(struct pwm_chip *chip)
+{
+	return pwmchip_get_drvdata(chip);
+}
+
+static unsigned int qcom_pwm_frame_offset(unsigned int channel)
+{
+	/* Frame 0 follows the shared control block. */
+	return (channel + 1) * QCOM_PWM_FRAME_STRIDE;
+}
+
+static int qcom_pwm_clks_enable(struct qcom_pwm_chip *qpwm)
+{
+	int ret;
+
+	ret = clk_prepare_enable(qpwm->ahb);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(qpwm->core);
+	if (ret)
+		clk_disable_unprepare(qpwm->ahb);
+
+	return ret;
+}
+
+static void qcom_pwm_clks_disable(struct qcom_pwm_chip *qpwm)
+{
+	clk_disable_unprepare(qpwm->core);
+	clk_disable_unprepare(qpwm->ahb);
+}
+
+static u64 qcom_pwm_cycles_to_ns(u32 cycles, unsigned long rate)
+{
+	return DIV_ROUND_UP_ULL((u64)cycles * NSEC_PER_SEC, rate);
+}
+
+static void qcom_pwm_hw_to_wf(const struct qcom_pwm_waveform *wfhw,
+			      unsigned long rate, struct pwm_waveform *wf)
+{
+	u64 period, duty;
+
+	if (!wfhw->cycles) {
+		*wf = (struct pwm_waveform){ };
+		return;
+	}
+
+	period = qcom_pwm_cycles_to_ns(wfhw->cycles, rate);
+	duty = qcom_pwm_cycles_to_ns(wfhw->duty_cycles, rate);
+
+	wf->period_length_ns = period;
+	if (wfhw->inversed) {
+		wf->duty_length_ns = period - duty;
+		wf->duty_offset_ns = duty;
+	} else {
+		wf->duty_length_ns = duty;
+		wf->duty_offset_ns = 0;
+	}
+}
+
+static int qcom_pwm_round_waveform_tohw(struct pwm_chip *chip,
+					struct pwm_device *pwm,
+					const struct pwm_waveform *wf,
+					void *_wfhw)
+{
+	struct qcom_pwm_chip *qpwm = qcom_pwm_from_chip(chip);
+	struct qcom_pwm_waveform *wfhw = _wfhw;
+	struct pwm_waveform wf_rounded;
+	unsigned long rate;
+	u64 cycles, duty;
+	int ret = 0;
+
+	if (!wf->period_length_ns) {
+		*wfhw = (struct qcom_pwm_waveform){ };
+		return 0;
+	}
+
+	rate = clk_get_rate(qpwm->core);
+	if (!rate)
+		return -EINVAL;
+
+	/*
+	 * Number of core clock cycles in one period, rounded down. QCOM_PWM_CYC_CFG
+	 * holds (cycles - 1) in 16 bits, so cycles is limited to [2, 65536].
+	 */
+	cycles = mul_u64_u64_div_u64(wf->period_length_ns, rate, NSEC_PER_SEC);
+	cycles = min_t(u64, cycles, QCOM_PWM_VAL_MASK + 1);
+	if (cycles < 2) {
+		/* Period too short, use the shortest possible one. */
+		cycles = 2;
+		ret = 1;
+	}
+
+	wfhw->cycles = cycles;
+
+	/*
+	 * The hardware only knows the polarity bit, a duty cycle that starts
+	 * after an offset is only representable if it extends to the end of the
+	 * period (inversed polarity). Other offsets are rounded down to 0.
+	 */
+	if (wf->duty_offset_ns &&
+	    wf->duty_length_ns + wf->duty_offset_ns >= wf->period_length_ns) {
+		wfhw->inversed = true;
+		duty = wf->duty_offset_ns;
+	} else {
+		wfhw->inversed = false;
+		duty = wf->duty_length_ns;
+	}
+
+	/*
+	 * QCOM_PWM_CTL1 has to be smaller than the period, so a duty cycle of 100%
+	 * (or 0% with inversed polarity) is limited to cycles - 1.
+	 */
+	duty = mul_u64_u64_div_u64(duty, rate, NSEC_PER_SEC);
+	wfhw->duty_cycles = min_t(u64, duty, cycles - 1);
+
+	/* Report if anything was rounded up or can't be represented. */
+	qcom_pwm_hw_to_wf(wfhw, rate, &wf_rounded);
+	if (wf_rounded.period_length_ns > wf->period_length_ns ||
+	    wf_rounded.duty_length_ns > wf->duty_length_ns ||
+	    wf_rounded.duty_offset_ns > wf->duty_offset_ns)
+		ret = 1;
+
+	return ret;
+}
+
+static int qcom_pwm_round_waveform_fromhw(struct pwm_chip *chip,
+					  struct pwm_device *pwm,
+					  const void *wfhw, struct pwm_waveform *wf)
+{
+	struct qcom_pwm_chip *qpwm = qcom_pwm_from_chip(chip);
+	unsigned long rate = clk_get_rate(qpwm->core);
+
+	if (!rate)
+		return -EINVAL;
+
+	qcom_pwm_hw_to_wf(wfhw, rate, wf);
+
+	return 0;
+}
+
+static int qcom_pwm_read_waveform(struct pwm_chip *chip,
+				  struct pwm_device *pwm, void *_wfhw)
+{
+	struct qcom_pwm_chip *qpwm = qcom_pwm_from_chip(chip);
+	struct qcom_pwm_frames *frame = &qpwm->frames[pwm->hwpwm];
+	unsigned int offset = qcom_pwm_frame_offset(pwm->hwpwm);
+	struct qcom_pwm_waveform *wfhw = _wfhw;
+	u32 ctl0, ctl1, cyc_cfg;
+	int ret;
+
+	/* The clocks are only held, and the registers accessible, if enabled. */
+	if (!frame->is_enabled) {
+		*wfhw = (struct qcom_pwm_waveform){ };
+		return 0;
+	}
+
+	ret = regmap_read(qpwm->regmap, offset + QCOM_PWM_CTL0, &ctl0);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(qpwm->regmap, offset + QCOM_PWM_CTL1, &ctl1);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(qpwm->regmap, offset + QCOM_PWM_CYC_CFG, &cyc_cfg);
+	if (ret)
+		return ret;
+
+	wfhw->cycles = (cyc_cfg & QCOM_PWM_VAL_MASK) + 1;
+	wfhw->duty_cycles = min(ctl1 & QCOM_PWM_VAL_MASK, wfhw->cycles - 1);
+	wfhw->inversed = ctl0 & QCOM_PWM_CTL0_POLARITY;
+
+	return 0;
+}
+
+static int qcom_pwm_frame_config(struct qcom_pwm_chip *qpwm, unsigned int channel,
+				 const struct qcom_pwm_waveform *wfhw)
+{
+	struct qcom_pwm_frames *frame = &qpwm->frames[channel];
+	unsigned int offset = qcom_pwm_frame_offset(channel);
+	struct regmap *regmap = qpwm->regmap;
+	int ret;
+
+	if (!frame->freq_set) {
+		ret = regmap_update_bits(regmap, offset + QCOM_PWM_CYC_CFG,
+					 QCOM_PWM_VAL_MASK, wfhw->cycles - 1);
+		if (ret)
+			return ret;
+
+		frame->cycles = wfhw->cycles;
+		frame->freq_set = true;
+	}
+
+	ret = regmap_assign_bits(regmap, offset + QCOM_PWM_CTL0,
+				 QCOM_PWM_CTL0_POLARITY, wfhw->inversed);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, offset + QCOM_PWM_CTL2, QCOM_PWM_VAL_MASK, 0);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, offset + QCOM_PWM_CTL1,
+				 QCOM_PWM_VAL_MASK, wfhw->duty_cycles);
+	if (ret)
+		return ret;
+
+	return regmap_set_bits(regmap, offset + QCOM_PWM_UPDATE,
+			       QCOM_PWM_UPDATE_FRAME_UPDATE);
+}
+
+static int qcom_pwm_frame_disable(struct qcom_pwm_chip *qpwm, unsigned int channel)
+{
+	struct qcom_pwm_frames *frame = &qpwm->frames[channel];
+	int ret;
+
+	ret = regmap_clear_bits(qpwm->regmap, QCOM_PWM_TOPCTL0, BIT(channel));
+	if (ret)
+		return ret;
+
+	frame->is_enabled = false;
+	qcom_pwm_clks_disable(qpwm);
+
+	return 0;
+}
+
+static int qcom_pwm_write_waveform(struct pwm_chip *chip,
+				   struct pwm_device *pwm, const void *_wfhw)
+{
+	struct qcom_pwm_chip *qpwm = qcom_pwm_from_chip(chip);
+	struct qcom_pwm_frames *frame = &qpwm->frames[pwm->hwpwm];
+	const struct qcom_pwm_waveform *wfhw = _wfhw;
+	bool was_enabled = frame->is_enabled;
+	int ret;
+
+	if (!wfhw->cycles) {
+		if (was_enabled)
+			return qcom_pwm_frame_disable(qpwm, pwm->hwpwm);
+
+		return 0;
+	}
+
+	/* The period of a frame can only be programmed once. */
+	if (frame->freq_set && wfhw->cycles != frame->cycles)
+		return -EINVAL;
+
+	/* The clocks are held for as long as the output is enabled. */
+	if (!was_enabled) {
+		ret = qcom_pwm_clks_enable(qpwm);
+		if (ret)
+			return ret;
+	}
+
+	ret = qcom_pwm_frame_config(qpwm, pwm->hwpwm, wfhw);
+	if (ret)
+		goto err_clks;
+
+	if (!was_enabled) {
+		ret = regmap_set_bits(qpwm->regmap, QCOM_PWM_TOPCTL0, BIT(pwm->hwpwm));
+		if (ret)
+			goto err_clks;
+
+		frame->is_enabled = true;
+	}
+
+	return 0;
+
+err_clks:
+	if (!was_enabled)
+		qcom_pwm_clks_disable(qpwm);
+
+	return ret;
+}
+
+/*
+ * Reset the software state and the frame's own registers (the same
+ * QCOM_PWM_CTL0/QCOM_PWM_CTL1/QCOM_PWM_CYC_CFG registers qcom_pwm_read_waveform()
+ * reads back) to their power-on defaults, and disable an active PWM frame.
+ */
+static void qcom_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
+{
+	struct qcom_pwm_chip *qpwm = qcom_pwm_from_chip(chip);
+	struct qcom_pwm_frames *frame = &qpwm->frames[pwm->hwpwm];
+	unsigned int offset = qcom_pwm_frame_offset(pwm->hwpwm);
+	struct regmap *regmap = qpwm->regmap;
+	int ret;
+
+	if (frame->is_enabled) {
+		ret = qcom_pwm_frame_disable(qpwm, pwm->hwpwm);
+		if (ret) {
+			dev_err(pwmchip_parent(chip),
+				"Failed to disable PWM on free\n");
+			return;
+		}
+	}
+
+	ret = qcom_pwm_clks_enable(qpwm);
+	if (ret) {
+		dev_err(pwmchip_parent(chip),
+			"Failed to enable clocks on free\n");
+		return;
+	}
+
+	ret = regmap_update_bits(regmap, offset + QCOM_PWM_CTL0,
+				 QCOM_PWM_CTL0_POLARITY | QCOM_PWM_CTL0_ROLLOVER_CNT, 0);
+	if (ret)
+		goto out;
+
+	ret = regmap_update_bits(regmap, offset + QCOM_PWM_CTL1, QCOM_PWM_VAL_MASK, 0);
+	if (ret)
+		goto out;
+
+	ret = regmap_update_bits(regmap, offset + QCOM_PWM_CTL2, QCOM_PWM_VAL_MASK, 0);
+	if (ret)
+		goto out;
+
+	ret = regmap_update_bits(regmap, offset + QCOM_PWM_CYC_CFG, QCOM_PWM_VAL_MASK, 0);
+	if (ret)
+		goto out;
+
+	ret = regmap_update_bits(regmap, offset + QCOM_PWM_UPDATE,
+				 QCOM_PWM_UPDATE_FRAME_UPDATE,
+				 QCOM_PWM_UPDATE_FRAME_UPDATE);
+	if (ret)
+		goto out;
+
+	frame->freq_set = false;
+	frame->cycles = 0;
+out:
+	qcom_pwm_clks_disable(qpwm);
+
+	if (ret)
+		dev_err(pwmchip_parent(chip),
+			"Failed to reset PWM registers on free\n");
+}
+
+static const struct pwm_ops qcom_pwm_ops = {
+	.free = qcom_pwm_free,
+	.sizeof_wfhw = sizeof(struct qcom_pwm_waveform),
+	.round_waveform_tohw = qcom_pwm_round_waveform_tohw,
+	.round_waveform_fromhw = qcom_pwm_round_waveform_fromhw,
+	.read_waveform = qcom_pwm_read_waveform,
+	.write_waveform = qcom_pwm_write_waveform,
+};
+
+static const struct regmap_config qcom_pwm_regmap_config = {
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.fast_io = true,
+};
+
+static int qcom_pwm_parse_dt(struct platform_device *pdev,
+			     struct pwm_chip *chip,
+			     struct qcom_pwm_chip *qpwm)
+{
+	struct device *dev = pwmchip_parent(chip);
+	unsigned int last_reg = qcom_pwm_frame_offset(QCOM_PWM_NUM_FRAMES - 1) +
+				QCOM_PWM_UPDATE;
+	struct resource *res;
+	void __iomem *base;
+	int ret;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res || resource_size(res) < last_reg + sizeof(u32))
+		return dev_err_probe(dev, -EINVAL, "Incomplete PWM register range\n");
+
+	base = devm_ioremap_resource(dev, res);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	qpwm->regmap = devm_regmap_init_mmio(dev, base, &qcom_pwm_regmap_config);
+	if (IS_ERR(qpwm->regmap))
+		return dev_err_probe(dev, PTR_ERR(qpwm->regmap),
+				"Failed to initialise regmap\n");
+
+	qpwm->ahb = devm_clk_get(dev, "ahb");
+	if (IS_ERR(qpwm->ahb))
+		return dev_err_probe(dev, PTR_ERR(qpwm->ahb),
+				"Failed to get ahb clock\n");
+
+	qpwm->core = devm_clk_get(dev, "core");
+	if (IS_ERR(qpwm->core))
+		return dev_err_probe(dev, PTR_ERR(qpwm->core),
+				"Failed to get core clock\n");
+
+	qpwm->frames = devm_kzalloc_objs(dev, *qpwm->frames, QCOM_PWM_NUM_FRAMES);
+	if (!qpwm->frames)
+		return -ENOMEM;
+
+	/* The hardware requires all PWM outputs to be disabled at probe. */
+	ret = qcom_pwm_clks_enable(qpwm);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(qpwm->regmap, QCOM_PWM_TOPCTL0,
+				 GENMASK(QCOM_PWM_NUM_FRAMES - 1, 0), 0);
+
+	qcom_pwm_clks_disable(qpwm);
+
+	return ret;
+}
+
+static const struct of_device_id qcom_pwm_of_match[] = {
+	{ .compatible = "qcom,shikra-pwm" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_pwm_of_match);
+
+static int qcom_pwm_probe(struct platform_device *pdev)
+{
+	struct pwm_chip *chip;
+	struct qcom_pwm_chip *qpwm;
+	int rc;
+
+	chip = devm_pwmchip_alloc(&pdev->dev, QCOM_PWM_NUM_FRAMES, sizeof(*qpwm));
+	if (IS_ERR(chip))
+		return PTR_ERR(chip);
+
+	qpwm = qcom_pwm_from_chip(chip);
+
+	chip->ops = &qcom_pwm_ops;
+
+	rc = qcom_pwm_parse_dt(pdev, chip, qpwm);
+	if (rc)
+		return rc;
+
+	rc = devm_pwmchip_add(&pdev->dev, chip);
+	if (rc)
+		return rc;
+
+	return 0;
+}
+
+static struct platform_driver qcom_pwm_driver = {
+	.driver = {
+		.name = "qcom-pwm",
+		.of_match_table = qcom_pwm_of_match,
+	},
+	.probe = qcom_pwm_probe,
+};
+
+module_platform_driver(qcom_pwm_driver);
+
+MODULE_DESCRIPTION("Qualcomm PWM driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1

