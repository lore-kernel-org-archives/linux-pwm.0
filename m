Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797850684;
	b=vzAtF+6ObOASB5b3eMRJwyL9y1FwA5Kg7tACzBBe8tQ4CNwjrBkG5rDjCFTkcGonmL2K
	 4KlDvpaZKVE8BVjH5RBYmq5QuX+UNOLP23GEDjMPG1TURccSaIuE/gIuVj7nSj5zwIO0u
	 +WNVIt0htkjWClyT/c95kO3KKCdA1cVFyWCR3s+/HmNOeTTmimUb44QciLn48fpbLa5hc
	 NhP5MtuzhJ10WPdu6nORLeFP2EYwft+QpJtcnzqpybADE9xSSPO1sqIRQEuOEAL+zRk47
	 pUv0OHtu963BVRp/qVlSN2gPPoCHg14h7l+anjXEh+tO4KDOjPqtxRlQVyynpIb0eWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850684;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rEgfrHyZvtqN7mGwXZrq4rkqUPqVwm1XOm5/zl+SGto=;
	b=yC4qOil5y1ffka13nL9WdKl8Q7wOW8zWzxKL1uOAmTZGnx6kpFDNyqpx6LjpkCjV+VWF
	 dMO9EjSeShzxn63yIVisOAcFbYdKr4oHINh9MUvndKXqJtxKZfpicgQW7TIR8v8wNHiwz
	 gr3Cv3SCKmEktaHkLgACBRee5leWU2CHwDt19TAhFup5geBgSNxzOZdKjHMvtMn5OX8ev
	 zf338g0jaIbftSHIu6GKO5/Z1JPpfY/bqT3GR3HZ2EMQJ78WBOCcq56wKhcn4uYJSdZW3
	 Hwd9ziaqghns5sKvhWUhYzo5nQ6cotzVu7XFVjKa1qgcs+p5r2VdmwjAiJrYB83W7yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/KhYgSU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898F0606A338;
	Mon, 21 Dec 2026 10:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/KhYgSU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797850684;
	b=sFOZXwIrTb70NcfXf0Jk0ysXCdGuJnQxmrBDXTugqbChpHk0hoAXBLtqzQ/QMnh2TbGF
	 dpS2pmu2nszxclSKn/lHBF4cNS7z5ZUWvB8+Bq8MCZEeTeUdl8hZFSUiu7bXby3EaEKVj
	 wMrkHhgCRxv6xUmMJ3nPfekYOTOrR9o3eIgzFqzwwfDCSY2jU2IwQaX2/7GuWJxDkKrrD
	 uRFdxmwoxWScBqMpCz90XUT0Y025SQX4XQfRRwyt873H3mwtDDQHs2O8/+gFGbEpKnq05
	 MOzg1AZIqCE2HQisvsHK89Pi2Xwf2ss+f/YiIvWLDkJV/B16rcLKPRF1aZBi3LRrBtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797850684;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rEgfrHyZvtqN7mGwXZrq4rkqUPqVwm1XOm5/zl+SGto=;
	b=wPzInMqKBO0+4bBpNmOwUxm1wC0ZfoOQRCOB8M7mLgtFp13Er+G5PuR8zhVXs7q++M7+
	 rLzuL56y8fgVhwLBJ/9oXVtCqB/N60cBeshoDGNQHAfWnFXT6zJn9gEiqVBVRq9rt87Fb
	 LTIApe+oWrh2cBDXzrNFOhlYVEaEesL+wMSnISRMLZqjxSo6Y8xmwYnmwRnm4SV9OGxLV
	 xhzcSXWOSa2Sm4cKBtk9iAogn5WSS6ZYFx4yIbMJYbb7Ptbj+O/MX2MI8AtmVk6MfunTb
	 42VLJZZfSX0YQwsEFjzSPZDZsljRuMPYIKeu8iuHcI3+xd9T0a0TWoIP9tw/FQb7nlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98AED1F000DB;
	Mon, 21 Dec 2026 10:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850684;
	bh=rEgfrHyZvtqN7mGwXZrq4rkqUPqVwm1XOm5/zl+SGto=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D/KhYgSUOhdcZ4+SmWKc1rD9dIPv8KTOLzyjN0JV83RLF2vl3B4dgHp7sv/uGEU0g
	 F3mlaXIshQRNSwIley8qb25qnZeQwSxvU3fl9XW/EcfT/OZYHqL26R1G5XN0YxWlpR
	 AG/h39r1VxA65glTy7OYTyQbkI/LYtalZJF0neFb5XCiUNDYA21zfhJ8QnotQSqG/R
	 l2sIjuS8yq9fPNU5Z4KIAxm0yN9BK81nr2ttpImb5wFIoFzvwaW7wVbO3XblEJt7Vn
	 yif05lVXI/j/qfDDaw8uNSBKsDRkBYQSNooiAaJ+rbJ6kPyfuE29fQLtS3nRTFhbLs
	 nev9U5hGH1S+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2706F561CB;
	Mon, 21 Dec 2026 10:58:03 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 21 Dec 2026 10:58:00 +0000
Subject: [PATCH v7 2/3] pwm: meson: add the PWM count driver data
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
Message-Id: <20261221-s6-s7-pwm-v7-2-44a0e167d1a0@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797850680; l=4485;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=bQOWUYJWq4593qHFF7z1D173i2QmnN5TZ5L9F+HFe/w=;
 b=4T0QLlMH6UTtWxF1cmnPZcq/HbqD9h+20NVcBcOCErB5G6MaEvSReI8yludvtt07g8jm3UR/B
 RLIHoH42H6NALHDpLSDBB3OUPmTkoERJ1yNqgDyzRySbsu426L4i2r6
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

