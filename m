Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147979;
	b=b0sJ7LQaddirQRMQ83rb2KiU6ZZcJ8g7q2OZsFMZBqF7zx+KyWjknMWIm81WjLHZbcFs
	 kaDG+q1rh7cx5PZwMrJ19ae0W+b5/X6lyH1eBwH6PdMOOgmxzkxla1ZHuR3y5yQDeL+O2
	 kz5Kp7gVpidkHcuVLxJthONe7qDBbtiiZu2Lv7ejKPykLwzn7Xx4F9CgfRvMzOmQ2TLrN
	 fn73VaBuez/JlLPN9BZp12EDaE8tMpIvXkZCmxdvBNt1MwPWjucU/ZXO8mzXwrbhf9cnM
	 L56wdXV6UrKzbQfE8y1WbFfRLxv/QbPOPMFbrZzJgZU3fr6L7Y5QNQ/579+kAAhKKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=0v8m+5qIC2eUy5hI3A6EzLe/RwZNsVG/+LLeQpr46os=;
	b=ou4l4VxHgFv/XIdhBgQl1auTEGeFPc5NiK7dcWZoeIkrAITuPrVpFibiMF1Py7Au40wY
	 gv2kfVrzeWg2rSS+5kv9xm+MLcm4gcWAN5GHHWZ9QD13SN8fxVrz81hzoZwGGiihqQdeR
	 I4JatDVE3bO9B3CTehLOD6GB1u0VuR8hi2hcbt29gcRSgRI4KygPFuyiP+dxUsUvd4LuR
	 5mvvgnOb6aihxDLJs48yxZxspprAsxiL/0Y210ETg8IRruHN1YzKPOqoOwLIn7xpRSUjN
	 mylIpSscUTl3GtNsHuMpyXVUi8NdWvpmqMNI1dTSiawlc6bHpSCGA498WZQO6EOtXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZGOlwAJ;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D32606A331
	for <linux-pwm@vger.kernel.org>; Tue,  1 Dec 2026 17:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D32606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZGOlwAJ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so60831965e9.2
        for <linux-pwm@vger.kernel.org>; Tue, 01 Dec 2026 09:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796147977; x=1796752777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0v8m+5qIC2eUy5hI3A6EzLe/RwZNsVG/+LLeQpr46os=;
        b=ZZGOlwAJbH5RlWNmw8xbmDMJD0EdWXq8w1V6uVGsfkQnj8kjJJqR6yZjmRf9wOHz2J
         2gRsCyYiUAp7r51XxkbjCNsGA4PSh6qX3uEuCOsSCAFpFgkr8QxbbAUYuwj0Si48QIhN
         Vh0Hqp+JTspWCBG8WYIvfG3Z7+jc/tjgSDvRkL6XVJsgJPBKD/bWirBmrrG7sD+Hm5T0
         mRnoyH1rjJRu0ydK2qkVgwdArc6rIPt2ZIzdSM1/KQRnmCNodheLhb05l64fJPhBMAZb
         ltK04LBLgVbu0AN83nu8tt3CSj/z9QOCHsE90q6IaVsV/hHyh66DgtFSy1BpEBCjhkLG
         xrzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147977; x=1796752777;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0v8m+5qIC2eUy5hI3A6EzLe/RwZNsVG/+LLeQpr46os=;
        b=JVz2hZ38E1bwo2VcndkH5TgI6mYjWlYebTSc07Lb5fPjcGpBUmPEHMsmtyOhgmsMnL
         IE9d1ktu3OiNA1EtPWvHa6OFBBqWQaexT+5M3Bg8kXaMdt6iQpfx2d+i0KGQ7ZNYAqAP
         BuHHdGtmuDDPl31qGwdVqeH7/mnT3OAcegJNJaM5c7zASztFnAmF2K9rxIrNHVXQQxMd
         Dr2MoHv7WVddDip57ewr4z/ewUZDixz/PWt0nVs+0/0F3NM35lstOin4oq0LWJKM05L5
         /L2A3zjWITAm4kkQQpFkyrtXDWYPYNlB3PyaD9fnjharUe4KJ9kDMnAcJePinkRxx81S
         rwPw==
