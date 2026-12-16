Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438904;
	b=zz4BTxAf3vqpthn06F7naDcqllvAbPlX0RWLi5mn+r0EmFN6J1FFXq9H6Lbuw2aSBrDi
	 TJ55IabnqZ50bUuATKEFEbf2ioMge3bd0Vg9kvHgLciypkkU4SJ/B7sFgMlesKVhbjqMo
	 hNm8M9B4SqCV6X8xsT8lxA/wVrk1tojrdCzD3H9yGlVEuX5CJHatLJVGHBpZYK8yjNVBX
	 yqOPlS2n+Q1vsbirCL8DE/TXLOsoh/Aud33rgwgNyTIZv2LXPfb+123YhKWjiYT30yB0Q
	 zF3dIEE/KDVV4r3vrTwC3ErApkIwJqiFESLDfhLoDaMeAfUkyNOWgttgv5VjourZqnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
	b=H176GcjPU097LoQxqSkHUSbICvW1W9IduigrWpAyvVGXcDFTlnHoeU3KUM2d0bbNTX/3
	 nznMRpzx9/gp02ZiWjkO0qBeHK7nNLNGwIdvvBMIhzE8RM+omiEMMuiR/eCY5EWOQE0ev
	 vqR8wnVvRnCpC7S/jg/KnIggM9A+xNO3IGiwnD2BqW5NLINgu36Wk5wtk8rG5ESMbelhB
	 AAYkjVXwQucAJWnc4u39D5txZUEEKEHuwMTd5pNOOffwanwgMwVnj7+uSn7zFfx6xePcP
	 Suwvwnz8lvvk+VALEk4giVzJs8GTiRC8UHH29RkK9/5zQOOeYPGr6Nrgs+KWEeMrRDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD7NM6vd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C0D606A320
	for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 16:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C0D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD7NM6vd
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so1639381fa.3
        for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 08:35:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438902; cv=none;
        d=google.com; s=arc-20260327;
        b=H5gL48NNo17etn2v3y0kKGenZ/QQ6lcaR1WXQivGREvZFLdk/OeWbl586gH8ccymx/
         0MWT3cDf17jipRwwHQmZnE915S/TWaoBc9Oc1oTnAiBguK3gACC5YQz4812PJHOiHcVr
         AeaoIXdfMaJuD5snJakIHJV+MVXwdayn56nEEaXCVP7cmSXzi9U2lOZJ/ySG47CeQeQh
         x2Wazqc72j1t5LALC4KVdMdxQuXOZw2Y3ujw31hNxDwGG6CC/ibB/jT50wIh2p8EAzG6
         S3oFzsAwrB9qNkAKRkJi2pgl/pv3RrIBFyZox0U1Zi+5Pho+VtjptJIMXGbk1GIf7rDF
         w+hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        fh=PERYDtDuBaFSgi9TbU9bIVYa5IIll2ITFO0cGlDJvFE=;
        b=YxDrPa9AN0dB5aR52mEbi/B7kV5PZeU9+opee5MGXwiI2bAL4wIwqcoe2Ls37slZGh
         RCcyD7M/QFan6Jo95t6axryiMKtAkZyK7s4xBdC4MMN9+onBI9U91/tFAccTs+2EwBOM
         Wore/e/iNcV9w4jPS7R1TJYSslIRp4nRYtPdA4dk/90cp8Hf31vNv09mpFraqf/Izv3y
         lly2uFqB7BJyyJ8mawRn+Y+YIf/SvjfE5r2PI3NM+At06U8EUCY+145d081XS1VLBj1h
         eNSRBDYLSzcQQ/JLvF4yKO9FL5rNpCgGC7lcgQuvmh2+YloHZc5VCWWTB83JGJOqRB4E
         KX/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438902; x=1798043702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        b=KD7NM6vdZ6CGjl4QPcASX979dug3oy4+zsdXydPbAycxjTTUIfxcpcdTwYgbPnk9dg
         mWz+V8o+gOLz4h43k9OlFK1GNtnA5G/VUZlWzw9i4AM9LF6IWE3wzfkl5yVaP8RoA0zB
         6ziva5p4W1UoSwWHSB4xSAfjA1vGnXQX+Jk/5r5Raf4PpPUmKQBv2vjNbpfperMAghRB
         QFBKx/fTdQofMKEZbFvhh6BlN1swhjZpBgcD1BdBvtLXKitEFHF7G22tXzM4/CiUeBrB
         xJKnEAwHn0lQ/FAu7zeF9A5J5yVp5drjWFcwkzOodOs7Vdx6bRgB4s8f9X+OTvxBP7aa
         A3rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438902; x=1798043702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        b=ZWgtCDUUtu/9EZuV8xERe2qaSj0BkboqJSrxc/O8rV9nuBR6KtBjtqPlHchc+LBDMf
         qdwcXph9fCDfOxRbeha8/ESD6NCzhNOMgqXvIWjvkNXDUUeo+LKtv9tg5oDlkb8tZ8vI
         0wDWphJiX/bGktAdkUtCka+ZoRGyUXBKV8W+4NxnPW65HCxKgSmZ/Xe9SS2ojHM6dlVG
         vCzibaS7C8qXe4g5tlpoAJ9Pa8l/1LNLQWIWa7YR+8JG32IKin6w66rLFcoF+ELaekiQ
         8RsVwYzH/8qM4ldPtqsfkuTZVFE2m85bEGPnHyjlpP/s7cXib8ongkgiX+cHLbr4uoQn
         cuew==
