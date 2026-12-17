Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493214;
	b=qHc2arKT+ABGdJBah0vKoHGkUP2+7nt947gxSf+pESsqlkrRGyJR2Y2zWaoHs+kuyLGD
	 E3ktbIof4BS2p5DMzb44m9+WpVbjLw0/LAWcXLru0iG5wNxflfow09JMXw4kHqs/aYnbg
	 BhVDL1IvfgZ54dImzlrEyfioAMOxEQDHo0MlLYtauLSGF9VcePTNVWRvun/CnC7OMjRMK
	 l6baY+KU8xl10kEGYzY3h6ATqBfOFCofgSqmubUcvVvLV5TGu2F3Qzeu7uhWslmRlOM7V
	 zG1nxBLpUWxTtg4VvfipuqLj5XhNldc5q77xPwD6MXB+UC6RIPpu0E6BO8ePedqOHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=hF0AdGochiX0fuAkr/3SYfF8GOL6BHupCu7qrrNlA88=;
	b=2MLWVCyFtpUOY9C4ZgsDRoJkmFrb9OcKAOc6ZwYas+7Vf0su8UofejofX2v4LJT5+ozD
	 XMG6lYtkgGcYfZ719P8LlZYXGVU78SFl/16Ujud1GmYll48WduluuwMO8Orc7f5d/IZ36
	 ionyuL4juKl4DrTAEwLcFbugkuiWOsHkaMamCeTa8KhXf9zX9rLH/RN6RtU6CJxGmFgSd
	 X9bnMhh8mGa74qNKOHC8Nyk+W+p2E3x55AH5cbUypRLBZXw82qXXfBMQWMDRysg6rI05s
	 n6BDw7uo01rnM8XjBKg7kfPzM99HQ4u9b4riWlL/U20jRZoD91Fima5xyOMRpVXruOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x09+dD44;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCA1606A32C
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 07:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCA1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x09+dD44
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso2566525ad.2
        for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 23:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493214; x=1798098014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hF0AdGochiX0fuAkr/3SYfF8GOL6BHupCu7qrrNlA88=;
        b=x09+dD44Z7qAKRAHY0zMt1F3vusAeiq+I9oma4QQpQGoNHxHpQryalg/DsUkizqAmC
         N4LVWyjNKU5LltS9BA2Dp16S4/wIPxLhlHf5+5gBDo8EjahOtwjzbGYVxx1e1Yh57UDm
         VbMVswMUUO2tyPJAo60n2/UCl9UPi3DPig21Qf7SNUjbpis6ZocrqmnAMcCY26vdidBc
         FMyAtsBFbOFQ71F0+HNtYdrbh9UoAkwzbBCzHWQYTGTZKCSPs6cyugHX1Ig003/Km6Ec
         /058s9vCSMqDab8fOF4Tse4wKwJWw5uStMpRrvwqCmw5GjBQCaWaYxgJwRQKZ1q32VNo
         u/hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493214; x=1798098014;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hF0AdGochiX0fuAkr/3SYfF8GOL6BHupCu7qrrNlA88=;
        b=z8lkVfvwovWQgg79fzw++FbIb9zzQtasg8SLI/Z87XVqBJVzGx0hqrn1PwTZNkHBSb
         f+pLm4UqfcKBunTeBsyqi57cvfQuBeqhG9tEZjTxH8TpG2V8iqqs4AEPVM3MPmZiFdQo
         lEAs9k4pmvV35DSrEdFIs1Vw+i6gBwjuD1IX0od12RDKkyt3EXAJil9vLtICoXzF5+Qq
         T2cBwcF5i1taxhxAg4t1j04hA3Dm612+iM6lUd/udqKjaGuWpq0S03tCXdqzbKsNn9mk
         SIVhLutD9+r2zgj8LKb8PcWLtUSlkZDz6nI/g7PUPIzdosWAqFpt0cmzCnY3tCEscY2S
         7CQw==
