Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=123.124.195.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191818;
	b=XJ+FSiM2P+Fm1hiZsEJVPREP+PgERYHnORoJAsVLY9x6M/JTTRjskaOrC0rzn93Zu98A
	 Ca0u3VYJEPH8KbKLh/hLl6ACXC0rZw066S1T4m9FWlp9h0y9IHHNpnjLhdl4N7wIyPuam
	 HHKaosSARwu6/9LzVnKA+EJY+Dt2LLyeiEYQHpKLaKZJILL/0b6OvuPH2CkT8TvSn74lw
	 KyKfoCKsGEsG+pZXoh/FhFVtClvqwg/4xj8HUAgKnJ/NZU7QX9pli4/AKXj7TSmlB/kns
	 mGADREPm1SQypMnc+xDfWYD4+LFN74Ti3Zj3iimebkEbXru8L8PuQ/QRu67+YsJm2IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191818;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Wya84IR5vjlF/82QkZqap1jcT3BjBt+jfar0N9434ds=;
	b=g4M1x3dTo4KEc8yEI9wQLdaKA7kcOe60OqYUXSNswhWd7InenZpqBPMrT5nROoO5mCbz
	 ysyuHBUhIv3d/QY5a/xnwn5GjI8cWBic9OVrHDbkqcMjxYnuw6UipdobDOAOMVFC0OMZj
	 Q5McWkSEIyW+1/tuHv4WPfmMwpIl030mK1etoEvTzTAtayft86Yp7YWoAFF+8DRCshrPk
	 0laNsqlFhsq7hmbTPy5Cds1PEWIimKjKClq/PDoOuVkivzXC9Zpe0ELj/P0QaAsqZucAp
	 nzXVenBhvs1AmxBe/VXoFaNCT+nAQoPp1RqiUMnHC61YBa2i1tACil6WCRDn+Wbc7Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b="g/wlJOB5";
	arc=none smtp.remote-ip=123.124.195.78
