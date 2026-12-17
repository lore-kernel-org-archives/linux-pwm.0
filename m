Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493207;
	b=u6SjY+QhoKzWDTArmhxwXS5CNhs8iyHpYcCxtVlyhR1Wbdb79fGcq3cQr5uQpdR/tp2+
	 nRJhJyYpFfQqt9giSPfi7ToS00fI0ar3ffyWLBWEhmPLyKRDI5sJyOI3iXWokcJK4k0nX
	 QbjnA69q0TO++ajQFNIrQtZShfuNmjnEwscgeq54wVjxaZYGupLPpUoKvebnmRBONsTT/
	 RkqK4pH4SNcpIOQV6zW8ITUqH3r2X6gyT6LT1GHSsPr03hab7cGXyNGzKY+oo6iCIlAvG
	 pIRWEXMjE2cSfLj9WnEkwIqoyPjsHPe0wEKK1fKBQo2poI1L3D/4zPoKy2kjdfn0V7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
	b=v04yfNIfYExEf1AjM5nMBPBSAL9/CofIslXVRU9lJ9LTwXqkLOz6+DBCnvGsFR6pafOH
	 DLC/iBcYp9dOWyJJqhH/aq+xa/OOfkQRmlxAWJaYgLXBXpt44CVJbSI8U2A6gl4W8+Y5g
	 3GGvzRPfkfLmLMUJscRYvWIcaXRnfBqYSngUbuiZaToam82NtZ43W/o4zePPEQdIJOOLy
	 Hx8X1WRjHLQFYWP6VQvV7Cg1peya7+8AwOdL+la4XrfcaTTJZxFlv5nBulZrvY5lQk1hN
	 /I3ZWIBD0MmEDknh+7dfzPIgGyoEm3PG2LMzyIGU4uuqU7bloWSXiieUKuFS8bJliEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPzd4f0M;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CB9606A329
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 07:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CB9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPzd4f0M
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso336802a12.2
        for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 23:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493207; x=1798098007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
        b=EPzd4f0MeJNR4TeglRUz0yJGFmJ7zN+wg5w1MiuyKrSV/J1+HIY2ONhCvWLKL1jyvI
         vTzW1NSXj6DXLnnRd40UNrs5bg2LiA6KS/8yIfH6EhtFoa6+RmPK7n/nUr/kVEt3Dg6A
         NVd/t58+ArZ/rTJBL+BeNN8iCBx4ODmxgPNIllunw8RXbGbmEFlVwJjiF4glYh+aRiZx
         GetZl6kU494HRJecaN9TvYDYK9yYb3DkdoOorNEAFFHML7qQa3Aag6c3GEM0NZsIQaiU
         7aA8TyQAiBy5U1yLTcxwtiaNstB1uyeJU6sDQG9SAAcidtZiiHT6wE5gSD8xRSh+ijl+
         J0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493207; x=1798098007;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
        b=Oi3ufexr2P9OF8OAcPZCgrTzbWRRgR9w1u3MiiQzWkvfG9BxpuIAorwO+OG75enlj9
         hLYBWpp3uCGQpiQmQCB6qXblnk7HApSa0vapubdf0dKndNqXm0icKkPdowaluDQAcXtg
         blGAXZsyT9qA1D59QH/YiwzTKbtIIjhu/3C3gkuFnyHBy7Kc5ETQ5wwNHvw29hgshWHr
         gby3YbBBkBTE3vmhJPyrqXuMg+Bq8qU8aGWjpO0lbpm9iyHZLYlt1upZ8cNz6zOf7VGb
         YgO1zGfRcOoasbCRgpjqRjn/mw333awy4ewsGp//R4a5foirnassw79C+zW6lewDLRfu
         HEbA==
X-Forwarded-Encrypted: i=1; AL+hErHujXCNlbMAoKdJnd9IN273FfVXxhiSFmLQYHJPAebt/g0lPYGC2X7RMH7SdPXdfCjvtI3DF7sy8gQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYljcP8OuJr7KvCusw/ntKBPmWJXjMpd0DavSPoN02MfABke3h
	mQz33R7fwe/4jA27zPfSZjbjOK6WYwzyuWlC/f1BWcSzP9Nk/OnyIzYL9NLDDCcKymE8Xxv8
X-Gm-Gg: AZFdTZcCB5GURPS20M0LveS7Pn27FMu1qNuu8DqYUJc5gp9ZOmIJnT2M4lvCnWhqg1C
	XlBi8MeMGwJ8eBDxneSin1NHIpWM8bxhpMnWcPk6r29/eXcw9zsfYoxiDkvy5OPV6/+0I8oSvE2
	wTSaHW0VQhBRHTmUoyXlhmgYkCyWmID9UlC7LYXwuRdeh2Be4ml/dN3LQ9aCYqpbEo+DT2BkA7z
	u7FSCTLjW0xCQlJjAxzAkSvxNe8z6jZFrI/n299eQWRh2S1dwlQGXOWMlriYOM3aXkgg9VWMrL6
	FWbV3iV0E/tYOHLr9cEkVvYjJL8Tk/eAGyl3lAocWkzFnJI0rYLp+LB+D6ORl2p+trD2k3v8HvG
	OWXh3UUdYClXvG5ZC0JQp5BICRCS1hOdegO8O06Al/vHPNTqbShcrP76NKWuVyiWFmiPo/qg6uU
	oeD1Fd8yZH5l4ZUr4XUGjkCbqufhFR9X9jG6PQylOnsEDc2V+hHoKM1iIKncenWfi0L9OkucmkR
	nzCoKJKTbHIEZ6ck82lQibjdDo+YJDboGAKUUGwLxxRkt6eG7W96+IuCAFuU6awcfhkAxZO++9K
	nL6/NigAT8zwuBXF8LiTySCCoyD8LHzGCAXrOa32NKroncUy8l5dH1i9P+TVyZZ5SwiYFPzlmOP
	niD4XbiuTafduxkau4huekWMHQpNzKtv5lFvZeUqjSNMHiT4ZsLzBBzjVZ4mo9aN6dB5S
X-Received: by 2002:a17:903:2b0d:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f548ed3c01mr12142105ad.31.1797493206442;
        Wed, 16 Dec 2026 23:40:06 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:05 -0800 (PST)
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
Subject: [PATCH 0/2] pwm: th1520: fix polarity handling and waveform rounding
Date: Thu, 17 Dec 2026 15:39:43 +0800
Message-ID: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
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

Track channels that have started so that subsequent writes preserve
their output polarity, including when disabling them. Select polarity
from rounded cycle counts so that an inverted request cannot produce
an offset above the requested value.

The series applies to v7.4-rc5. Each intermediate commit was
build-tested on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for
rust/kernel.o and drivers/pwm/pwm_th1520.o. Source-derived host tests
passed six-channel start, disable and restart cases and 1,333,208
waveform conversion inputs. The final exported patch emails pass
git am --whitespace=error on a clean base.

---
Shengqiang Zeng (2):
      pwm: th1520: preserve polarity after a channel has started
      pwm: th1520: choose polarity from rounded cycle counts

 drivers/pwm/pwm_th1520.rs | 62 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-8b0ed732ed2d

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

