Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499926;
	b=EL3Y7jxdMD1hjF8C509oysXHFxHQlo37D7j3Mg7gtn4R/rxfcUBX1+d+BwVUtYX1Z5/s
	 v5AOSSB2nc7T4C/c4D9JBTDpgx21SK3S9KWNUmQilNGOl2R2nj05X7feN8y/x0tMOTjhM
	 aSklfb5KmR6FQtztCRghZJ5ng5aDKVP2XL6ps7Q3+ey/mpLuZueUgYKGvhP5GDn24sFSG
	 bfe9jLEefdus/det8hS9Hyh7QPenK+D6++Btse+ck1ed7l9iXkixzhsnQ69VMrpkngwLW
	 YDY7Q4JS6lnqEvFKfv1XZjWVl82VmQX6TWGsGNK1XCLTXjy8fAUu8J2pCyRsADPCrag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=ubQiQzhoz/a/axIBJ24L5hLt2fWdjpD7677h/PAct8Q=;
	b=CWfLCdlDaW7/pQQvrGEKJ8cwa2yZlLxjNBLpU6lXB8PTsAhEn+trOmkauHX4R8D8m2Dr
	 bXqH5xCiowI89rOB2D+kn61PSHY6GgpJB/gz1TSNXOAh6YdGGku8h1w8ki+F+4wKr0v1X
	 cdAeJXAODqyxD5IOMt+xvXBml/zbdgXbEavvWwPX86j52BUedb3xcDymY0+CDu/uKbcGl
	 kBspEaprFoLyMk8iJRianqfRRKQADONvMQeL7VMF1OQg77c01fJT72e4T3qLV3pqsqcE7
	 W1g5rjbfke//pf7gPOqbHV5AsC8WPQlEXEiHalPmQ/kw62vtmkcykPH+RX1xu3xE9xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl+zO+zY;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0D8606A31D
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 09:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E0D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl+zO+zY
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f052ae3c86so3220645ad.1
        for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 01:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499925; x=1798104725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ubQiQzhoz/a/axIBJ24L5hLt2fWdjpD7677h/PAct8Q=;
        b=bl+zO+zYsdUfuFrRdseIU4q+K+Fo6W6NWi0+98u6pBSHQIRkaLmg7u09eUDU0oC70z
         1axlWH/X0aC4OEKDpzUaeC87Fz27CV+kRPVQp9Ag1XGpK7L9JH6oqxD6aPHnS9woucSA
         AIfWwvSGaLv4kU6LFGdhfv3OaCYJa9Du2OkJFE1kJ190OCVBGT7bUPTh1cgNmKcN+Oeg
         sAqEJY2/YMb8hm1BMesiBr+uOYBkIUDoTzaV3peEkH9JPgmvt3tu+W1yiIoQZRQ2Abtg
         5uzJOR6Ae8DTI+1iw3QYFSJ1ZoRCToYQWNY+hZ+RHGhV05FuCwvkYBD+pQ9JMClmzGxx
         F9XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499925; x=1798104725;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ubQiQzhoz/a/axIBJ24L5hLt2fWdjpD7677h/PAct8Q=;
        b=aMCvVSyeG6tQN9lWZcL4cQYBqu+T2dKRO+8oS98azuDAKs1TfPQKT5cjqVmNSXq1KY
         IA1JictWZIBTJkHhm0WvF2QOBDiz9nXhjoSvp1if5kBxROhFX66+T5KeBpAdmU3YadAO
         pKCFhZRp/bujsL/4WK1G4diACrU5q/Vhekdxyu5cfzYLbdpUdCsNQ2cN4uCo5m9opr8w
         KflZ8URiFqH3H0Mivsoe1YAZ5oJnVWehkDsUmE9CcuvAT3M8ymF8GV1jMUlOKNW3qaAa
         q7aM8GfudHYPW3veLmT8MOqgrn7XXQuQzNpWGnUDDyCdBL2e4p4ChHnlXnxyx4gTHUrz
         1F0w==
