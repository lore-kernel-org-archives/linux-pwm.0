Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499947;
	b=Oc97LQX7mwpX47jPHif2zS1SD7snQWV1Rq69h4/y+IDXsnkgQaPgm1VvbQK31+G2iqWT
	 YRbBUwq8fxlhpjeoMABO4YrRNQy4poH15ncLQjQyRQvmIrpCnpumzcrDQR+mVLf+Jq+2/
	 ByCR3LciSt+SDpm8G2iOnLDJ0DxALqgLcQaFSl2Yy8evrzOSSBuIYdbwL9wds9RK5/v/Q
	 6p903lnlqwPbaNQIqXAc1UO6o5T7495ApYGcx9BKIYjGa6PpzXsS8OS+ExCxvxEumLtAJ
	 yNQ/vucda5QNboiDc73g7bRgH2MB2HgGOoAGgV20MYPfw4noNor+bMORtS6tCEKm5cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
	b=uZMuq+GXnsrkdgbWgvswcmkg7ccHoDE0RlYEi6m1y4crJK6RAS6KoQS9rdtncpbW7TF5
	 5u3w1SzFFtCeeGP320S1gp/k0ICT3TU0tbsG1LnfzTbLC6YfVQ6w+a6JMwevthxXQcYcv
	 Nnw7nr4R1Mh15UEsCAEWb0+uHvBNmzRElOchqm6o70Ht9RXPUCsmXXRGAmOLyjHY9UuYq
	 4D3AJhiCYygqtvnmSkG/IhOy7l//69r3aAFoxL6Dz0rPE0S6M2SiBZv+aw60hImq8SXYg
	 GEMJhF0Q8TbBtzbelEkE0SbnLSOs0iIwTUdeCAmQmKhOz49l/lpgWk5w3+0RK0waPSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsR+3nNM;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573C8606A32D
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 573C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsR+3nNM
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f052ae3c86so3222265ad.1
        for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 01:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499947; x=1798104747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
        b=OsR+3nNMbEoaCyU/L3fqvwFBIGths0O3mOivtZRH/L014+MgF3TttYkswHh+HDRfhp
         LhJ7uKBPhccShdNpDubiYoXDoYCkpN1xrbmCMANfTQqGXQXW/eKuAIGWrBPjhEBD/Ons
         TcRdzuc0L2lOChkQFX2RFyvfs5BD6yMSoCGVd4NN0TeuPwd9suB/WZc5fAk9TK9S8n9A
         wlQESlbnuYcOWR41JPYTfB24IfGAcgfaC4gJxhkwJwHs5Olw+KgdB5NhTmWrp23risQE
         zjmF0xiHJdbHWTfBO6tVnX8lbZeBYLEpreV25mrtMD7bk/XwjbStXoSD56xpJ7O2gvzJ
         kltA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499947; x=1798104747;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
        b=y3C/R7cwUZf9eb2Pmk3jpp7MhPNIrWoFbQ0tCViDs8OIJKDTCL90naemnI/TySkwjJ
         PyYevBgt3OV1EUkq9KIxMRoKQRtqlaFUJNpq3XifukiCROz2KmCuyb/1gbCJZHcplfxw
         WtIA9NyEkFhs/hgrmnw109ljcwyNmGpED/BgDWvVAZkrl9+r9exFCPM0GD1nFbSqtwbu
         6wZn2mqYMWC10sduNYw41VTbFnXSK6NuvY1SdatFYGBOpD9TZxCbv4c4qK36whE7RiOo
         w0UirqRAzIMPB3ZOyDjpFac5SRsSVH8me8RFphEejIb2uIan5cXVY/I25IFxMp6piPAD
         jWUw==