X-Forwarded-Encrypted: i=1; AL+hErH0PnYiUy2aw7+x7qaE2S+Nk+2mgw8/nu/WVcIGAJBOcPwDN8KeaYmEwG0pVQtWlloilDGT1Ft7Uhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd2dgSkPwecqh6REmpvQj+ByHDqA+MyfcEXuP49hCBb4JaWbAO
	fF17kings0+GW4rg7LRwT2AK/cRVN8qvOtKf0rsTKYmcaeoyjAwztbll
X-Gm-Gg: AZFdTZdHLVUuApSr4yBdkk/PzEBDVRB5wXjJLb15k1NceamJd/T+kYOE482qo3EaP3F
	lx3ZUwV1t6dXXr5quEFWXSNQZpbAn6RL/rxHH5prKsViSmdbtvUBXDC9B3CXPrHaXX65FFmxCTw
	n89SDPlO60dv/Sa9f7N0YuiqQBNEyXCIZgvtgxlJU+l3nBP4Nc3R1XR/gtkbQ8S0dSmtt1V8MFK
	ouwBIOM6jHbjaVjl1+SF8VO1Cbf5ayD+0Om6aAyR3qMCDj4b8g+u3ri3yyDdvEeHlOGkgLwoQOk
	YRxRIg7fliWU5I/GE0rEpkyLZuiOFhdbHaEDugviE//ayGCsvmKKhV/M9r3CdGNEPA2LY4x4xvc
	F+ZABKa0YHGRbnr5vw3e+7JGcUDMVc5YZT8ypkqTCbDuQuDstR3nYGP6xcmmRMMQVJVqJUf37En
	mrgelfcgqWgMCMnQoR6UbDFry21/2XKjaSbp+LF/ZehXfeIQ8yVPfIGBhFBKjAUsmVm7Ao73ym6
	UefCcyofP09Po7qElWXhhj7b2UmZ+Ibq/whrk5+JKlqdP2yVzrLCzq+W7eYIZeVugLLLy/p52qp
	m6a6bVMvJZpNX049HGdGMHUVMeV0Mo5BT+BVNxfR5v3RedvwAEEy/Ot4ly2u7WNvk7v+LIaucMG
	0p9jkdo1CJW/oHSP8BaPStZZqdWUg5T6EpLCsB+5QeJO8cJIx74dbGmLpJGBVA5YWGD3h
X-Received: by 2002:a17:902:d984:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f548cb8890mr9605735ad.60.1797493213465;
        Wed, 16 Dec 2026 23:40:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:11 -0800 (PST)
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
Subject: [PATCH 1/2] pwm: th1520: preserve polarity after a channel has started
Date: Thu, 17 Dec 2026 15:39:44 +0800
Message-ID: <20261217-batch4-work-v1-1-aace55174d80@gmail.com>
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

The TH1520 only allows selecting output polarity before a channel is
started for the first time. write_waveform() currently rewrites FPOUT on
every update, and disabling writes a zero control value, which can also
change the selected polarity.

Track channels that have started and reject later polarity changes with
EINVAL. Keep the existing control bits when disabling through a zero duty
cycle. Seed the mask from the start and duty registers so a bootloader's
running channel, including one with zero duty, retains its polarity.

The existing PWM core serialization covers register access. The mutex
provides interior mutability for the per-channel mask.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 50 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 44 insertions(+), 6 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 728993998446..1c05df338e43 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -14,6 +14,7 @@
 //!   latched and take effect at the start of the next period.
 //! - Polarity is handled via a simple hardware inversion bit; arbitrary
 //!   duty cycle offsets are not supported.
+//! - Polarity can only be changed before a channel has been started for the first time.
 //! - Disabling a channel is achieved by configuring its duty cycle to zero to
 //!   produce a static low output. Clearing the `start` does not reliably
 //!   force the static inactive level defined by the `INACTOUT` bit. Hence
@@ -31,10 +32,12 @@
         mem::DevresIoMem,
         Io, //
     },
+    new_mutex,
     of,
     platform,
     prelude::*,
     pwm,
