Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437145;
	b=UJM8bRDJJ5NT5WeIfRdCcKtfvMqtoG+cx2A0pV3LnzwfgVQKS0+0PxJ81MzSyCTJxRH5
	 4IJY8jgaqan5yZY0a6zfeoZGPZMBIoX+Yccsy+zg++1k6596i4c9TgQbnTfrsy4yGFw94
	 C7WzpBJMTqqL7l2CirRaVajdP9GH3r0lovXJPIAdNzPj5r+LrlOfyjYoke/aC8t27pPhH
	 LYuarzbyvRpu5BI1Rg6LGm44qWbLTIfZoM3cn/Suas75wgoSdt/YOHUfJtN3jyPUQ6u5X
	 RJyLhmYYoOehp6WZVgEjtEqJ2ZOJpgnIrOWdIpdVdRRLYzJMOD84iGsQdB07A+AuvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l56tmyaP3SEmj+jKaut1LLu51pJntkLMGu9i3/cTLUw=;
	b=upTtzhZ+tx/YhhUe+iCBmc+kecqndFe4dUa3qgOoDo969vaafs7yTu/pRyNV/MyaKxg8
	 vdfRlGldQKwqmd4he1rtvkYykh8sv/VGulwYMZMnZEjTRZKJYdyI155jRj6EB1/MNdhM2
	 IlylSJpXW28ZT5XPxlEtMKDFa741QqNygcOlFKZoQcJxclw95XuqYcRNzlWySU0z4X8H0
	 pW9XcOLN2e0hUMyUHaRwhXJ5KxhoJMJYvRdD02k/FdIl/kJfEf8Et7dF6Os1157TN9CMJ
	 KxCJkgRcah+tVUOb9Fkq+8aN4lamwhM7C4gYti8/u2L872u4o4Pnj1dCANpDezygGhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pbhTuMK;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC194606A687
	for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 16:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC194606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pbhTuMK
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1171616a91.2
        for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 08:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437144; x=1798041944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l56tmyaP3SEmj+jKaut1LLu51pJntkLMGu9i3/cTLUw=;
        b=0pbhTuMKmasKL2Pm+rO9Zd6BRXBQYFn5yRubn+De+GQYpIOuJ07N1sxpQPpm0kBe7s
         DM3bT93pQcQsJaz0Bw99KjKOERnq1aJLXyMA7/exnZnHN0CV/3cF4A+sLHCBKZ7Ijyk/
         66rE8VN1TIReYzNC+bWy+toEZMsQ0xiDz5tl70uI/qMWmk7It/eJd5gFs/XiIU8gIycF
         ARHkjMyyuMo50d4wMdkTlRZyBat2IJ8a3q4xkx++DZoqf8ey6nk6y928baQYEap8R/S5
         Cbj40YU+8UA3SVmx2/gYPN7uGpgGBWAblsonYoVH56aHG+lUPC+tf9L54XTKc63afEGy
         MQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437144; x=1798041944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l56tmyaP3SEmj+jKaut1LLu51pJntkLMGu9i3/cTLUw=;
        b=JghCGsTzUWRv9d0L2d8My1/Q1y2DWotl8d1jOv1DDINT86h5XcB9umE+rVY9qLlTXC
         j4he05kHhXgzI1AgepkriqIZgwTLDNCkgpH+B438Hx6NXPc3IiwbZsrx2oVkMgMogP+0
         ExQ1iM2soXrVfS4SMLM9Ct9QduZy11CZpi1RxsqraCCbur2V3V4AdHo/7jYdh8t0nJhd
         ebHv/DXyHEMDH4TfG8hw9xxLTxDiRvHrFQSRY58v7Lfgti8Mcd8W8LQq8y9bLQkRkGyA
         Qsx6qznIFgJ0iiwzESrk6EgrPZXIWFJo0rpAIBWAdMmFdao73D3MbzQZ6UaXrlSGYTlz
         qgtA==
