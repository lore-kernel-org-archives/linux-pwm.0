Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148067;
	b=lg5a5jhRMzKAd4e7p/+q+0LJRz/5YDGHyPJkr44h0DRJdva4j8fNWDSKz9avsO1tDZW2
	 vSp3e44zbI2ixqmtsAZBubroIIQgPjCnvLMnQYb2as1k1DOxgj5EStw0EzH95suHV1IoE
	 VvPQXlPfNmEZVuP529KDtY1TntRZFAHiOySXUZvIdDdao3xYqtjDZehaNhDlHVMTEfUPi
	 2wOd8wxJjVPQi2qu2hASw5u8QKP5dTYpCodbMps6zCkhz6fo5iVV/m2IWEHaT3fMECntv
	 0MSlnfU60mPfAml0w4/WKeQIVFf+DaY5hOKSHXJeL8dZHpjEu+ECAIxRBDkNyW+h8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148067;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2VSwukR/s/eoPVctNncyc396QW86iUGWuv6QG4zt9I4=;
	b=Q9mNZ5moUHlHsDs7AQw91NYOF8tGim8k5EA6LY0gpmON0Vdya7KYx+gRpkm+c6rdV084
	 PBZWbYpCl9k4IGA4a8c5zAPK/k2ss/H1IPIEfIkjWX54GpuMfGPMJ0dbydn/6esc1XIz2
	 sOlgbxtEmUXSW8kHKg3S+jyGA/QbG1kGt/6X4DCsqZwLKR1/dc464qSWEiZB/GgQz9UTB
	 NFclfI7NQ9V08OFGUgPX2ktY7vgTIfcDyH9BikFGsUZsxHIxIIrrpUNRsfuRCG4FSdU70
	 m28Ccvy4Ut8/WBhmLh62tqXkLTTGXz2Tmj9d7oHTDhnf4GdERzrGwfb1NpY6dmJr28g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=itm1Yk2I;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B75606A32F;
	Sun, 13 Dec 2026 07:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B75606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=itm1Yk2I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2V
	SwukR/s/eoPVctNncyc396QW86iUGWuv6QG4zt9I4=; b=itm1Yk2IAZ6A/1q6Pl
	7qLAk+3xYvtd0MPXLdvsXl0a9tp9WCx58Ftm/5xYarESJfDtYqR6n6Wj+eMoPXmb
	YInomIW3PjzbOenA5V+riGfCcbr0mclyV6ah8dpL5TRo+/nkBqLXjQl6BQPCAnqd
	r75Zold4azxHKqf8iF42XH3lU=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD335FsTR5rbj+SOg--.63110S2;
	Sun, 13 Dec 2026 15:46:52 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pwm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: mxs: Disable clock on invalid period divider
Date: Sun, 13 Dec 2026 15:46:52 +0800
Message-ID: <20261213074652.408-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD335FsTR5rbj+SOg--.63110S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4rtF43Cw45JF4UAw1UZFb_yoW8tr1fpF
	WUGrWIvFWDXryI9anrZrZY9FnYv3yIvFWak3yrK3WYv3WayFyDWryrK3s2vFWSyF97Cr1x
	Ar4IyFyUA3WUCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrdb8UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9AzQvmseTWzUSQAA3f

From: Yi Lu <amatri@whu.edu.cn>

When a PWM channel is currently disabled, mxs_pwm_apply() calls
clk_prepare_enable(mxs->clk) so that it can query the clock rate and
program the hardware registers.

If the requested state->period is too large for the maximum divider
(PERIOD_CDIV_MAX), reachable for example via the PWM sysfs interface,
the divider search loop returns -EINVAL without disabling mxs->clk,
leaking a clock enable reference on every failed call.

Track whether mxs_pwm_apply() enabled the clock and call
clk_disable_unprepare(mxs->clk) before returning -EINVAL, while leaving
the clock running if the PWM channel was already enabled prior to the
call.

Found by static analysis and compile-tested with CONFIG_COMPILE_TEST=y,
CONFIG_OF=y, CONFIG_PWM=y, and CONFIG_PWM_MXS=m.

Fixes: bf29c2ff82fd ("pwm: mxs: Implement ->apply()")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/pwm/pwm-mxs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-mxs.c b/drivers/pwm/pwm-mxs.c
index e1a3df6..a84ce79 100644
--- a/drivers/pwm/pwm-mxs.c
+++ b/drivers/pwm/pwm-mxs.c
@@ -50,6 +50,7 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 			 const struct pwm_state *state)
 {
 	struct mxs_pwm_chip *mxs = to_mxs_pwm_chip(chip);
+	bool clk_enabled = false;
 	int ret, div = 0;
 	unsigned int period_cycles, duty_cycles;
 	unsigned long rate;
@@ -65,6 +66,7 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		ret = clk_prepare_enable(mxs->clk);
 		if (ret)
 			return ret;
+		clk_enabled = true;
 	}
 
 	if (!state->enabled && pwm_is_enabled(pwm))
@@ -78,8 +80,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		if (c < PERIOD_PERIOD_MAX)
 			break;
 		div++;
-		if (div >= PERIOD_CDIV_MAX)
+		if (div >= PERIOD_CDIV_MAX) {
+			if (clk_enabled)
+				clk_disable_unprepare(mxs->clk);
 			return -EINVAL;
+		}
 	}
 
 	period_cycles = c;
-- 
2.43.0

