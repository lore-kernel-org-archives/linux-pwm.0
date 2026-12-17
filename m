Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493225;
	b=xH+/dMyFBCdz024P7RWW+e2xsuKrQinyVqxkKdu71iUS7PbinFp2oIKHpkwdC91FXDbY
	 t8hEWuF1N4oQfhEs//Ybkn767p0XUimXyQxTqZ0OyCWfyZ7xsi8L8zo/LgKbNU85gsECm
	 RM+S3PylOGFqJI7F6CVPXqWggNaXjzj4vw++Xdg6BGZPx40ScZLGNqI763gN6kcU3ZURi
	 yXg7CBxj9ub2JoJ5G3T34L25BAgVrs6k+BZsynMg9CmAruw9oMZGxticUxpLQPAbVZY2J
	 7SMJd+w645KwgHeLOX7G/fWThVJ+deeDrFXx6SIP+M15qjvcEt9E1sPMYsWBfKWUgHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
	b=vRq1aIUNbEgsZKsF+Vj/Kdotp55QKtlNK4lIDGWoard3uvIX/WM+C5etjakyxZdEV0gf
	 uQ1CKzkTssAlHQEniYU+OQE7WJ4tyqxsq8JtWvFFzLJGfjU05FSYmah58FxJk2NvQvHKQ
	 yt4J0JkOZW5mWQPLLTQLu08LtntgRpnwtf4kVizl6dbAUHQhaINT3dyBiguBIT+igMxcX
	 3C9pxCJlKzMljdwNMJX1Rn1K1sMJwUqtPh0Mj8GQiLs3ePSaW0fK8FW+xnw8XLb6Iy24V
	 U9tlxMsBDbK6bW+yupJEXJltVrN5ILmhkyNNJET7ZWtE3RWKrfsBdtFdFqy4ghnp6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3Pto2Fq;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED18606A329
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 07:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED18606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3Pto2Fq
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04bea9a93so3873925ad.3
        for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 23:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493224; x=1798098024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
        b=g3Pto2Fq00BmJjMTeNOM1nN6o8kY3FtNixvCP2fuafX9p3AnRrs3HdBJKoT1+L7qqS
         CZ7ILt37DqAwM/AbFk7O6pbBNSLxgEBnrFC18adSu1l+pD1ZbGI4auFvF2X2CYLQWOFm
         FtT/4YHkc+OdSPREmiyMGpDGBRV11irgsM2ZiM1MW26+1qpwX5sAJiSs0c/o7MPj1/aV
         PXlXfjCjUypIv4z8yQ/4f2rG/WapCcIsxI0TCBIqdLB4k5WynRI7HMeRdjbTZPZLN9Z7
         7O2u3rNOfkSiwMM6CtJgzcVVWelGl/j9pwLfufWOjY6InSROWtuUJVnwIbvPsKtHVFAX
         TR8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493224; x=1798098024;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
        b=Ruq7YtQze86qiQ3d6hybWGQFjYPX0FAALNtVLuzGQWlGcA8/+5XFC1Yjs2hxZI+vdX
         8kqw0iGbwEWShx9XzYbaKF9/3+WhCQfvqyk0eMapv5oqzGcxzXCEWhNCdcDFZ60AcOnC
         2wnFQu4slLDlKu4eP8Brs2HCBttz0CqEY1uK8b9VhgT8wIsUg38htNniu1x25XJVhURP
         m00k2FAFTiepfM0ibBt5oVzEgIyN9aXGkd3xprfBclilppCjAabfBauPgAZJeI/dlrW4
         ff+NOGdLKfk0xtmrhHEttA24egFaPZMNA86JFT8DNu87GAK6jN1gxKFk3ziCFTfUMqqg
         /nvw==
X-Forwarded-Encrypted: i=1; AL+hErETpSdltBd0Qff204UwRDjPB8+UN/fRKbUGLpnDK9XVG8uRx3wxwk6h2OX84UBmWzZamL0V2GqkFIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn43lzZGD+ZMoAHR8eSKvkBI2aSzLavIHHAuf4KZ88eNYOLrZG
	b/y/e1MniTpo+5XoHSqAbsOKWnkB/RknovFnHghcuVY0SBkYH8lSqR90
