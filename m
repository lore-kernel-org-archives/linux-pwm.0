Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345967;
	b=f+RIgWwcIAMzTOiWJ1vFFsuVmwNm9qJ29EOVi8eDLbSWRhocwqBceiFtL7KNQyCfdNE/
	 b0FjUJYUdTooOf14HbP3IuL5ItjPNeAgCgAjkC7GTkr+wUmKc7278fF7aWkBqQ+XyJpq3
	 MigIDSmYt5a8uq2eSB9l+WUOAfTE14p3AsnS5mNowqTBym3/3xEBHsmAnlwMixW7PSsqi
	 refL+HkXvqIfhv3U5FUbzTYj9B9BPZZdWqPQ+wl95/PV+upEiO7bSeiyY4VNa4XzBN685
	 kfIvBX0ilxineOFId2P0dwatLtVpqG2FSmzuApkmGjt34b7M8CjEEbsEXKcTcaYNw7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345967;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AVHWrSwjpx5xYHMU8VgNS3alFUrw7Ud1DtrUnCu83r4=;
	b=yRfVhbjJdTUE8pEp326wfXUSd8Qon725EYukIUTWsVpsRAe7kIoofGeVcFZruYv5yhvv
	 2+O7umYn03FRTdFHgKX+xH6n1E4NdcRd+dyov1F/8H6T0HE4RvoTUmkWDVCERSJNxsr23
	 zVJMa1syxI8waU19OFpsRoMJ6S0m3eHVMQWmP+FXPNucRKG2Opra/HkovQk1VGSvYTAOZ
	 CY9GRpa0FqBBevGf03ICBTZJ9eLGINPhp5Aatxjxy8jAyn3HrsR1IQaKOKZbe2dklKHhz
	 D69wmC+ojoQdVgHJ6GVXXqh+aqBeUbpLYbiAArCTxAQ87kePuaJGfU5j2Qb48HXUgzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKoYwwBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978BE606A683;
	Tue, 15 Dec 2026 14:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKoYwwBd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797345967;
	b=F5BcpMQW3FNk8Bdir4iDMlo3gIv+eKWT4B4QZOprHK7+AWVt46f4+ESFA246v7MX8EXK
	 /hpmyimH6oODtBRgBg7w5ZXxov2hpUFIyI6pu29BU377F/GhdZNW4+p6p9WBiuHU8F3S0
	 P7zJNtLWhzYte10uESu0G+KTd32RWavjFFiH5hV558Dx1ak2qmTR+bwXOgEPMN2CQTpJb
	 eswIGis+3ItBPmKxe6eOYxHpSmEwLlShb+JrGEqCU1a/25QwhFvZYEQZf9b634q6Ykarb
	 calCArrexBmYkf6L6rySBagLcGdHH80zq+V/4t5Z41MzvLodNdWtmTvoWrnsVg0Rziw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797345967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AVHWrSwjpx5xYHMU8VgNS3alFUrw7Ud1DtrUnCu83r4=;
	b=ye2ITR1q62gRtOmsOKlf521xwSsrFm4A5GkV+oE/NhTwdSDSgZJIV1tsQrDmALnmkb51
	 YPLqeYObTE1syzgnvErQHZjzBFLuuvuUy3s/a0TsC956nycbcTxMN2rPFi2iEpAXdS8PH
	 ODyq8gQeqCosTSJ7S/KXXPvqhpyDx//hBxE8yCyqEvfpEJpuy595Z9TO8tYtL1guJFSdf
	 CPk86mAZaWIbbK3rPQQ5uTCng2f4B/YZ/lP6IZihb8gzJFqG/b+bu8/2aFlODfWEDKx0l
	 u4sh8tLNNaWfHn6Z4gkLUQ+uQED0XLNCafyOOW6ekVqN0zbBcrRx146vmGPe0iZLJNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED6D61F01564;
	Tue, 15 Dec 2026 14:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345967;
	bh=AVHWrSwjpx5xYHMU8VgNS3alFUrw7Ud1DtrUnCu83r4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RKoYwwBdb4TVMAXfFbKnm7tcGB2KnPsClLN6rkKBJcZW376uwP+m4T1OVOGingW9t
	 MclIs1Rx9/FqZdp5trRJJgB8PSawF3YYXomIWWhMh8weg9HBJAb1BMJ/pJqpb7A+v+
	 qYiSG/DoL5TVT8B54lurYd2jBP2STAqU9LaZbnJVHxJ3vgo61TWtowaxd99LeJyXTj
	 GNfmIrxwtyS8l4MnWoe4ZRWAb6HWNUt1+RUsPmUylxB3W3v/UIPPlOOSeGhK61zyn9
	 6voa32F8I46k2z5BtkNbd2iIHPIGARN1R58NQga5DUM7C4qveuHEn7KSeVmkFuv7vL
	 Wg6d/XKWh2O+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AA84541DA;
	Tue, 15 Dec 2026 14:46:06 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 15 Dec 2026 15:45:46 +0100
