Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797850685;
	b=Udx5xPjiOvjBIHKOp31S5cBtcrzro2CA2s1oHkR4StSmDX583iNQl3G6U94EbolMNWdm
	 KfYkPQ2uhH4rHOq2rX2lzKIJz+WiI+INRXCcqZIa+3bIij5VosE7q35cyv78kJXnChdz4
	 sKwjWV+zvFyPcG1tzFOwUkx55wXIG+JIIdudeTfOa5sFQWqAkMrpJTp4lPeBQ17lPcHWb
	 6lSDskAjydDostR8ML8Mzlg8NEHtrRkzx++DjtUdtSitEiS+pXVEusbfQjwJnW9ozMlGX
	 CT98bMROmcKC1CimqQ0j+brOUTXBv122IZVX4/Dq5mnYEIZnULthS76itZd/y3s2bZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850685;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=m2/YAsuPDjRfNW2S7DED2Lb0sqwN1eRJijFnmnf5m8A=;
	b=kv6lMw8NuBXC55HcDCZJSsJkbI7uKufqKeyvAgbClwKVAsaotd7NiWNDxQoAt8ewXLwS
	 3ahByhuM4DcgJ87swzWjeXYNEPivUG1ekvYgARRWWt+PIuCMm4a3PiIikpcQOeU4YHffg
	 nw+oWv17rv9aR+9tzdzJ+xiXi3VUUdn8clrpS5Ktl+CigwgvkhgqO22JR3qNxO82o8wy/
	 /B0VJmz7x8ZGsKRAoVzrlJAX+lpRR5SbNtlOuSqOPleFbbpQmxP629cKbf7ANjwe3pgVw
	 dYpckmnIYsZQdhEPRMxhWrI/Ml5Y59gBFjhPNFXNZAC9whaSw6TJGjpIh6WMvzGf5/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+Pa9OM2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAACB606A682;
	Mon, 21 Dec 2026 10:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+Pa9OM2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797850684;
	b=p2PBfBtBbVhHg4z1MgPBwulngunav7NQiCMuKGq2XU/RLhrpabTOIqgYQBwb7qvTZebZ
	 nKVR09Kjg1SKzkbDYP8d6zVp4PAY95qClCmXRQnS2M8RYl0cvFQAMmRam67bEvloOhjEU
	 +4lsnTdze00N6PRRVQIyeSHidgsXMi9PQMLwP7k+MHuS0FOdJeIqnFjpJEXUWmmqrij1M
	 WVxMidWdNeR+KKD4dnptgoAo9FYqwKtCZk9Bn9PVD+wjfedJ3nJCsIPVtlY4g6UGen2mH
	 D2hB1VAmjQryzXN1Ir5EawR5vyW3I2jnhu1iKngeM0hdEHra82p3uiBvRHrMuSXpvig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797850684;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=m2/YAsuPDjRfNW2S7DED2Lb0sqwN1eRJijFnmnf5m8A=;
	b=MchBcQ53ZYkn8i60ufWGz09wu8Gnr9E9C97LyTo+ygH9z8GWCmVL3xZYsfSfD3tzskWe
	 +gUr93jr9GGYBX8OW8zQY9xlxpHRwGGr8hB7UdWyw3QKIkDs1AfXivZrNXK5a+r9/dY9c
	 Kvyhpix24vL1NmDP3t2HYeYDYWTbIKxFGvAhhew8ekji9hUuwzxzGqgbEAaawgelCpPpn
	 0KJPwBZqhhDJtNZo4VZrUh9Qm7OnIaa4L5qkvQYc2ncNtCXDWIqcHttnYi038hdmTrVOy
	 COVyqXQRFJCEdiDsJSyavDZZVDCdLOvy15zDGggq7MvuTytAEGM3h6ndY7XYAQWroFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B1061F000D9;
	Mon, 21 Dec 2026 10:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850684;
	bh=m2/YAsuPDjRfNW2S7DED2Lb0sqwN1eRJijFnmnf5m8A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=i+Pa9OM2XPE8iwekYV+8JrEgFJzH50N8uIKbHoEagLCyOxwxa4ZXv+uSTwEgX34LP
	 Ehjlz2bsDtcG4hAOhjbrUnFCQKtxPIy1Kowuu819o5GDLheyGYV6q/wfddP7YjgDWr
	 PD45SCmYcDv+abizfgqFZwazvNn+XmpIp8N829pl0vA5fumPQRb3PJ/2wSnjaFKwqJ
	 0TvwEoTlEOni/OsMK5OJHdCwTFxhjXJ9L7Zj9ChpN6ZUXPD7zAUohna0YdVHY3Fscj
	 G82QyycdeLQ8bp6eC+pF5IE9iyGIq9QVLn+1hrRCKIi+mdV1vBkeAZAXa0de4byl9N
	 yxtjly3iqRQJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A19AF561BA;
	Mon, 21 Dec 2026 10:58:02 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v7 0/3] Add PWM support Amlogic S7 S7D S6
Date: Mon, 21 Dec 2026 10:57:58 +0000
Message-Id: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIADYGKWsC/23NTW7DIBCG4atErEsFg4fBXfUeVRf8Jkh1HJnKS
 RX57sWRWlO5yw94Xu6sxCnHwl4OdzbFOZc8nuugpwPzJ3s+Rp5D3QwEaKEAedG8EL9cBw5GajT
 OGFKa1feXKaZ8e7Te3us+5fI5Tl+P9CzX05+Kbiqz5IJripAIXG+cf7XDx3jM/tmPA1s7M2y2E
 9BaWC1S8LHe9Kj3Vm0WQbZWVYvkBKnkbIppb7vNGqDWdtUGMBaEREkU9hZ/rZRKtBarVb3uFQb
 ozX9Wb7Z+0FpdLQnlvVShCxb/2mVZvgEBELBB0AEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797850680; l=2120;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=NAycCXgrU6PQtHmcFYeBdE2sNXFa0DEbyGJUtbCuBjY=;
 b=1f6A7wemlBF9y3cfw/LauUpxxiGrPm95gkrwQuWM+STF9Po6oqnL4//KOYpkWXKHfAdsOhrPM
 Yt3tPaunDBQCye3b5+t9k40GIdzXObkm8wR9XcW6XjUcz4oQx6Vm/je
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com

Add bindings and driver support Amlogic S7/S7D/S6 SoCs.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v7:
- Use MESON_NUM_PWMS instead of 2.
- Link to v6: https://lore.kernel.org/r/20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com

Changes in v6:
- Drop the subject of [1/3] redundant characters "bindings".
- A maximum limit of 2 for npwm in func probe [2/3] and update the commit message.
- Link to v5: https://lore.kernel.org/r/20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com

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
      dt-bindings: pwm: amlogic: Add S6, S7 and S7D PWM

Xianwei Zhao (2):
      pwm: meson: add the PWM count driver data
      pwm: meson: Add support for Amlogic S7

 .../devicetree/bindings/pwm/pwm-amlogic.yaml       | 19 ++++++++++++++
 drivers/pwm/pwm-meson.c                            | 30 +++++++++++++++++++---
 2 files changed, 46 insertions(+), 3 deletions(-)
---
base-commit: ed17ca6b91b8258eb5fe023992875cbb54d04614
change-id: 20260325-s6-s7-pwm-281658b88736

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


