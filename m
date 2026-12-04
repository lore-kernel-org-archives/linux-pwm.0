Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406672;
	b=G1eD3tUq0M2prPPY7ESD8WqaZuheFKGOylHpuXWXYk0qPa2Se3seIfoZYgGqziFPRd8N
	 oMqzbWYge28cZL0Hz+vcJrml+ibViEFFedRO8ZFQO/K8TN992ZqyuaR6FC5ge9nr7qMbP
	 drtpWmG1i/GvGQw7NYY9t1dzJL7kcJrSuB2favMAmVmxQHxkdGfEA3Z1YswTD9OB0Qbr5
	 vguuBnvXnE0FfEgYIYGZRlur3phKQBtjgLUra/llmFsFdM6IGPXDtWPSf7Q+K9ntdjTXm
	 KF9igEY0slWGO8QjnH0zNqrkj8Vpjgbb3hXY3cJz1vgnx6wSvRd/SHi7TZ5tGGu4W9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=1Ul1zyYswS5QqOG3Sx6wxnNUxzWH7hHHwR0FZZ1sMJs=;
	b=XBfoSsoG/4N+BNEdd8F8yopqMPiQgZsTtIJi8Imk5vImlxH1ZI777Uk7uIPHa28zO24g
	 5rCmtlqf6YQVVLMEcteVVzb2cjRnuFBOJw7AXz0nnNhLSy1q/kRFt2Z3IegCWuGkqZOEy
	 5ofx1Cm4bM/RxdHtHQWCOvM0rn0C9l5Adnsh1xPpbSwyPpi1HklTFL/IF5fUa43lsXbt9
	 fSDbAXXffcvn4tjczjNUBdZBdKHX3E5YZfcFUUCu8YZqHeuHytFvAiOhg3JgkO5qHEGLc
	 zi8Apce5+f+sN14gM09Mv1F2BR+HtxP1aMspkpho5HO+5m+2Ed9hWVoJaU5T7f+UNmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hpztJ3C0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE75606A322
	for <linux-pwm@vger.kernel.org>; Fri,  4 Dec 2026 17:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE75606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hpztJ3C0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso14053225e9.1
        for <linux-pwm@vger.kernel.org>; Fri, 04 Dec 2026 09:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796406669; x=1797011469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ul1zyYswS5QqOG3Sx6wxnNUxzWH7hHHwR0FZZ1sMJs=;
        b=hpztJ3C0Vj0YVQHkjxGC5H0lyDXTn2mX1nyNDh4Fm3JCsaAnIro6xUia9g9lLHogaO
         15qJy+GW613fVXj+dTJ+kpivYNcGD0eavkYPerT9Hph9k4RNgQAPyIjR1HARu9qD+56R
         vA3IuHFUpgBHp6vwPRJNpp3lTTx+g8XHca9iDFZsA9uRkL/lTsiI0pefrSuYBQPxh9Ea
         kizfg6NQueffEVQ2B2OqFl6LFw4+Mc0b7/5RRAF0qilhHjGygavIlAqEvyc4D4q5EBcm
         xJFUyk9FQZ8tSTMzg0/OPnePh175Pj0b3jRL2SdA8bdVL4FaoOVmByk/JfUiwee3kk8A
         MIWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406669; x=1797011469;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ul1zyYswS5QqOG3Sx6wxnNUxzWH7hHHwR0FZZ1sMJs=;
        b=ulUBc0rV3P5W0zMXqFaEmNuP0wyWcVF9DvcEc1enmGKBg8EXKd+iitjsRkT0c6AVlE
         ZYItqorPsGqYSc6GyFYanhIWb0RMTn/P6xsAz4hZho989+mUVqRvTDmNJunMvBvo/Pdm
         yQksjbsBYff68wUWyAHSASqcpFVwN6ipo15UrKh902To8LqedQ0mHwd3+qhjezJiu640
         jhwBX5g7bCX0Czr/igFa1kFcPLBA0F0yoaOc6hEhj95KZ8h8ekGxYIXfVQpjDErVjMFL
         z/ZyU7+O6NERueGFqVRYIhcSjSo8Lsuhe5XTUZLcwy9D6G/DACk3Vgn3kTovRzKb4jLs
         RNyw==