X-Forwarded-Encrypted: i=1; AL+hErEj7pKy44KIMR+bVf+iT5sHE+JN3KxmnXrEAGS+zTT8BHEoJGQJj/SIcK1yYu2pUZidhLoAxAJR8l8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEImwoMYA+5YRf2MB0Bbe3EZJitvMeYfneCvzr1zdV7iiwz+jZa
	91x1y099WoLvOdm9x3vfZVFYoy87gHWx5nxmhF1V6n28cqUGkfE8y+LS
X-Gm-Gg: AZFdTZcHvs01L6TQ/rs2Gt1A6WmA5a3LUY9op68NxgHlKupd9OkkjqA4WRSRsOeRW7G
	4xg4o2YrWrfKuKWOs8/WVrxrUdg2818YQKzzbwhZGL/AIJBbIbehFpDonNnkh+c1gl+D3INTfHz
	7a+UL5bIpuYbWZtz4PREY7PGNQztNYermsj6d4MZ96DNKkZItvhGIjFNBS/KHS/I6U3Y6Pn5IYE
	s+8lqYB9S9W0gy6fvhNfxQ1CMGsqST0ltBZs4KlTHgUclN2n8gGi2tbTr3XpNObjvsXNy6STpQh
	HeS92662ICgF5da3ygYv/vcoiUK16QrF+Nn99M53U/JxSpk8rCCKz13adhCbUEB6kzrIWN1dyGh
	EuawmPKLYl193HaBn+BU36RS/GjeVMIKiykZlbQ5nyhVDI0VI2o0IkK88gV/NkQNknEymzCRuLf
	W/4vea+EqOPpc2WX/i2MK+yIfcD0jK2PhIMNmSsR20wWf6ZepKefWgaZC8cOFFzVM3P4+sljwps
	FwGPeB7quoxCI3fLuuA2GGeilASJLiZOVgZgkttEg7T0tvBViHVaU0sXiWQsYb4O9SXyzbPVh14
	DtNiOpGpf+P2NOS+TmGhsu6CMr6yCPR3ptKt+pG1BrAUXMp6SGf4/1sQYN2zNcoiri2ZHHpOETf
	7v4/JCZnBdn0W5MKDO5sqlWPoBHnpiiCIRVnVGNk90tOouV8=
X-Received: by 2002:a17:903:2350:b0:2f5:3d6:8756 with SMTP id d9443c01a7336-2f548ed8e96mr13018655ad.51.1797499946676;
        Thu, 17 Dec 2026 01:32:26 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:32:26 -0800 (PST)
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
Subject: [PATCH v2 2/2] pwm: th1520: choose polarity from rounded cycle counts
Date: Thu, 17 Dec 2026 17:31:38 +0800
Message-ID: <20261217-batch4-work-v2-2-41a94471a302@gmail.com>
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

For a 3000 ns period, 1500 ns duty and 1500 ns offset at 1 MHz, selecting
inverted polarity from requested nanoseconds produces a 2000 ns offset
after rounding. The callback reports success even though the offset grew.

Select the initial polarity from rounded cycle counts and require the
rounded high time to be strictly below the period before selecting an
inverted nonconstant waveform. Saturated counts must not turn a full-duty
request into an inverted zero first-phase value. Already started channels
retain the polarity used by the rounding and write paths.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 020b4eb1a674..64af5b093bd0 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -148,6 +148,7 @@ fn round_waveform_tohw(
         }
 
         let mut duty_cycles = ns_to_cycles(wf.duty_length_ns, rate_hz).min(u64::from(u32::MAX));
+        let offset_cycles = ns_to_cycles(wf.duty_offset_ns, rate_hz).min(u64::from(u32::MAX));
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
@@ -157,9 +158,10 @@ fn round_waveform_tohw(
         let is_inversed = if channel.started {
             channel.inverted
         } else {
-            wf.duty_length_ns > 0
-                && wf.duty_offset_ns > 0
-                && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns)
+            duty_cycles > 0
+                && duty_cycles < period_cycles
+                && offset_cycles > 0
+                && duty_cycles + offset_cycles >= period_cycles
         };
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;

-- 
2.43.0

