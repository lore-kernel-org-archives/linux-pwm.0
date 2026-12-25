Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=123.124.195.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191876;
	b=eRpnQIlRj5Tdyp/qUzaYDSRRNnAjXJgCMpJVBoTkI0b/JQ00NNx4htbjddEW0pZHnviQ
	 6YkQ03lchffllA9cEPl/ZU4CNEf8LylhRKmNP3HgAnjSmxMXGrIVzUWUAkZ/0hZu+noqr
	 KgZYnrwf6eUcuLobliBVBNaheW95p+lbhr1tQL4s7iW7D/puCtA4EW25yR74W7cv4io6G
	 RrZ/ic19PHhgSe6KaNdgR4HVeZlHveDNtnOGoNPKoDBzUXCwxth6dHI0eJFekyNT8wsfu
	 01FFDjqLJZjnfY2R5Yp0OSqPcgFAP8paaBK9YJ4DYGQD/o7pbyrHeMgV5Jrk3jRtwWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191876;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7AECdPyl70RXnGprX71YQlzzQ5FV1m1DeDfqNVDcTDE=;
	b=I1bNvXzeWEHrbRRmrO07MwQL7d/n/Ahit5Dse2dlALb3amFOC/NzYmDW+N/R4cvFZeht
	 gccXJbxDrDzy4wMBZh0d+3tHEvDEo56Cm/2jZ/qjWqxS/VNfm3xRHUB/7JyEZxEYblhp5
	 blXTgiYkgrO1eoIyyVxMVzXrLuks9ZHGSXAAgr6tA6IOURh8GqUgLiHoXMbQu6MiByoKz
	 Flt5WkJJo0Qf3GYxSgNO0dkLk0b3UuA4NvyL+Shfa3AD56ezvY4rNjuCiyMd5bNWEGhL2
	 +V9Zkc1AePVxl1OtY81dFXMwHSP+17GRkAk+TdPK/6ZFvo0ARry14xOM8fquRtAUuiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=DI9mtK8R;
	arc=none smtp.remote-ip=123.124.195.78
