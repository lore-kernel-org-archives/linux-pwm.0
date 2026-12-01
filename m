Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136158;
	b=XDjp3p8M5S/3t/evMHb3kot3UzOfDWxKT9vwfhB7FFMyn70elIvXfZPW1y4DILyehQdQ
	 YoJCTtjOMtgAN+cusVoDSD31Ylcbw6gI4dij6TuCz7yp0th/ih2klKMr3v6CXoAi0RBy+
	 4iBtvc0iBZrw67YP3NUV4CTvIzrg0TButJZmSArVhzsx5+aPzljA0loaGXT0JHSICWiQw
	 d3jQK7GJlyfkC1ytCxIq4QlMcjGzKg1evyGHP4JuyzQCQH2VKZDpNGeQAt6omKzLT6sNf
	 X1npyClQdmRozv1g40uL4lJ2G0KfcdJ31fdh599xtheV8tl33oiEb8xiLQbthxXd2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=oCx1kxRktGgEi/XO2Cfdy01CZLjnvqs+Nm6tKMu8yU0=;
	b=pn4UdOSp8A3OYLVl4PXYO/+3QZiwATMULE8BumPeIOObr7UlNqwtD+kfIrUXRxxgViVZ
	 yc4Jm/+6d2A9OrRtWfkRpwPAXs6P607iS/J1juk/HwqYpTQomDffZiNEWZUe0Z5XLgdpw
	 ds2irod4BfDs5AjJYK2f9rizB995Z5fyoHW25KlR3QVW9iKbclHsmsLnoutp3QyWOjG9I
	 qCvrP4sufp1OZKjrdxLWTz6IDhPqySGv414pLI+ByL75F6tQ0hoR+8Qo0zA5FM1jxVnn2
	 u8Zvj8MLIRcbpNxEko1cApJAGW2hpgZg5q6K9d5Lb0za/AANZ6Xi7tou8AtX0NMxbeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YVtWwciI;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA55606A339
	for <linux-pwm@vger.kernel.org>; Tue,  1 Dec 2026 14:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA55606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YVtWwciI
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7cc0e865dd1so4013203137.1
        for <linux-pwm@vger.kernel.org>; Tue, 01 Dec 2026 06:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136157; x=1796740957; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oCx1kxRktGgEi/XO2Cfdy01CZLjnvqs+Nm6tKMu8yU0=;
        b=YVtWwciItCGp7GNQyaH1nebT7E8fkidkMMkqY/xUUmHWJhubWwdQiUpbBulOiQGs1g
         QPJnGZPhngcN0JRd0EKXCX7qEhH67Tr2ehAZrqyy2TRsVsObOhwmnINZ3rgtz7I9Hp5B
         ymQ0chp+kiYhCA062nRabDnPMcSRYArII8U2/WEmoHEFzf3xNFmUWfjAbECRp/EVyPDs
         btxMpLOyywnTX+fm074xmDR2c4lQjkUldUvmfkFbr5uHEwb56wdFuSyGsYnbou4THt6T
         GyQe70jFfzykRtYVXTzwh5J4z5XOaT1gIdIMLpu87dRdZ9Q6B4kgM4TeWzNoSFVIvm7Y
         UKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136157; x=1796740957;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oCx1kxRktGgEi/XO2Cfdy01CZLjnvqs+Nm6tKMu8yU0=;
        b=CvbAyOKEBkAac917aq7dcfnsr1FQse2w3n8iEflYH7u02geOGBhRN9U+NTx7n4y9Ee
         /rG8JBVcSBbhjQbkeNOkM3NQBHjRyAHbWW4tSnwfvoH94YGlhwPt5SP2lX/EGMLpm3t4
         uU2lyx0vkuitZfCWqJgXAllb52J0jM6AaWLEAW0azxKDrVbjxixPgByMsSTAyK+a7A0l
         cg10seAsaxqPZkMIAubO76J+9o8ZyH7oi6ZkPx2CFUOzFNf29n37gS4+asHUjnRNp+AN
         55cegz52SlZMXi20+LlqzVEUnzo8TTIg/DfxDhxtRm053srNQQh42vV9IieykQ1LdQB+
         9gzw==
X-Forwarded-Encrypted: i=1; AL+hErFztgYTYZQEV2u6rNFbJvEHCi1+rJjUuc8TZoDZCvZnW56A+XQrZLqw9E1lB2Jv9pzYoJkqkz+16jc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YdBsnjyrDNz6t2KE+eA7zZmJ+jnIoytj3udOSEywN0zBuORY/
	6zi2QQTlNLYhBrj8NwQKn/tXqqxz1dm+gBzfjzF9g25tMYi+5hnp/B1dMfMKX7ad6hQ=
