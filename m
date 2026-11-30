Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039990;
	b=jhex5WvjtC0SelxQfmbILgv9m2RLOupfKj4gzEbTMYPzw19bCBchocPJbdFKtDMibAGq
	 c19YvNu/uuQhrnjOYYC6H68SPmV1elN/+eKFoyivOlw0L/NpSMVv/v9LUSWqjh2mrG6D8
	 oBo5fhxpE5U0wMpDkk1cDUkKdO9M6JGnaBIlPW6J6LfT+WIn5tfc59AIX0FhMWdEa42M3
	 ndZ2043++9KNWaKFcs8tTiyptkIWzkwiF2kIHdQH0QUzIQlY+9owPmoPsLqFpbCbEQ6GM
	 kY5xur31Mz5sYBxeVtuaFsCydYjKgX4fCkGRVpuu/8qxdEB0E7as4aXjaOoBNvoQHDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039990;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B4C7ZkbZDRZ4zV/UrSOS8CTyfTCwH/ShQ1uugtFBiyg=;
	b=Kcfioh56GW6amIXTYVyz3DFI4vjBTs+DUOMO8lBbhDM95g35liUzmUL3Dva8FyM7P42O
	 9LV0i7maDRocTpzxZjnGrz3JIUoHA5Z/zYNJeYslWWdM//Kiu3wrGujtmoPmmv14yFVMV
	 IaUOasf0Tr2KXIKoeKR66aaDNz3r4QJGguHf2D+kLFmOWEKQlsXBa21RvuN2HHC1WIyJe
	 Ojp1oP8JNrkY+SvY7eC08P/sgvRuuSlBHjfJECzTGab0BXUex9yvGTGa9eRQegZKy+DCU
	 yV9XQNMk0K5B3FKI3ioAfveG54E08YXsJPHkE7/naohbvLtrXU5RSHNoxXccY3Wp/+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Catoztrl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E84A606A334;
	Mon, 30 Nov 2026 11:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Catoztrl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796039990;
	b=wsfNsb8y3eiN+0xjgM0uniYWoZoxtIjo7utXXeP9FSATUeB00ohB90DqQ5kjO42zX4zP
	 AijERGc4RitIZAp62ZUFBlWhUlNUGRmIQj7vSvZfpBm9hOsc6/VRaVWgbIBuu/DBXGu5W
	 n8v/9CXZbWOUjwZrr1AgAQB/edzbuqVPHO77n1NPs4Ef278gnSK6h8sS1BNmKDp7L0y/F
	 D+7h33tLZCcEEZsjloDh/pX3FRhovhTOetraZIW1UsYmjJgeNAgrgChxNdniMANyeZrJ3
	 RHWh1H8M4iAElb6aYWPWMioIUb4Ypi/6iJmJhwI+wO4oGqCnKGRi0KaU7eHyo8z5bwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039990;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B4C7ZkbZDRZ4zV/UrSOS8CTyfTCwH/ShQ1uugtFBiyg=;
	b=BwHXZbyuzzy226AQyJBdZWkBowztduox+/gqiQDj81oCQJysG4cQBfLIyqF2p1cNjWGN
	 /t5GMlcUYz7ietDyEcIWAHI5Z64wVJXvFuFF5y4NrhA6i2Y0r92StRbouv0zR/rqCQXdr
	 v/cdY6QyD1upWUPWfVA4fUNXsGUukUaLp5v/JZDno5+gRgIfwDIzQioCnqK0/WIpRnv6l
	 HTTXkB7Bef1wJ5c8emcUBHEia5QoBbwDSXN8iEF7QmXgyibY8mlpCmM4O7DgCUFx5Ggr8
	 HdISSXEM+fGOciO8GZ2wh5xN1E0piWz32nEIPX6iugjfd5QjvHtoW5dCg05P2FSb1GQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5972D1F00899;
	Mon, 30 Nov 2026 11:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039990;
	bh=B4C7ZkbZDRZ4zV/UrSOS8CTyfTCwH/ShQ1uugtFBiyg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CatoztrlhV4rEWm200sQVixN37KsH4GE8gr/kHeekU6nDEKph/xRYgngNar9C3siW
	 xeysBLY89yRkdiWUX2Vl+Y+/Ll/t7+utdfMCMz5t12rMM+zkKtHtfmfaJVlNU6t0xF
	 y5F5E/OCwJIMKDII98Q6hlf8IKFbbS0MKDTYxGVpQ43QBtCua/DBDuEzZOGeRz+0l1
	 8cZF3DXBNYm+bn5leMHkr6DnafKP/h6I5jECq2LwYN8PH/4kr88HKg1+fFXJ5J9z3S
	 6+d3svv1JODog6Bs9KDjY6xBAT1ksrQZ1yYpwxcNpwXsGvQ3QZWkjlw5vXtwDtA43O
	 ZOeQGbbc9gAvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6ACE4E819;
	Mon, 30 Nov 2026 11:59:40 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 30 Nov 2026 11:59:22 +0000
Subject: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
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
Message-Id: <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
In-Reply-To: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796039978; l=4336;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=UFA+4HIieRGY66BIlfpQHgfnmS5eqVMOMPEuesWlAHE=;
 b=kLHA4FnsqTi3ClsKmVu/bHFlk7llh/61quHWxZ0itw/NY0VykYZWgwzfFy/Y5t5t1hkfaPXMW
 PzI5+QPqKNfBI10uMo1CM1PGIvo8etgAXrhlkcpNtBB+dJWuim6Aqgg
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

To prepare adding support for XYZ which doesn't have 2 but 1
PWM outputs, make the various loops iterater using chip->npwm
instead of the constant MESON_NUM_PWMS.

Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/pwm/pwm-meson.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
index 3a28c853089f..422aa8bb20b4 100644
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
@@ -699,9 +710,10 @@ static int meson_pwm_probe(struct platform_device *pdev)
 {
 	struct pwm_chip *chip;
 	struct meson_pwm *meson;
+	const struct meson_pwm_data *pdata = of_device_get_match_data(&pdev->dev);
 	int err;
 
-	chip = devm_pwmchip_alloc(&pdev->dev, MESON_NUM_PWMS, sizeof(*meson));
+	chip = devm_pwmchip_alloc(&pdev->dev, pdata->npwm, sizeof(*meson));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
 	meson = to_meson_pwm(chip);
@@ -713,7 +725,7 @@ static int meson_pwm_probe(struct platform_device *pdev)
 	spin_lock_init(&meson->lock);
 	chip->ops = &meson_pwm_ops;
 
-	meson->data = of_device_get_match_data(&pdev->dev);
+	meson->data = pdata;
 
 	err = meson->data->channels_init(chip);
 	if (err < 0)

-- 
2.52.0