Received: from mail.eswincomputing.com (mail.eswincomputing.com [123.124.195.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3892606A686;
	Fri, 25 Dec 2026 09:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3892606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=g/wlJOB5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=Wya84IR5vjlF/82QkZqap1jcT3BjBt+jfa
	r0N9434ds=; b=g/wlJOB5rpNNBCgIwXBjGG3oM5GvcGGZt3gmYSuCbqzcbpaONy
	uWvDDYqEsaSnYev6dBgMiUvs4J05rA7r+K+66ig91PaW5z08zCW4/oZV26J2av7K
	3CvWK4y4uudOJEEoTFBT6cNg6xJLp5znirssE6vB+KBj7E++K+j7LI+4Y=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app2 (Coremail) with SMTP id TQJkCgBHABq+Oi5rkSMGAA--.2500S2;
	Fri, 25 Dec 2026 17:43:28 +0800 (CST)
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
Subject: [PATCH v15 4/8] pwm: dwc: Convert to waveform callbacks
Date: Fri, 25 Dec 2026 17:43:24 +0800
Message-ID: <20261225094324.352-1-dongxuyang@eswincomputing.com>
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
X-CM-TRANSID:TQJkCgBHABq+Oi5rkSMGAA--.2500S2
X-Coremail-Antispam: 1UD129KBjvJXoW3urWftF13trWrWrW5GFyfZwb_yoWkCw45p3
	yktrWUJr4vy34rK3ZFvFn29rnxCwn0vF4fJry8Gw1fC34aka4IqFn2krykWFZ8K34kur1r
	Gr4rKFy5GF4UtrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBl14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4U
	JVW0owA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwAKzVCY07xG64k0F24lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK6svPMxAIw2
	8IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUbQJ57UUUUU==
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

Implement the waveform callbacks (.round_waveform_tohw(),
.round_waveform_fromhw(), .read_waveform() and .write_waveform())
instead of .apply() and .get_state().

The hardware emits the low phase (Load Count) followed by the high
phase (Load Count 2). As the start of a period is arbitrary, the
driver describes the signal relative to the rising edge
(duty_offset_ns = 0), so both polarities of the legacy state API can
be applied now, while .apply() only accepted inversed polarity. Period
and duty length are rounded down to whole clock ticks.

Suggested-by: Uwe Kleine-König <ukleinek@kernel.org>
Signed-off-by: Xuyang Dong <dongxuyang@eswincomputing.com>
---
 drivers/pwm/pwm-dwc-core.c | 283 +++++++++++++++++++++++++------------
 1 file changed, 192 insertions(+), 91 deletions(-)

diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
index cea1716d13909..9b3a6dcc6dce5 100644
--- a/drivers/pwm/pwm-dwc-core.c
+++ b/drivers/pwm/pwm-dwc-core.c
@@ -12,142 +12,240 @@
 #define DEFAULT_SYMBOL_NAMESPACE "dwc_pwm"
 
 #include <linux/bitops.h>
+#include <linux/err.h>
 #include <linux/export.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
-#include <linux/pci.h>
 #include <linux/pm_runtime.h>
 #include <linux/pwm.h>
 
 #include "pwm-dwc.h"
 
-static void __dwc_pwm_set_enable(struct dwc_pwm *dwc, int pwm, int enabled)
-{
-	u32 reg;
+struct dwc_pwm_waveform {
+	u32 ctrl;
+	u32 ld_cnt;
+	u32 ld_cnt2;
+};
 
-	reg = dwc_pwm_readl(dwc, DWC_TIM_CTRL(pwm));
+/* Both the low and the high phase are between 1 and 2^32 clock ticks long */
+#define DWC_TIM_PHASE_MIN	1ULL
+#define DWC_TIM_PHASE_MAX	BIT_ULL(32)
 
-	if (enabled)
-		reg |= DWC_TIM_CTRL_EN;
-	else
-		reg &= ~DWC_TIM_CTRL_EN;
+static u64 dwc_pwm_ns_to_ticks(struct dwc_pwm *dwc, u64 ns)
+{
+	return div_u64(ns, dwc->clk_ns);
+}
 
-	dwc_pwm_writel(dwc, reg, DWC_TIM_CTRL(pwm));
+static u64 dwc_pwm_ticks_to_ns(struct dwc_pwm *dwc, u64 ticks)
+{
+	return ticks * dwc->clk_ns;
 }
 
-static int __dwc_pwm_configure_timer(struct dwc_pwm *dwc,
-				     struct pwm_device *pwm,
-				     const struct pwm_state *state)
+/*
+ * The hardware emits the low phase first and then the high phase. As the
+ * start of a period is arbitrary, the waveform is described relative to
+ * the rising edge (duty_offset_ns = 0), which makes normal polarity
+ * representable. A requested non-zero duty offset is rounded down to 0;
+ * requests that need an exact offset are rejected by the PWM core.
+ */
+static int dwc_pwm_round_waveform_tohw(struct pwm_chip *chip,
+				       struct pwm_device *pwm,
+				       const struct pwm_waveform *wf,
+				       void *_wfhw)
 {
-	u64 tmp;
-	u32 ctrl;
-	u32 high;
-	u32 low;
+	struct dwc_pwm *dwc = to_dwc_pwm(chip);
+	struct dwc_pwm_waveform *wfhw = _wfhw;
+	u64 period, duty, high, low;
+	int ret = 0;
 
-	/*
-	 * Calculate width of low and high period in terms of input clock
-	 * periods and check are the result within HW limits between 1 and
-	 * 2^32 periods.
-	 */
-	tmp = DIV_ROUND_CLOSEST_ULL(state->duty_cycle, dwc->clk_ns);
-	if (tmp < 1 || tmp > (1ULL << 32))
-		return -ERANGE;
-	low = tmp - 1;
+	if (wf->period_length_ns == 0) {
+		*wfhw = (struct dwc_pwm_waveform){
+			.ctrl = 0,
+		};
 
-	tmp = DIV_ROUND_CLOSEST_ULL(state->period - state->duty_cycle,
-				    dwc->clk_ns);
-	if (tmp < 1 || tmp > (1ULL << 32))
-		return -ERANGE;
-	high = tmp - 1;
+		return 0;
+	}
 
-	/*
-	 * Specification says timer usage flow is to disable timer, then
-	 * program it followed by enable. It also says Load Count is loaded
-	 * into timer after it is enabled - either after a disable or
-	 * a reset. Based on measurements it happens also without disable
-	 * whenever Load Count is updated. But follow the specification.
-	 */
-	__dwc_pwm_set_enable(dwc, pwm->hwpwm, false);
+	period = dwc_pwm_ns_to_ticks(dwc, wf->period_length_ns);
+	duty = dwc_pwm_ns_to_ticks(dwc, wf->duty_length_ns);
+
+	if (period < 2 * DWC_TIM_PHASE_MIN) {
+		/*
+		 * The requested period is too short for the hardware, pick the
+		 * smallest possible one.
+		 */
+		period = 2 * DWC_TIM_PHASE_MIN;
+		ret = 1;
+	} else if (period > 2 * DWC_TIM_PHASE_MAX) {
+		period = 2 * DWC_TIM_PHASE_MAX;
+	}
 
 	/*
-	 * Write Load Count and Load Count 2 registers. Former defines the
-	 * width of low period and latter the width of high period in terms
-	 * multiple of input clock periods:
-	 * Width = ((Count + 1) * input clock period).
+	 * The high phase must leave room for a valid low phase and the other
+	 * way around.
 	 */
-	dwc_pwm_writel(dwc, low, DWC_TIM_LD_CNT(pwm->hwpwm));
-	dwc_pwm_writel(dwc, high, DWC_TIM_LD_CNT2(pwm->hwpwm));
+	high = min3(duty, period - DWC_TIM_PHASE_MIN, DWC_TIM_PHASE_MAX);
+	if (high < DWC_TIM_PHASE_MIN ||
+	    period - high > DWC_TIM_PHASE_MAX) {
+		/*
+		 * Pick the shortest high phase that fits into the period
+		 * together with a valid low phase. Note that
+		 * period - DWC_TIM_PHASE_MAX must not be evaluated for a
+		 * period shorter than DWC_TIM_PHASE_MAX as it would wrap
+		 * around.
+		 */
+		if (period > DWC_TIM_PHASE_MAX)
+			high = period - DWC_TIM_PHASE_MAX;
+		else
+			high = DWC_TIM_PHASE_MIN;
+		ret = 1;
+	}
+	low = period - high;
+
+	*wfhw = (struct dwc_pwm_waveform){
+		.ctrl = DWC_TIM_CTRL_EN | DWC_TIM_CTRL_MODE_USER |
+			DWC_TIM_CTRL_PWM,
+		.ld_cnt = low - 1,
+		.ld_cnt2 = high - 1,
+	};
+
+	dev_dbg(&chip->dev, "pwm#%u: %llu/%llu [+%llu] -> CTRL: %08x, LD_CNT: %08x, LD_CNT2: %08x\n",
+		pwm->hwpwm, wf->duty_length_ns, wf->period_length_ns,
+		wf->duty_offset_ns, wfhw->ctrl, wfhw->ld_cnt, wfhw->ld_cnt2);
+
+	return ret;
+}
+
+static int dwc_pwm_round_waveform_fromhw(struct pwm_chip *chip,
+					 struct pwm_device *pwm,
+					 const void *_wfhw,
+					 struct pwm_waveform *wf)
+{
+	const struct dwc_pwm_waveform *wfhw = _wfhw;
+	struct dwc_pwm *dwc = to_dwc_pwm(chip);
+	u64 high, low;
+
+	if (!(wfhw->ctrl & DWC_TIM_CTRL_EN)) {
+		*wf = (struct pwm_waveform){
+			.period_length_ns = 0,
+		};
+
+		return 0;
+	}
+
+	low = (u64)wfhw->ld_cnt + 1;
 
 	/*
-	 * Set user-defined mode, timer reloads from Load Count registers
-	 * when it counts down to 0.
-	 * Set PWM mode, it makes output to toggle and width of low and high
-	 * periods are set by Load Count registers.
+	 * If we're not in PWM, technically the output is a 50-50
+	 * based on the timer load-count only.
 	 */
-	ctrl = DWC_TIM_CTRL_MODE_USER | DWC_TIM_CTRL_PWM;
-	dwc_pwm_writel(dwc, ctrl, DWC_TIM_CTRL(pwm->hwpwm));
+	if (wfhw->ctrl & DWC_TIM_CTRL_PWM)
+		high = (u64)wfhw->ld_cnt2 + 1;
+	else
+		high = low;
 
 	/*
-	 * Enable timer. Output starts from low period.
+	 * Report the waveform relative to the rising edge, consistent with
+	 * dwc_pwm_round_waveform_tohw().
 	 */
-	__dwc_pwm_set_enable(dwc, pwm->hwpwm, state->enabled);
+	*wf = (struct pwm_waveform){
+		.period_length_ns = dwc_pwm_ticks_to_ns(dwc, low + high),
+		.duty_length_ns = dwc_pwm_ticks_to_ns(dwc, high),
+		.duty_offset_ns = 0,
+	};
 
 	return 0;
 }
 
-static int dwc_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
-			 const struct pwm_state *state)
+static int dwc_pwm_read_waveform(struct pwm_chip *chip, struct pwm_device *pwm,
+				 void *_wfhw)
 {
+	struct dwc_pwm_waveform *wfhw = _wfhw;
 	struct dwc_pwm *dwc = to_dwc_pwm(chip);
+	int ret;
 
-	if (state->polarity != PWM_POLARITY_INVERSED)
-		return -EINVAL;
-
-	if (state->enabled) {
-		if (!pwm->state.enabled)
-			pm_runtime_get_sync(pwmchip_parent(chip));
-		return __dwc_pwm_configure_timer(dwc, pwm, state);
-	} else {
-		if (pwm->state.enabled) {
-			__dwc_pwm_set_enable(dwc, pwm->hwpwm, false);
-			pm_runtime_put_sync(pwmchip_parent(chip));
-		}
-	}
+	ret = pm_runtime_resume_and_get(pwmchip_parent(chip));
+	if (ret < 0)
+		return ret;
+
+	wfhw->ctrl = dwc_pwm_readl(dwc, DWC_TIM_CTRL(pwm->hwpwm));
+	wfhw->ld_cnt = dwc_pwm_readl(dwc, DWC_TIM_LD_CNT(pwm->hwpwm));
+	wfhw->ld_cnt2 = dwc_pwm_readl(dwc, DWC_TIM_LD_CNT2(pwm->hwpwm));
+
+	pm_runtime_put_sync(pwmchip_parent(chip));
 
 	return 0;
 }
 
-static int dwc_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
-			     struct pwm_state *state)
+static int dwc_pwm_write_waveform(struct pwm_chip *chip, struct pwm_device *pwm,
+				  const void *_wfhw)
 {
+	const struct dwc_pwm_waveform *wfhw = _wfhw;
 	struct dwc_pwm *dwc = to_dwc_pwm(chip);
-	u64 duty, period;
-	u32 ctrl, ld, ld2;
+	bool was_enabled;
+	u32 ctrl;
+	int ret;
 
-	pm_runtime_get_sync(pwmchip_parent(chip));
+	ret = pm_runtime_resume_and_get(pwmchip_parent(chip));
+	if (ret < 0)
+		return ret;
 
+	/*
+	 * Determine the enabled state from the control register rather than
+	 * pwm->state.enabled, which the PWM core only initializes from the
+	 * hardware when a consumer requests a channel.
+	 */
 	ctrl = dwc_pwm_readl(dwc, DWC_TIM_CTRL(pwm->hwpwm));
-	ld = dwc_pwm_readl(dwc, DWC_TIM_LD_CNT(pwm->hwpwm));
-	ld2 = dwc_pwm_readl(dwc, DWC_TIM_LD_CNT2(pwm->hwpwm));
+	was_enabled = ctrl & DWC_TIM_CTRL_EN;
+
+	if (!(wfhw->ctrl & DWC_TIM_CTRL_EN)) {
+		if (was_enabled) {
+			dwc_pwm_writel(dwc, ctrl & ~DWC_TIM_CTRL_EN,
+				       DWC_TIM_CTRL(pwm->hwpwm));
+			pm_runtime_put_noidle(pwmchip_parent(chip));
+		}
+
+		pm_runtime_put_sync(pwmchip_parent(chip));
+
+		return 0;
+	}
 
-	state->enabled = !!(ctrl & DWC_TIM_CTRL_EN);
+	if (!was_enabled)
+		pm_runtime_get_noresume(pwmchip_parent(chip));
 
 	/*
-	 * If we're not in PWM, technically the output is a 50-50
-	 * based on the timer load-count only.
+	 * Specification says timer usage flow is to disable timer, then
+	 * program it followed by enable. It also says Load Count is loaded
+	 * into timer after it is enabled - either after a disable or
+	 * a reset. Based on measurements it happens also without disable
+	 * whenever Load Count is updated. But follow the specification.
 	 */
-	if (ctrl & DWC_TIM_CTRL_PWM) {
-		duty = ((u64)ld + 1) * dwc->clk_ns;
-		period = ((u64)ld2 + 1) * dwc->clk_ns;
-		period += duty;
-	} else {
-		duty = ((u64)ld + 1) * dwc->clk_ns;
-		period = duty * 2;
-	}
+	dwc_pwm_writel(dwc, ctrl & ~DWC_TIM_CTRL_EN, DWC_TIM_CTRL(pwm->hwpwm));
+
+	/*
+	 * Write Load Count and Load Count 2 registers. Former defines the
+	 * width of low period and latter the width of high period in terms
+	 * multiple of input clock periods:
+	 * Width = ((Count + 1) * input clock period).
+	 */
+	dwc_pwm_writel(dwc, wfhw->ld_cnt, DWC_TIM_LD_CNT(pwm->hwpwm));
+	dwc_pwm_writel(dwc, wfhw->ld_cnt2, DWC_TIM_LD_CNT2(pwm->hwpwm));
 
-	state->polarity = PWM_POLARITY_INVERSED;
-	state->period = period;
-	state->duty_cycle = duty;
+	/*
+	 * Set user-defined mode, timer reloads from Load Count registers
+	 * when it counts down to 0.
+	 * Set PWM mode, it makes output to toggle and width of low and high
+	 * periods are set by Load Count registers.
+	 */
+	dwc_pwm_writel(dwc, wfhw->ctrl & ~DWC_TIM_CTRL_EN,
+		       DWC_TIM_CTRL(pwm->hwpwm));
+
+	/*
+	 * Enable timer. Output starts from low period.
+	 */
+	dwc_pwm_writel(dwc, wfhw->ctrl, DWC_TIM_CTRL(pwm->hwpwm));
 
 	pm_runtime_put_sync(pwmchip_parent(chip));
 
@@ -155,8 +253,11 @@ static int dwc_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 }
 
 static const struct pwm_ops dwc_pwm_ops = {
-	.apply = dwc_pwm_apply,
-	.get_state = dwc_pwm_get_state,
+	.sizeof_wfhw = sizeof(struct dwc_pwm_waveform),
+	.round_waveform_tohw = dwc_pwm_round_waveform_tohw,
+	.round_waveform_fromhw = dwc_pwm_round_waveform_fromhw,
+	.read_waveform = dwc_pwm_read_waveform,
+	.write_waveform = dwc_pwm_write_waveform,
 };
 
 struct pwm_chip *dwc_pwm_alloc(struct device *dev)
-- 
2.34.1

