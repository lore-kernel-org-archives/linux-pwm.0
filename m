Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499918;
	b=21s7cbcx/9rsDScXuTyQH/y+vVrPqOZYoL2y+ECtLzt+3j1y+TkcIIZ4MV083oOyK6AC
	 YHPwOO89p0FAwH2jAw3DW5Z0LPTa5YMYfclP66AusFBED9iVCMKcTbsrOJhAsIAoV0JFq
	 W2A66gMSybpzzoCGQ9WT0gITx5XRmoVgfoAe1Y3EYPEmww7hbax8OKvz0kGVWeaRG0Qi9
	 ySI0IRbAJC3UYFV0mT2zD72Vqk2aRyw/8Y+MlIfl8ncd5Scxt1GNxEr6tFjFirkINQo/8
	 x5+shjGbxX6LI5U3/csgbH22jokjnL3yhuKOxVy0rntCZF7Nk8AbHoqOXrfZyGsUb8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
	b=Am6oiBipS20SECfRE9NhScVCdkNzia0kM3O5AuU49Y96Ejik14sF1F2+u0FwKbFuMbn7
	 dR2Yt/kcgyNpSACV5T+zVwg8ClEtybGwVhwypqQlmAaaE9kmSmF1Be1VP6eMIBS5/8Ls7
	 QeXo/XYxDAM7TkYkw8kdNpNIm7TyGVUHX9XxLbpkdRRpGJ0N9nQGqbPGVab1keoN6vp6F
	 s6Q6VJ0YF+tuueGaCi5crIqITmIHFmGfZ+Wzs9A/Pypo9QEX391ELx4T47t7VAJK0N+kU
	 nK85KR6kTFwUYzuIDXjUEqLOUw14TiVyZk6DHRRzqQd73bRVMeQ1p6tv+4w4md4KS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/8J/Fhl";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FFB606A31D
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 09:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/8J/Fhl
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f53bb01f69so3411765ad.0
        for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499917; x=1798104717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
        b=s/8J/FhlAd/54enFDQlEXxqTSN2BS+q3ALOj+3qkC+RpW4wnhmkVDc0yk31ST/LaVG
         ISjwtGkwL4+gA/npaOTjyIjlY0ZOZujrPD1pZZ2rWfxQQ3pgDGZmeg01rDgHAclUYV9K
         rM9eDHyGZ8jtC3LwxoC2a8mbeJzl+2liGSBIKcBRfNjuASuYpIdYOXnq7iGg+Eie+ly3
         K0dFSNVkZ3KF+mvrRNqj5EZ7v0vsIxaqQgZCLsX9uxhp9lYOFx4jHMcMmn36agQRo+4E
         kdUlYqm5XBYWARKHgDVn0zYLwrl8P64H3ABgHdl+nGBwv5tlBdVkr2lCrHu1tEluaxzW
         UdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499917; x=1798104717;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
        b=bLy0PSb/efxV+1gvzlm1ydtjTxkw0vFwRVLBS5+z4+Alq34ce1nRLJr/QU3Pe3wzkT
         CmWmv3XtM/+DqBA879Va7CRg59J8+9OE4RZEIgkvJpxH+hLD4qiqCwuM61CgmoErUaJ8
         OGll6MqwQayc7nwvXrq0c3p7Vg4y7lgOPdnhAPUYoW2wpvlQD4AnL0+oKfgHN5/4O+sr
         0hTQcoXpFV1wK0aRKoWO1Yq7TfxziK0J6khueaaazQRJZOXK4Tq5QXGsywj5UU2LQTnd
         n5ZB+PaQY5zJbCTmg/8V9+Vw4/JLA4kl7APnNFHSiGYCOYR4QnPoPwdzMDVkapZs3045
         vflg==