X-Forwarded-Encrypted: i=1; AL+hErGi30W8O9/WQgZU1pXipfXyig12n4y+izhluwcufIG4KgdA+sJvWzSo6HRfTSTzg6amSyJit2jMIRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF92EYG1fzvc1cLNK9N8LDF8X+sj1dH9KS0QbLnAdky0Pm73Q6
	xNnrz5qLsnvHr4M84+lqKEs83QYA2V1VQie1HADFnJheAA2tP+NAKQNPzlCqe3P4oojgbOLRmr8
	fGTQ4hDNBPlElPyyvT54yxhxwWcu4tAk=
X-Gm-Gg: AZFdTZdmIaceq/VCL4Nzfi9A0iTzmr+pexDcdy+S1/7eGvfqkfApfrvc9JJSuFdmGKo
	mL/zukDGr65kwQi+YrGmhvGdFUE1MCOJP6BTJp06Ek4ltfyOVe5qR9G2b4Qefki10WvlGi+kUwm
	/s+p45O3l4hwsYqSPMqiYNOQjPiM+hQQ0Z5ijSmgIjC0AiYCI8aQJ4Ckyez6Goo2KcJnPx4e/wh
	kvqA0W0D//KuxcpQb4F58bPjjWAMDm+Ok86yCCElHKLvj72ngAmq1uGX1mEiWbdu8NOZ+s1utv8
	5rxm+l4cQiAhAKcs7WqbP1L1i295yuBH8bVyVU14ep9GIos9ltdNwPVpYHi2AHr0goF40Qe/Zdx
	4VzWXU0QQMaaikC6X5Q6gIt0fgu1Pd+UmVfddNzLmuFWb83L/WOKeECrs3+jmsNRYQcGOgE3rgd
	cQY7boIIH7Wotmnu8gZzMTZZ5YGmbrzjfIMpt9XUHS/d3oic97q1G9JNBU/kYl7WQ8nNVxpulnm
	A3fZlBL+UVq2Uzi5g7dsxiHMAMpxNGfuyZNxXbmUgvzbNDrGTTlvirAnqiLHU+EnqzsPCZwyExx
	nT7T1XXvuRuRH3q9Fg==
X-Received: by 2002:a2e:680f:0:b0:3af:ed23:fb2 with SMTP id
 38308e7fff4ca-3b9c39345d6mr9328361fa.0.1797438901822; Wed, 16 Dec 2026
 08:35:01 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216160537.12916-1-ayush25khanna@gmail.com>
In-Reply-To: <20261216160537.12916-1-ayush25khanna@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 17:34:50 +0100
X-Gm-Features: Aa3M54qztovDj8emQRtZU79QyvprVZ-VXAEpIzOvaHwqbdY7n7GFD-k7b4D-aRA
Message-ID: <CANiq72=iaY+oD5thB9mOJ5EGvDOE=xwvGKRBOACm7S48dHs-CA@mail.gmail.com>
Subject: Re: [PATCH] pwm: th1520: Add missing newlines to waveform debug messages
To: Aayush Khanna <ayush25khanna@gmail.com>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	linux-pwm@vger.kernel.org, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
	Fu Wei <wefu@redhat.com>, linux-riscv@lists.infradead.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:05=E2=80=AFPM Aayush Khanna <ayush25khanna@gmail.=
com> wrote:
>
> Hi, this is my first kernel patch. I'd appreciate any feedback.
>
> Checks: checkpatch.pl and rustfmt passed. A standalone Rust check
> confirmed that the two format strings add exactly one trailing newline
> without changing the rest of the message. No kernel build or hardware
> run.

Thanks for the patch!

Even if a code change is trivial, please do build your patch before
submitting it -- that is part of the value of a patch submission! :)

  https://rust-for-linux.com/contributing#submit-checklist-addendum

Cheers,
Miguel
