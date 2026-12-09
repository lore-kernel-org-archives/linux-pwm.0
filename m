Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827056;
	b=FlpAXSOKo/8hHxXWnoMI0ab74kptvbtu/mHd3k5xDyH9zd55m418k2qMWaRIfAcfuYDw
	 MosSUoxIjdyAH1ciXQsCX82NKxi2AAgN4jPvB8IWLhbP9SbufJe7MnLT9TK6KWz9JRaon
	 m0BRFzqCF2DLqevvgFiJq5Xzbizv1iBKIcuNSSGoxX0wUy7oWrvslQCSSD5HlylnZwjii
	 qxXd1ia0xePEbmtxMEnsXJ23cByQLEUZNefbAOo9gZ7NcS4W9GKSx8+9rJrzT0nfQZVoN
	 STvuEG28jxg7DWHmJzbkuzlUKO9CGXicCaJeRdu9FEIIvWP2zk527RNevGgPfahyauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
	b=bchqTKWCwg8T2mzSEy4JNd8sXJcEIHHqiseY6EANn0JzqE1yWMYHNRiM+QYpg7YAYG52
	 QrKxjH9VXTBDmYvF3mhVXXu5mP8wB4/6APKB4MwsJGLUOcfb+/Gk9vtDrfFFrcP82jYk7
	 Oje5TNf1wlQmjfPyOaeGQaAbPkcBLK0JTIjD08b0W9qX9CctZa8lWhzvMU7tanDw5Mbnh
	 3PiUO0D0q8EhQrDzMoI9aIpELS9e4uQ5OOTsqHwnPTwYW/9A5DCIYW/sSUWk6NApKmh7H
	 MqSmGQAuldS/KQNzNRq9CQ94NkbQy0eeYoZHnuP4QvPL9QuF/qUGJt5VOSIdMfVh5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkUXloJB;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5141E606A334
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 14:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5141E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkUXloJB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso590156f8f.1
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 06:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796827054; x=1797431854; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
        b=lkUXloJBXXQ/6DhfHhJ0rh9vEXCKdWK5D87isOTyuEkv7jz17PXs08pYvSSxmGKtf6
         UDtq/TgrSK5FDtk2P74a9X3n/TT0u9CG0pI2WrQXIbQyQOW1jNn86wEu2w2ZXT2vTsmM
         jaPjZd+3af1QsxqFYNxnQUycFBp4i+BPvtSLAHPOXUczlfSLlCPZVIrivPgjuiSyxZBH
         nQxVWfg8Le76irLGgKdeKRU6EzD+zEdX5MkL4hAC08jrFyXkJd0mjvZn20qag+VSnF9M
         KBbgCekUxd5f7gasVbceVK/ALx19RjesKRQrj2p3lbhIpO7My9aI+Q705N0ufhCjpzmm
         xMCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827054; x=1797431854;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
        b=2iIeVvUkpf57VyAxkCvLKRE71nKmkvReW3bmR1FBwxsmgnFCOxUYTJLXfGVYtxskM7
         DGzY3ppivy7kINV7GdAGbjNpPAfQAP+iKNWebQCSj458BQ+kGudeCUa3wt6zVep/4Znf
         E6fGk0y7WUCi6v3A/2mw8GPD06DjM2N85kEuysjtsLOcwR9Jk0oP8NQeF4dbqYs5qYtu
         uzU9vt1B5Mnwp8EYXourc+zPNntOcvxVqM8TG3FhoOqM1Tb75V3Ro8ekyo4oBg0n4Wiq
         Mdjmn9vFlMSdYZzGJNZ9qeBZlSNsLxwxzUBGBSlgKknUuqNLpNLmund1CAQCxSSyhlwW
         6YlA==
X-Forwarded-Encrypted: i=1; AL+hErGZ3Deoy0h/pDvpl4U1OQXWs6d0NrTJ1A7ufxD/BAjL6K4udPGDkZZz1PZeEejumR8KgP7osVKXLns=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmd2B0pcd8CL85ad8VQYpn3Zt/64ntpXaL9ZrfN5oBfLcScGn2
	ghgZntHo6pTpy+ueM3nloKCBSQ7TNlW3DbFFmfbYixgYH1NPzDlGoUyL4n7/v5xY49o9hhqXWhV
	yrFqW