X-Forwarded-Encrypted: i=1; AL+hErFRVq+PNMkYDLWXa/6iNEA5CAqxySG0bCHnOAmfxOFKWpsgU84IvEKA0eGuCtQI7KWk1fy4aWpAy0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY5VNSVzss/vCrLiHSJVulpHuJAKJw8tgG4FX5NQdDo3HS1L2h
	A6YW98yNiDtgUPJ1/Mano8Ryyf3j14BV6tZgV2owqpdCJB+MEEJNYBbw
X-Gm-Gg: AZFdTZcu1Ls3hoeSIgEoFEUZ1DNL10Ls1okvzGTDGc2eiEGk577mUhsy9UVjjbpXtY1
	PqXcMb8XTIcJtlMO/Ha3q9PniEeZ3Grqd++jJYBu2PI875LIP7C/nw6BbsxS135/o6Mps5NO1Qb
	vPVT1PeHvCUXaIpLRDZ5PSr3qDxA8Ois5XsOo11XoopNeVTQJqRUpSDd1FXkXnVQ+tzMgyEYLY4
	oUm57R/QLhIAx8CTI8nuiL5CV8RS2Eh7WFhXZPjYAC8ybjwtwJxrhpPXkhFeTVOF3b1TY58ZSpe
	rPO4o+eMKsmYt/xVt3HKe5Vy4QDyTEFQ0q1Zv++ZJT/GcsdtxnTj9flJHSoMVelNv9qfxlO2eBm
	ONbBNXjGSakl+qUSyfQkFCTRWhYSkqbaOkDaWg48H5UAy/453UN0DTgyjD4fxDcTATSy3COlUbY
	OqRvSTJW1z7PMOK2VlxxXYbIsVKRCghF9z6KQXPxddhY3VerWQhWaPIyUCyp1IHyeoUEneSRe/V
	Qs0uTkldscdlndC8Wf47NENNno9XP2KqfIGt7qYwbSwhW2JMzqK5feB2o14mKRzttfi0QVvdruS
	23U2oBe4Xbwmxvv8InJVPmaD0cZ7g3X3L+ncDHtCHQ8ujihm4TmhBWtFOrQzEJ9FJBIVrAQlhEu
	8RDqTNcTa375Nw2f7iEwbtZtXV/N191D+pwkdLugUsgx0efro
X-Received: by 2002:a17:903:2301:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f548b6c038mr14504785ad.10.1797499924473;
        Thu, 17 Dec 2026 01:32:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:32:03 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>,
	linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] pwm: th1520: preserve latched polarity when rounding waveforms
Date: Thu, 17 Dec 2026 17:31:37 +0800
Message-ID: <20261217-batch4-work-v2-1-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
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

The TH1520 latches output polarity when a channel first starts. Checking
for polarity changes only in write_waveform() allows the rounding
callback to advertise configurations that cannot be applied. Constant
levels on a previously inverted channel are also rejected, and a zero
first-phase register is mistaken for a disabled channel.

Remember the selected polarity and logical enable state per channel.
Apply the polarity constraint during rounding, represent constant levels
with that polarity, and report any unavoidable offset rounding up.
Disabling produces static low for either polarity and clears START from
configuration-update writes. Track enable state independently of the
first-phase count, which can be zero for constant high.

Seed the polarity state conservatively from retained control, period and
first-phase registers. Live updates can clear START and zero-duty output
can clear the first-phase count, so those two registers alone do not
identify all configured channels after rebind.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 112 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 90 insertions(+), 22 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 728993998446..020b4eb1a674 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -14,8 +14,10 @@
 //!   latched and take effect at the start of the next period.
 //! - Polarity is handled via a simple hardware inversion bit; arbitrary
 //!   duty cycle offsets are not supported.
-//! - Disabling a channel is achieved by configuring its duty cycle to zero to
-//!   produce a static low output. Clearing the `start` does not reliably
+//! - Polarity can only be changed before a channel has been started for the first time.
+//!   Configured channels are conservatively treated as having started on probe.
+//! - Disabling a channel is achieved by configuring a static low output
+//!   according to its latched polarity. Clearing the `start` does not reliably
 //!   force the static inactive level defined by the `INACTOUT` bit. Hence
 //!   this method is not used in this driver.
 //!
@@ -31,10 +33,12 @@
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
 
