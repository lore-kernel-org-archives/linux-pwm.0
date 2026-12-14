Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253345;
	b=mpnhQ8qRoDV92mCDVchETkajXaKrM7UI7hDeEXImehddF7kjeiq9efQ/Lv7SZt6vEn/J
	 NW3fs0P6rijz+aQ+gggU2hcwfpjWxGvaZLO5eI2RX6ZlW9lv73OUc44t1vAPpscZ8GKB5
	 LIr6zg5R+eaUr9GJhT1ol6hzaf6aseka/h7MQBneiU4VwWMCYwKMyYLFPKGwZOg1Z4Kbo
	 TKohVZWPz8Lvky7DXS8FGrBReMlFpzorYuthYK7VidaBRu3TBpX2wcDcV6Fo4MgocWOxB
	 +0Ibm/7QxvN3+hBjzibuVbV2cff2fQdEMT6rOeQsEujPDTC/YukzqAnbj2gJWy3gMDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253345;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=xeFtqdSVh9Ilfoy0ppq4qRO4rUMbkF5L+HSf2fs20Dc=;
	b=aECGNcdYiOWHh+AxN16bWFlR9TUcZzPrN/uynwFhs2raMOHLyN9pTmgdDa/d/JOReTDv
	 h3Y9bdf+m/7zBo0zgBWodkgY3NFf/3Put35jHzLXF902z9C3rFvEVDlOFSUJjC+StegKj
	 Ev3A1FqUiwGYZnbEUI3QM6xhoHtJFVmaWlTcqgzAAvE2pQiGelaE+HXzqrp/ey6KCZ8CU
	 lYy+jQri0ZFRWmcvRYBndG2Esdb0l278rccSqQDy8YpBeP3QOjsQrtWMO1AehQLNdnp46
	 IBOoUCe7o1Ee6mqmkxxmGLaWc71CbyJ9AiTdX03XwRu0ESKZ6XPE6bDFoXuGJS6dj8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F191606A334;
	Mon, 14 Dec 2026 13:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F191606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BED23Om097074
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 21:02:03 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Mon, 14 Dec
 2026 21:02:04 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Mon, 14 Dec
 2026 21:02:03 +0800
From: CL Wang <cl634@andestech.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>,
        Ben Zong-You Xie <ben717@andestech.com>, <tim609@andestech.com>,
        <cl634@andestech.com>
Subject: [PATCH v8 2/3] pwm: atcpit100: Add ATCPIT100 PWM driver
Date: Mon, 14 Dec 2026 21:01:45 +0800
Message-ID: <20261214130146.1575633-3-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214130146.1575633-1-cl634@andestech.com>
References: <20261214130146.1575633-1-cl634@andestech.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BED23Om097074

From: Ben Zong-You Xie <ben717@andestech.com>

Add driver for the PWM function of the Andes ATCPIT100 controller.

This controller supports:
 - 4 PWM channels
 - APB clock and external clock as the channel clock source
 - Normal polarity

Signed-off-by: Ben Zong-You Xie <ben717@andestech.com>
Co-developed-by: CL Wang <cl634@andestech.com>
Signed-off-by: CL Wang <cl634@andestech.com>
---
Changes in v8:
  - Renamed the driver to pwm-atcpit100.c, the Kconfig symbol to
    PWM_ATCPIT100 and the function prefix to atcpit_pwm.
  - Dropped inversed polarity support.
  - Used the clock giving the longest period not above the request,
    then the longest duty cycle, instead of preferring extclk.
  - Kept PWMPark set while a channel runs, so each period starts high,
    and cleared it before disabling, so a disabled channel is low.
  - Reported a channel parked high (100% duty cycle) as enabled in
    .get_state().
  - Stopped a channel left in a timer mode before switching it to PWM
    mode.
  - Checked the return value of every regmap call.
  - Updated the limitations.
---
 drivers/pwm/Kconfig         |  12 +
 drivers/pwm/Makefile        |   1 +
 drivers/pwm/pwm-atcpit100.c | 439 ++++++++++++++++++++++++++++++++++++
 3 files changed, 452 insertions(+)
 create mode 100644 drivers/pwm/pwm-atcpit100.c

diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 27c8a82b2687..16a948f97bc1 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -94,6 +94,18 @@ config PWM_ARGON_FAN_HAT
 	  To compile this driver as a module, choose M here: the module
 	  will be called pwm-argon-fan-hat.
 
+config PWM_ATCPIT100
+	tristate "Andes ATCPIT100 PWM support"
+	depends on ARCH_ANDES || COMPILE_TEST
+	depends on HAS_IOMEM && COMMON_CLK
+	select REGMAP_MMIO
+	help
+	  Generic PWM framework driver for the Andes ATCPIT100 PWM controller,
+	  found in the AE350 platform and the QiLai SoC.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called pwm-atcpit100.
+
 config PWM_ATMEL
 	tristate "Atmel PWM support"
 	depends on ARCH_AT91 || COMPILE_TEST
diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
index 7e2c34cc4f6a..1e5afb89fd62 100644
--- a/drivers/pwm/Makefile
+++ b/drivers/pwm/Makefile
@@ -5,6 +5,7 @@ obj-$(CONFIG_PWM_ADP5585)	+= pwm-adp5585.o
 obj-$(CONFIG_PWM_AIROHA)	+= pwm-airoha.o
 obj-$(CONFIG_PWM_APPLE)		+= pwm-apple.o
 obj-$(CONFIG_PWM_ARGON_FAN_HAT)	+= pwm-argon-fan-hat.o
+obj-$(CONFIG_PWM_ATCPIT100)	+= pwm-atcpit100.o
 obj-$(CONFIG_PWM_ATMEL)		+= pwm-atmel.o
 obj-$(CONFIG_PWM_ATMEL_HLCDC_PWM)	+= pwm-atmel-hlcdc.o
 obj-$(CONFIG_PWM_ATMEL_TCB)	+= pwm-atmel-tcb.o