X-Forwarded-Encrypted: i=1; AL+hErGw019xWrAWP8XzaIgc7JxZSvaqNl6UfJFFZmJ2ogzcc+pa5POGFlu3j3umvC3rUmBT8147FLoK0Ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2MM6Vjx0Q1S+qPaFulj01ENi4caYDGJAkpMR5Whh90oBTnR36
	6Kt9TO8QKrX/5M5Oz+a3KYn8jmOKMxGIdxeMVsTvHf4Chy+1gQIET6IbDJWza/vA
X-Gm-Gg: AZFdTZfK4iEzqtxFBlwhf3RBxZXUeRz1u1AJfUIEZSJXOvgTDNNNEjxrt9UZ3S7FxHH
	Ta9vfL+lCz1hFBq7fmHEhf16kB097lynFBMS6ZVYPTS/mjAIZ/INzE1RHQsMk5/M8h4CMDrjW1B
	UkNL3GYzWyXS3AOfc60BoyZePgJKb5PQVnGff6zy6HhNM4cOobQIPbMQZLSfpiqRPda1A7eZ7Jn
	O8GGb5566aFD69ULhwJszMIz7CFW+u2yFHXCVUK4j+m+W1w0LMZPiu0HwiIB2Nd4BqTYslctcx1
	ov2sec1JZ6ejnTzaziQAX4vC76VTiL70o2UjTqM/xKbC1zB4gAJDoq7y9LiJ0zrjrN2tPvoIJ/F
	s7UNpEKtVikaiL3LKG2GxQmvajuuTGsBaZNTsdWyNwlVpksu5/iZsmFj/OIKI3RWv72uTwc+Vm3
	PME6LBK7NnPngHmSOxPaSUY0VpBCd3LJIvpeacu0PtX0O/vqEAKVjQ71QfCLJANW95vd0/DgwRM
	FJLOcoiXVkLGVvoSPxTfsYwMuWgIzdrnuua46p+t/IswE6hnlss3njfEIQJx/sA4FGXQhDKfaa8
	17jFrhFG+jt7dFAFIrmzijWlAsIIbeRQXbzZvEFBQXHo3Zuki6Pa29huwQ6pfdjnfFoXonpT
X-Received: by 2002:a17:90b:4d0d:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b94c773098mr2431581a91.6.1797437144134;
        Wed, 16 Dec 2026 08:05:44 -0800 (PST)
Received: from aayush-windows.localdomain ([182.77.78.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm11167074a91.15.2026.12.16.08.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:05:43 -0800 (PST)
From: Aayush Khanna <ayush25khanna@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org
Cc: Aayush Khanna <ayush25khanna@gmail.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	linux-riscv@lists.infradead.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: th1520: Add missing newlines to waveform debug messages
Date: Wed, 16 Dec 2026 16:05:37 +0000
Message-ID: <20261216160537.12916-1-ayush25khanna@gmail.com>
X-Mailer: git-send-email 2.53.0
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

End the read_waveform() and write_waveform() debug messages with a
newline, as the driver already does for its channel-disable message.
Each call logs a complete message on its own.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1139
Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
---
Hi, this is my first kernel patch. I'd appreciate any feedback.

Checks: checkpatch.pl and rustfmt passed. A standalone Rust check
confirmed that the two format strings add exactly one trailing newline
without changing the rest of the message. No kernel build or hardware
run.

 drivers/pwm/pwm_th1520.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index bd05fe4..cc5d4d7 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -236,7 +236,7 @@ fn read_waveform(
 
         dev_dbg!(
             chip.device(),
-            "PWM-{}: read_waveform: Read hw state - period: {}, duty: {}, ctrl: 0x{:x}, enabled: {}",
+            "PWM-{}: read_waveform: Read hw state - period: {}, duty: {}, ctrl: 0x{:x}, enabled: {}\n",
             hwpwm,
             wfhw.period_cycles,
             wfhw.duty_cycles,
@@ -288,7 +288,7 @@ fn write_waveform(
 
         dev_dbg!(
             chip.device(),
-            "PWM-{}: Wrote {}/{} cycles",
+            "PWM-{}: Wrote {}/{} cycles\n",
             hwpwm,
             wfhw.duty_cycles,
             wfhw.period_cycles,

base-commit: 2938a4ce7d8908f00be484056e9783614de26fc1
-- 
2.53.0