Subject: [PATCH v6 2/3] pwm: meson: Add optional bus clock for S4 PWM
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
Message-Id: <20261215-add-t7-sys-pwm-clk-v6-2-1424cd414ba5@aliel.fr>
References: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
In-Reply-To: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2627;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=jqG/58ca2zlqbmOY2RYbvV6xQ9l9/+EjdsxweQhACc8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7Zi0OqfOaJ5+c8XGNQvWC4ca//5n7GJl7nfkwBV8bqd3
 H6dmbwdpSwMYlwMsmKKLP1zLU+8u3z0zNc96ikwc1iZQIYwcHEKwETUChkZ/pzIb9U7ZyxlW7nD
 4vaZuMnp01fsV1/64Vjcrd0vOk8LPWH4H63bd2rTUflrj2Kmhp7btmCbRmWey93Pn2W3vT1XkLZ
 FngUA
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

Look up the "bus" clock by name in the clocks returned by
devm_clk_bulk_get_all(), so it works regardless of its position in
clock-names, and enable it with a devm cleanup action. The clock is
optional: existing SoCs and device trees that do not provide it keep
working unchanged.

Only the remaining clocks are assigned to the PWM channels, and
probe fails if their number does not match the number of channels.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/pwm/pwm-meson.c | 40 ++++++++++++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
index 3a28c853089f..b544fa0ea384 100644
--- a/drivers/pwm/pwm-meson.c
+++ b/drivers/pwm/pwm-meson.c
@@ -554,25 +554,49 @@ static int meson_pwm_init_channels_meson8b_v2(struct pwm_chip *chip)
 	return meson_pwm_init_clocks_meson8b(chip, mux_parent_data);
 }
 
+static void meson_pwm_disable_clk(void *data)
+{
+	struct clk *clk = data;
+
+	clk_disable_unprepare(clk);
+}
+
 static int meson_pwm_init_channels_per_channel_clk(struct pwm_chip *chip)
 {
 	struct device *dev = pwmchip_parent(chip);
 	struct meson_pwm *meson = to_meson_pwm(chip);
 	struct clk_bulk_data *clks;
-	unsigned int i;
-	int num;
+	unsigned int i, ch = 0;
+	int num, ret;
 
 	num = devm_clk_bulk_get_all(dev, &clks);
 	if (num < 0)
 		return dev_err_probe(dev, num, "Failed to get clocks\n");
 
-	if (num != chip->npwm)
-		return dev_err_probe(dev, -EINVAL,
-				     "expected %u clocks, got %d\n",
-				     chip->npwm, num);
+	for (i = 0; i < num; i++) {
+		if (clks[i].id && !strcmp(clks[i].id, "bus")) {
+			ret = clk_prepare_enable(clks[i].clk);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "Failed to enable bus clock\n");
+			ret = devm_add_action_or_reset(dev, meson_pwm_disable_clk,
+						       clks[i].clk);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "Failed to add clk_disable action\n");
+			continue;
+		}
 
-	for (i = 0; i < chip->npwm; i++)
-		meson->channels[i].clk = clks[i].clk;
+		if (ch >= chip->npwm)
+			return dev_err_probe(dev, -EINVAL,
+					     "too many channel clocks\n");
+		meson->channels[ch++].clk = clks[i].clk;
+	}
+
+	if (ch != chip->npwm)
+		return dev_err_probe(dev, -EINVAL,
+				     "expected %u channel clocks, got %u\n",
+				     chip->npwm, ch);
 
 	return 0;
 }

-- 
2.56.1


