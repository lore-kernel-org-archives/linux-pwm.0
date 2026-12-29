Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563735;
	b=16Y9oZPH1PYmrhiTN7bgSiM82PW6XktOJUtFCXt3f9DU7AH69pgr4YaiTaGGtr4A4VOM
	 QL+Eyy7lz38owFMr1YLyOZ395juEjh25geyiwWw34dUosewiFYrSrMFZKf84bMf2QwRLX
	 JBTd4tYz7bjuvGx1WyC+KHJ/P2BQDTnts3wDMDhuN0CKC0Q1qk/p0IJoBlDqMliExHsNL
	 2VH7TaQ0sB1ZPpoRMeoPMCnRbC1xHg2pCKTZDH4rGTEGL0rsE56QmYz1vCTFJCwr/aRaR
	 xCLz9WGBJ+Hg5Ei8ZfugrmtTX7xcywsjGhaItBKZKg+NXMsiM2iYhIgiFyn+Hj6BBAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R5JxY/rr7ln72oF1OXH2LmSommgtCN4BAw7nMihO++0=;
	b=YMHx7Pi1Ze7nIcq0aSJE9JbJVgxE4hjK8cBumSNEGrPijE+zyT7pWmpyQ0L4Vq4kOYiw
	 lfGW2XjBNkdS11JJP505xyCgMJ4BoQrgFBz7HPw8wFOojH5VwnZnt4dbCdniDF8Da/ZwP
	 D6/gVoZrk56iw0U5EGStUXb5WrMon4zK48GlmWkq1T63U7WoSUIqsyE/GNyrKHgC79pj0
	 NvAe31aiM/oHRn+y6XncohpP/Vhh28KVypuXUT7y2hy//vt/ukmIlpmh1Tmav3zn/tO0D
	 srOx6wG4JQCgxM1syHPjDg/EiVQLi4ZaPbckLY/93qzwDpdPcz3BHap0M2YpKggK4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dcYakti/";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A58C606A335
	for <linux-pwm@vger.kernel.org>; Tue, 29 Dec 2026 17:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A58C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcYakti/
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b6202bd026so2083359c88.0
        for <linux-pwm@vger.kernel.org>; Tue, 29 Dec 2026 09:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563734; x=1799168534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5JxY/rr7ln72oF1OXH2LmSommgtCN4BAw7nMihO++0=;
        b=dcYakti/ih6FwooJCdA+hAqzU5VFiDDSKrQQW/G/9DjuLSqORtGi0kWwZYrDEFKLr/
         GPWUOVYM96AxWbRcWCEcipHVgiEtbVn+JkscGRISTBX1WsG+3FVfmX7+EfsKDQ2AV67y
         ePKvTRNH1ULsVVXSVlUJJA0GPioyKWhz49hIjtAnJJ1m+08zb8+EEwGbYZlwZCxn22Xp
         EQZ2BWP2ra7BuRyxkHcm7qubSNR6tRBi78CDSgfgZuV4lmuY+2dqjMSatmmO5UP/NYNU
         Ri6Wew7Mr4798bm2I+N1Ii9xYDxyY2HHGst+zckp2VUjbnxQnlas+47hlKqBH66v87Qb
         Hhhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563734; x=1799168534;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5JxY/rr7ln72oF1OXH2LmSommgtCN4BAw7nMihO++0=;
        b=Z9MCzkQT0wnqqY2taLyWUsjmemwA3w/eIF0lwRvPRC5n3Xc5P3XSE2iGo9H/CQWkoM
         FqgoCDW+oUf9IjUEhWy3oPChQiz63g/En1SYJzp3pIN9L1a0vRODKHb9EgATIS3dRKfC
         mhGOpPQmdd6PPk7MLkPQp6AB4lpoK5ju8a5YXVkxhCY53oksW6E2eY0PHMK967Z+YyWE
         gd2pJo+Ez1C7E8e/fHV/DqdgcGzCercVByP7k1o7v58AxucGBdamwzcDKzjBh9jH3gv0
         1iq42Ix12Iq3LgfqLzD1i2G7h7M42vbY7W3evJbr7/awI9Vk1IsIpeD7AUUYgFFcL0/q
         anCA==
