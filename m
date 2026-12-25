Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=123.124.195.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191845;
	b=cbUsSIoa0ieiKz6WBNanrjRoUhLByHrfXReAx4RZC+3mlgN1OKO6rZAoV6WE68FdzfZr
	 t4c2zPkoWvM6TZ/27I2GJQITKx2ITU7WpVbaBgOk0Q0aHh7hciGZTfreyjvYu2ezFFQux
	 erQYlwnJeCNZfm8Bh/w4B8n2/Ba4aEgSohRs/mA2lX1yjDRCJPjYXOB2PjzoIicQ/CcOC
	 CoXRyI2r5aqiyJP/tDgJ4zVnkEBoQfACeaztMIUfRETCzPmMmWM6tsq0eGUxHHea5j9Ik
	 Afb7dTH92j6CMkgLMOkv822GGqFdiZ4TtPJr5tNPiOVrZMMaePBy4UqXZYDL9dvVQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191845;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=9PMrghTpG/GbqJylro1YLTcNZGrKSH3JcKuiGPcidls=;
	b=zdzHpsllJ+0j0gyJwfRQy6K+am8ml/L5UOvmeTJS6hVhrAekUWPS9Os9hc92RwUzxVSc
	 jcG0jgVmQG39JIJJUDV7brfRcf7OtACPCGWm30vFeoX6OtTsK6JawixH6jz5xpNROyXYw
	 SkikDl/gK739OPkboYenqPm158Jy9IxQbq5VsHkrEbRSy1iT4uCcAzhIyfYc/SUliPgbe
	 sqBuHXemJtwESXwq2XTjLFX9da3ZMn9f7Cck9/JI9qHsKtTvnqpv15cfnWjzRDErzV9jU
	 mxufA9P2uKUcU3QrrbvHr9WvDPSHzVLEOUR9cqeNR31xrg404hwsGu7HoOUVUkzsAiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b="SgiAR/DR";
	arc=none smtp.remote-ip=123.124.195.78
Received: from mail.eswincomputing.com (mail.eswincomputing.com [123.124.195.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE4C606A31A;
	Fri, 25 Dec 2026 09:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE4C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=SgiAR/DR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=9PMrghTpG/GbqJylro1YLTcNZGrKSH3JcK
	uiGPcidls=; b=SgiAR/DRj+3LPhcjrB0Jr4YJaHQdlvH1B1D1DYQJq5xlQf4WvQ
	QDOnN/+CEehfmHhGyq6mmNzlYbmZjGbso9U0VRi1GgSj21+8baNwuri8kNpi14/j
	zqig5wi6ZzbNNNMc+TOyVeZWUQLmEqrzLDoBftjtT5JZ3pt8j8Q3Ms2Sw=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app1 (Coremail) with SMTP id TAJkCgCHduXaOi5rzSQGAA--.22731S2;
	Fri, 25 Dec 2026 17:43:56 +0800 (CST)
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
Subject: [PATCH v15 6/8] pwm: dwc: Track the input clock rate instead of its period
Date: Fri, 25 Dec 2026 17:43:52 +0800
Message-ID: <20261225094352.386-1-dongxuyang@eswincomputing.com>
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
X-CM-TRANSID:TAJkCgCHduXaOi5rzSQGAA--.22731S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww4DXF1DJrWfWw17uw1xKrg_yoW8tF15pF
	4DAFW0krWvvw1jg3Z2vF1S9F1Yka17XFW7KFWUKws0yFyaya17Wr4UKrZ5JFZ0qF1xuF47
	Kr1FyFySvFWYyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	CI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUjW8BUUUUUU==
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

Store the rate of the input clock in Hz instead of its period and
convert between nanoseconds and clock ticks using 64 bit
multiply-and-divide helpers.

The default remains 100 MHz, so nothing changes for the PCI driver.
The bus glue can provide the rate before the PWM chip is registered;
it must not exceed 1 GHz.

Signed-off-by: Xuyang Dong <dongxuyang@eswincomputing.com>
---
 drivers/pwm/pwm-dwc-core.c | 7 ++++---
 drivers/pwm/pwm-dwc.h      | 5 ++++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
index 57898d1368333..d331b52a1b5c2 100644
--- a/drivers/pwm/pwm-dwc-core.c
+++ b/drivers/pwm/pwm-dwc-core.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
 #include <linux/pwm.h>
+#include <linux/time.h>
 
 #include "pwm-dwc.h"
 
@@ -31,12 +32,12 @@ struct dwc_pwm_waveform {
 
 static u64 dwc_pwm_ns_to_ticks(struct dwc_pwm *dwc, u64 ns)
 {
-	return div_u64(ns, dwc->clk_ns);
+	return mul_u64_u64_div_u64(ns, dwc->clk_rate, NSEC_PER_SEC);
 }
 
 static u64 dwc_pwm_ticks_to_ns(struct dwc_pwm *dwc, u64 ticks)
 {
-	return ticks * dwc->clk_ns;
+	return mul_u64_u64_div_u64_roundup(ticks, NSEC_PER_SEC, dwc->clk_rate);
 }
 
 /*
@@ -317,7 +318,7 @@ struct pwm_chip *dwc_pwm_alloc(struct device *dev)
 		return chip;
 	dwc = to_dwc_pwm(chip);
 
-	dwc->clk_ns = 10;
+	dwc->clk_rate = DWC_CLK_RATE_DEFAULT;
 	chip->ops = &dwc_pwm_ops;
 
 	return chip;
diff --git a/drivers/pwm/pwm-dwc.h b/drivers/pwm/pwm-dwc.h
index 0f02b211de6d5..1f2a3a69c437b 100644
--- a/drivers/pwm/pwm-dwc.h
+++ b/drivers/pwm/pwm-dwc.h
@@ -27,6 +27,9 @@ MODULE_IMPORT_NS("dwc_pwm");
 
 #define DWC_TIMERS_TOTAL	8
 
+/* Rate of the timers' input clock unless the bus glue knows better */
+#define DWC_CLK_RATE_DEFAULT	100000000
+
 /* Timer Control Register */
 #define DWC_TIM_CTRL_EN		BIT(0)
 #define DWC_TIM_CTRL_MODE	BIT(1)
@@ -55,7 +58,7 @@ struct dwc_pwm_ctx {
 
 struct dwc_pwm {
 	void __iomem *base;
-	unsigned int clk_ns;
+	unsigned long clk_rate;
 	struct dwc_pwm_ctx ctx[DWC_TIMERS_TOTAL];
 	bool has_0n100_mode;
 };
-- 
2.34.1