X-Forwarded-Encrypted: i=1; AL+hErG02GiRwF9XnSy4/h7dQB/jY5kIup1oKsQUbOLljkiQybTvnuB7bra6doAuwrK7ZASPXAyS3MHxnZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H6zVuZPUJBBDV51/NSzQxnOGrrdk331H6vfhprR0VtJfDYzDU
	jWkumoK4p8HXsYslvm3QJQyu0PRRck5EKcqGP0WW0RlZweJxfd/huh2M/wmOZqPHxwycPM2Jalc
	LjucS
X-Gm-Gg: AZFdTZd+HntcZpJEP0d3thVo+K93YwSEjqxL9RcMzy3PuWr+7g1Q+H2OyiJ+xyCWIT5
	abNaLtY1/heMRW2LisTHrrpZVthDpOUAE6SiM4o8AbtlJHFHG2qfYSJRxhN21QjL1WgKnHpS6XX
	F4GZvNDi5GVwgCsTN/W8ga/8gigdHJ688WsUQJd9kv8siBw9y/iK8wVXARWfya6oI2yVEssdM+m
	Vl3Qb5kRgAauoBQqnuJVpldWVl9OFRtbwfoOxul767mXIr5nwf+fXYdJCAnFMR9TD3t3Z0gkI0o
	z5Z6DE2LVac20e8F6uUQgi7fULMrDJ0QurOuFMEB5gm6pD7F460W1ZLThYUcXCZ7mmiD0SeL5eV
	TpdaWZ5FHlRUnf549j+tZ5Q7GUcqoOkUZIRb5r7R2+VBtw2v5krMJn/CWgMTCZs+0CPWRMNe+oS
	Cs4iNv6AqNdSgzCEh5sy1Q/jdZp31cPiubCZyUqW74tMARnv80H49RYauI1IS/gXUxrUstEa+UP
	1mOFqJgZQH4GEB6Ofd4JM8VyPMug7tWjL1k6QPRBR/2HCcwLuFGie5e9kdkofEs49cwsf4DgKiI
	JUHuoitN5GAtgzUUEewyNFozR0HKoCr5sarvUFSdQPWVPVDWrkCZjsrDHIc9uy5YfEynlLPqHvJ
	5vHlmUoc/ME67Zg==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr615252445e9.14.1796147976978;
        Tue, 01 Dec 2026 09:59:36 -0800 (PST)
Received: from localhost (p200300f65f125a080096efb9fc8f47fb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:96:efb9:fc8f:47fb])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb906cdcc1sm663923065e9.2.2026.12.01.09.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:59:36 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pwm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] pwm: tegra: Make use of dev_err_probe()
Date: Tue,  1 Dec 2026 18:59:11 +0100
Message-ID:  <280e3b3af15fc6d5a9531639f9114ad79e2033c8.1796147495.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
References: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3696; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=ai/aKhBuS8Jf534Iz/uMYm3Dx1mjhMujtAlUGxX5Vfg=; b=owGbwMvMwMXY3/A7olbonx/jabUkhmx+rk9LCm10Mwz7Ps10VC7ndLv+XGvvp7lxfot+ZimsU sqebP2lk9GYhYGRi0FWTJHFvnFNplWVXGTn2n+XYQaxMoFMYeDiFICJWDSy/5UQuPrnjFWwZb+0 can5524BQ9nn5QH9B3jWhlr3bgjr7/j35X3ob46cFrGcytgza/I+WGaujVQ+W3VoZ9AN5XlPf85 N7TzL0afcFNP+THadyWEGFceS27uOT/issju5YobG7/QinXI3q1ksy22Lr2TV2vs+eb/Kubh6hc 6H2+GRjy61fnbfHb3d+NNkh00JeQe5LxRF9Cuul3qr+3vmjQS9hpqHl811fJ+9v9b7p//Mygflq 2WWrnESLZk+PyqkvHe9rHzMHdmInqjTkst275e8dmXO7ahj5452/pOe5deWUHvY7mjuFT+WiAuT WNif9ak4VqYmGkowdGqFbKlwblaO/DiP18LL85xyetdsAA==
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Usage of dev_err_probe() is more compact than dev_err()'s, emits the
error code and handles -ENOMEM and -EPROBE_DEFER properly. Benefit from
these improvements.