To prepare adding support for S6, S7 and S7D SoCs which don't have 2
but 1 PWM outputs, make the various loops iterate using chip->npwm
instead of the constant MESON_NUM_PWMS. Add npwm to struct
meson_pwm_data, and set .npwm = 2 for existing variants.

Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/pwm/pwm-meson.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
index 3a28c853089f..2f098fb9d4c6 100644
--- a/drivers/pwm/pwm-meson.c
+++ b/drivers/pwm/pwm-meson.c
@@ -108,6 +108,7 @@ struct meson_pwm_data {
 	int (*channels_init)(struct pwm_chip *chip);
 	bool has_constant;
 	bool has_polarity;
+	u8 npwm;
 };
 
 struct meson_pwm {
@@ -440,7 +441,7 @@ static int meson_pwm_init_clocks_meson8b(struct pwm_chip *chip,
 	char name[255];
 	int err;
 
-	for (i = 0; i < MESON_NUM_PWMS; i++) {
+	for (i = 0; i < chip->npwm; i++) {
 		struct meson_pwm_channel *channel = &meson->channels[i];
 		struct clk_parent_data div_parent = {}, gate_parent = {};
 		struct clk_init_data init = {};
@@ -580,6 +581,7 @@ static int meson_pwm_init_channels_per_channel_clk(struct pwm_chip *chip)
 static const struct meson_pwm_data pwm_meson8b_data = {
 	.parent_names = { "xtal", NULL, "fclk_div4", "fclk_div3" },
 	.channels_init = meson_pwm_init_channels_meson8b_legacy,
+	.npwm = 2,
 };
 
 /*
@@ -589,6 +591,7 @@ static const struct meson_pwm_data pwm_meson8b_data = {
 static const struct meson_pwm_data pwm_gxbb_ao_data = {
 	.parent_names = { "xtal", "clk81", NULL, NULL },
 	.channels_init = meson_pwm_init_channels_meson8b_legacy,
+	.npwm = 2,
 };
 
 static const struct meson_pwm_data pwm_axg_ee_data = {
@@ -596,6 +599,7 @@ static const struct meson_pwm_data pwm_axg_ee_data = {
 	.channels_init = meson_pwm_init_channels_meson8b_legacy,
 	.has_constant = true,
 	.has_polarity = true,
+	.npwm = 2,
 };
 
 static const struct meson_pwm_data pwm_axg_ao_data = {
@@ -603,6 +607,7 @@ static const struct meson_pwm_data pwm_axg_ao_data = {
 	.channels_init = meson_pwm_init_channels_meson8b_legacy,
 	.has_constant = true,
 	.has_polarity = true,
+	.npwm = 2,
 };
 
 static const struct meson_pwm_data pwm_g12a_ee_data = {
@@ -610,6 +615,7 @@ static const struct meson_pwm_data pwm_g12a_ee_data = {
 	.channels_init = meson_pwm_init_channels_meson8b_legacy,
 	.has_constant = true,
 	.has_polarity = true,
+	.npwm = 2,
 };
 
 static const struct meson_pwm_data pwm_g12a_ao_ab_data = {
@@ -617,6 +623,7 @@ static const struct meson_pwm_data pwm_g12a_ao_ab_data = {
 	.channels_init = meson_pwm_init_channels_meson8b_legacy,
 	.has_constant = true,
 	.has_polarity = true,
+	.npwm = 2,
 };
 
 static const struct meson_pwm_data pwm_g12a_ao_cd_data = {
@@ -624,22 +631,26 @@ static const struct meson_pwm_data pwm_g12a_ao_cd_data = {
 	.channels_init = meson_pwm_init_channels_meson8b_legacy,
 	.has_constant = true,
 	.has_polarity = true,
+	.npwm = 2,
 };
 
 static const struct meson_pwm_data pwm_meson8_v2_data = {
 	.channels_init = meson_pwm_init_channels_meson8b_v2,
+	.npwm = 2,
 };
 
 static const struct meson_pwm_data pwm_meson_axg_v2_data = {
 	.channels_init = meson_pwm_init_channels_meson8b_v2,
 	.has_constant = true,
 	.has_polarity = true,
+	.npwm = 2,
 };
 
 static const struct meson_pwm_data pwm_s4_data = {
 	.channels_init = meson_pwm_init_channels_per_channel_clk,
 	.has_constant = true,
 	.has_polarity = true,
+	.npwm = 2,
 };
 
 static const struct of_device_id meson_pwm_matches[] = {
@@ -699,9 +710,12 @@ static int meson_pwm_probe(struct platform_device *pdev)
 {
 	struct pwm_chip *chip;
 	struct meson_pwm *meson;
+	const struct meson_pwm_data *pdata = of_device_get_match_data(&pdev->dev);
 	int err;
 
-	chip = devm_pwmchip_alloc(&pdev->dev, MESON_NUM_PWMS, sizeof(*meson));
+	if (pdata->npwm > MESON_NUM_PWMS)
+		return -EINVAL;
+	chip = devm_pwmchip_alloc(&pdev->dev, pdata->npwm, sizeof(*meson));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
 	meson = to_meson_pwm(chip);
@@ -713,7 +727,7 @@ static int meson_pwm_probe(struct platform_device *pdev)
 	spin_lock_init(&meson->lock);
 	chip->ops = &meson_pwm_ops;
 
-	meson->data = of_device_get_match_data(&pdev->dev);
+	meson->data = pdata;
 
 	err = meson->data->channels_init(chip);
 	if (err < 0)

-- 
2.52.0


