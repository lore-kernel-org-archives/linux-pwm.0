Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805118;
	b=LEqF/OIDWiZJVehKmO5vFZv1Hrl75OPVImESauajmTzttyhU235hXfWYjmoeP0+tUb5t
	 Un91p8JQfRq9l1bitH7I1Q93UVXec75y7KiDtNJss496mGZ36f7B5k9Cv2uyuLUte5mgj
	 Jl/aL7IKU2wW5cYskHBGN9e+or0aiVilNzUd1QoW1QX+ypdUnDzDIxYDWV+DLkUoWjdmE
	 0dO5cCwncIOnE6ocrVoW2awRQ7+0KgxSwVDKc7duW0BwjIB8eJ3FFt3PP76shMx4EwmlC
	 MmxL0cxPZ/SKNpBX5u53kQf9RUL7hiUkielnTUuxzn9LDKeL/KVUbFrwkLwWt42dxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
	b=LNbFvJl6PxA3qHEKGaUCcSEPL54JeqwDm/ZCVvrmRhN4sqju06TjrGAy+RupRh0MyJM7
	 1IuLpxMOR/skxszRuyU9RhPaX1GrLiXQmgQu+M0g0K8miBhmkA7XDOZf3CbdTLgAi/cb6
	 UVJ49bZzjs6dLv4hawbvWn/7pRExXqiUPiaSPa/v19nu+YIdIne6Rh/FrMzhaXJa8gyr4
	 YhB2tPK+CpnLTZzxk2J1hXxSbbLQSfkOkw9W8CkiV+MoiPBuXEob7xocZ++Neii8y/vJ9
	 uqSKbkf4K/blZset/a7GOzujHtuyQWuiLt16JrR6fmIv7VYC84x1zVZP9qBylcKXpdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZIr8Uu2;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFA3606A332
	for <linux-pwm@vger.kernel.org>; Sun, 20 Dec 2026 22:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFA3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZIr8Uu2
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c526cd606f0so550155666b.3
        for <linux-pwm@vger.kernel.org>; Sun, 20 Dec 2026 14:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797805116; x=1798409916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
        b=yZIr8Uu271O+K4lObxS17eYUNZf2knLjkSnTz3XHsYwK7FoczMQoKtTJ2Wh0gz/deB
         4w2IzEzvekcto2taJT7IHjja6hBxMP3VA3NH2/poYucCpx0KSAYCuwWmv871HL1WOJja
         oImkepOoJMU29C7WC8tTOR9oUqyeu6643uNn2+XTgUnXL5iCP5R4ZxzV/nwwBdkpXYch
         U3kigTE6DWEqHB5BfAKyxcCTBWGKQJ15vT58NbFbim3zWmOCUBxCbVZgX6SaraEswFDm
         8VCRsJijr40qmddQVGEabGO3bo41Nz+nYE9byNUqxDsG6dKihaczpxkTKvJ7qiU6MRCv
         EQMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797805116; x=1798409916;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
        b=0VqxU11PPxs/jB6GwzZSCL4UmKu2ERRLveiSmpyjC54zLYQOOwg/zTWbG+Uw3p8WEX
         OdgDN+jKeAXiZhGeDeHwi5xT6voIcGk32fK7MjuaKeKtZg/wHGmAGAryszeDDo6b7tvx
         /ELO0Gxs35FFygvhUbZY8jmEMvXQvYk5D+eDTOWenddoNb6Byw15nedmwpNfxFq1EQ9U
         za8wcKvf5Uaujw4DbcTPORupp1jKJPRpzLOqAUjMvpOccfHB6LwBIwet6DqI4ZVHLgBW
         l0oYlkamUrUGTD7qrXhfofncvqtdt6IyZj9kIYWUQFCqKklG3E/kLXWsrdpCIRLMLqbI
         +Wmw==
