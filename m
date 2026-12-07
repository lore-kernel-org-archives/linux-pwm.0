Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650131;
	b=T0M9hVQ0StGH2CAQ6xu8VYufnh7ABD+8xrWkc2wBv0DgiThgMikplnUtpbKgYt2o6Paj
	 vtbDgIuJU/VNDVS85RQ8fcF4uxJCoofH9hrvoD5GpgRpjpbiLGgaWpRbckWv0XP+4XiRp
	 S5c3iXb5XhN3uF0vOJmSHLx3ub2DZPwF7ewS269AxyH34EblxNtMcjUdHLHJZyudeypC6
	 l7HTRM4HGSB3sn825Np6lJDsILTm5LUIWZjdfiCs7DjI8Ab3nN4TniYRiqGkVzNf1A+9A
	 STYth/0mm2FY/AiERAW6TCdb5HJoercZ9AVRYA5p7uLc07/vzvh51f/kyIcjsm3RJZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
	b=Gkt0bJSacxMRN/BByk3fFlrc8ixuxJvecgzSQjulkE29DTPk+FT4doatQvE7t8artxxa
	 WCyf6ui2M14H+DSTOR7ZJQXXJXyy8o7JbH5jFnF8Aobl981fRd6qGQJlFxBmf2HxqSg4F
	 SELQN5ciLsMmOkBcZPCkkf5ixq4utqTI0CvRF8ZJVmix3+Vckrgitr0Aap6e3ln/nlDTQ
	 dtV0FH24cQod7nd2hZeKh1HHKvX59aFlG61s2lM6vxzt7aIb5iamgk5emtKErryhiM5Or
	 x1RD2LrZEdkuOdwQ2MNjBo0WzM8NbZxy93frXiXeHtk2NMTT5Ci1wrkWRaSL5W9t0AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6RhwC1b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B2F606A324
	for <linux-pwm@vger.kernel.org>; Mon,  7 Dec 2026 13:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B2F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6RhwC1b
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c335ff4666so167939e87.2
        for <linux-pwm@vger.kernel.org>; Mon, 07 Dec 2026 05:28:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650128; cv=none;
        d=google.com; s=arc-20260327;
        b=ntcYejQNUE16aGWMlc0wBInV7w7lGqP3cXo0sVAjx73LXnbfsGH/PxVx8NyU9NQgVB
         QIuDMvdGTMEMbHznuQfHW1brzSYF34H53X+so6Fa/tw8Xn4dbmVasHoiTmsLZIj7Wamu
         z+5BqHxMX6PM4YlApMIuaJZUjGI+joKK5nVBN0yuJQAOubVr5u83BMEzPqUWUJlmkN/p
         JH3oPrUNxfnaZGLs9rml5tVoBkJsVMUM13LqT6/W1xkYx46bT/0bCgC2hijKtrbJ33qH
         afrcUd9wvkZT1augojNkGAFmuXw5p2dZI/kloZlBFv1zJy64BK+xNYo4PQzH7FPNOxxm
         fi8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        fh=XTdnz07FtdrXIUUnsXW2JXmbV3jwwgiPJdtHarccJwo=;
        b=U8lm+NoKURRgBn9QnlKPIWwWyeXZYzhiLtEpzyALDQoJyy7i9a038hvCX9Hqi9XJoK
         1CFLGWIfvXlMZWKhnPaYeoKZ34Bmm0azGDGszAyQxkWHV2OgeB9aG6oNMoa2HNL65q5e
         H3LH8V7l/dM4KeZsFqOSfVd2HuDq1sc7nxL+3InOHql/LiUulpzPkI6YYzABh7zNWddw
         W8ITnQms2Y5DvReCF3tWuV60YgU619x7ObX8XxlfCoBMGjdDwASAlVrIdHsslzopcn1Y
         KRoGbWgZLKEWHhUTfLFGblh//xpMZ5SoZlhvN6uc6Gi99vHx1Gth+Le8rUkIMLEnFSfV
         SCPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650128; x=1797254928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        b=J6RhwC1bE17lE9zhl5nnogFxq0NTL3ymNpZHRgQNR1QVyosGFCJIz9UGl0leJHjxp4
         0nNZlkmeU4on02rgBHGt2w9bAULO3T8c7YiQYICdPu0RixcDbmAZKaT6ASJ5wr3Bzw/a
         FDSkEFKzUmaCyNtD/B3oUN2wunf9nLuZPTXMLT+RNY7BYUX2nko96ZTlGBOBbvlVVxlm
         VslbpA9zYIu3kXVnIG/wW/t6cNnb+Y4YRbyhTXWab/1jddbPZaw8lHzJ0U5iGFYWuuVN
         YprjjSp2znCP9700xG37kiXKULeE9jjeF4D6flBPfuEXh46vNtBREk38evvd/EIg1tBE
         OsPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650128; x=1797254928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        b=FElfvdIJtaKgEe+QxBPFnoW95N3U9fZUXiBUqEz3xAPLUWxiiivXJ22FqYU9djvNyy
         73rYJEOnRwzm5uq+3PUWzF2Jvsmt27JCs0RE44+Z76/uAcJvUSGhgSyN3TOKKj3DAZOt
         jo1KzcogskRsi3OG9lDl8Uc5WBID8cJw/Hcxz3x+2pLVraEkRUbbNrf3xznxs5IUtShC
         Um1lSASwQlYHJt7yKkMPKjD8XJT9fAisfJrNwRcybkla1eJK+BQWPRODnAFN+wYpzw4V
         RsmbSmhaIRudr5yp3XLKLHqVUSWu+AquXGD8UTlxdwFCs3QhD5SKfjQpIn0qL/LqjGvu
         M71g==
