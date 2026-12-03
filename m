Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268793;
	b=qHXR97IItkiqAopIodHUJzR+5LnDbinvmfKKI/kGKkyHeBzB+4L9Az0Phyn6uSE9nuyY
	 Tm4YDWn9ZJwyCb+NKk88C0SCf2DoTbFhYv/+WEm3xxKkGCMn0wI0Y1FJERlH+MH4SXyQI
	 uObpmWIfVyXUhYTKgceC8OP3rkqw0tdqVzHRJeKXZ7aX5RMcGs6+ELeRBNFIyeqjsbjYT
	 nZCgEws51Op+LmYrHVYmOILzM6CekN8RzE+2el1s/ofBER4EfsNLKFq9vdqmi/jQw+7Io
	 h9fi0iGx4+CO25jukiO+W9EYHbVf+UQrIhyL4Lb9iTJbJCO/uOvFqpQnRhlNksdTfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268793;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cdvZ6DBoppJ7gLiKgM6j36Kb7JRuou8yB6izHQGHZkA=;
	b=30v40NI+v7KBQ6Ph4P6dIBslnAbIdn4r0rZYcDQoVrL2XpOZGz+LXPgEtBV3WVRyCTbh
	 RI0x8Ah/fIy9SkCJDKj3D/szpQ+X/7Xz4Nivj2IDEs4Rj5Gm00q7Wtk9oLQ0Ui9axO78N
	 J2mEHqzXo6REUMY6mnpGkYCs5kCF6OjTQJE56bLsDr909q199GFjK8k9udYw2DPfR96Qf
	 u0AsOaaGG0tucWZG8LhZtOtDwiKAfD5tymCPMHrM25agnJY9LOQo4bZFFVPFNu5m6lS15
	 I1+V2Gg5Sm7Z3/Nni2aGTZv+hlpEQ7d0kF4HPwulEfAlLzjB9IuMbpY+/Q6NjYK6c0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H2T4+UCo;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E143606A32F;
	Thu,  3 Dec 2026 03:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E143606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H2T4+UCo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=cdvZ6DBoppJ7gLiKgM6j36Kb7JRuou8yB6izHQGHZkA=;
	b=H2T4+UCoceMmipCRkagAzmbd1fRIdV/a7iQB6E0EaC6zj+Gv95LDFXx0HkYY6s
	y8F8OoY4FSAmxGFXM0gONSAjdAsxAVfftclgOd50x8nBHh/A8Zq6zjzbyNTktGLz
	jDe6Rr/1QjdphpLcMbbikviTdbcB7O8WxN68O/mLx6RVo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAH7o_a4hBrtIJ7Jg--.45069S2;
	Thu, 03 Dec 2026 11:32:43 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Pengpeng Hou <hppiscas@163.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pwm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Subject: [PATCH v3] pwm: tegra: check reset deassertion status
Date: Thu,  3 Dec 2026 11:32:40 +0800
Message-ID: <20261203033240.57399-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:PygvCgAH7o_a4hBrtIJ7Jg--.45069S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF45uw1DXF1UKw1kKrW7Jwb_yoW8Xry8pF
	Z8Cry3Ary8tr4rta17ZF1rZFyrCrnxXrW7W3yFyw18Za1Yq342qw4aqFWjqFs8CrWDKFW3
	tr4Fyr1xuFWUZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR9jjfUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RvNlmsQ4tt49AAA3j

If reset_control_deassert() fails in tegra_pwm_probe(), the PWM chip is
still registered. Report the reset error and take the existing runtime
PM cleanup path before registration. Leave the reset assertion order on
removal unchanged.

The issue was found by our static-analysis tool and manually reviewed.

Acked-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v2:
Report the deassertion error with dev_err_probe() before unwinding PM.
Previous version: https://lore.kernel.org/r/20261014032027.9508-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/pwm/pwm-tegra.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-tegra.c b/drivers/pwm/pwm-tegra.c
index 6d468a673ded2d9109c6f46a43ffbf3ba5df09f6..17014be2c68124592cc57b1f5405d62ee9300205 100644
--- a/drivers/pwm/pwm-tegra.c
+++ b/drivers/pwm/pwm-tegra.c
@@ -393,7 +393,11 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 		goto put_pm;
 	}
 
-	reset_control_deassert(pc->rst);
+	ret = reset_control_deassert(pc->rst);
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret, "Failed to deassert reset\n");
+		goto put_pm;
+	}
 
 	chip->ops = &tegra_pwm_ops;
 

base-commit: d323c02b23e6fb5fa793da658ca11a50d9dfbee5

