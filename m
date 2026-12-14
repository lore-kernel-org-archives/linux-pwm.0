Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278366;
	b=TMYnf+fymnaU/XA6B2F+mhUgmGfAnc4wDvB9E/q87/fUk8a3ksyRiZosg977HniPrr28
	 vC5Woq8+btkRsl40p5SMdUNSQ32WceJExKWPAFC/qYJzqdsDHc5G3FXaClTa+U7DxYmyQ
	 eaVXGf4xRauUaDmfi4cS+lzN4TG+cxTTDFfVcgzp5Wa0erSmuRSHgeN+moSlaY+aGxn0M
	 MTCjs8OaxSF1j63yVzHQzhz+B/f3ykRI1wjX5JSyN8DjSKSMQ5hH4DsOQaw2KX2NUKNtY
	 d3qqQ/nmcRpJHEzepizlzqLsihxrIfyTFyINgRKU4/QIOmqhZ8+txJIcbwJCGcmyRmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278366;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mesa0wBsiTqpniIY/mBv9DlUlrBe/PMF2cs/cwPDB5Y=;
	b=pID/HdjNnE8DSmuB7L3hTXp1PIROBu9lkHrwV5YdPKPLme5rt0oECfHpuQDiyp+twu7y
	 iaIiwLBJfSwKCUXz8uedI8T1iTyEyvwLR6OEJljldiSfxq8MzNWAS0BH7Smv+63W/eV29
	 pTbavrmoQARM8f5F273sAia//epzWgUFpw2Sdd5X+4+NYO4QSd6oOTBW2KQtm56NXtyXZ
	 T5VtgaiJdPn+gyGjmwYbPP5sZupqO1fJSxnpFFhUIpbN3qdkSMUsPGRNZw7vsF7WD+0la
	 uTO/By1AQD03wnpMCSB3DSD/ZmP1IhqlzSQXaLZJTjDJ5WstP1A9KAfQm+jL3UQ0cpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLB7Yzyt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EB7606A329;
	Mon, 14 Dec 2026 19:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLB7Yzyt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797278366;
	b=nEkHaSWxosgNJtSuiuEXp3kRIgvwI+s/d4iguriyWscw0HKGr6U9F6s94pKk9b4CGGI4
	 v4vpqMl5jR63YfoHuEgqu0C7DnP6Xzja4kvj+JLt6m3omqpAu97pS+rxpeqd61ePhGLJS
	 12lby46IY936LNMrEbLDzX0AhG3Ps+O0seVV4BWgklXM0xSXuD5IspDKdymtHpsLtvl/P
	 FI4cqDls74cJdTywY+sRBnaXoC2qtp971HpjFU2b3VsRC3/Po3/nmQpj9PPhC77pFK25S
	 qUIAkGU40dQv45it78feGTOkEBtQc/iUx4oDf52ETCjt5cHlYdNz6+QQcwDtSL1YYoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797278366;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mesa0wBsiTqpniIY/mBv9DlUlrBe/PMF2cs/cwPDB5Y=;
	b=dZ2P7cPwJ4zRPIzzFBn8s5o+dY/wzhTU1+4pwzMedgA1s6HXnuLN/0mwDsnhOG/QzXuz
	 JO7ZRjtxran+qhGHcqUTK0ym1QEUJunJy9eAzkmHyMSTYf1ijHinyXIRbzrDTaNpW20wV
	 ecYP4X/QMQjRomM5G+yQ2vRSdjMZvzoAspq/3S7yvb6tHa4Em/hucdxUT0nKFprQUQhGd
	 yX/j50dwEuBcGrmippRjrnjFhyTSd49EqW3nkyS64jYjmc44t+yHy/7Me5qYltjH9p4Ok
	 cOn5cn9/Qz/0T9GWycuBdMCufm+LowTSItF7cYvrD6dy1mehVIE2Z473QUvmDkk7h1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BED6F1F00936;
	Mon, 14 Dec 2026 19:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278366;
	bh=mesa0wBsiTqpniIY/mBv9DlUlrBe/PMF2cs/cwPDB5Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OLB7YzytXSU1Hfqoj/NBSSFU7KFtF3DwtKoZ7Ya5/ubhaq+U0KL0IX8nxftCgfrIe
	 UG2MTG04CsqX8TSHMNavIcCNxMx57B+CyOGFdrMd0KHDwfkheAN7Zo39Hh3v95eTZh
	 IYhDz0IZ8Sfswf5uBV+35pK3ZArqvMLrhxi3YmIWvpQwonbaywBo3g4YsMBTvIKlGT
	 TwS02zsZaypCSUKW8B/pMSrUpUDxH2t7b+DnkDwuEgCd6ioRnYBCBal8XOvqtlk+oj
	 vRco1DxWEHr9YybcC1xhlrcQmwYGaklIa0UxVX3R1pHBqLFfRtlS87UIr4iymN36uL
	 /tnnFYjEjrtDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B3EB53D05;
	Mon, 14 Dec 2026 19:59:25 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 14 Dec 2026 20:59:15 +0100
Subject: [PATCH v5 2/3] pwm: meson: Add optional bus clock for S4 PWM
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-add-t7-sys-pwm-clk-v5-2-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=0HwKzkCNvDzRKsuMkaInzOKUTcvSEaeotS3UiTUc04c=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aC18zUXRdb9h99urd0H6dIe8mPoMart2/eX2glXBFh+
 /NRnMz7jlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAi3JqMDBO+fkhbUvq93Nuh
 2fGQhLKEp7gy182QCJ6DyQlTE3bqazMyvI+1LHy7ynHXos3pVzx6BdfukXwU8/xsp+qJ6pXvlq/
 9zAsA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On some SoCs (e.g. T7), the PWM controller has a system clock that must
be enabled to access its registers, in addition to the per-channel
input clocks.

Get and enable it with devm_clk_get_optional_enabled() using the
"bus" name. The clock is optional, so existing SoCs and device trees
that do not provide it keep working unchanged.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/pwm/pwm-meson.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
index 3a28c853089f..9ddcb6d56b41 100644
--- a/drivers/pwm/pwm-meson.c
+++ b/drivers/pwm/pwm-meson.c
@@ -559,20 +559,29 @@ static int meson_pwm_init_channels_per_channel_clk(struct pwm_chip *chip)
 	struct device *dev = pwmchip_parent(chip);
 	struct meson_pwm *meson = to_meson_pwm(chip);
 	struct clk_bulk_data *clks;
+	struct clk *bus_clk;
 	unsigned int i;
 	int num;
 
+	bus_clk = devm_clk_get_optional_enabled(dev, "bus");
+	if (IS_ERR(bus_clk))
+		return dev_err_probe(dev, PTR_ERR(bus_clk), "Failed to get bus clock\n");
+
 	num = devm_clk_bulk_get_all(dev, &clks);
 	if (num < 0)
 		return dev_err_probe(dev, num, "Failed to get clocks\n");
 
-	if (num != chip->npwm)
+	if (num != chip->npwm + (bus_clk ? 1 : 0))
 		return dev_err_probe(dev, -EINVAL,
 				     "expected %u clocks, got %d\n",
-				     chip->npwm, num);
+				     chip->npwm + (bus_clk ? 1 : 0), num);
+
+	for (i = 0; i < chip->npwm; i++) {
+		if (clks[i].id && !strcmp(clks[i].id, "bus"))
+			continue;
 
-	for (i = 0; i < chip->npwm; i++)
 		meson->channels[i].clk = clks[i].clk;
+	}
 
 	return 0;
 }

-- 
2.56.1