X-Forwarded-Encrypted: i=1; AL+hErFWKE3t0SiHQ+9LYI9NRJQHOPVfxzwCFsZ2aV51a/s2qzjaaltGcDB8OKlAR+2vkrNeNbTL2JjWORo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo7YLAFQGiJ6b6d2SgzS+FsW95elaHnWXqiIhMUoZYbTAy9xaI
	v8iI/WuNBx12MqOxAlKnrLgPQYnAl3+31ZGFG7b4kguym2DhbnkvO4Gn
X-Gm-Gg: AZFdTZdwGqlGd+ZZMrE8LnpljbP/+wswxc5eyYdfE28OxoB2BUZR/cVS1v55Mk0Z7S1
	Nkj1MeqinnxU/PY9w182a3UTAeVuQ9PVok4igBj8h2YXosUApXpRC3EXusOFDuOZL8VAYpRphL0
	6gf4W2OQi3mXYTMm97Aro3FVN6DiiDgqUr0+yDPZFhXAycKV625OT+DRXocVrdZGNatAAAORm/N
	TIdPpkQOvQi8HVno5sHyyyeJdw8hO9KQ1nNR+NONnAR228lAdPZ2lCfug7B20PAuBXG0RGuhHSq
	qyBJxtGhiScKajcYXibizpilG3dFE7o5xPkH+7jEr8uYBcQcecX6O3y0o1nznuUlb9dIeI7IH+h
	Tkq5IE/EFSq7uD40Cp0OJc8cxED8frQLG5/jzTm5DY54zlblc3K3YQpzG0rWz5SKrtoH0FvrLBh
	T01Fyeq3c66ruJegCFuopRaPYASh45eSviUFNoo2HNK467FRhHDLtjfjlrHyC5n8V2c7INiVCGK
	ksv8fqdnSomo6tXsUK41nR5h25GHxfI81pLEsFj2NJwc8QbG80WdF18tLLpYftU2jZmbDCPZFGE
	AXFymQ5tz3M4pP7IzR8HEF2BFCi6T1AUErZOga052gaSscHv/Q==
X-Received: by 2002:a17:906:c108:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c599c6558femr302714366b.12.1797805115840;
        Sun, 20 Dec 2026 14:18:35 -0800 (PST)
Received: from debian13.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm131650766b.62.2026.12.20.14.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:18:35 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: ukleinek@kernel.org,
	krzk@kernel.org
Cc: alim.akhtar@samsung.com,
	peter.griffin@linaro.org,
	linux-pwm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: samsung: keep the output running after a polarity change
Date: Sun, 20 Dec 2026 23:17:14 +0100
Message-ID: <20261220221714.982616-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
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
Content-Transfer-Encoding: 8bit

pwm_samsung_apply() stops a running channel before it changes the
polarity, but then decides whether to start it again by the old state,
pwm->state.enabled, which still says that it runs. So the counter stays
stopped while the PWM core reports the PWM as enabled, and the output
holds a constant level until the PWM is disabled and enabled again.

Start the channel when it was stopped for the polarity change.

$An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: daa986d5f8d8 ("pwm: samsung: Implement .apply() callback")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
Tested on a Siflower SF21H8898 (Banana Pi BPI-RV2), whose PWM timers are
of this kind; OpenWrt carries the support for them. With the output
running, writing "inversed" or "normal" to polarity in sysfs left the
auto-reload bit in TCON clear and the counter (TCNTO) standing still,
while sysfs still reported the PWM as enabled. With this patch the
counter keeps running after each change of polarity. I have no Exynos
board to test it on.

 drivers/pwm/pwm-samsung.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-samsung.c b/drivers/pwm/pwm-samsung.c
index a30bd7c305ee..da76774ffa6d 100644
--- a/drivers/pwm/pwm-samsung.c
+++ b/drivers/pwm/pwm-samsung.c
@@ -455,7 +455,7 @@ static int pwm_samsung_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	if (err)
 		return err;
 
-	if (!pwm->state.enabled)
+	if (!enabled)
 		err = pwm_samsung_enable(chip, pwm);
 
 	return err;
-- 
2.47.3