X-Gm-Gg: AZFdTZdn0RFZjDOH4bniCZHXTz4YHtLGcu1t7VK/VgrmB2d73onsYL5rS6BmKLd/e4z
	y+Z7DWuznikWRBuSJprjKRlKPoNSq36HzgaeLYF/XayvvuX4b8/exSuNT1NnoaMDM92tCPytTpf
	1HMhcrqIewMIbeTb+pyRVRNSA/ouhgLZqqOu4G5KwpGCkhHyJ1Y764FAzWjzSh/uD2hPY7oD/mM
	8kyk02pF4zcALAFPZZC3JAZ/FlS8JGtU8Bw+kV0EGT6TBkMwAlMttmLHV4wNvNiO1Bz+LM8ecQz
	ZEKRcIJQeTqglFnevPT6SCew30S7BzOAqrqfyIsP1HJE24+/sr7sB1Wca+0VBwzmyR4k00N2CVK
	zbVxm1wsUTe7LHSCQwuXAErFRYiCoKrLSLVDLxipkql7UAXshdmjMOxOSLKBPs0dvFAqrCRoxSE
	i5iwvIJctC/sirQRYc+QJPQ1Ye4Nz1gI0WlxSS0LDz4BrEASTKoPxcIza6oXQhvSN7zS0xzpdR0
	2Y6xct89coP5ALZa5Kp59Q246tYsxGXbRQCXkOxn+c841Dj4ozoqWFGklR6UdVTy636WMwRi5da
	PWShb55TMsQWw+NS81cWEvKGOSkJm9A8YUlpDO64NzkiNmm8
X-Received: by 2002:a5d:5c84:0:b0:4a7:b8ab:df86 with SMTP id ffacd0b85a97d-4e04c9b4bcfmr5061938f8f.38.1796827053694;
        Wed, 09 Dec 2026 06:37:33 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm7080997f8f.58.2026.12.09.06.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:37:33 -0800 (PST)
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
Subject: Re: [PATCH v6 0/7] Clk improvements
From: Jerome Brunet <jbrunet@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
Date: Wed, 09 Dec 2026 15:37:32 +0100
Message-Id: <179682705202.3916230.191731446262150517.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1847; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=/uK84nH/wBunmLFWMTCL296BRpwQ3gLPJS0xc3Hg39I=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS6WsmMVx+orbztPjOpA3B1+81HzLZlLZr9ocmxlV6J
 3R/iwjd6ihlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBEzk9lZNgkelbwU1TX5IO2
 szabzIzxmLll6QG7iYZZX/fOD5+5WX8BI8NhyYhd1b85hE/NDuJvOLP8rcUtl4C1GxVu5v6apur
 T95UZAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 17:15 +0100, Danilo Krummrich wrote:
> On Tue Oct 13, 2026 at 7:07 PM CEST, Daniel Almeida wrote:
> > This series contains a few improvements that simplify clock handling for
> > drivers.
> >
> > Patch 1 converts clk.rs to the kernel-vertical style for imports.
> >
> > Patch 2 replaces OptionalClk with Clk::get_optional(). There is no struct
> > optional_clk in C, and Clk already allows a NULL pointer.
> >
> > Patch 3 implements the same typestate pattern that has been used
> > successfully for Regulators. This is needed because otherwise drivers
> > will be responsible for unpreparing and disabling clocks themselves and
> > ultimately handling the reference counts on their own. This is
> > undesirable. The patch automatically encodes this information using the
> > type system so that no misuse can occur.
> >
> > Patch 4 adds guards that prepare and/or enable a clock for the lifetime
> > of the guard without consuming the Clk, so that a driver can keep a
> > long-lived Clk<Prepared> and enable it for scoped sections.
> >
> > Patch 5 makes things more convenient by offering devres-managed APIs. This
> > lets drivers set clock parameters once and forget about lifetime
> > management.
> >
> > Patch 6 adds ExclusiveClk<T>, which holds rate exclusivity over a Clk<T>
> > in any state until it is dropped.
> >
> > Patch 7 uses it in pwm-th1520 to lock the clock rate for the lifetime of
> > the driver data.
> 
> Except for the devres one,
> 
> Acked-by: Danilo Krummrich <dakr@kernel.org>
> 
> Constraining the driver facing types with the Device<Bound> lifetime is fine for
> me to address in a follow up series.
> 

Daniel, would you mind resending without devres and pwm change please ?
I'd prefer to apply the series as whole, with its cover letter.
Thanks

-- 
Jerome