+    sync::Mutex,
     time, //
 };
 
@@ -92,6 +95,8 @@ struct Th1520PwmDriverData {
     #[pin]
     iomem: DevresIoMem<TH1520_PWM_REG_SIZE>,
     clk: Clk,
+    #[pin]
+    ever_started: Mutex<u8>,
 }
 
 impl pwm::PwmOps for Th1520PwmDriverData {
@@ -252,18 +257,36 @@ fn write_waveform(
         let data = chip.drvdata();
         let hwpwm = pwm.hwpwm();
         let iomap = data.iomem.access(parent_dev)?;
+        let ctrl = iomap.try_read32(th1520_pwm_ctrl(hwpwm))?;
         let duty_cycles = iomap.try_read32(th1520_pwm_fp(hwpwm))?;
         let was_enabled = duty_cycles != 0;
 
+        let mut ever_started = data.ever_started.lock();
+
+        // The hardware only allows changing the output polarity before the channel is started
+        // for the first time.
+        if wfhw.enabled {
+            let was_inverted = (ctrl & TH1520_PWM_FPOUT) == 0;
+            let is_inverted = (wfhw.ctrl_val & TH1520_PWM_FPOUT) == 0;
+
+            if (*ever_started & (1 << hwpwm)) != 0 && was_inverted != is_inverted {
+                dev_dbg!(
+                    chip.device(),
+                    "PWM-{}: Cannot change polarity after start\n",
+                    hwpwm
+                );
+                return Err(EINVAL);
+            }
+        }
+
         if !wfhw.enabled {
             dev_dbg!(chip.device(), "PWM-{}: Disabling channel.\n", hwpwm);
             if was_enabled {
-                iomap.try_write32(wfhw.ctrl_val, th1520_pwm_ctrl(hwpwm))?;
+                // Preserve the control bits (including polarity) used by the running channel.
+                let ctrl = ctrl & !TH1520_PWM_CFG_UPDATE;
+                iomap.try_write32(ctrl, th1520_pwm_ctrl(hwpwm))?;
                 iomap.try_write32(0, th1520_pwm_fp(hwpwm))?;
-                iomap.try_write32(
-                    wfhw.ctrl_val | TH1520_PWM_CFG_UPDATE,
-                    th1520_pwm_ctrl(hwpwm),
-                )?;
+                iomap.try_write32(ctrl | TH1520_PWM_CFG_UPDATE, th1520_pwm_ctrl(hwpwm))?;
             }
             return Ok(());
         }
@@ -282,6 +305,8 @@ fn write_waveform(
             iomap.try_write32(wfhw.ctrl_val | TH1520_PWM_START, th1520_pwm_ctrl(hwpwm))?;
         }
 
+        *ever_started |= 1 << hwpwm;
+
         dev_dbg!(
             chip.device(),
             "PWM-{}: Wrote {}/{} cycles",
@@ -343,12 +368,25 @@ fn probe<'bound>(
             return Err(EINVAL);
         }
 
+        let iomap = request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
+
+        // Account for channels left running by the bootloader, including those
+        // producing a constant level with a zero duty register.
+        let mut ever_started = 0;
+        for channel in 0..TH1520_MAX_PWM_NUM {
+            let ctrl = iomap.try_read32(th1520_pwm_ctrl(channel))?;
+            if ctrl & TH1520_PWM_START != 0 || iomap.try_read32(th1520_pwm_fp(channel))? != 0 {
+                ever_started |= 1u8 << channel;
+            }
+        }
+
         let chip = pwm::Chip::new(
             dev,
             TH1520_MAX_PWM_NUM,
             try_pin_init!(Th1520PwmDriverData {
-                iomem <- request.iomap_sized::<TH1520_PWM_REG_SIZE>()?.into_devres(),
+                iomem <- iomap.into_devres(),
                 clk <- clk,
+                ever_started <- new_mutex!(ever_started),
             }),
         )?;
 

-- 
2.43.0