X-Gm-Gg: AZFdTZfozAGzD8q+SNiJ568ALKwd8LMg8NJGJiF2J52gbeyiz4ZtR7RAaymmiHFY94+
	w4QqZLJ1nYwRTYVPatvL+hCbYzcOpI3wX/UwxvMIQ/tVOjMMvuHSw8bYDz+rN/T3BknPV7qAUHt
	Uw7m8FQiGSXBtiRWB2PSm6FJ6JeqTg0SrfA9rkh2UyvdMD0LWNpkbVQtksiJ/02Gwx2lEWCb+Sx
	rSZR6odZ4yI4OI4wow8VH+zkCFGTDkANFUbEn/C0ZlvKw876UXy5oNfXEYYIF/ASbWkV10M0RJ8
	jVH93cQA9vHtWkXhOqzs9yoIfnVHCoA8oPIfe7o6KfJFRGhGYXIc+Hk8immU+dRU0QVe+c9o+Bg
	6svP2/sQ4IqaLuTtWmZKNp5bhIR26BDgsGz0ep9G27gFvT8rfIne9QNRyg3pr8WAJX+QYG/Hs4C
	E3483DlR3mNYK99JfIwZy6IreSxWWN5Q2JJNSLKPnV8xice8qM7lkIwjRs8lVdNnY5YlOXiy37G
	vERePeBD/IYZRUoVwxjRBBEK4cbN37SlxhmARl3VNiKdhvIAeTvF86Xq0I2q4D3aVIX6xTex/UV
	hcc3xtzpcwWlbPfVTBOSdNIO2XmPWAxO/3W7i8J857+9vIpKugJRhcvxjg0LUm1obb0zMM7MDkJ
	A6NH8Ewtw9cw=
X-Received: by 2002:a05:6102:3f13:b0:7c3:9a36:bbda with SMTP id ada2fe7eead31-7d72b368b75mr23438837137.5.1796136156607;
        Tue, 01 Dec 2026 06:42:36 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:36 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Subject: [PATCH v2 0/3] Add PWM support for the Sophgo CV1800B
Date: Tue, 01 Dec 2026 11:41:39 -0300
Message-Id: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAKPcDmsC/12NwQ6CMBAFf4Xs2Zq2IEVP/ofhQMsiq0BJC1VC+
 HcBPXmcZN68GTw6Qg+XaAaHgTzZbgV5iMDURXdHRuXKILlMheAJa6l5BlaOlvWvliWy0kZmmqf
 nGNZN77Ci99675V/2o36gGbbIZtTkB+um/TCIzfu1hfprB8E4iyuhshSLk9LqqoupIe3waGwL+
 bIsH5Swm7C/AAAA
X-Change-ID: 20261104-milkv-duo-pwm-42fbc28b0693
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2

This series adds support for the PWM controller of the Sophgo CV1800B,
the SoC used on the Milk-V Duo. The same block is also found on the
CV181x and SG200x, which share cv180x.dtsi.

The CV1800B has four PWM controller instances at 0x03060000, 0x03061000,
0x03062000 and 0x03063000, each with four channels, for 16 outputs in
total. The register layout is derived from the controller already
supported by drivers/pwm/pwm-sophgo-sg2042.c, so instead of adding a
separate driver the new SoC is handled by a new chip_data variant in that
driver, as suggested during the review of the previous submissions [1].

Compared to the SG2044, the CV1800B differs in these points:

 - PERIOD and HLPERIOD are 30 bits wide and PERIOD must be strictly
   greater than HLPERIOD. A 100% duty cycle is therefore not
   representable, and the period must be at least two input clock cycles.
 - POLARITY has the opposite meaning: with bit 0, HLPERIOD counts the low
   part of the period and the pin idles low; with bit 1, HLPERIOD counts
   the high part and the pin idles high.
 - A POLARITY change takes effect immediately, even while the channel is
   running, and does not need PWMUPDATE.
 - HLPERIOD/PERIOD written while the channel is running are only latched
   on a 0 -> 1 transition of PWMUPDATE. Toggling PWMSTART must not be used
   for that, as it restarts the counter.
 - When the counter is stopped the pin is parked at the level selected by
   POLARITY; emitting the inactive level would require changing POLARITY, so
   the driver switches the pin to input mode while the channel is disabled.

Patch 1 extends the DT binding, patch 2 adds the CV1800B variant to the
driver and updates the Kconfig help text, and patch 3 adds the
controller nodes to the shared cv180x.dtsi.

The hardware behaviour described above was verified on a Milk-V Duo with
a logic analyzer (GP4 routed to PWM, i.e. pwm1 channel 1), at 1 kHz/25%
and at 0.5 Hz: polarity mapping, PWMUPDATE latching with a running
channel, and the pin state of a disabled channel.

This follows the earlier CV1800B PWM submissions by Jingbao Qiu (v1-v7)
and Thomas Bonnefille (v8).

[1] https://lore.kernel.org/lkml/20250509-pwm_sophgo-v8-0-cfaebeb8ee17@bootlin.com/

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v2:
- Added myself as MODULE_AUTHOR, as suggested.
- Added review-by and acked-by to commit description.
- Link to v1: https://patch.msgid.link/20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com

---
Hiago De Franco (3):
      dt-bindings: pwm: sophgo: add PWM controller for CV1800B
      pwm: sophgo-sg2042: add support for CV1800B
      riscv: dts: sophgo: cv180x: add PWM controller nodes

 .../devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml |   3 +-
 arch/riscv/boot/dts/sophgo/cv180x.dtsi             |  40 ++++
 drivers/pwm/Kconfig                                |   7 +-
 drivers/pwm/pwm-sophgo-sg2042.c                    | 202 ++++++++++++++++++++-
 4 files changed, 242 insertions(+), 10 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261104-milkv-duo-pwm-42fbc28b0693

Best regards,
-- 
Hiago

