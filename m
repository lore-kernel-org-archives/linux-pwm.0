Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=123.124.195.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191832;
	b=1RoZv9jlHUAaMJGF09uHAeYn7SH/E2gGLgML4Z/3o6eGMgVrMQJL8zXfbnCfUEEEcp34
	 Y7egWPg76mROlLfIjnTDx3FvRkJMfx8FOoj39YarPxxMFaSFh0uS5i0+wedvBlSa3dxLo
	 EBBaKEOQmmDbcl9RfgsLLxzWCO9rGbjPc7uS40Jp1RZvRa3+nQYxgBuaAUJ/chsYVpga9
	 AvuVQbPj742LbNnrPGhUahTdkNsa0qE+0snWga9s6WfFDswrTD/tn+Lrp6eQSjCUI/2JB
	 0bS0a/tBPOhIJT+7OyHAoyFT4PQkDY9TiPSlij5pnAv1N9iNowltt7SLV+fsH2zAsAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191832;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1DUPyHuvz7kAWlK8JgcMmwe/1dVkXOAfG0xht79N/6k=;
	b=loGvD5J65cUfPmmjDXR0BV/EQEPhkrQpinimivNfdhVzCy2/9MzDR6OKuVkhRsiba1Zp
	 JXh62M6f4iS3l3Ptk760tdS3NQ6reoVouC43Kxy1qFNmm3SsFwHwpqK0a39lbLS+qAVpU
	 evqp8xVQLuterW8eQQ2nV6wHS9QNui9dKQXps3+ofjLHyCBwkbzZXltCIxPig3Pl1TuX+
	 rol35vIOz/ebcWqkKOiD8OGcyK14Cm5MLQimP6VZDmdRiWwy6Po0JCWrxuh3Ml5NXD3uQ
	 e565IiSTaZPKxjdt8opvQgozvRHjaVKJyrCsL3BuMBnLK0EvBw+g5Bn00ZccekIXP6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=sEoWiALW;
	arc=none smtp.remote-ip=123.124.195.78