X-Forwarded-Encrypted: i=1; AL+hErEtoZ//3LDnSN6yGmMpf+PpiidCrhefNw8xlo+pMqh+uXUiIw0oF/Ac+IMZXXQb+xSchvZIV+Tn2PU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ2bMooigcYQ2Nt3m3Z55kfrvJ61Mle2/D1l1eMh77NLuMdbh6
	Da+DZ2QPdbDS/AxC7SH9BT57f1nmbSfqGw6DcDrQb3kCcd4egFZB56WXfyIsYPWDBfdse5tz2nX
	FfgBcajYT6zTb4g/GBdZvzaw1wSq2lJQ=
X-Gm-Gg: AZFdTZdmLVYtOKQUITAakj/xNoapvNZ72ADcDjkkEMPAajqvTG/PVUgHULly20efo+i
	2Treblk/40wvrss23df3Ofxl9CyssuNYp2x49RRvKWQH+q6oJSmdNUlAdRCHRqLRJEpPwikWm40
	J8s9/ZHwKbq4VnMc/KH4/Mct+7ZLFBhUhcitZanGoANCknZi6fI/gdOvocplhbFKZbYmwMR4HYQ
	o52/Ch1oyZvM1/tSpoUuIa13TP9t17Frh1bEqcwsRScBEb/WvGAqVS6duu2gmoirdevIlAAb0ZM
	3Jot/x78mGpa1fBQtaVhBWi8BBVa5XuCRVA6danVyUKsskj1T9V2TKh15Vx2WNI3B5SzAcFBgdC
	Cme2kGtj82Yjue8h2AvnRhUyp0KsK30o9wbe+qI0ZD4IN75EFWfI5E3AMbKLQLO7PLxUpE3WfeQ
	ltNG7Vhc4RmZV7MxTXTE5ad1nhX9vYGBG0HhyY6B8EUagzah4uEFO+FT0fobT+Hj7PN0naEKztS
	RL6bXqj/PH6L0roxjq6q6qiX4XjwcIs1hkPlzjdRG0EaV5NkplSvZYBg38k5WklwYZw8RVd
X-Received: by 2002:a05:6512:114a:b0:5bf:a66f:e5e with SMTP id
 2adb3069b0e04-5c38b9330b6mr2412859e87.0.1796650128241; Mon, 07 Dec 2026
 05:28:48 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104241.101453-1-yusq77@gmail.com>
In-Reply-To: <20261203104241.101453-1-yusq77@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 14:28:36 +0100
X-Gm-Features: Aa3M54rnr3kTzN1o_kGSoMYa7JhFbmZqvRXZonbizn1GN-m_yJDr05C8or4JDzI
Message-ID: <CANiq72=2wOWxjnvhMFR=e-cg4POq38R50S9atH9fuSBWw6j3MA@mail.gmail.com>
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
To: Franklin-Qi <yusq77@gmail.com>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:43=E2=80=AFAM Franklin-Qi <yusq77@gmail.com> wrot=
e:
>
> Signed-off-by: Franklin-Qi <yusq77@gmail.com>

By the way, since we will also apply other more complex patches with
your Signed-off-by: just to confirm, this is your "real name" and the
hyphen is part of it, right? (sorry, we are required to ask and/or to
know the identity...)

  https://docs.kernel.org/process/submitting-patches.html#sign-your-work-th=
e-developer-s-certificate-of-origin

Thanks!

Cheers,
Miguel
