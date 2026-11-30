Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045769;
	b=L2og3lLYN3kyjcpuJjfM9ZnGZHpaAI53pdYdB4oBq5VD3mAwYHahkqRHH/6TlO4sqE6u
	 +8gUuamg0LDIkOBGhJm7Z8m7r3FXwRo+mMoYHtcAQIfJpH/Qc8Q8ryZf9kScrvmLsTuHW
	 Aatm62C1C11kIW+jU4dloOqf7Bv6nGHQuNxodFMvXYWJVAiC9zd1rrFJRPi6VFxWh1hES
	 zXwb0Fn2u9pe35514wtMJC4tWuILIrirCDvMZQpPRvHJLsOaNsFiJUSghQRZJifH0ToBW
	 5OU9eJj9z4J8txzCTFmXSUdOi2nHHz0JXiB/dB98stLkBEcLkNiTaM5QwNYxx/sAE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045769;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QjzZSKkOSBsivpuiVVHtnmmsd69xcDULNFeRK/GfOqo=;
	b=JGfXkTqd5BsdticfFHWU83UfTW/RpyeTbeTQ2mbDpcwtZ6rD83X1OWxGGEJl05UT0dV+
	 3G4O3zWORrTZRIiTqiIT79gJkYAEqvBfupMc0b8HC+2sgeHZDHUUPPbZdaB1jsZZ2ZCiw
	 KARftjHcdOO6zLQRlyXWXEtpJKUqihFtOlbRrqARJiVIqCWH5JHZxBsWi0BMoK+aovL4K
	 +Dkzypt43ODKNfXS2/4EGbxit3JKzKra7Aa8yjJT+o2Lbw7EMkIg6tF1ZJ9TCVWMTS0w8
	 iK/5HGDstSlLBiwQIfmlUGrapLpZY7o+Lpz32g2XRnmHYcPCCBPq91dfKa6YMCcb6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YSWNNq65;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB57606A31C;
	Mon, 30 Nov 2026 13:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB57606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YSWNNq65
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Qj
	zZSKkOSBsivpuiVVHtnmmsd69xcDULNFeRK/GfOqo=; b=YSWNNq65DURPaoGLvR
	0FQBE+0OYFuzmmf8dgwoPG4sDnCyutAa/d43qaOsTeNKCOxpjrWcC/nOtIQwb5mr
	4WMBN4azCvS5M4qitxgTbRarIy96C0EhvMabsXhTeunU37x357rIqbiUDZwvYJF0
	K6RinJrmUrHsoJcssR92PbQVs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDHI2y7ew1rcoMoLg--.22076S2;
	Mon, 30 Nov 2026 21:35:56 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: ukleinek@kernel.org
Cc: linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] pwm: sti: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:35:53 +0800
Message-ID: <20261130133553.85948-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wDHI2y7ew1rcoMoLg--.22076S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4kJF48Aw1rWFWUZF4ktFb_yoWkGFb_ua
	1vvr1xJa1v9rn8Cr1UXF4Svry3tan8WF1ktrWq9wn3Z342vFnag3909F9Yq3srGayUJF1D
	X3yftF42v347JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUiSd7UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Rws9GsNe7y0YwAA3f

pwm-sti.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but PWM_STI does not select REGMAP_MMIO. The driver can therefore be
enabled without the required register-transport implementation and
fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 378fe115d19d ("pwm: sti: Add new driver for ST's PWM IP")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/pwm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 7297760..f92d68a 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -706,6 +706,7 @@ config PWM_STI
 	tristate "STiH4xx PWM support"
 	depends on ARCH_STI || COMPILE_TEST
 	depends on HAS_IOMEM && OF
+	select REGMAP_MMIO
 	help
 	  Generic PWM framework driver for STiH4xx SoCs.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