Received: from mail.eswincomputing.com (mail.eswincomputing.com [123.124.195.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C154606A31A;
	Fri, 25 Dec 2026 09:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C154606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=sEoWiALW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=1DUPyHuvz7kAWlK8JgcMmwe/1dVkXOAfG0
	xht79N/6k=; b=sEoWiALWKymGza+Rj9608XoT8281dieL5SQN0SUQu1+pA3jnaF
	fO7C8xvtGz71srzQrzQgEfVcMjlwYfK+SV/DgOGa2bWRBKN1l+N64xSBKa1x+nK0
	d2t5PXC03UHtNFbD2jaW5hZBTopEzISkQSDtVAUzyxp29PxZJDKc9VUbQ=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app2 (Coremail) with SMTP id TQJkCgAHwxzLOi5rkiMGAA--.24683S2;
	Fri, 25 Dec 2026 17:43:41 +0800 (CST)
From: dongxuyang@eswincomputing.com
To: ukleinek@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	ben-linux@fluff.org,
	p.zabel@pengutronix.de,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ben.dooks@codethink.co.uk
Cc: ningyu@eswincomputing.com,
	linmin@eswincomputing.com,
	xuxiang@eswincomputing.com,
	wangguosheng@eswincomputing.com,
	pinkesh.vaghela@einfochips.com,
	dongxuyang@eswincomputing.com
Subject: [PATCH v15 5/8] pwm: dwc: Add 0% and 100% duty cycle support
Date: Fri, 25 Dec 2026 17:43:37 +0800
Message-ID: <20261225094337.369-1-dongxuyang@eswincomputing.com>
X-Mailer: git-send-email 2.55.0.windows.4
In-Reply-To: <20261225094204.281-1-dongxuyang@eswincomputing.com>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:TQJkCgAHwxzLOi5rkiMGAA--.24683S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtF4rAF1DGF48Gry5Gry5XFb_yoW3AFyDpr
	WxtFW5JFZ7tr42ganav3Zavr9I93Z29F4fCF18Cw4Fkayayw17uF17KrykGFWkGr18ur48
	CF45XFy7CF1UtwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBl14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4U
	JVW0owA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwAKzVCY07xG64k0F24lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK6svPMxAIw2
	8IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUbD73PUUUUU==
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

Starting with version 2.11a the DesignWare timers IP provides a "Pulse
Width Modulation with 0% and 100% Duty Cycle" mode: with the
corresponding control register bit set, the length of the low and the
high phase is Load Count * input clock period instead of
(Load Count + 1) * input clock period, so either phase can be empty.

Detect the IP version in the core driver, in a function that the bus
glue has to call once the registers are accessible. For now only the
OF driver calls it; the PCI driver is left unchanged, as it isn't
known whether the IP integrated there provides this mode.

Also mask the timer interrupt: it is of no use for PWM operation and
the driver doesn't install a handler for it.

Suggested-by: Uwe Kleine-König <ukleinek@kernel.org>
Signed-off-by: Xuyang Dong <dongxuyang@eswincomputing.com>
---
 drivers/pwm/pwm-dwc-core.c | 107 ++++++++++++++++++++++++++-----------
 drivers/pwm/pwm-dwc.h      |   5 ++
 2 files changed, 82 insertions(+), 30 deletions(-)

diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
index 9b3a6dcc6dce5..57898d1368333 100644
--- a/drivers/pwm/pwm-dwc-core.c
+++ b/drivers/pwm/pwm-dwc-core.c
@@ -29,10 +29,6 @@ struct dwc_pwm_waveform {
 	u32 ld_cnt2;
 };
 
-/* Both the low and the high phase are between 1 and 2^32 clock ticks long */
-#define DWC_TIM_PHASE_MIN	1ULL
-#define DWC_TIM_PHASE_MAX	BIT_ULL(32)
-
 static u64 dwc_pwm_ns_to_ticks(struct dwc_pwm *dwc, u64 ns)
 {
 	return div_u64(ns, dwc->clk_ns);
@@ -58,6 +54,7 @@ static int dwc_pwm_round_waveform_tohw(struct pwm_chip *chip,
 	struct dwc_pwm *dwc = to_dwc_pwm(chip);
 	struct dwc_pwm_waveform *wfhw = _wfhw;
 	u64 period, duty, high, low;
+	u64 phase_min, phase_max;
 	int ret = 0;
 
 	if (wf->period_length_ns == 0) {
@@ -68,49 +65,74 @@ static int dwc_pwm_round_waveform_tohw(struct pwm_chip *chip,
 		return 0;
 	}
 
+	/*
+	 * The length of the low and the high phase is
+	 *
+	 *	(Load Count + 1) * input clock period
+	 *
+	 * each, so both are between 1 and 2^32 clock ticks long. In the 0%
+	 * and 100% duty cycle mode it's
+	 *
+	 *	Load Count * input clock period
+	 *
+	 * instead, i.e. between 0 and 2^32 - 1 clock ticks.
+	 */
+	if (dwc->has_0n100_mode) {
+		phase_min = 0;
+		phase_max = U32_MAX;
+	} else {
+		phase_min = 1;
+		phase_max = BIT_ULL(32);
+	}
+
 	period = dwc_pwm_ns_to_ticks(dwc, wf->period_length_ns);
 	duty = dwc_pwm_ns_to_ticks(dwc, wf->duty_length_ns);
 
-	if (period < 2 * DWC_TIM_PHASE_MIN) {
+	if (period < max(2 * phase_min, 1)) {
 		/*
 		 * The requested period is too short for the hardware, pick the
 		 * smallest possible one.
 		 */
-		period = 2 * DWC_TIM_PHASE_MIN;
+		period = max(2 * phase_min, 1);
 		ret = 1;
-	} else if (period > 2 * DWC_TIM_PHASE_MAX) {
-		period = 2 * DWC_TIM_PHASE_MAX;
+	} else if (period > 2 * phase_max) {
+		period = 2 * phase_max;
 	}
 
 	/*
 	 * The high phase must leave room for a valid low phase and the other
 	 * way around.
 	 */
-	high = min3(duty, period - DWC_TIM_PHASE_MIN, DWC_TIM_PHASE_MAX);
-	if (high < DWC_TIM_PHASE_MIN ||
-	    period - high > DWC_TIM_PHASE_MAX) {
+	high = min3(duty, period - phase_min, phase_max);
+	if (high < phase_min || period - high > phase_max) {
 		/*
 		 * Pick the shortest high phase that fits into the period
 		 * together with a valid low phase. Note that
-		 * period - DWC_TIM_PHASE_MAX must not be evaluated for a
-		 * period shorter than DWC_TIM_PHASE_MAX as it would wrap
-		 * around.
+		 * period - phase_max must not be evaluated for a period
+		 * shorter than phase_max as it would wrap around.
 		 */
-		if (period > DWC_TIM_PHASE_MAX)
-			high = period - DWC_TIM_PHASE_MAX;
+		if (period > phase_max)
+			high = period - phase_max;
 		else
-			high = DWC_TIM_PHASE_MIN;
+			high = phase_min;
 		ret = 1;
 	}
 	low = period - high;
 
+	/*
+	 * The timer interrupt is of no use for PWM operation and there is no
+	 * handler for it, so keep it masked.
+	 */
 	*wfhw = (struct dwc_pwm_waveform){
 		.ctrl = DWC_TIM_CTRL_EN | DWC_TIM_CTRL_MODE_USER |
-			DWC_TIM_CTRL_PWM,
-		.ld_cnt = low - 1,
-		.ld_cnt2 = high - 1,
+			DWC_TIM_CTRL_INT_MASK | DWC_TIM_CTRL_PWM,
+		.ld_cnt = low - phase_min,
+		.ld_cnt2 = high - phase_min,
 	};
 
+	if (dwc->has_0n100_mode)
+		wfhw->ctrl |= DWC_TIM_CTRL_0N100PWM_EN;
+
 	dev_dbg(&chip->dev, "pwm#%u: %llu/%llu [+%llu] -> CTRL: %08x, LD_CNT: %08x, LD_CNT2: %08x\n",
 		pwm->hwpwm, wf->duty_length_ns, wf->period_length_ns,
 		wf->duty_offset_ns, wfhw->ctrl, wfhw->ld_cnt, wfhw->ld_cnt2);
@@ -135,16 +157,22 @@ static int dwc_pwm_round_waveform_fromhw(struct pwm_chip *chip,
 		return 0;
 	}
 
-	low = (u64)wfhw->ld_cnt + 1;
-
-	/*
-	 * If we're not in PWM, technically the output is a 50-50
-	 * based on the timer load-count only.
-	 */
-	if (wfhw->ctrl & DWC_TIM_CTRL_PWM)
-		high = (u64)wfhw->ld_cnt2 + 1;
-	else
+	if (!(wfhw->ctrl & DWC_TIM_CTRL_PWM)) {
+		/*
+		 * If we're not in PWM, technically the output is a 50-50
+		 * based on the timer load-count only.
+		 */
+		low = (u64)wfhw->ld_cnt + 1;
 		high = low;
+	} else if (wfhw->ctrl & DWC_TIM_CTRL_0N100PWM_EN) {
+		/* Width = Count * input clock period */
+		low = wfhw->ld_cnt;
+		high = wfhw->ld_cnt2;
+	} else {
+		/* Width = (Count + 1) * input clock period */
+		low = (u64)wfhw->ld_cnt + 1;
+		high = (u64)wfhw->ld_cnt2 + 1;
+	}
 
 	/*
 	 * Report the waveform relative to the rising edge, consistent with
@@ -228,7 +256,8 @@ static int dwc_pwm_write_waveform(struct pwm_chip *chip, struct pwm_device *pwm,
 	 * Write Load Count and Load Count 2 registers. Former defines the
 	 * width of low period and latter the width of high period in terms
 	 * multiple of input clock periods:
-	 * Width = ((Count + 1) * input clock period).
+	 * Width = ((Count + 1) * input clock period) or
+	 * Width = (Count * input clock period) in 0% and 100% duty cycle mode.
 	 */
 	dwc_pwm_writel(dwc, wfhw->ld_cnt, DWC_TIM_LD_CNT(pwm->hwpwm));
 	dwc_pwm_writel(dwc, wfhw->ld_cnt2, DWC_TIM_LD_CNT2(pwm->hwpwm));
@@ -260,6 +289,24 @@ static const struct pwm_ops dwc_pwm_ops = {
 	.write_waveform = dwc_pwm_write_waveform,
 };
 
+/**
+ * dwc_pwm_detect_features() - Detect the optional features of the IP
+ * @dwc: the DesignWare PWM controller
+ *
+ * To be called by the bus glue once the registers can be accessed and before
+ * the PWM chip is registered. For now the only detected feature is the
+ * "Pulse Width Modulation with 0% and 100% Duty Cycle" mode, which the IP
+ * provides since version 2.11a.
+ */
+void dwc_pwm_detect_features(struct dwc_pwm *dwc)
+{
+	u32 version;
+
+	version = dwc_pwm_readl(dwc, DWC_TIMERS_COMP_VERSION);
+	dwc->has_0n100_mode = version >= DWC_TIMERS_COMP_VERSION_2_11A;
+}
+EXPORT_SYMBOL_GPL(dwc_pwm_detect_features);
+
 struct pwm_chip *dwc_pwm_alloc(struct device *dev)
 {
 	struct pwm_chip *chip;
diff --git a/drivers/pwm/pwm-dwc.h b/drivers/pwm/pwm-dwc.h
index 1562594e7f85a..0f02b211de6d5 100644
--- a/drivers/pwm/pwm-dwc.h
+++ b/drivers/pwm/pwm-dwc.h
@@ -22,6 +22,8 @@ MODULE_IMPORT_NS("dwc_pwm");
 #define DWC_TIMERS_EOI		0xa4
 #define DWC_TIMERS_RAW_INT_STS	0xa8
 #define DWC_TIMERS_COMP_VERSION	0xac
+/* ASCII encoded, "211*" is 2.11a */
+#define DWC_TIMERS_COMP_VERSION_2_11A	0x3231312a
 
 #define DWC_TIMERS_TOTAL	8
 
@@ -32,6 +34,7 @@ MODULE_IMPORT_NS("dwc_pwm");
 #define DWC_TIM_CTRL_MODE_USER	(1 << 1)
 #define DWC_TIM_CTRL_INT_MASK	BIT(2)
 #define DWC_TIM_CTRL_PWM	BIT(3)
+#define DWC_TIM_CTRL_0N100PWM_EN	BIT(4)
 
 struct dwc_pwm_info {
 	unsigned int nr;
@@ -54,6 +57,7 @@ struct dwc_pwm {
 	void __iomem *base;
 	unsigned int clk_ns;
 	struct dwc_pwm_ctx ctx[DWC_TIMERS_TOTAL];
+	bool has_0n100_mode;
 };
 
 static inline struct dwc_pwm *to_dwc_pwm(struct pwm_chip *chip)
@@ -72,3 +76,4 @@ static inline void dwc_pwm_writel(struct dwc_pwm *dwc, u32 value, u32 offset)
 }
 
 extern struct pwm_chip *dwc_pwm_alloc(struct device *dev);
+void dwc_pwm_detect_features(struct dwc_pwm *dwc);
-- 
2.34.1

