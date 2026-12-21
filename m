Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797850685;
	b=yHajyy/Z0ND0GaJa7zNYFF51NBIbGUJInhauvW9bFnrtKDkguvAlhsKm2M8t5wMbZmGe
	 X1VUjScgJxubRmJ1XbA0+euY9+zSBMVefhuqm+tQ3nBVnHKJ4hhxZdpG2OZRySroaMUcb
	 Qq5LGYJH785nljrZBd2w2CUgrU0NnsEK8D4erIT2U0IKLcMTSgiG1mmnLv1dUNM/yftlM
	 hrV6myM0Nn/izrMWAvA20dekeOb4vMBkRphWyd+eTOUgMnbt2qETfcvHx/VX8XRF+lHAV
	 5E2U2ltGpMH9Tk+e0ycWVkF9mXGwPGL+tAgR0mi3DNUXqTMYPG45gdhxwZgxfG0a1Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850685;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gt9rgIroiAw2uD9+gRYey4wg6nizpGuDlVSNINYSIEA=;
	b=i2LpMKgcZ1lpcZoPRUQmV8amHWT23aVdlIExxZ784NYVQ5nlXOOeCvlTfVWRSxRYMhYq
	 0G+laXMK9DxY3nmYLGc0WUCFGZYXvblfwhT3X4cF2SqgL/R6ajQWK6hvDaslSBZh24Rz7
	 RuzPAU+AkQvvkYr6Iph9oWx9tBeG6nw/Z/r13DrZpXEvYEWq5C5NUOAVJenkjXBABqF/g
	 1iGmyc8Ft6eoCSsg7ihuhRaBl7/4tZWLOfSaGt/yD4U6y6iIs99BfA1K4L/nuOy6UXzXO
	 86sUu0xS8CbcBCgAGTlp/2QyvRpAtPHWPjBou5mTiBpV/MU8+p4QhbzpBoiHsr5t0RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvAuQzyo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07025606A684;
	Mon, 21 Dec 2026 10:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvAuQzyo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797850684;
	b=z1cyG+ERRS7mD83IN1xZzIXPBW6ozrCeMYah/tebFYvFxP/0GXV5FMHqzV9s+H9uofCH
	 PirK7KxQIhdVaWAAY/LEldMM7cJ5Fs3PO0QVqbBDT0CFB3FIfzAbbq9WOGVAUn2d7sGPA
	 eANRwjP+nuCKjku7LsYpB3L8R1v/rTk/FROiKvvoRawosZkotJV/1glZsJmYSuLC1GtQK
	 LNFcWKDx5/KC6yJewU6t/fNyu60vKViwYgl5bsTcpEX/uZan4XqShjENWa6vzA00ayGrK
	 UKVzy7Y7I1rslgb32/tZrI6HTPxPmzEJLugfdrrODDZ2TEvL9+mdYCrTlnz6YGx1hJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797850684;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gt9rgIroiAw2uD9+gRYey4wg6nizpGuDlVSNINYSIEA=;
	b=HUAqNFGbx70JB+XG3F5du6goTWr7fqjCWs4IVyIo4t9z2FJBokAH88XIff2gmeVx23qD
	 AdI4the72O9mizENQs0ncPpwuRd3a13x3LsDVaWDU+rFkKlwTI+HV1h/7WHXXHmdmCU3j
	 PMwh58Rg9YSdLu0Gre4/DhnF/34DhIjiqW+lw+5wZlRFkid5UUMDmjV+T+T8BdElqg5Df
	 ZBiTc2wtZiYQXdK/hWqkEwouZYVIwt11gsdZz2kXoSYrHc82kBkIVeV2oScDOuqJCS/YM
	 /YTHvrZCDtFmOtaiM09cWX+QL1CurxbYiC+Y7u/ikPShBg0iaDztv/Q3mp5HJOzazlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D183D1F000DC;
	Mon, 21 Dec 2026 10:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850684;
	bh=Gt9rgIroiAw2uD9+gRYey4wg6nizpGuDlVSNINYSIEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GvAuQzyoYiWreVi37RpGO/2mrWX9qNTcmUBFVPDDmmWpLxncefkWPq4BGnJ2KvsHm
	 R0msDz6JnpyUlspELKtcqBmR7OX0WA5lB3vIqIPQmvHoGEGnKe/ohH0tCSi5Yhk+RS
	 qLET8VC4yA+Uk3t9Y22AVt3GzgDvT46saN4hzuYx7t620xbOLzgASKSISHwMpzKMuA
	 mW/9ocWSwRjYuBHUbmD9t2UH1jCu7XBPOYfU6i0GNV3q0Kw/Urbg/a48mn03nowYoH
	 wXK8gU21IfYGyW6Dg4FdbRVSrzCd2NnxmNsgqk7Vn7cL8LILAjys0Iq2AjKjJhrJsx
	 bDs4S0GUbNY2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61BDF561CF;
	Mon, 21 Dec 2026 10:58:03 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 21 Dec 2026 10:58:01 +0000
Subject: [PATCH v7 3/3] pwm: meson: Add support for Amlogic S7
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
Message-Id: <20261221-s6-s7-pwm-v7-3-44a0e167d1a0@amlogic.com>
References: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
In-Reply-To: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797850680; l=1238;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=JMZHu85I0dDWxvM9g7Xamu0mOhX7eh+EBuLSvwHPuPs=;
 b=bb4yLRGjUp+WPppyLE5if207MVf+tWfyzeC16lajmgtgFZWl5eAy5B6UbGqqdW1dJ0RgLGnlR
 RjvKLM/M4GPCqeGpbY9Add84n2arFLTz7D6i9cmybYL3w9YwHSAes84
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add support for Amlogic S7 PWM. Amlogic S7 different from the previous
SoCs, a controller includes one pwm, at the same time, the controller has
only one input clock source.

Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/pwm/pwm-meson.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
index 2f098fb9d4c6..8bdfa128cee3 100644
--- a/drivers/pwm/pwm-meson.c
+++ b/drivers/pwm/pwm-meson.c
@@ -653,6 +653,13 @@ static const struct meson_pwm_data pwm_s4_data = {
 	.npwm = 2,
 };
 
+static const struct meson_pwm_data pwm_s7_data = {
+	.channels_init = meson_pwm_init_channels_per_channel_clk,
+	.has_constant = true,
+	.has_polarity = true,
+	.npwm = 1,
+};
+
 static const struct of_device_id meson_pwm_matches[] = {
 	{
 		.compatible = "amlogic,meson8-pwm-v2",
@@ -663,6 +670,9 @@ static const struct of_device_id meson_pwm_matches[] = {
 	}, {
 		.compatible = "amlogic,meson-g12-pwm-v2",
 		.data = &pwm_meson_axg_v2_data
+	}, {
+		.compatible = "amlogic,s7-pwm",
+		.data = &pwm_s7_data
 	},
 
 	/* The following compatibles are obsolete */

-- 
2.52.0


