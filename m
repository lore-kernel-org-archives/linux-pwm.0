Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313302;
	b=iF1ET1EN9Vb2aQ5rUQUWbQbt4s59OU8fYoBTRnyNNohh8mSNpnY4PLnysAXHnGi8vdwL
	 iVMzWXT/uCT7GEzdn8PMX5YFFMLZvNM/clsQjPy3+DZj5XVOr4bh8pAVgESpclMFbEYLD
	 W2Y785KKm67QzvU3n7VGErdKH+c6ChnC0W5aTrnIb8az9amL2U0xrF3i/TbOkag7GxdP7
	 Ov5b6W5r26CTl1Kfa6e9zSXBO3A8AoBr9LGP07hwkyiFsdQclkhYmBk3qeuWZOjYUY617
	 KZaruXydfpwu7YDDSdlYLEnRgnthkHDycqmLoQjpiU4sbVxndMp3m3QUx8EsZnyenGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313302;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Os1LstNdD2iaBDeNfg80PoISLt98oui+4IODbwOyNoU=;
	b=FwobZ+5lZkK7HntEip8T4rDjsoDP7UODH5Ml6po7rIQRV1cO+wbkhXtNQR3ybdktwELy
	 1v2MQ9+SsWTsRAPzCw2IcEztWI0Mi2y0mcxv7aCedI7vByoTzxbnE4llz7Vm2zQm3oJZM
	 J1K3sY7BIpQfE2ZvA4P2q4fDgWEaV+07DM36poSNaTvKmIqMsfzzJ2kjdZUwRHekKQ9aT
	 ijaS/fdoxB2Ixbr2mLsfmRMVmwl7Lu9Dsmuz9qfLx836B/lXW54hYyo7b/+J34MdR2Idf
	 J0F0/73oNI58f6xUvjLgp1kKi7N7htUsHYRY336X5z1DWsQIOFdaDeP4IufKfrd75Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jsElmNhT;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F63F606A32C;
	Tue, 15 Dec 2026 05:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F63F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jsElmNhT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Os
	1LstNdD2iaBDeNfg80PoISLt98oui+4IODbwOyNoU=; b=jsElmNhTNIaGYxCV+N
	ke1OwJTh2wh7xfNvWgPTu6xNkS6TE3udmP4Bow6t9da30z8QV8xJpo1s94W98Ep5
	78NWKPdxjU/TK7kKBTEw+GnPM/oYzt/DCCYvPDjiC30q442NRogT7ARpBtifobo9
	AlO9Hgev9d1yr+IqpF/3SqY2o=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA3W5bo0iBrNw+CLw--.54874S2;
	Tue, 15 Dec 2026 13:40:56 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Frank Li <Frank.li@oss.nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-pwm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] pwm: mxs: Disable clock on invalid period divider
Date: Tue, 15 Dec 2026 13:40:55 +0800
Message-ID: <20261215054055.376-1-cod2643377464@163.com>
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
X-CM-TRANSID:QCgvCgA3W5bo0iBrNw+CLw--.54874S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4xZrykKF45CF4DCrWUCFg_yoW8CF4DpF
	WDGrs2vayDXry0kanrWr93WF95Zw4xXFyak348Ga4Fv3WayF97trWrKw4IvFZFyrn7CF1x
	tr1SyFnrAryUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOUUUUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9AnRv2sg0umADAAA3v

From: Yi Lu <amatri@whu.edu.cn>

When a PWM channel is currently disabled (!pwm_is_enabled(pwm)),
mxs_pwm_apply() calls clk_prepare_enable(mxs->clk) so that it can query
the clock rate and program the hardware registers.

If the requested state->period is too large for the maximum divider
(PERIOD_CDIV_MAX), reachable for example via the PWM sysfs interface,
the divider search loop returns -EINVAL without disabling mxs->clk,
leaking a clock enable reference on every failed call.

Check !pwm_is_enabled(pwm) (which remains unchanged until the PWM core
updates pwm->state after .apply() succeeds) and call
clk_disable_unprepare(mxs->clk) before returning -EINVAL, while leaving
the clock running if the PWM channel was already enabled prior to the
call.

Fixes: bf29c2ff82fd ("pwm: mxs: Implement ->apply()")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v1: https://lore.kernel.org/r/20261213074652.408-1-cod2643377464@163.com
Changes in v2:
- Drop the redundant clk_enabled variable (Frank Li) and check
  !pwm_is_enabled(pwm) directly to match the clk_prepare_enable() guard.
 drivers/pwm/pwm-mxs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-mxs.c b/drivers/pwm/pwm-mxs.c
index e1a3df6..ece42da 100644
--- a/drivers/pwm/pwm-mxs.c
+++ b/drivers/pwm/pwm-mxs.c
@@ -78,8 +78,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		if (c < PERIOD_PERIOD_MAX)
 			break;
 		div++;
-		if (div >= PERIOD_CDIV_MAX)
+		if (div >= PERIOD_CDIV_MAX) {
+			if (!pwm_is_enabled(pwm))
+				clk_disable_unprepare(mxs->clk);
 			return -EINVAL;
+		}
 	}
 
 	period_cycles = c;
-- 
2.43.0

