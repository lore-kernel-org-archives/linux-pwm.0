Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059272;
	b=eFSJQJMQICUZzPFhlQz1SWFpjEFwjYW7vbTmF6+xebIPX3A8nK7acJaQegnqxyF6dceq
	 GGxAUNTf1Z/W8dnhsMHKCy8fxZ79mGTrFH7f21Obzr8waD0oSbA6agSwFFwB472V+41Az
	 3uiaD59sUsIsGpC8xThZtFiXtdjbesKQhfpFfGC4vSMzIayhl+hlTjs38MrRl3E+h5K1A
	 hwgr7kDBjN0dDXTzJPvQFp+Oifr2gheFOnIAV5KsUzb+Y4S9iaODMAVkQrLFbXX7rbYRo
	 X9s2PGtZA0kQS+cEtFIZzmHBTIujSr0pqL8JnwL5eUcXg2C4FpFYgZ7ou6Al+kI2qww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
	b=ZimY0N1kHL1QT/I7epde4KjXMP2CfRcCFC2yNSXAJJWlUEEVqIDYK2SVHp/q7/QeE1jr
	 EnDq8Vq33Q6tcc7mK+wlWwNSvV5ADG9Z11b5VHZKLgLUnbey55DEkyltKtMbNEppwx6Zo
	 95+nqaI9lfINxvnF+z/6luvSzehjSXRfeySnS3UeFLUyQPcRg/b4Vst9upEUhEeNjnOFC
	 gBEIFD4xrQOVJO7+5bl6ygR5J0dOW8RtD/HXwezoaYZDzSNLiQSHd7dDa6kFZzIbqnyV3
	 XU/xEImthV3ZF3tNZY/kbjEGaF3fujh6Zsx2VIguUSeI+lpzlPAYY7uIpxxAdj+HeMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DFUURqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75AF606A33C
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 17:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75AF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DFUURqZ
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ae10409ceaso11268291fa.0
        for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 09:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796059270; cv=none;
        d=google.com; s=arc-20260327;
        b=J8cDQFuiAlisLumCSBXNbdc9RheFlIxbiaxlJnm01ck6xpoK5M0uo0Zv4+DOVQ94rW
         Iy2VdITYerc9efFZNpG2bSAKUQPmMNX9M8AVEZdizPAix2xkDVRufrPlyvDhqHQl9lOP
         yrSlEFr1f1YU0IoDWcOavxvbgMnWYcdGpg+vJS5gN4yx0oivRl3MQv8JvI5yBb/3kXaX
         FWDn9T/4cvjAK/UEZA49g6fjz4Zs5n+Afked01vXZFSaj6egfKN2aBhrw78VNgRuzOwI
         EosJd5r+USnI3wnKMXLn4H9AtmUbjCe8FbVzg1+711pnuwVVpfWCFwLoMuTQ7hUZYl8W
         k+pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        fh=foTtWdcFJQTfJUTiJyPUH89JTOLlJUG/tOxPsaUyV1Q=;
        b=VCnLlJSRnXOcJCXC0O4WXt0b+A5aQJWxOT0gn02r99/o8GAQvUvCkjJJHbgens2goZ
         BaNPx6d6WDeLcBEyP7sP2Lm9PJbDRetjqPPSogpeVcpu5nTNerm45pSz06R2Aam8ulaY
         pa/PF9jdrLw0MNdtkoN8rexheYRH9n/cK9wpUNhuZwDv8ulfFt2xwbf5j0pXCTN4sfIh
         UffE3TA3Bgq0wVgH+DL8I/EtE11EWKzfIJJwAhg8ImfaDFAKvrXpPDm3WMsmiHyPKo7e
         zY/TJ1NvYOYX+OYvOU70PswhraoVa4nTibP8h8o3W9cZTSkwYHu5u0NCrMkgUCD8XQTo
         7qWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059270; x=1796664070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        b=0DFUURqZDqQKIDH6BRV+gnwrr8tFtJsabmc0lzERYLx/MMXyFDVTnl5TGTzhAMStj/
         u3bcc679LQ2mO1eoLRr9bBYPiJkBZPW0cJDSpoEeOCBLyDy0iiKB+AqQ+KYMR7NGPeTd
         9C9a57rxYmk3ZI6XktSjrOZH8P5af1WIh89/jWGgGOfi3eGvIJUstpQp0TFFNL6gYgUf
         IenETM4Y0GL62oPDL2cCcEqWQ4Fd5Zw8i3reWEOQk6lcJMbZoEKFLNfu5jD0dP26Ngwv
         X/gXz1n2BQca7or4tdrobSnq4EKxgYrFXbFrGYJxtdU8rTAOo+GKpoaCHIt881c+JmbI
         JUoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059270; x=1796664070;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        b=CYRbWOi9W69ZQm2kDoPZpzgCTzFvGwmrLT6vcddc2rtPZSGXWzPZAYsuHRYUdDbBoV
         46Ce18H2y7ToYWR3KPZNYCHS3YgaL5zMNJcRhhS7tKhsWGWEjNgZnBzWNVNr+7iNJktS
         OrVLCLPq9ou+g+m7PFE/y7KjMzQ9C2zgULIxitR8JXJZ43S61UFmHUj6q1pzAFIzJFT6
         EvRLqZyQVJ6+bQfRQT+6KT1u490nhbPl3p5C9onLkQBWv+G6Iub0JPTXe2icNnXRaF+c
         osHwTnjvgt9gAkOiPVYQkTWAIsJEAIQSxDWQ1VkW3qEaeHgvq7mbQa8hX22IutSnMsE9
         rGrw==