X-Forwarded-Encrypted: i=1; AL+hErFmrETkTnBgMI81zFPWqR82VNVcpX+BvWA9Dh1p6FlzKmlhfaCNw7yNuUaRFoCX+ZneBioFjHcnVAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z86oMRawO5ld1pCsXQpSWroSj5yws6oAIGD7Bs8+PpIyaRueK9G
	2tc1S7jcXkj1Jvn7q1zRgPWlVytNzpFZaN1pvX0xKwcCAOltQhb0uaX1u+fX07cr88s=
X-Gm-Gg: AZFdTZcxbb5d6cOkyqIM8g2aNS0+eukp8bZSZYMyww5YmScjtgNPOJrUBt1PfSZ8Vfo
	M/yKpMMjP6h5tLsmF8v6Kjfdnq/otZqg9dw78hVYhOucHmYv/5y0jQ4dfaAMCcNW6iRacoDmRIC
	DOkFXye52DYg3L+qh5KLE9w+pgGZyZBzlSlXdvyRmknpWrqs6WK71AZcBcf/z4vkqBZ93OTQDeF
	L0yXXvvux25mFqNIF6xw+xkZsDMtPPxUnQpApMcq4+x7dxFXC+AwQPEl72zhGFpn5sa0y/0OPGy
	Clpt7xljOGO7nBEcj79kVn4HwtoXRhX7CLGk3tUdaCHPD1RH0ONnjMv0T7Y718D4H0SpJ/RlVuP
	k30+rUFVD9aGnp5C2dCRpY2UmesgWpGdbc8BG6weBnR9E2rpeDMQZrtUmT+sE+ostxGkKM3NTZR
	N3qHfy6dmd47jSjbupnfPrSoBCENCKVQiG1N9TWlW+EqcmCOXwvOAOJeqDlYc4HpZyrLY87Qj9q
	XY8B4Z7gucJjvkb/ZBCNgMeEdr/NDkoCOPZyUi4mI1G1mwkczbXRatyHQe8WkmnJM8+KDTuhWF+
	FSnVkZGq9YZeiY4DMeNnRKRopChGzj53bZVA7n/r2pITkHDQqOVK0dqpTnabExsejAiF7EyBohU
	4eiXCHzRoX7eQYPdS
X-Received: by 2002:a05:600c:b8d:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bbeb8b8b6bmr55368415e9.21.1796406669723;
        Fri, 04 Dec 2026 09:51:09 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbea285a26sm66136965e9.7.2026.12.04.09.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:51:09 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Sean Young <sean@mess.org>,
	linux-pwm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 0/2] pwm: bcm2835: Convert to waveform
Date: Fri,  4 Dec 2026 18:50:57 +0100
Message-ID: <cover.1796406346.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=764; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=nSNOGxh136bVYPq1Tk/O1QdRUWR/I3dIdRRZgF98B4A=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEv2Brc2jmYHmItmff76BkfGkCRwTo3N29LErz 0jpc/jjtQOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxL9gQAKCRCPgPtYfRL+ ThjlB/0XO+Yx5JfZKFw6Cab6xr+9F81dZMa59BYDeYJ6b6gNmcHQc6Ao1V0QgoT1wVJTvYnb4VV DYIkvMnD7E92BRZKtdD9AcVG4m5Kg3WGOni6J42yhSPgDVwPLveNjTVtu64/zK/sLVXgArF2F0a e7IcsdUXapyRKwuN6rTPBSH+VaIWM8nhrayM/e3CZCbq/PfCP3YI0wbsWxQM6fQ7ihRnMgn6LJp KXJ0BzzDrPMtY0jl+wRv6fTPxiKes+TQJlGPrvty5N2DBoWw8Cc+zxQCmOEZ5Q7tj3WQRlIdbVa N27fQukx4AKq9FNIYHwei7Y14r1pA9ZqgEmkZHGRcQ5IJ9kB
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

I have these patches sitting in my worktree for a while now. I didn't
retest all the corner cases on hardware since I worked on the changes,
but the behaviour was ok back then.

Maybe the waveform parts in the core will see more usage with this
popular platform converted to it.

The nice side-effect of this conversion is that libpwm now works on the
Raspberry Pi.

Testing and feedback very welcome.

Best regards
Uwe

Uwe Kleine-König (2):
  pwm: bcm2835: Adapt register naming to BCM2835 manual
  pwm: bcm2835: Convert to waveform

 drivers/pwm/pwm-bcm2835.c | 242 +++++++++++++++++++++++++++++---------
 1 file changed, 184 insertions(+), 58 deletions(-)


base-commit: d323c02b23e6fb5fa793da658ca11a50d9dfbee5
-- 
2.47.3

