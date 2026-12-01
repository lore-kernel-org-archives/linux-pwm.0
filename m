Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143677;
	b=FjkQwAp0+qczvJKqsCeoXrzcrWTRWYHCmNZ6ZNIbwCqyDLBIMEPrXGMGe2GcTjmUzOmw
	 qyiZFYttfDqivyqSb65EAkSMSO+cwGbr8EApHseF1BH09RcwqGh7nHdUzVYbuc4K5Nh0z
	 RQWdKo0LdJM7s+b6KkPSfM+YdCE4lZXpO0ZgoReehW22QauV8+ef/ovjSvOZD9Chv9rWx
	 skbxcNp8BTmLFigYQCrrlV0Hda3L+jqR3sd/YL1KhB8NKj5p8x6STh1yjMzv0SWR0V+K/
	 23QTl0/LOOwNIaXUEOUO+Tt2BzdgGj+Gj9Lt1vwCCa/+axfVqn9l5e7WfKZ94CGZjGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
	b=e/7H246phbUUhl+QzqHFKhh6bjMktt01ZxvKPx1Q3Q3T1mr2ZyrmQeHCvZGFyC0DsUDq
	 JkZgLOqkEx1rJGx9lzjJicKlFgDSJh/Xl2Uz/HmuuZITS0llghO5rulW2g10+26o1QqCB
	 setZdli4kA4sOWqxRQXRds57/wCRoYjXpbN267yDsk174dw4XaCwrsJIxEhdb7WJpZLgY
	 tAgE1hUTWRQu4CtNXlysLhDdi0uLpMwdbEhKPasmBpZyKqjK8mdS+QD0iqcyRiDjXHns5
	 i4PIjkKgmNX2RcXqXUHhtZgULG3AIKcMTqG/P36ikAJvpnt5UZ91Pl6sa81SsQN6COw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSTkZ4rd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5138B606A31A
	for <linux-pwm@vger.kernel.org>; Tue,  1 Dec 2026 16:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5138B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSTkZ4rd
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3597019ceso224207e87.1
        for <linux-pwm@vger.kernel.org>; Tue, 01 Dec 2026 08:47:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143676; cv=none;
        d=google.com; s=arc-20260327;
        b=ROVsL6fMzBpKnEQaITUh1AG+yVBimvqQoxvcvRltLc9DpJ89IU9Pq0FxuXqQj6YNYV
         R+J3lGv2iSZJFCMsldrZKpQHSzNh9bZo4G2cZ2hS1mB6fJ+rFpvGkgBme3M7d4XTk+Zs
         +LXdc+apnvLDHt9lhFr0xlKwjfHxc15OoUUb7htaTi70QkSm41lV0GgGAvgTpXq1qis1
         FmP6YLgwpwCcHbrQvUtiRaQDWbU8+/SOYdh9WDfoULiqLAZEtYP2Rwy01lPRZTbqOaWN
         1wTW3++pVI9iLmYE38EW0v4KGsiZTGH+zZYeQjpMDAlaw1v7YcsnvPKmeSx5h+9YIvMg
         +PiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        fh=SozeuyPzFeJ9vUtWNIOiau7u8V2BHlrWG8aE7yb0zFA=;
        b=VRfB2D/vsWSxpHhFAkDZBFBfsS+4utZVkSbia9F+CFSatHMXsTpyAI41yUeWyObzJk
         ZlQPw7vcXW6mZ5PYADCH2h2SWUv3fMbW35mWoGlShu8NLpn52r+ieH6vSjP6yWelYB67
         Hw/aGniznOCct7LdpEfB60mW07odQQzMyL7gZsQvNUc9hy4qlzgZn+LfQOY7JWLRHCBX
         ddmwOM5gWSyS+MceNh7xjd3smKgVhaRJ3FvSobUvmC+RW3HwJ7RrQYJvjU5DBjLEc7W3
         xfIrMDsv/OKoV1kYifgwBNRtYnBAPY9442ttxcuCqdMwBPq6a++JR+xDDNaBE5y9WU2x
         mCpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143676; x=1796748476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        b=RSTkZ4rdKrS7fKSCNbQX3YOQPZKp+DqtnoNUfK3xC7MRx6vsc9fMv10nyweYInNBgM
         udAHNul3V1//FTzywfUgDfh7Lv/7Ff0/AKavdhuDdPxx6GYEUGix/9YB8kgBxqX0GT1q
         2fxO3ai9lEKdMUB82pB36q+Xpgijler8eRSE5rSt//xHOb45OkwidhnBCNiKM2nzfQ96
         e2cdnuWIsASs6aAtkQb2sbIJurwJ97D+UQES6snbKbN8lkhJSE3tAkHb3vDnJvo2pfLG
         6lX0F80qobRCgApgmngAnIzWVJ8hSC4tITMWxWtcdzDLLROCskalerSfRydxfE2qLUVC
         DShQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143676; x=1796748476;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        b=rraBJ5PUre1USM3Nv1xvPIXGBakzEUYWN1LWgKrzs6XIT3CK/zD5pqQLOz2H8ZhbJF
         9iGFGILF76cbCPlyHYNNJg4cAiWb3vUMnONVgd8uiEmS9+i0aVZsa9RGgorEuDRzEZMC
         AIStpVgv76jn1zKIdwmSf4KCdwmaQYMnwjuIQDpjNcimDuJBUq3R7HPnkebA9JMrc+aS
         akCTHA19YDzYYCFxU7DKD00UREOS4tsYAUHWyUGcUmdi97Vriewvii9M5IriE8SrPfr7
         hgZslhGXnSWbimYYSE7UNN2Hsg1+qJk3dDjYkfg6DzU5m7W841UVYYiJzIqyAF2rW8vx
         8WBQ==