X-Gm-Gg: AZFdTZccR0l4GWwgCIty0/PYW1GbEFiT8Cq85EmFXW+iuoDRAiWV0aouNCOOL9qD0rt
	/phAQrspb2dZ1AlcLs1Bgk1xO5jSa4aXuvGe2j5vzFoubZ4Iz+Y43AxLBa3yu4qnCCT/qJBBryB
	O6Ru4MHZxH25w1glew08lHTlYyYYEHvOgjQqJdXCkdehAh106A6N6Az7LEPnd8WoHo5zsYaNczX
	dfZUQGDEBSLzVbkR5em4+nXflafNy3+p23bcb6NGBhm/Lv9umORQq64N1qEb0wx103Iej/aR5ZE
	isTNK3eQRjtAeg6DLIdpeZVmhp4KuTnEEmeIc3O4xPXrqMCVrPXL3fq0xwffR17h+mMtAK8jrEZ
	9FhbAXL5B9SBk29/T8/z6NfD9jFDzNomtuEiQkdV60Rg8WaesHFZijwBIKyvyu1QGt3ttF/Dk2y
	XLxDTxtI3UB4sWbk8iITKXPlglgqBIlGyyYtSS+rXGqRHZQSJHSwD0IZPbhn98q3PuvP6tiOnyT
	5h4xeW9ImZGE4LNOw0dE1XX5CAdk41duUyeqY3ReZaldJp6KGlyEd0XKt1iH5TwZX6GKJoCXR8n
	8Z2LjnKTJFvtUDZLYfBvQ9U4Yd1DNPwdJgInxjdAeKVHPVLNbxItZKl12PZFWxysVH8xwEK2n0y
	a/GUE3s7K9TO0IMG19SUWt/jCpxr0YObAQmrmrJKqiVj9N0U=
X-Received: by 2002:a17:903:3248:b0:2f5:1b84:b241 with SMTP id d9443c01a7336-2f548ff24a2mr10167485ad.56.1797493223961;
        Wed, 16 Dec 2026 23:40:23 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:23 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>
Cc: linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] pwm: th1520: choose polarity from rounded cycle counts
Date: Thu, 17 Dec 2026 15:39:45 +0800
Message-ID: <20261217-batch4-work-v1-2-aace55174d80@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
References: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

For a 3000 ns period, 1500 ns duty and 1500 ns offset at 1 MHz, selecting
inverted polarity from the requested nanoseconds produces a 2000 ns
offset after rounding. The callback returns status zero even though the
offset grew. A duty shorter than one clock cycle can also produce an
offset equal to the period, which is an invalid waveform.

Select inverted polarity only when the rounded duty and offset cycles
reach the rounded period. Otherwise use an offset of zero so that the
reported offset remains within the requested value.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 1c05df338e43..3ea0c2e6e578 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -139,12 +139,18 @@ fn round_waveform_tohw(
         }
 
         let mut duty_cycles = ns_to_cycles(wf.duty_length_ns, rate_hz).min(u64::from(u32::MAX));
+        let offset_cycles = ns_to_cycles(wf.duty_offset_ns, rate_hz).min(u64::from(u32::MAX));
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
-        let is_inversed = wf.duty_length_ns > 0
-            && wf.duty_offset_ns > 0
-            && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns);
+        // Select the hardware polarity from the rounded cycle counts, not from
+        // the requested nanoseconds: truncation during the conversion can make
+        // `duty_cycles + offset_cycles < period_cycles` even when
+        // `duty_length_ns + duty_offset_ns >= period_length_ns`. Choosing
+        // inverted polarity in that case would round the reported offset up
+        // above the requested value, violating the PWM rounding contract.
+        let is_inversed =
+            duty_cycles > 0 && offset_cycles > 0 && duty_cycles + offset_cycles >= period_cycles;
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;
         } else {

-- 
2.43.0