Received: from mail.eswincomputing.com (mail.eswincomputing.com [123.124.195.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C092606A31A;
	Fri, 25 Dec 2026 09:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C092606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=DI9mtK8R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=7AECdPyl70RXnGprX71YQlzzQ5FV1m1DeD
	fqNVDcTDE=; b=DI9mtK8RHdZ7+7essQxD0QM3d/XA3kax/afSsuR6l740Hwo5dV
	y7nxhgmgBttkUboyOdFTMBAdvp8/CaiOTCXUA8wHWV/MWIz2QgOrLpIYg43IKoJt
	oKXAUDP+lkvwVmR81bjreNqQnLiD5fxYFs4JMhzRQlFOJHU4kXyariSC0=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app1 (Coremail) with SMTP id TAJkCgAH9uT1Oi5r0iQGAA--.22460S2;
	Fri, 25 Dec 2026 17:44:23 +0800 (CST)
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
Subject: [PATCH v15 8/8] pwm: dwc: Add of/platform support
Date: Fri, 25 Dec 2026 17:44:19 +0800
Message-ID: <20261225094419.420-1-dongxuyang@eswincomputing.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:TAJkCgAH9uT1Oi5r0iQGAA--.22460S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Zr4ftrWfJF1Dtr48GF1rZwb_yoWkXr4fpF
	48JFWrtrWkXa4jga9avF1v9F15Kw4DtFW7GrWrG3WxA34ayry2qFyktryvq3WDJr97ua17
	GrW5JFyxCFWjgaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBl14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4U
	JVW0owA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwAKzVCY07xG64k0F24lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK6svPMxAIw2
	8IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I
	8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUjW8BUUUUUU==
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

The DWC PWM controller can also be used in non-PCI systems. Add a
platform driver that acquires the resources described in the device
tree (register range, bus and timer clock, resets) and registers the
PWM chip using the existing core.

The timer clock rate is determined once at probe time and locked with
devm_clk_rate_exclusive_get(). The IP is only reset while no channel
is enabled, so an output left running by the firmware is not disturbed.

Each enabled channel holds one runtime PM reference and, during normal
operation, the clocks are disabled only by the runtime suspend callback.
The device therefore runtime-suspends after probe() returns unless a
channel is enabled. The driver manages the clocks explicitly instead of
using devm_clk_get_enabled(), as the latter would disable them a second
time on removal after a failed runtime resume. PWM_DWC_OF therefore
depends on PM.

Co-developed-by: Ben Dooks <ben.dooks@codethink.co.uk>
Signed-off-by: Ben Dooks <ben.dooks@codethink.co.uk>
Signed-off-by: Xiang Xu <xuxiang@eswincomputing.com>
Signed-off-by: Guosheng Wang <wangguosheng@eswincomputing.com>
Signed-off-by: Xuyang Dong <dongxuyang@eswincomputing.com>
---
 drivers/pwm/Kconfig      |  12 ++
 drivers/pwm/Makefile     |   1 +
 drivers/pwm/pwm-dwc-of.c | 274 +++++++++++++++++++++++++++++++++++++++
 drivers/pwm/pwm-dwc.h    |   6 +
 4 files changed, 293 insertions(+)
 create mode 100644 drivers/pwm/pwm-dwc-of.c

diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 27c8a82b26874..eed3449010be3 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -249,6 +249,18 @@ config PWM_DWC
 	  To compile this driver as a module, choose M here: the module
 	  will be called pwm-dwc.
 
+config PWM_DWC_OF
+	tristate "DesignWare PWM Controller (OF bus)"
+	depends on HAS_IOMEM && (OF || COMPILE_TEST)
+	depends on COMMON_CLK && PM
+	select PWM_DWC_CORE
+	help
+	  PWM driver for Synopsys DWC PWM Controller on an OF bus or
+	  a platform bus.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called pwm-dwc-of.
+
 config PWM_EP93XX
 	tristate "Cirrus Logic EP93xx PWM support"
 	depends on ARCH_EP93XX || COMPILE_TEST
diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
index 7e2c34cc4f6a9..c0b87e6b8473a 100644
--- a/drivers/pwm/Makefile
+++ b/drivers/pwm/Makefile
@@ -20,6 +20,7 @@ obj-$(CONFIG_PWM_CRC)		+= pwm-crc.o
 obj-$(CONFIG_PWM_CROS_EC)	+= pwm-cros-ec.o
 obj-$(CONFIG_PWM_DWC_CORE)	+= pwm-dwc-core.o
 obj-$(CONFIG_PWM_DWC)		+= pwm-dwc.o
+obj-$(CONFIG_PWM_DWC_OF)	+= pwm-dwc-of.o
 obj-$(CONFIG_PWM_EP93XX)	+= pwm-ep93xx.o
 obj-$(CONFIG_PWM_FSL_FTM)	+= pwm-fsl-ftm.o
 obj-$(CONFIG_PWM_GPIO)		+= pwm-gpio.o
diff --git a/drivers/pwm/pwm-dwc-of.c b/drivers/pwm/pwm-dwc-of.c
new file mode 100644
index 0000000000000..eb673da7503a7
--- /dev/null
+++ b/drivers/pwm/pwm-dwc-of.c
@@ -0,0 +1,274 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * DesignWare PWM Controller driver (OF part)
+ *
+ * Copyright (C) 2026 SiFive, Inc.
+ *
+ * Limitations:
+ * - The timer clock rate must not exceed 1 GHz, as the nanosecond based
+ *   waveform description cannot distinguish adjacent counter values then.
+ */
+
+#include <linux/clk.h>
+#include <linux/err.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/pwm.h>
+#include <linux/reset.h>
+#include <linux/time.h>
+
+#include "pwm-dwc.h"
+
+static int dwc_pwm_plat_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	unsigned int enabled = 0;
+	struct pwm_chip *chip;
+	struct dwc_pwm *dwc;
+	unsigned int i;
+	int ret;
+
+	chip = dwc_pwm_alloc(dev);
+	if (IS_ERR(chip))
+		return PTR_ERR(chip);
+	dwc = to_dwc_pwm(chip);
+
+	dwc->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(dwc->base))
+		return PTR_ERR(dwc->base);
+
+	dwc->bus_clk = devm_clk_get(dev, "bus");
+	if (IS_ERR(dwc->bus_clk))
+		return dev_err_probe(dev, PTR_ERR(dwc->bus_clk),
+				     "Failed to get bus clock\n");
+
+	dwc->clk = devm_clk_get(dev, "timer");
+	if (IS_ERR(dwc->clk))
+		return dev_err_probe(dev, PTR_ERR(dwc->clk),
+				     "Failed to get timer clock\n");
+
+	ret = clk_prepare_enable(dwc->bus_clk);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to enable bus clock\n");
+
+	ret = clk_prepare_enable(dwc->clk);
+	if (ret) {
+		ret = dev_err_probe(dev, ret,
+				    "Failed to enable timer clock\n");
+		goto err_disable_bus_clk;
+	}
+
+	/* The register values depend on the timer clock rate, so lock it. */
+	ret = devm_clk_rate_exclusive_get(dev, dwc->clk);
+	if (ret) {
+		ret = dev_err_probe(dev, ret,
+				    "Failed to get exclusive clock rate\n");
+		goto err_disable_clks;
+	}
+
+	dwc->clk_rate = clk_get_rate(dwc->clk);
+	if (!dwc->clk_rate || dwc->clk_rate > NSEC_PER_SEC) {
+		ret = dev_err_probe(dev, -EINVAL,
+				    "Unsupported timer clock rate %lu\n",
+				    dwc->clk_rate);
+		goto err_disable_clks;
+	}
+
+	dwc->rst = devm_reset_control_array_get_optional_exclusive(dev);
+	if (IS_ERR(dwc->rst)) {
+		ret = dev_err_probe(dev, PTR_ERR(dwc->rst),
+				    "Failed to get reset control\n");
+		goto err_disable_clks;
+	}
+
+	/* Accessing the registers requires the device to be out of reset */
+	ret = reset_control_deassert(dwc->rst);
+	if (ret) {
+		ret = dev_err_probe(dev, ret, "Failed to deassert reset\n");
+		goto err_disable_clks;
+	}
+
+	/* Count the channels that are already running */
+	for (i = 0; i < chip->npwm; i++) {
+		if (dwc_pwm_readl(dwc, DWC_TIM_CTRL(i)) & DWC_TIM_CTRL_EN)
+			enabled++;
+	}
+
+	/*
+	 * Only reset the IP when no channel is running, so a PWM channel
+	 * left enabled by the firmware isn't disturbed.
+	 */
+	if (!enabled) {
+		ret = reset_control_reset(dwc->rst);
+		if (ret) {
+			ret = dev_err_probe(dev, ret,
+					    "Failed to reset device\n");
+			goto err_disable_clks;
+		}
+	}
+
+	dwc_pwm_detect_features(dwc);
+
+	platform_set_drvdata(pdev, chip);
+
+	/*
+	 * The device is operational now, so mark it active. Hold one runtime
+	 * PM reference for probe() and one for each channel that is already
+	 * running; the clocks are only gated by the runtime suspend callback.
+	 */
+	pm_runtime_get_noresume(dev);
+	for (i = 0; i < enabled; i++)
+		pm_runtime_get_noresume(dev);
+	ret = pm_runtime_set_active(dev);
+	if (ret) {
+		ret = dev_err_probe(dev, ret,
+				    "Failed to mark device as active\n");
+		goto err_release_refs;
+	}
+	pm_runtime_enable(dev);
+
+	ret = pwmchip_add(chip);
+	if (ret) {
+		ret = dev_err_probe(dev, ret, "Failed to add pwm chip\n");
+		goto err_pm_disable;
+	}
+
+	pm_runtime_put(dev);
+
+	return 0;
+
+err_pm_disable:
+	pm_runtime_disable(dev);
+	pm_runtime_set_suspended(dev);
+err_release_refs:
+	pm_runtime_put_noidle(dev);
+	for (i = 0; i < enabled; i++)
+		pm_runtime_put_noidle(dev);
+err_disable_clks:
+	clk_disable_unprepare(dwc->clk);
+err_disable_bus_clk:
+	clk_disable_unprepare(dwc->bus_clk);
+
+	return ret;
+}
+
+static void dwc_pwm_plat_remove(struct platform_device *pdev)
+{
+	struct pwm_chip *chip = platform_get_drvdata(pdev);
+	struct dwc_pwm *dwc = to_dwc_pwm(chip);
+	struct device *dev = &pdev->dev;
+	unsigned int i;
+	u32 ctrl;
+	int ret;
+
+	pwmchip_remove(chip);
+
+	ret = pm_runtime_resume_and_get(dev);
+	pm_runtime_disable(dev);
+	if (ret < 0)
+		/* The device is suspended and so its clocks are off already */
+		return;
+
+	/* Each enabled channel holds a runtime PM reference */
+	for (i = 0; i < chip->npwm; i++) {
+		ctrl = dwc_pwm_readl(dwc, DWC_TIM_CTRL(i));
+		if (ctrl & DWC_TIM_CTRL_EN) {
+			dwc_pwm_writel(dwc, ctrl & ~DWC_TIM_CTRL_EN,
+				       DWC_TIM_CTRL(i));
+			pm_runtime_put_noidle(dev);
+		}
+	}
+
+	pm_runtime_set_suspended(dev);
+	pm_runtime_put_noidle(dev);
+
+	clk_disable_unprepare(dwc->clk);
+	clk_disable_unprepare(dwc->bus_clk);
+}
+
+static int dwc_pwm_runtime_suspend(struct device *dev)
+{
+	struct pwm_chip *chip = dev_get_drvdata(dev);
+	struct dwc_pwm *dwc = to_dwc_pwm(chip);
+	unsigned int i;
+
+	for (i = 0; i < chip->npwm; i++) {
+		dwc->ctx[i].cnt = dwc_pwm_readl(dwc, DWC_TIM_LD_CNT(i));
+		dwc->ctx[i].cnt2 = dwc_pwm_readl(dwc, DWC_TIM_LD_CNT2(i));
+		dwc->ctx[i].ctrl = dwc_pwm_readl(dwc, DWC_TIM_CTRL(i));
+	}
+
+	clk_disable_unprepare(dwc->clk);
+	clk_disable_unprepare(dwc->bus_clk);
+
+	return 0;
+}
+
+static int dwc_pwm_runtime_resume(struct device *dev)
+{
+	struct pwm_chip *chip = dev_get_drvdata(dev);
+	struct dwc_pwm *dwc = to_dwc_pwm(chip);
+	unsigned int i;
+	int ret;
+
+	ret = clk_prepare_enable(dwc->bus_clk);
+	if (ret) {
+		dev_err(dev, "Failed to enable bus clock: %d\n", ret);
+		return ret;
+	}
+
+	ret = clk_prepare_enable(dwc->clk);
+	if (ret) {
+		dev_err(dev, "Failed to enable timer clock: %d\n", ret);
+		clk_disable_unprepare(dwc->bus_clk);
+		return ret;
+	}
+
+	for (i = 0; i < chip->npwm; i++) {
+		const struct dwc_pwm_ctx *ctx = &dwc->ctx[i];
+
+		/*
+		 * Follow the flow from the specification: Program the timer
+		 * while it is disabled and only enable it afterwards.
+		 */
+		dwc_pwm_writel(dwc, ctx->ctrl & ~DWC_TIM_CTRL_EN,
+			       DWC_TIM_CTRL(i));
+		dwc_pwm_writel(dwc, ctx->cnt, DWC_TIM_LD_CNT(i));
+		dwc_pwm_writel(dwc, ctx->cnt2, DWC_TIM_LD_CNT2(i));
+		if (ctx->ctrl & DWC_TIM_CTRL_EN)
+			dwc_pwm_writel(dwc, ctx->ctrl, DWC_TIM_CTRL(i));
+	}
+
+	return 0;
+}
+
+static const struct dev_pm_ops dwc_pwm_pm_ops = {
+	RUNTIME_PM_OPS(dwc_pwm_runtime_suspend, dwc_pwm_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+};
+
+static const struct of_device_id dwc_pwm_dt_ids[] = {
+	{ .compatible = "snps,dw-apb-timers-pwm2" },
+	{ .compatible = "eswin,eic7700-pwm" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, dwc_pwm_dt_ids);
+
+static struct platform_driver dwc_pwm_plat_driver = {
+	.driver = {
+		.name = "dwc-pwm",
+		.pm = pm_ptr(&dwc_pwm_pm_ops),
+		.of_match_table = dwc_pwm_dt_ids,
+	},
+	.probe = dwc_pwm_plat_probe,
+	.remove = dwc_pwm_plat_remove,
+};
+module_platform_driver(dwc_pwm_plat_driver);
+
+MODULE_AUTHOR("Ben Dooks <ben.dooks@codethink.co.uk>");
+MODULE_AUTHOR("Xuyang Dong <dongxuyang@eswincomputing.com>");
+MODULE_DESCRIPTION("DesignWare PWM Controller (OF bus)");
+MODULE_LICENSE("GPL");
diff --git a/drivers/pwm/pwm-dwc.h b/drivers/pwm/pwm-dwc.h
index 1f2a3a69c437b..0e1c499348109 100644
--- a/drivers/pwm/pwm-dwc.h
+++ b/drivers/pwm/pwm-dwc.h
@@ -39,6 +39,9 @@ MODULE_IMPORT_NS("dwc_pwm");
 #define DWC_TIM_CTRL_PWM	BIT(3)
 #define DWC_TIM_CTRL_0N100PWM_EN	BIT(4)
 
+struct clk;
+struct reset_control;
+
 struct dwc_pwm_info {
 	unsigned int nr;
 	unsigned int size;
@@ -58,6 +61,9 @@ struct dwc_pwm_ctx {
 
 struct dwc_pwm {
 	void __iomem *base;
+	struct clk *bus_clk;
+	struct clk *clk;
+	struct reset_control *rst;
 	unsigned long clk_rate;
 	struct dwc_pwm_ctx ctx[DWC_TIMERS_TOTAL];
 	bool has_0n100_mode;
-- 
2.34.1

