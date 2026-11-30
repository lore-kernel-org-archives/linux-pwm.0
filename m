Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039984;
	b=UBaPGfIKP5dyfUYxg/dm9fVNhvbLtID4zaIDXnl4Rb8LUte56oR4xOegv019T8xRc0D9
	 tiJdS5crL6D1qPEcG9xzHEpGXs/kHl4AjASCCA1XR2of15uY48ESBpa7roJG7APiTJO6M
	 8usbyigAujxrH1tgPS8Y2uEtNKtvkNpHJDkentRZuIqQDWrMDXpaYtboouCiuTm/WQEZc
	 o1FWDzhntKRMbKWg2C1A9oTOomLg7pbgrydeW85DWzZRup12u8aoexSt8q2NdZ6hm7kr4
	 7BTzGfSZbt4IaDkJ+042+Mqb942XYwhWXxP14d7roJrlYqJ80NraaFZTRO7xomXe4BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039984;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rdMXepYXiNcRXZTw+LrteQvNzRl9vVJKEOsGETM4rbs=;
	b=AyBNHxBqDBuvrtd0FqJhC/sAN8sQIxavDouEpBs59PwKKm3fMh+PlNp3Mlj2qFOo74Py
	 hU2kW1GbLLMda2bhtFuwi7pUYUYlsqenqSei7ewncZj+Uu3VcTBiV5Nww99GuXpjdhLQy
	 MgNR1khMn+Xqj6LfcWYbaC1eqAL9+OuBI3cQh87Jz1t5W+NwBtvTdfsbFMteHYW6DBIaL
	 Fl0cEIVR2ToWif3yaiEF1W6Hz9a5Pejij7xKdBAi//QtSK+jmqjMotrVyOy1GhYywMhu9
	 bEgTJWapRSdarj11ebFY/XsQmPe8emupWB4I3rtHm2XxijTFvdEfo6a+etj9SMUuDfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h54LBAlr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91110606A32C;
	Mon, 30 Nov 2026 11:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h54LBAlr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796039984;
	b=svdovi9A6i510W9Lj/JhWzQcUnTiM31AevUpKTfWcegAysMDJhRIie3adALCvJ/NpX1j
	 AGOB22uvvsICprmAxE/DyE5zezq5MJiGlFtVQN+DX2tOK0dO8Lq/CQWrjqvab5zxrSOD3
	 KvfrQStzpAL66pWMhixaOdAsZ8X5EnBDYjQD3PY5kuH6MAoMClwFbxRmbZ8hTFYyPMTgO
	 WwduQB73EOfa1dsLNRpPfKBcAtYUhddZuXGLPo5dlSPV7E9zG/D/TZVDnenyu9nV0Pt15
	 FIkSe0J7KCHou6DoZQlqBLjbaE70eV5PCnxSp/WpZ+8sU6lNj6mK5fPvkprQ0+yZiGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039984;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rdMXepYXiNcRXZTw+LrteQvNzRl9vVJKEOsGETM4rbs=;
	b=i8wGgWVy1DXAs+WR1/DN/pBeC4W400Ig/zurK+rTE9rgS+G5OM+u4wbiUVjxdv/sxEXk
	 JXyQW43/yE8MplaWOr7PlGT19+Q1haYOJRYRG2YVhfFi1uQFjRK8JqT3YdwVYusqfWsez
	 4pbI8vw/ZI1vysd0wOgXOfJIKZLXFm2ttUGL9rboBkQlygGYGng8Wm06CpiS/B9H32bLE
	 kDGDQ1iwJlCpUkhRbhzTG7cja9THyKLkVcZOOTQZTFHUy5noTKqAy6QTsQPBc6MQANuzM
	 Av0ZKGSekpRszQKp9FFmyX1LmvYH22EvezgI7eHXwZgjlXXtTEDxaCB6CAk3nIURRUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B51F1F00897;
	Mon, 30 Nov 2026 11:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039984;
	bh=rdMXepYXiNcRXZTw+LrteQvNzRl9vVJKEOsGETM4rbs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=h54LBAlr88vcgmwM1iGpe61AlR9GKD3gaVgII8QaFdzTtBcJIkL0C1q4QrX7w6Dqb
	 CxZ2GwOzAUFgpIMhpO8/rAwyreL6LiD49e5Urw3ju18ZcQkb6RG645MSrg+nu2/gio
	 YfrvrGyeuxgavIHFEOxnGHxrH686aUK3bQqPOC7GH+cDs35RwPQFT3eM9Ruzc/SqFf
	 Q89QzSPSR7FbT0r7cXRFzVkkYDD3knddwvqLY6ZhAzxtByAg24dGLXDKaqdeKde/xZ
	 23/h6K5MP6UuYWwwmG7Qn40/4ws+iW/AqC/gM5Tqm43/d6ayhYUpg24sfLk5gKuKMs
	 DmN4GTNhrWRAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DF484E80C;
	Mon, 30 Nov 2026 11:59:40 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v5 0/3] Add PWM support Amlogic S7 S7D S6