X-Forwarded-Encrypted: i=1; AL+hErEwfVuZx0johXNmwNVmWcwJfgxp53Xq9T8+kwfuSjqvxTxrS+qucOn9TrG1urxDXQgwgyPRImzNevk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrysS9ZfY+tdEbNLtqlYzUXBtH8GmhrmK4R84BAzKmvm5+vldL
	SrlL/FEqKiXKaXEdECR+ghDX9a6QrxCdHylFyJxCU/AHcP7IbsTv87bi
X-Gm-Gg: AZFdTZcVfli7pSNxq/ug8sh1SLqWIdh4lRP5pWlVMDHyzVHH9awtAoas0JzGDqrqlij
	nwkZ+E2c2UDiGYCW9Z/NxTgyQpFtdCf9Z2jqRqPxCVSW2Fv7MG6Oc5Tidr+j4EP2iFWpStI+bmI
	mWZSopPdpazwEhreDhVU6dz4lKHvShSMnj0iKqj/zqtWFp0iRGvEwKpEph8J7ZTPEwVJ/WnsoUp
	Breie0Ybxls1L6W6n0F5EnquBd6Vc377txV136Cc+MRZg0PF1ak/07fQpYRLuxlDVRsJtpMSZ6g
	Ww0hmXW0vr/JWTzIgG09Tqlmevlehp8pHMjGXe8bRDEhB2qWaHhrTW/T24a9iElAAI/ukbi6pwF
	1x4H/uPj7rbv2GPQXwElNfgfL/Nhp/jZdTvyNYrFac/zXOqUDEcxrkx3xj4YMtj+Q2Axrjc7hv6
	GcNMqgQf3wcpylXelVBNMfqO5NllFNXZPBtM77/7U+ufXwfczbnfyhXHkIdrCZqoZpdV0g6Ri7Y
	DuU3DJwUMUA2zvV+miE+eyZ7NOjT5zNMeObuJSggfyn3/7gdQTis15JVJlIP9MkmFCDn6wUhINl
	8vUnhneUMYVEuwPDS0L4Nvk1QxeH6kkMiVIUcbh/Vw/kfaW5MbD0K/qlXU8faYjO33eCCcaxhY0
	jLwtqFDU3GuEZtIAN9rKm5BIeIophXz8ArJmCjhoIvfzqwjSPT5FIne+7OQyKsF+eivADrJ4/xm
	8ZVA==
X-Received: by 2002:a05:701a:cc47:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1c9b9c975f9mr23580805c88.3.1798563734080;
        Tue, 29 Dec 2026 09:02:14 -0800 (PST)
Received: from codespaces-3819c9.2t4prynt4dlezbzls5ze3dxsqg.rx.internal.cloudapp.net ([4.240.18.227])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92876707c88.6.2026.12.29.09.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:02:13 -0800 (PST)
From: V Sowbaranic Raj <industriessnic@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-pwm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH] pwm: rcar: Use pm_runtime_resume_and_get() in rcar_pwm_request()
Date: Tue, 29 Dec 2026 17:02:07 +0000
Message-ID: <20261229170208.17588-1-industriessnic@gmail.com>
X-Mailer: git-send-email 2.56.0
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

rcar_pwm_request() returns the result of pm_runtime_get_sync() directly.
This has two issues because the PWM core treats any non-zero return from
ops->request() as an error without calling ops->free():

1. If pm_runtime_get_sync() fails, it still increments the device's
   runtime PM usage counter, leaking a reference.
2. If the device is already active, pm_runtime_get_sync() returns 1,
   which causes pwm_request() to fail and also leaks the PM reference.

Use pm_runtime_resume_and_get() instead, which returns 0 on success
(including when already active) and drops the usage counter on failure.

Fixes: f2e6142cdc10 ("pwm: rcar: Use PM Runtime to control module clock")
Signed-off-by: V Sowbaranic Raj <industriessnic@gmail.com>
---
 drivers/pwm/pwm-rcar.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-rcar.c b/drivers/pwm/pwm-rcar.c
index 1733cd700..9ce6f5afc 100644
--- a/drivers/pwm/pwm-rcar.c
+++ b/drivers/pwm/pwm-rcar.c
@@ -133,7 +133,7 @@ static int rcar_pwm_set_counter(struct rcar_pwm_chip *rp, int div, u64 duty_ns,
 
 static int rcar_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
 {
-	return pm_runtime_get_sync(pwmchip_parent(chip));
+	return pm_runtime_resume_and_get(pwmchip_parent(chip));
 }
 
 static void rcar_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
-- 
2.56.0