X-Forwarded-Encrypted: i=1; AL+hErHkHGsfOsUpty2a/QupEh8NxcKCWxNqd+ce33jk8jK7osCGfdJ99EelKqJ+SshLFh79U4TROYEBrsY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BJ9c2aglQkXHXN/b9Jwyt7Lvm0/3tAeADwJR69oGZuUUX4bsp
	NmnOhHt4yNeVrsa/x3XAUS3jid1uBJYkcf9796noH+ycwV5RLqxGYmgPzIwt08W9g0WDZ7klmSl
	Cpabqc80owN6y9x5/4PGwgphlp9+/ndc=
X-Gm-Gg: AZFdTZdVWHb1McB+knmt8tD1NYw6jcJOgkEADxglSVVibntoxFAVGEm9BHz2rpbj8f3
	HREu7VejskgCGyRjJd/FoYDQmu92vqyJVkzB5ecInsRnR30bDG97qVvhbrjJEdC6vcbza8HQ2d9
	gRJiDTNMgLHECKMeKzeqP6umOTOV+hwwvAN8dPTGpWzax8+bgdhce7CNtFcFlLKdgEHTrDfTwqO
	lXu/6zpdkmXqR1XxdIlygSL1aIHjetNoJ00336efWZxP4eWz48CMrWgtJdIZ/w26bQXB77/BEYw
	QYkPmU+r7l9C31jDlmCP072ClR/CPTxfHJOehMQFi2dgbYXBcSOMM0zCHIY0hABoFiwJ7Qj2xwX
	ubrbcn2bXWaKGflJBoenpgx0NokeWtaWWpaYGvEwNhOIO4bkjb8hP/BfAgCB/z0xwIlyzR61cnF
	9hGKJRz6hGV7Oraskrpa+OXXUg2Pn+xGUl+DzV4oAMmRM0eIejCOucqPsTjBbSdRjoPmebEJ/1r
	jr65b+kTkdh96Iad/nRG6HIsOd4JarZsA+EU/bB8OvR375C4VTfvwzG8xBPUKxRNNHpN0qW
X-Received: by 2002:a05:6512:b9a:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c1bc7deba9mr13757639e87.6.1796059269296; Mon, 30 Nov 2026
 09:21:09 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118224826.2491684-1-tomo@flapping.org> <20261118224826.2491684-2-tomo@flapping.org>
In-Reply-To: <20261118224826.2491684-2-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 18:20:57 +0100
X-Gm-Features: Aa3M54q54dxZd1_eha5WmtLvg4FTVY7QtROYHYqC57ZbkcpG-qObxHDcE5hb3vU
Message-ID: <CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] rust: math: add div64_u64() and div64_u64_round_up()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fustini@kernel.org, guoren@kernel.org, ojeda@kernel.org, 
	ukleinek@kernel.org, wefu@redhat.com, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chenhan0017.work@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-riscv@lists.infradead.org, lossin@kernel.org, m.wilczynski@samsung.com, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:51=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> - div64_u64_round_up(), the same as DIV64_U64_ROUND_UP() in C.

I guess this isn't meant to mean "exactly the same", given the
wrapping difference between the two, right? Since anyway the actual
docs don't say it and we have a doctest for that (`1 << 63`), I will
assume it is expected.

Cheers,
Miguel