@@ -86,12 +90,22 @@ struct Th1520WfHw {
     enabled: bool,
 }
 
+/// Polarity and requested output state for one channel.
+#[derive(Copy, Clone, Default)]
+struct ChannelState {
+    started: bool,
+    inverted: bool,
+    enabled: bool,
+}
+
 /// The driver's private data struct. It holds all necessary devres managed resources.
 #[pin_data(PinnedDrop)]
 struct Th1520PwmDriverData {
     #[pin]
     iomem: DevresIoMem<TH1520_PWM_REG_SIZE>,
     clk: Clk,
+    #[pin]
+    channels: Mutex<[ChannelState; TH1520_MAX_PWM_NUM as usize]>,
 }
 
 impl pwm::PwmOps for Th1520PwmDriverData {
@@ -99,7 +113,7 @@ impl pwm::PwmOps for Th1520PwmDriverData {
 
     fn round_waveform_tohw(
         chip: &pwm::Chip<Self>,
-        _pwm: &pwm::Device,
+        pwm: &pwm::Device,
         wf: &pwm::Waveform,
     ) -> Result<pwm::RoundedWaveform<Self::WfHw>> {
         let data = chip.drvdata();
@@ -137,11 +151,26 @@ fn round_waveform_tohw(
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
-        let is_inversed = wf.duty_length_ns > 0
-            && wf.duty_offset_ns > 0
-            && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns);
+        // A channel's polarity is latched by its first start. Apply the constraint here
+        // so that the rounding and write callbacks describe the same configurations.
+        let channel = data.channels.lock()[pwm.hwpwm() as usize];
+        let is_inversed = if channel.started {
+            channel.inverted
+        } else {
+            wf.duty_length_ns > 0
+                && wf.duty_offset_ns > 0
+                && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns)
+        };
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;
+            // The offset is unique once the period, high time and polarity are fixed.
+            // Constant levels have no edge and use the canonical zero offset.
+            if duty_cycles > 0
+                && duty_cycles < period_cycles
+                && cycles_to_ns(duty_cycles as u32, rate_hz) > wf.duty_offset_ns
+            {
+                status = 1;
+            }
         } else {
             ctrl_val |= TH1520_PWM_FPOUT;
         }
@@ -181,7 +210,7 @@ fn round_waveform_fromhw(
         let data = chip.drvdata();
         let rate_hz = data.clk.rate().as_hz() as u64;
 
-        if wfhw.period_cycles == 0 {
+        if !wfhw.enabled || wfhw.period_cycles == 0 {
             dev_dbg!(
                 chip.device(),
                 "HW state has zero period, reporting as disabled.\n"
@@ -204,7 +233,11 @@ fn round_waveform_fromhw(
             // For an inverted signal, `duty_length_ns` is the high time (period - low_time).
             wf.duty_length_ns = cycles_to_ns(original_duty_cycles, rate_hz);
             // The offset is the initial low time, which is what the hardware register provides.
-            wf.duty_offset_ns = cycles_to_ns(duty_cycles, rate_hz);
+            wf.duty_offset_ns = if original_duty_cycles == 0 || duty_cycles == 0 {
+                0
+            } else {
+                cycles_to_ns(duty_cycles, rate_hz)
+            };
         }
 
         Ok(())
@@ -227,7 +260,7 @@ fn read_waveform(
             period_cycles,
             duty_cycles,
             ctrl_val: ctrl,
-            enabled: duty_cycles != 0,
+            enabled: data.channels.lock()[hwpwm as usize].enabled,
         };
 
         dev_dbg!(
@@ -252,22 +285,31 @@ fn write_waveform(
         let data = chip.drvdata();
         let hwpwm = pwm.hwpwm();
         let iomap = data.iomem.access(parent_dev)?;
-        let duty_cycles = iomap.try_read32(th1520_pwm_fp(hwpwm))?;
-        let was_enabled = duty_cycles != 0;
+        let ctrl = iomap.try_read32(th1520_pwm_ctrl(hwpwm))?;
+        let mut channels = data.channels.lock();
+        let channel = &mut channels[hwpwm as usize];
+        let was_started = channel.started;
+        let was_enabled = channel.enabled;
 
         if !wfhw.enabled {
-            dev_dbg!(chip.device(), "PWM-{}: Disabling channel.\n", hwpwm);
-            if was_enabled {
-                iomap.try_write32(wfhw.ctrl_val, th1520_pwm_ctrl(hwpwm))?;
-                iomap.try_write32(0, th1520_pwm_fp(hwpwm))?;
-                iomap.try_write32(
-                    wfhw.ctrl_val | TH1520_PWM_CFG_UPDATE,
-                    th1520_pwm_ctrl(hwpwm),
-                )?;
+            if was_started {
+                // Keep the latched polarity and never issue START together with CFG_UPDATE.
+                let ctrl = ctrl & !(TH1520_PWM_START | TH1520_PWM_CFG_UPDATE);
+                let period = iomap.try_read32(th1520_pwm_per(hwpwm))?;
+                let low_cycles = if channel.inverted { period } else { 0 };
+                iomap.try_write32(ctrl, th1520_pwm_ctrl(hwpwm))?;
+                iomap.try_write32(low_cycles, th1520_pwm_fp(hwpwm))?;
+                iomap.try_write32(ctrl | TH1520_PWM_CFG_UPDATE, th1520_pwm_ctrl(hwpwm))?;
             }
+            channel.enabled = false;
             return Ok(());
         }
 
+        let inverted = wfhw.ctrl_val & TH1520_PWM_FPOUT == 0;
+        if was_started && channel.inverted != inverted {
+            return Err(EINVAL);
+        }
+
         iomap.try_write32(wfhw.ctrl_val, th1520_pwm_ctrl(hwpwm))?;
         iomap.try_write32(wfhw.period_cycles, th1520_pwm_per(hwpwm))?;
         iomap.try_write32(wfhw.duty_cycles, th1520_pwm_fp(hwpwm))?;
@@ -276,12 +318,15 @@ fn write_waveform(
             th1520_pwm_ctrl(hwpwm),
         )?;
 
-        // The `TH1520_PWM_START` bit must be written in a separate, final transaction, and
-        // only when enabling the channel from a disabled state.
+        // Issue START separately when enabling. FP == 0 can also mean constant high.
         if !was_enabled {
             iomap.try_write32(wfhw.ctrl_val | TH1520_PWM_START, th1520_pwm_ctrl(hwpwm))?;
         }
 
+        channel.started = true;
+        channel.inverted = inverted;
+        channel.enabled = true;
+
         dev_dbg!(
             chip.device(),
             "PWM-{}: Wrote {}/{} cycles",
@@ -343,12 +388,35 @@ fn probe<'bound>(
             return Err(EINVAL);
         }
 
+        let iomap = request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
+
+        // START is not a persistent history bit. Live updates can clear it and a
+        // zero-duty output can clear FP, so also recognize retained configuration.
+        // Treating configured channels as started avoids changing a latched polarity
+        // after unbind/rebind. A completely reset register bank starts afresh.
+        let mut channels = [ChannelState::default(); TH1520_MAX_PWM_NUM as usize];
+        for channel in 0..TH1520_MAX_PWM_NUM {
+            let ctrl = iomap.try_read32(th1520_pwm_ctrl(channel))?;
+            let period = iomap.try_read32(th1520_pwm_per(channel))?;
+            let duty = iomap.try_read32(th1520_pwm_fp(channel))?;
+            channels[channel as usize] = ChannelState {
+                started: ctrl
+                    & (TH1520_PWM_START | TH1520_PWM_CFG_UPDATE | TH1520_PWM_CONTINUOUS_MODE)
+                    != 0
+                    || period != 0
+                    || duty != 0,
+                inverted: ctrl & TH1520_PWM_FPOUT == 0,
+                enabled: period != 0,
+            };
+        }
+
         let chip = pwm::Chip::new(
             dev,
             TH1520_MAX_PWM_NUM,
             try_pin_init!(Th1520PwmDriverData {
-                iomem <- request.iomap_sized::<TH1520_PWM_REG_SIZE>()?.into_devres(),
+                iomem <- iomap.into_devres(),
                 clk <- clk,
+                channels <- new_mutex!(channels),
             }),
         )?;
 

-- 
2.43.0