Also add a few messages in error paths that lacked an output before.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/pwm/pwm-tegra.c | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/drivers/pwm/pwm-tegra.c b/drivers/pwm/pwm-tegra.c
index 5cdbe120ba2d..804036120f38 100644
--- a/drivers/pwm/pwm-tegra.c
+++ b/drivers/pwm/pwm-tegra.c
@@ -316,14 +316,15 @@ static const struct pwm_ops tegra_pwm_ops = {
 
 static int tegra_pwm_probe(struct platform_device *pdev)
 {
+	struct device *dev = &pdev->dev;
 	struct pwm_chip *chip;
 	struct tegra_pwm_chip *pc;
 	const struct tegra_pwm_soc *soc;
 	int ret;
 
-	soc = of_device_get_match_data(&pdev->dev);
+	soc = of_device_get_match_data(dev);
 
-	chip = devm_pwmchip_alloc(&pdev->dev, soc->num_channels, sizeof(*pc));
+	chip = devm_pwmchip_alloc(dev, soc->num_channels, sizeof(*pc));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
 	pc = to_tegra_pwm_chip(chip);
@@ -336,23 +337,23 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, chip);
 
-	pc->clk = devm_clk_get(&pdev->dev, NULL);
+	pc->clk = devm_clk_get(dev, NULL);
 	if (IS_ERR(pc->clk))
-		return PTR_ERR(pc->clk);
+		return dev_err_probe(dev, PTR_ERR(pc->clk), "Failed to get clock\n");
 
-	ret = devm_tegra_core_dev_init_opp_table_common(&pdev->dev);
+	ret = devm_tegra_core_dev_init_opp_table_common(dev);
 	if (ret)
 		return ret;
 
-	pm_runtime_enable(&pdev->dev);
-	ret = pm_runtime_resume_and_get(&pdev->dev);
+	pm_runtime_enable(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret)
-		return ret;
+		return dev_err_probe(dev, ret, "Failed to runtime resume device\n");
 
 	/* Set maximum frequency of the IP */
-	ret = dev_pm_opp_set_rate(&pdev->dev, ULONG_MAX);
+	ret = dev_pm_opp_set_rate(dev, ULONG_MAX);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "Failed to set max frequency: %d\n", ret);
+		dev_err_probe(dev, ret, "Failed to set max frequency\n");
 		goto put_pm;
 	}
 
@@ -363,8 +364,7 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 	 */
 	pc->clk_rate = clk_get_rate(pc->clk);
 	if (pc->clk_rate < TEGRA_PWM_DEPTH) {
-		dev_err(&pdev->dev, "clock maximum frequency out of range\n");
-		ret = -ERANGE;
+		ret = dev_err_probe(dev, -ERANGE, "Clock maximum frequency out of range\n");
 		goto put_pm;
 	}
 
@@ -372,10 +372,9 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 	pc->min_period_ns =
 	    (NSEC_PER_SEC / (pc->clk_rate / TEGRA_PWM_DEPTH)) + 1;
 
-	pc->rst = devm_reset_control_get_exclusive(&pdev->dev, "pwm");
+	pc->rst = devm_reset_control_get_exclusive(dev, "pwm");
 	if (IS_ERR(pc->rst)) {
-		ret = PTR_ERR(pc->rst);
-		dev_err(&pdev->dev, "Reset control is not found: %d\n", ret);
+		ret = dev_err_probe(dev, PTR_ERR(pc->rst), "Failed to get reset control\n");
 		goto put_pm;
 	}
 
@@ -385,17 +384,17 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 
 	ret = pwmchip_add(chip);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "pwmchip_add() failed: %d\n", ret);
+		dev_err_probe(dev, ret, "Failed to add PWM chip\n");
 		reset_control_assert(pc->rst);
 		goto put_pm;
 	}
 
-	pm_runtime_put(&pdev->dev);
+	pm_runtime_put(dev);
 
 	return 0;
 put_pm:
-	pm_runtime_put_sync_suspend(&pdev->dev);
-	pm_runtime_force_suspend(&pdev->dev);
+	pm_runtime_put_sync_suspend(dev);
+	pm_runtime_force_suspend(dev);
 	return ret;
 }
 
-- 
2.47.3