diff --git a/drivers/pwm/pwm-atcpit100.c b/drivers/pwm/pwm-atcpit100.c
new file mode 100644
index 000000000000..9df662dffe60
--- /dev/null
+++ b/drivers/pwm/pwm-atcpit100.c
@@ -0,0 +1,439 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Driver for Andes ATCPIT100 PWM, used in Andes AE350 platform and QiLai SoC
+ *
+ * Copyright (C) 2026 Andes Technology Corporation.
+ *
+ * Limitations:
+ * - Only normal polarity is supported. The PARK bit selects the level of a
+ *   disabled channel and which phase is counted first after enabling; it
+ *   does not invert the output.
+ * - When disabling a channel, the current period is not completed and the
+ *   output is driven low.
+ * - A new setting takes effect once the running high or low phase has
+ *   ended; a change of clock source takes effect immediately.
+ * - The hardware cannot run a 0% or 100% relative duty cycle; the driver
+ *   emulates these by disabling the channel and parking the output at the
+ *   constant level. A 0% duty cycle therefore cannot be told apart from a
+ *   disabled channel and is read back as disabled.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/err.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pwm.h>
+#include <linux/regmap.h>
+#include <linux/time.h>
+#include <linux/types.h>
+
+#define ATCPIT_PWM_CH_ENABLE		0x1C
+#define ATCPIT_PWM_CH_ENABLE_PWM(ch)	BIT(3 + (4 * (ch)))
+#define ATCPIT_PWM_CH_ENABLE_MASK(ch)	(GENMASK(3, 0) << (4 * (ch)))
+
+#define ATCPIT_PWM_CH_CTRL(ch)		(0x20 + (0x10 * (ch)))
+#define ATCPIT_PWM_CH_CTRL_MODE		GENMASK(2, 0)
+#define ATCPIT_PWM_CH_CTRL_MODE_PWM	BIT(2)
+#define ATCPIT_PWM_CH_CTRL_CLK		BIT(3)
+#define ATCPIT_PWM_CH_CTRL_PARK		BIT(4)
+#define ATCPIT_PWM_CH_CTRL_MASK		GENMASK(4, 0)
+
+#define ATCPIT_PWM_CH_RELOAD(ch)	(0x24 + (0x10 * (ch)))
+#define ATCPIT_PWM_CH_RELOAD_HIGH	GENMASK(31, 16)
+#define ATCPIT_PWM_CH_RELOAD_LOW	GENMASK(15, 0)
+
+#define ATCPIT_PWM_CH_COUNTER(ch)	(0x28 + (0x10 * (ch)))
+
+#define ATCPIT_PWM_CH_MAX		4
+#define ATCPIT_PWM_CYCLE_MIN		1
+#define ATCPIT_PWM_CYCLE_MAX		0x10000
+#define ATCPIT_PWM_PERIOD_MAX		\
+	(ATCPIT_PWM_CYCLE_MAX + ATCPIT_PWM_CYCLE_MIN)
+
+struct atcpit_pwm {
+	struct regmap *regmap;
+	struct clk *pclk;
+	struct clk *extclk;
+	unsigned int pclk_rate;
+	unsigned int extclk_rate;
+};
+
+static const struct regmap_config atcpit_pwm_regmap_config = {
+	.name = "atcpit100_pwm",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.pad_bits = 0,
+	.max_register = ATCPIT_PWM_CH_COUNTER(ATCPIT_PWM_CH_MAX - 1),
+	.cache_type = REGCACHE_NONE,
+};
+
+static inline struct atcpit_pwm *atcpit_pwm_from_chip(struct pwm_chip *chip)
+{
+	return pwmchip_get_drvdata(chip);
+}
+
+static int atcpit_pwm_enable(struct pwm_chip *chip, unsigned int channel,
+			     bool enable)
+{
+	struct atcpit_pwm *ap = atcpit_pwm_from_chip(chip);
+
+	return regmap_assign_bits(ap->regmap, ATCPIT_PWM_CH_ENABLE,
+				  ATCPIT_PWM_CH_ENABLE_PWM(channel), enable);
+}
+
+/*
+ * A disabled channel drives its output to the PARK level. While running, PARK
+ * is set so that each period starts with the high phase; clear it before
+ * disabling the channel so the output is then held low. PARK is only sampled
+ * while the channel is disabled, so clearing it first does not disturb the
+ * running waveform, and the output goes straight from it to low.
+ */
+static int atcpit_pwm_disable(struct pwm_chip *chip, unsigned int channel)
+{
+	struct atcpit_pwm *ap = atcpit_pwm_from_chip(chip);
+	int ret;
+
+	ret = regmap_clear_bits(ap->regmap, ATCPIT_PWM_CH_CTRL(channel),
+				ATCPIT_PWM_CH_CTRL_PARK);
+	if (ret)
+		return ret;
+
+	return atcpit_pwm_enable(chip, channel, false);
+}
+
+/*
+ * Convert @ns to cycles of a clock running at @rate, rounded down and capped at
+ * @max_cycles. A zero @rate (clock absent or unusable) yields zero cycles.
+ */
+static u64 atcpit_pwm_ns_to_cycles(unsigned int rate, u64 ns, u64 max_cycles)
+{
+	return min_t(u64, mul_u64_u64_div_u64(rate, ns, NSEC_PER_SEC),
+		     max_cycles);
+}
+
+static int atcpit_pwm_config(struct pwm_chip *chip, unsigned int channel,
+			     const struct pwm_state *state)
+{
+	struct atcpit_pwm *ap = atcpit_pwm_from_chip(chip);
+	unsigned int ctrl = ATCPIT_PWM_CH_CTRL_MODE_PWM |
+			    ATCPIT_PWM_CH_CTRL_PARK;
+	unsigned int reload;
+	unsigned int cur;
+	u64 pclk_period, pclk_duty;
+	u64 ext_period, ext_duty;
+	u64 pclk_cmp, ext_cmp;
+	u64 period_cycles;
+	u64 high_cycles;
+	u64 duty_cycles;
+	u64 low_cycles;
+	bool use_pclk = false;
+	int ret;
+
+	/*
+	 * Reload register for PWM mode:
+	 *
+	 *		31 : 16    15 : 0
+	 *		PWM16_Hi | PWM16_Lo
+	 *
+	 * Each phase lasts (PWM16_Hi/Lo + 1) cycles, at most
+	 * ATCPIT_PWM_CYCLE_MAX. The period is capped at ATCPIT_PWM_PERIOD_MAX
+	 * cycles so that every duty cycle fits in both phases.
+	 *
+	 * Use the clock giving the longest period not above the request, then
+	 * the longest duty cycle. An unusable clock yields zero cycles.
+	 */
+	ext_period = atcpit_pwm_ns_to_cycles(ap->extclk_rate, state->period,
+					     ATCPIT_PWM_PERIOD_MAX);
+	ext_duty = atcpit_pwm_ns_to_cycles(ap->extclk_rate, state->duty_cycle,
+					   ext_period);
+	pclk_period = atcpit_pwm_ns_to_cycles(ap->pclk_rate, state->period,
+					      ATCPIT_PWM_PERIOD_MAX);
+	pclk_duty = atcpit_pwm_ns_to_cycles(ap->pclk_rate, state->duty_cycle,
+					    pclk_period);
+
+	if (!ext_period || !pclk_period) {
+		use_pclk = !ext_period;
+	} else {
+		/*
+		 * Compare pclk_period / pclk_rate with ext_period / extclk_rate
+		 * by cross-multiplying. The cycle counts fit in 17 bits and the
+		 * rates are at most NSEC_PER_SEC (30 bits), so the products do
+		 * not overflow.
+		 */
+		pclk_cmp = pclk_period * ap->extclk_rate;
+		ext_cmp = ext_period * ap->pclk_rate;
+		if (pclk_cmp == ext_cmp) {
+			pclk_cmp = pclk_duty * ap->extclk_rate;
+			ext_cmp = ext_duty * ap->pclk_rate;
+		}
+		use_pclk = pclk_cmp > ext_cmp;
+	}
+
+	period_cycles = use_pclk ? pclk_period : ext_period;
+	duty_cycles = use_pclk ? pclk_duty : ext_duty;
+
+	/*
+	 * A single cycle is still usable: the duty cycle can then only be zero
+	 * or one cycle, and both are emitted as a constant level below.
+	 */
+	if (!period_cycles)
+		return -EINVAL;
+
+	/*
+	 * The channel may have been left running in a timer mode. Its mode
+	 * must not be changed while it is working, so stop all of its timers
+	 * before it is switched to PWM mode.
+	 */
+	ret = regmap_read(ap->regmap, ATCPIT_PWM_CH_CTRL(channel), &cur);
+	if (ret)
+		return ret;
+
+	if ((cur & ATCPIT_PWM_CH_CTRL_MODE) != ATCPIT_PWM_CH_CTRL_MODE_PWM) {
+		ret = regmap_clear_bits(ap->regmap, ATCPIT_PWM_CH_ENABLE,
+					ATCPIT_PWM_CH_ENABLE_MASK(channel));
+		if (ret)
+			return ret;
+	}
+
+	high_cycles = duty_cycles;
+	low_cycles = period_cycles - high_cycles;
+
+	/*
+	 * A zero-length phase means a 0% or 100% relative duty cycle, which the
+	 * hardware cannot run. A 0% duty cycle is emitted by disabling the
+	 * channel, which holds the output low.
+	 */
+	if (!high_cycles)
+		return atcpit_pwm_disable(chip, channel);
+
+	/*
+	 * A 100% duty cycle is emitted by leaving the channel disabled with
+	 * PARK set, which holds the output high. The period is still written
+	 * to the reload register so that .get_state() can report it, recorded
+	 * as high + low - 1 cycles: this covers every period from one cycle up
+	 * to ATCPIT_PWM_PERIOD_MAX.
+	 */
+	if (!low_cycles) {
+		high_cycles = min_t(u64, period_cycles, ATCPIT_PWM_CYCLE_MAX);
+		low_cycles = period_cycles - high_cycles + 1;
+	}
+
+	/*
+	 * With PARK set, a stopped channel outputs high and an enabled one
+	 * counts the high phase first, so every period starts high as required
+	 * for normal polarity.
+	 */
+	ctrl |= use_pclk ? ATCPIT_PWM_CH_CTRL_CLK : 0;
+	ret = regmap_update_bits(ap->regmap, ATCPIT_PWM_CH_CTRL(channel),
+				 ATCPIT_PWM_CH_CTRL_MASK, ctrl);
+	if (ret)
+		return ret;
+
+	reload = FIELD_PREP(ATCPIT_PWM_CH_RELOAD_HIGH, high_cycles - 1) |
+		 FIELD_PREP(ATCPIT_PWM_CH_RELOAD_LOW, low_cycles - 1);
+	ret = regmap_write(ap->regmap, ATCPIT_PWM_CH_RELOAD(channel), reload);
+	if (ret)
+		return ret;
+
+	return atcpit_pwm_enable(chip, channel, duty_cycles < period_cycles);
+}
+
+static int atcpit_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
+			    const struct pwm_state *state)
+{
+	unsigned int channel = pwm->hwpwm;
+
+	if (!state->enabled) {
+		if (pwm->state.enabled)
+			return atcpit_pwm_disable(chip, channel);
+
+		return 0;
+	}
+
+	if (state->polarity != PWM_POLARITY_NORMAL)
+		return -EINVAL;
+
+	return atcpit_pwm_config(chip, channel, state);
+}
+
+static int atcpit_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
+				struct pwm_state *state)
+{
+	struct atcpit_pwm *ap = atcpit_pwm_from_chip(chip);
+	unsigned int channel = pwm->hwpwm;
+	unsigned int clk_rate;
+	unsigned int reload;
+	unsigned int ctrl;
+	u64 period_cycles;
+	u64 high_cycles;
+	u64 duty_cycles;
+	u64 low_cycles;
+	int ret;
+
+	ret = regmap_read(ap->regmap, ATCPIT_PWM_CH_CTRL(channel), &ctrl);
+	if (ret)
+		return ret;
+
+	state->polarity = PWM_POLARITY_NORMAL;
+
+	clk_rate = FIELD_GET(ATCPIT_PWM_CH_CTRL_CLK, ctrl) ? ap->pclk_rate
+							  : ap->extclk_rate;
+	if ((ctrl & ATCPIT_PWM_CH_CTRL_MODE) != ATCPIT_PWM_CH_CTRL_MODE_PWM ||
+	    !clk_rate) {
+		/*
+		 * A channel not in PWM mode does not emit a PWM waveform, and a
+		 * channel whose clock source is unavailable cannot be running;
+		 * report both as disabled, which also avoids the division by
+		 * zero below.
+		 */
+		state->enabled = false;
+		state->period = 0;
+		state->duty_cycle = 0;
+
+		return 0;
+	}
+
+	ret = regmap_test_bits(ap->regmap, ATCPIT_PWM_CH_ENABLE,
+			       ATCPIT_PWM_CH_ENABLE_PWM(channel));
+	if (ret < 0)
+		return ret;
+
+	state->enabled = ret;
+
+	ret = regmap_read(ap->regmap, ATCPIT_PWM_CH_RELOAD(channel), &reload);
+	if (ret)
+		return ret;
+
+	high_cycles = FIELD_GET(ATCPIT_PWM_CH_RELOAD_HIGH, reload) + 1;
+	low_cycles = FIELD_GET(ATCPIT_PWM_CH_RELOAD_LOW, reload) + 1;
+
+	period_cycles = high_cycles + low_cycles;
+
+	/*
+	 * A stopped channel with PARK set holds the output high: that is how a
+	 * 100% duty cycle is emitted, so report it as enabled. Its period is
+	 * recorded as high + low - 1 cycles, see atcpit_pwm_config().
+	 */
+	if (state->enabled) {
+		duty_cycles = high_cycles;
+	} else if (FIELD_GET(ATCPIT_PWM_CH_CTRL_PARK, ctrl)) {
+		period_cycles--;
+		duty_cycles = period_cycles;
+	} else {
+		duty_cycles = 0;
+	}
+	state->enabled = duty_cycles > 0;
+
+	/*
+	 * high_cycles and low_cycles are each at most ATCPIT_PWM_CYCLE_MAX
+	 * (0x10000, 17 bits) and NSEC_PER_SEC is below 2^30, so the products
+	 * below are safe from 64-bit overflow.
+	 */
+	state->duty_cycle = DIV_ROUND_UP_ULL(duty_cycles * NSEC_PER_SEC,
+					     clk_rate);
+	state->period = DIV_ROUND_UP_ULL(period_cycles * NSEC_PER_SEC,
+					 clk_rate);
+
+	return 0;
+}
+
+static const struct pwm_ops atcpit_pwm_ops = {
+	.apply = atcpit_pwm_apply,
+	.get_state = atcpit_pwm_get_state,
+};
+
+static int atcpit_pwm_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct atcpit_pwm *ap;
+	struct pwm_chip *chip;
+	unsigned long extclk_rate;
+	unsigned long pclk_rate;
+	void __iomem *reg_base;
+	int ret;
+
+	chip = devm_pwmchip_alloc(dev, ATCPIT_PWM_CH_MAX, sizeof(*ap));
+	if (IS_ERR(chip))
+		return PTR_ERR(chip);
+
+	ap = atcpit_pwm_from_chip(chip);
+	reg_base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(reg_base))
+		return dev_err_probe(dev, PTR_ERR(reg_base),
+				     "Failed to map I/O space\n");
+
+	ap->pclk = devm_clk_get_enabled(dev, "pclk");
+	if (IS_ERR(ap->pclk))
+		return dev_err_probe(dev, PTR_ERR(ap->pclk),
+				     "Failed to get APB clock\n");
+
+	ret = devm_clk_rate_exclusive_get(dev, ap->pclk);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to lock APB clock rate\n");
+
+	ap->extclk = devm_clk_get_optional_enabled(dev, "extclk");
+	if (IS_ERR(ap->extclk))
+		return dev_err_probe(dev, PTR_ERR(ap->extclk),
+				     "Failed to get external clock\n");
+
+	ret = devm_clk_rate_exclusive_get(dev, ap->extclk);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to lock external clock rate\n");
+
+	/*
+	 * If the clock rate is greater than 10^9, there may be an overflow when
+	 * calculating the cycles in atcpit_pwm_config()
+	 */
+	pclk_rate = clk_get_rate(ap->pclk);
+	extclk_rate = clk_get_rate(ap->extclk);
+
+	ap->pclk_rate = pclk_rate > NSEC_PER_SEC ? 0 : pclk_rate;
+	ap->extclk_rate = extclk_rate > NSEC_PER_SEC ? 0 : extclk_rate;
+
+	if (!ap->pclk_rate && !ap->extclk_rate)
+		return dev_err_probe(dev, -EINVAL,
+				     "No usable clock: pclk %lu Hz, extclk %lu Hz\n",
+				     pclk_rate, extclk_rate);
+
+	ap->regmap = devm_regmap_init_mmio(dev, reg_base,
+					   &atcpit_pwm_regmap_config);
+	if (IS_ERR(ap->regmap))
+		return dev_err_probe(dev, PTR_ERR(ap->regmap),
+				     "Failed to initialize regmap\n");
+
+	chip->ops = &atcpit_pwm_ops;
+	chip->atomic = true;
+
+	ret = devm_pwmchip_add(dev, chip);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add PWM chip\n");
+
+	return 0;
+}
+
+static const struct of_device_id atcpit_pwm_of_match[] = {
+	{ .compatible = "andestech,ae350-pwm" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, atcpit_pwm_of_match);
+
+static struct platform_driver atcpit_pwm_driver = {
+	.driver = {
+		.name = "atcpit100-pwm",
+		.of_match_table = atcpit_pwm_of_match,
+	},
+	.probe = atcpit_pwm_probe,
+};
+module_platform_driver(atcpit_pwm_driver);
+
+MODULE_AUTHOR("Ben Zong-You Xie <ben717@andestech.com>");
+MODULE_AUTHOR("CL Wang <cl634@andestech.com>");
+MODULE_DESCRIPTION("Andes ATCPIT100 PWM driver");
+MODULE_LICENSE("GPL");
-- 
2.34.1