Date: Mon, 30 Nov 2026 11:59:20 +0000
Message-Id: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABhlDWsC/2XM3w6CIBTH8VdpXEeDg3Coq96jdSEIypZ/Js1qz
 ncP3Zo2L39wPt+RRNcHF8nlMJLeDSGGtklDHg/EVnlTOhqKtAkwUEyApFHRiLR71RQ0V1IbrVE
 oku673vnwXlq3e9pViM+2/yzpgc+vv4raVAZOGVXowCOYszb2mtePtgz2ZNuazJ0BVpsx2FqYr
 cTCuvRzlmpvxWol8K0VyUo0DIU3uXd+b7PVasCtzZItQOfAuOSIxb+dpukLm0llclgBAAA=
X-Change-ID: 20260325-s6-s7-pwm-281658b88736
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Junyi Zhao <junyi.zhao@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796039978; l=1731;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=7KC3Nnh79V/+kZpXOdfrg9BWk8s6EhcJ3odto554te0=;
 b=oDU5W0H1R/VzjggX3Kdp4CViL6xoOumMFOW2qLC0nLudP2sLkX5GlRRBw9V8ruF+3ifOL8Mw0
 8TLIeNQjHSDB7NxBqufInWh7YyTJqoS33fXBExnfQopXW9VuPp5Y8rr
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com

Add bindings and driver support Amlogic S7/S7D/S6 SoCs.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v5:
- Since [3/4] has already been merged, drop it from the series.
- Update the commit message of [2/4] to better match the actual change.
- In [4/4], add the missing space in the commit message and move private_data to a more appropriate location.
- Link to v4: https://lore.kernel.org/r/20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com

Changes in v4:
- It is divided into three submissions based on the function-driven part.
- Merge and modify functions for init clocks, According to Alexandre's suggestion.
- Link to v3: https://lore.kernel.org/r/20260521-s6-s7-pwm-v3-0-57b073fbafef@amlogic.com

Changes in v3:
- Use npwm instead of single_pwm in priv_data and format adjustments.
- Link to v2: https://lore.kernel.org/r/20260402-s6-s7-pwm-v2-0-657dce040956@amlogic.com

Changes in v2:
- Simpler s7 clock desc, and drop the example in bindings.
- Make minor changes to probe based on Martin's suggestion.
- Link to v1: https://lore.kernel.org/r/20260326-s6-s7-pwm-v1-0-67e2f72b98bc@amlogic.com

---
Junyi Zhao (1):
      dt-bindings: pwm: amlogic: Add new bindings for S6 S7 S7D

Xianwei Zhao (2):
      pwm: meson: add the PWM count driver data
      pwm: meson: Add support for Amlogic S7

 .../devicetree/bindings/pwm/pwm-amlogic.yaml       | 19 +++++++++++++++
 drivers/pwm/pwm-meson.c                            | 28 +++++++++++++++++++---
 2 files changed, 44 insertions(+), 3 deletions(-)
---
base-commit: ed17ca6b91b8258eb5fe023992875cbb54d04614
change-id: 20260325-s6-s7-pwm-281658b88736

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