X-Forwarded-Encrypted: i=1; AL+hErFR5FBvTp/m0HdyUcJ3ZTWTB6E8zVODbyvkrXYbuBZsXVO+43gcpiBxuf3HoZBGIK1+M83VQeNws7w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H5+r9uLQyCT2DqvB7UXPxFEec1SfjqcqmmUbGFgZLIQv17iAZ
	irDaSD9m8qNivJTyr7AUFMYR7NNeFsA5b/oGYS31E1ditudxrffPukoKiijXLDQwvamm5/z9ZAV
	biR+p9rshK474lKGtrM4UAv6UNDyA1YM=
X-Gm-Gg: AZFdTZd6WKR90kMTPfBMJg6+m+wTPtOZGFeyyi3pxfpVmmyZr1YXiqjf06Kw/zOXvxY
	IWv+Q0rgIilYEwVILmFSTRWY2XUWl27PwL25SeRtX1b2J3MYS5Vx8I8AeXZHp5g63X67NWlDBPI
	Xy9k7yRX8qPAqKKZk03G9idLs1zmF6KpsWQ2Vb6w9UdGcI7ML7Ij286vTwBRHozSflF8PCMeDka
	nr5tIK12PyahuPzKoP8jPkIaTzt5dZvH1Ye9GSVhYmCQ9w7qJ0F9fPvx8hBN+tqVGDTLKo3WAV4
	iJZzzoWYWcTSyrvjEZMUNTrnxg9uIDMv8xQX39suXT+/8q9jW15az7Z2/Bj1cdurTkCCBt0/EQU
	WyIaC6prQppWhylDc6inNFIr37ZCPW9tADqHXS4p//ZqIhYNlm+9RO4cOVr0zzyAXRTkoxrvNY4
	8jFQroWxQVvGF8EPD3JonvaehVdj5teSqAsTyi9cLnl38lrJfK5PaJYhRdSyajAG4DTXP/mVoE1
	Xi/PobpFqr8HqxIOcYXsiAM9nvyV3D1BIEtuknUr+/gO72G+l9p7TrIELOnJbBw8VoX8m39
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr14521695e87.2.1796143675505; Tue, 01 Dec 2026
 08:47:55 -0800 (PST)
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
 <CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com> <20261201.082537.1734709958249065100.tomo@flapping.org>
In-Reply-To: <20261201.082537.1734709958249065100.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:47:44 +0100
X-Gm-Features: Aa3M54qoTjOmt-UAvF7YkM0aRGp4e20ZKRAmI50X1ziQ6X8mIlRX-YwyZkjKmYQ
Message-ID: <CANiq72no0asnodyCpN=xTFACiT1DDZzO4VvuYZJYfU0+45h3dA@mail.gmail.com>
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
	fujita.tomonori@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:25=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> Right, it is intended. Feel free to reword the commit message when
> applying.

Thanks for the quick confirmation, Tomo -- I kept it as-is.

Cheers,
Miguel