X-Forwarded-Encrypted: i=1; AL+hErFfGkd+W+PZgZ60OGW0gEUG2rIxEx5Wy3B26xJQiASc8mb3Zjf+59YlcJbOhTqhQ+yWNjz3mDm5syY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhhznwcPr2UJX6OSpPx9FxJTyFElCyFFpTh23ILnWBI9vmPET5
	/33lm0xygfYrCjK4Ee/GVbV0MGWy9+6CuNeeOziaOpr09SZ7HuAW/2Jz
X-Gm-Gg: AZFdTZc608oVLAXAC5fI/8cvoGZrn46+oxW24ijBecR86Nkv//h//PmInktHtSHNmja
	YqVp2bdky67ogJu+gl0UAq+vBDW6iF+Nag3bgEnr+SUPF74sLzrM3PKokr/khqT0Of6VPftELXc
	UxIRDcuvDyNrj6so3GWD0TRRQlQW4NzXVldJVK7uJAdvrI8FlnalDDSQDfODOwQPpPblQ7bd1z/
	8vfsiJ59spfnTJYZU2Fba/oIddpd9bESEy4T8vcpe7pbBTBz6ZaVwLFOXqAod4YMvHbvENfuFjI
	88Ql6GUU17SBSaSYXHgqcaBC7uuBa0ney5C9aWA2EUZMohH8djtc0q0OoMaB20B+baOZ3orZrML
	T4NjLQhO3hgsCtsVU1PU4mW4qrtBQT81U/CBNJe6tP/R6Cv3aje/qe07KePsDcie1yZjcmv3F3N
	TsUvonofs6IIhM6FDaExi22k4q6ekJpNZbgkQjEc2zC4kPt4dw7Fy/QLTp7jvVu13qPasCL5Jjg
	LzZ7aDbfdiUqPtHv/ObmMrUMA7p+piotWXeMuiEY0NiL0L+36AHUrA/SnmNktbOYEo6HZOfT9yz
	AraeS6OCmSCER4OD1IvMazpg8lYS5l7bE7uTYCp5M8wWnVqSMOqj3NM9zzcPRI4FLDzgi0BMPDm
	XRZ+8H3S8QqPOiPQ4bOS0IrV7xSQAgeOokGP8ylXpHTYj1fM=
X-Received: by 2002:a17:902:e889:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f548a007d0mr13883035ad.21.1797499916843;
        Thu, 17 Dec 2026 01:31:56 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:31:55 -0800 (PST)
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
Subject: [PATCH v2 0/2] pwm: th1520: fix polarity handling and waveform rounding
Date: Thu, 17 Dec 2026 17:31:36 +0800
Message-ID: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261217-batch4-work-8b0ed732ed2d
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Keep each started channel's latched polarity consistent between waveform
rounding and register writes. Handle constant levels and disable without
changing that polarity, and recognize retained configuration at probe.
Choose a new channel's initial polarity from the rounded cycle counts.

The series applies to v7.4-rc5. Each intermediate commit was build-tested
on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for rust/kernel.o and
drivers/pwm/pwm_th1520.o. Source-derived host tests cover six-channel
constant levels, disable and restart, nonaligned inverse waveforms,
rebind state and 1,098,240 rounding inputs. Three negative controls detect
regressions in polarity selection, disable writes and constant levels.
The exported patch emails pass git am --whitespace=error on a clean base.

Changes in v2:
- Honor the latched polarity during waveform rounding, including constant
  levels, and report unavoidable offset rounding up.
- Track logical enable state independently of the first-phase register.
- Keep START out of disable updates and seed rebind state from retained
  channel configuration.
- Exclude full-duty and saturated counts from initial inverted selection.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-0-aace55174d80@gmail.com/

---
Shengqiang Zeng (2):
      pwm: th1520: preserve latched polarity when rounding waveforms
      pwm: th1520: choose polarity from rounded cycle counts

 drivers/pwm/pwm_th1520.rs | 114 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 92 insertions(+), 22 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-8b0ed732ed2d

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

