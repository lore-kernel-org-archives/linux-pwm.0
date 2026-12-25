Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=123.124.195.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191857;
	b=wfPyzSO5dyFXQ1xLpQDfsLAU24fxpAaz8jdNz1qt5Hh8yE1qZjhruUbfjLHPd8q0OjoR
	 LD4e4FplqhxT5krLQGiRELGCG8M5tDB4MoK5dIEshGsf4Q3Gd1ysFAtRz/dDvapgOwfLu
	 2NTWKRXIAJWAQ/s4vmQJH/SmRhfQXA2aCqWgyOrfWRrKc4KNSE+oKVXx4mtaoEhpcnTRJ
	 OchNaOYR4M4fwzgtoYz3yCgb9B2UwMWQwwyeQHESpqtkdBLZVaIk3qkDRW3Y6m7SPLKsk
	 9ytpdZfX/nFm5jiPS0ozyVEtq93mnDmfwp/h9OSJ17ffomZEvMI01IewYi/jCH5nvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191857;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=TMQFI2Ezjsrtqbm2Z/2SqEhK060/4z7gNd3o3aO1kvo=;
	b=PucwrdL9V/V/gx4AIx4tu0rJ6JG4Md9h4U9o6K2bzZw8sb6FatealJp27E5h9HNdsw0v
	 b9Nptz3d1ZbWy6NsawIWewZfnvrffgb4V9MMdi0Ohx3XKj6UqWLsFmLN1a/0XbdLFB4iU
	 uFwHubKSi2MpZ1rylVVRKEhQ5vHgtjrZ2R9Xp/ExLTP+tQW6ZFYV5jh2wq4guwYdsKJlf
	 fs+PMeutMgBzfWZCJ9WTX0mle5aNX8AUfnfM+f4DNv6MZ7L6ZfZBwrWA1+vmoo85dysmq
	 OjLi69qIDtD3Ho78wNDU7aWGUZy9MfrkqVubDjQjEfF+E8no38NF1URn/mTnMyGmRmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=qOLeLtVM;
	arc=none smtp.remote-ip=123.124.195.78
Received: from mail.eswincomputing.com (mail.eswincomputing.com [123.124.195.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE20606A31A;
	Fri, 25 Dec 2026 09:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=qOLeLtVM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=TMQFI2Ezjsrtqbm2Z/2SqEhK060/4z7gNd
	3o3aO1kvo=; b=qOLeLtVMK7NGcqtXD2vfJ6A0YM/5G36jWmo3N1t7yBmzlxoryo
	Y9iIf5QfxY6TGww5JBjjSayK2Vzco6zdRBGW8KzYRXDiN4QvQ9GA4V1F1VWcNlUM
	8vJtM3/Lb6sw6+h1kbm8XAq6yCc5QqXEfgzVTh5XjgITr2ksEJvVYrTs4=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app2 (Coremail) with SMTP id TQJkCgCXUBrnOi5rlyMGAA--.5043S2;
	Fri, 25 Dec 2026 17:44:09 +0800 (CST)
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
Subject: [PATCH v15 7/8] pwm: dwc: Read the channel count from the npwm property
Date: Fri, 25 Dec 2026 17:44:05 +0800
Message-ID: <20261225094405.403-1-dongxuyang@eswincomputing.com>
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
X-CM-TRANSID:TQJkCgCXUBrnOi5rlyMGAA--.5043S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww4DXFWxJF15tFW3Zr1UWrg_yoW8ZrW3pF
	srCF4YyrWktF1xX3WfZFn7C34Fv3y8XFW0krWxKw12vw47twn2ga15trn09F4UAF48uF43
	Cr45KFyUCFW7Zw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

The number of timers implemented in the IP is a synthesis parameter
and may be smaller than the DWC_TIMERS_TOTAL (8) channels that the
driver currently registers.

Read the optional npwm device property in dwc_pwm_alloc() and pass
the channel count to devm_pwmchip_alloc(), so that only existing
channels are registered. If the property is absent, all 8 channels
are registered as before. An unreadable or out-of-range property
causes probing to fail instead of being silently ignored.

Signed-off-by: Xuyang Dong <dongxuyang@eswincomputing.com>
---
 drivers/pwm/pwm-dwc-core.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
index d331b52a1b5c2..7652e05ed989d 100644
--- a/drivers/pwm/pwm-dwc-core.c
+++ b/drivers/pwm/pwm-dwc-core.c
@@ -19,6 +19,7 @@
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/pwm.h>
 #include <linux/time.h>
 
@@ -312,8 +313,26 @@ struct pwm_chip *dwc_pwm_alloc(struct device *dev)
 {
 	struct pwm_chip *chip;
 	struct dwc_pwm *dwc;
+	u32 npwm;
+	int ret;
+
+	/*
+	 * The number of implemented timers is a synthesis parameter. Without
+	 * the optional npwm property all channels are registered.
+	 */
+	ret = device_property_read_u32(dev, "npwm", &npwm);
+	if (ret == -EINVAL) {
+		npwm = DWC_TIMERS_TOTAL;
+	} else if (ret) {
+		dev_err(dev, "Failed to read npwm: %d\n", ret);
+		return ERR_PTR(ret);
+	} else if (!npwm || npwm > DWC_TIMERS_TOTAL) {
+		dev_err(dev, "Invalid npwm %u, must be between 1 and %u\n",
+			npwm, DWC_TIMERS_TOTAL);
+		return ERR_PTR(-EINVAL);
+	}
 
-	chip = devm_pwmchip_alloc(dev, DWC_TIMERS_TOTAL, sizeof(*dwc));
+	chip = devm_pwmchip_alloc(dev, npwm, sizeof(*dwc));
 	if (IS_ERR(chip))
 		return chip;
 	dwc = to_dwc_pwm(chip);
-- 
2.34.1

