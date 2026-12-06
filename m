Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565689;
	b=niPPHEFkL76iBvGj2ik/AVZU3TLkF6HtwfJRF61PuHNXwjqeXLnzBMgxLvCn7nYSCDEj
	 OPYcgg2UmX+gtHZBp6bpeEXBYqx6q8D612WOrQs+xVkQywLMiAWcmZj5OOfQgPJtUNL5Z
	 nWV1Y09gwa3P4YROESLOMwVRdnPpWkra34T/PeUs2KfbT0wb8kYrQ4zbIMfALJPc4cY9H
	 SFFURaOprm7n4XXXIb4NjH/zLIB2gOwdZs1DowysnfvLEYiND+xOaOw5uIeDxISRn/MAU
	 Fbl8oNXmO70nlcw99S1Np2ZkaRU3INvilxOFNSHWE7m0QP9rI+nWGmLCnH8B9sprKUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
	b=j0z3liSfSuzpH6gzvqDWL2fKWXANt6XBtdW6IDHnzoGS+BRkeDHzdBkBGd9kXj+jKZ+S
	 iNtTLQM8b5EFF9vjBp6UOwF+3r7EMZ4IgO8QkMFLjFRUslkH8JGPdy8kYMUl7yaXp3hvG
	 hCyrndc1mcmF3ce282YzdhoXvI6T5sBjloj6WmqCEOS3/KETgMwgtflBC1g4qxepJUKav
	 74oGK0gDllLTBSLPSUWNJpUMPT9RgJFsBOGqsiy/MqFaQrvGAl2pxTGybAqAm+Wwez6OW
	 COT5GCPfAt4S9+KNIX3aKua9UR3hMNgkf2ccEyybpsrzsZdvVAUGK6tGrSGpR+1c3zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBTjoMW9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BA2606A336
	for <linux-pwm@vger.kernel.org>; Sun,  6 Dec 2026 14:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BA2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBTjoMW9
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff621d0c8so2315161fa.2
        for <linux-pwm@vger.kernel.org>; Sun, 06 Dec 2026 06:01:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565687; cv=none;
        d=google.com; s=arc-20260327;
        b=TE2d2WQ7erRXuSQQbv9/qYo59sfObdFlwS1XXYZPK1AEn+frpdBnggZ0ksQk0ZQ99r
         gqdMADgw+3iVfsQs/00KMx+5UneyRDj9mTK7BdN6z7aux7iAHw4OZWUNIGcd8Oh7W91b
         fxtDw1LoP9dYX+dIh+91NtQ/i9jUF5lT/x5geelXNc8ngRncBzg8TiJ/cy5v4u1ROVNK
         jcw3OyDcvlpKLiHJxtn9t2Jm2zgV1CnfiVFHurMr1sDFtYjtrd9ntErTXCQ9g+/D7AeH
         yYQBe3EDbdHerr4+AJAncx72FF8XKdliHdvSzw2KL1zltMPjxkLzG6ldIeFqHTzy+hsr
         Ws3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        fh=WzSFvxWkT+K9mUPY4lq/plofE73qzvitE2DF1osw2ws=;
        b=qJikd5RinCPa3vRL/Plmfxm/hU6i3XF2DgtSlw5KC04u0HdpdRi0ZYVqDnwHlNPzQR
         lMUIrqBuP1yk3Yckh5iUB3kdbHCXxwNSVm5tFCVMPvGlPqPawGiy9G+kLzsGLZeGj2OV
         PyEZzGnExU5IYfZTguE8TGcSshXXQ8EbjT3rBlJOZ0fH47QV6fSws66h2fY5LIWxi/h4
         KhjMdxPmjFKnze9Cqy1xtFjtcb2F0fJ8Yf7Cysk/CAXDuXmseeYEXix+SmmD4pGpIqGc
         4gY77LLjL7BXao96g3IszMWQFCQLQ0+XlMVr4lAWhJ0E84nK4KLa2Fn7Ap6lIODYcUIO
         hu5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565687; x=1797170487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        b=LBTjoMW95KoRfX6eJ4Vd3KgcN3klDFW0Gtg54r0hkS3JpYegn2Zzpn8XYmK4p+CF3S
         lv5xKrpQ9o/8FV1W62t/5g0Qk2u3b7dHEVpa10yAWwXnFsbiGgeucwiuh0mbelH33T0g
         P7i1GqxVqZXAtPSzVRRgZ9I0/rYILKx2sdndmBNfuSAKUvjmngaS+fTPNhA6Kzpcj3Q8
         8vdpJ9f0jNGVvIGipydmUazsdN7dIupqtmEynKTkJaZ5UwqiDtql9YsPL2gRkVPUoR6g
         HtXRUSLykqTyPRP71irbdMygTx2YSsl7k7PKk5/jUyA2p3JguCyjme8Mk0ssV1HKy8cT
         ZhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565687; x=1797170487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        b=ijzBkXSsOhEj1JzE3WQjSVNY2l+GK46cROOnIbb82+8VLrdy0q/NZ2xUv1SyIH/jzE
         TBnAA6msGPay00eT6UTQTu9YS+JZ7z6rgHpwAgxiT8PnxeGDuduUnb62hDd0e43yCepL
         W2hAxgsA8R7BTLnusBVDas2XHopaWVLQWCAi2rXAJg6a+f1yJn8Jbm4CMK9efZV/hP/e
         rXsM54L1KvaGdxYlfHTsu4Hy9hNxdJttVtQZpyJoRMWdPtDhaoZDrmvwUkL/D84aCY74
         oxMS0odZIzsd4iwNZtL1j3s9lxBbSjwtrpW0pp/DtJr63GSAvbPCC35p3U+9mdP8wlyd
         FF5Q==
X-Forwarded-Encrypted: i=1; AL+hErHxObL5N5i6lWjaIJL0Ob2APPpZm7ER5youLbzP57OB+TdleLp8NkVWlvqJ2XzRl+ws+x8LKIMhrDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbEahX18d4LjinKIxA2L5xwbzotPxrxqU7wSQSZDc919KhEPtW
	PE1dmV2Kv2nhdZVja+SvT6ASWSqFLUPy7MKYQWlJyDRZOJzGAKx6fk5kDeaHqCSeqlTQktEHNW8
	OLE71BeRdL2rKHhownlY5CLlm5W/E2hY=
X-Gm-Gg: AZFdTZd7Ehk+XrXcIWJIqfLdDnIVLl7QMOW/0EI2+dCk0IqIZFNlq6JXa7XuZ+9hKxw
	K0LRxcbyHJ5JB6qcuGB37lr7EmQRtxqNNx1s1CWjGSvu/SZTe3IAbWPmyQhFzeBqMtZZEwF95XR
	NQjTXPLZhbIfA/jdFQdXPJsxqojCgw86POQamFxR2fzEbXZoqpyWltQeDK1WH5npst0tCqXSU4+
	3tgeeKW3ESKn1mR1+mGmiwxpKKmE/LyVgfk5fD+B60WXYyjTJAK7Ff4Rvpv3L2VvlA/Enifo4BS
	7pglL7eJqlNCJ2FpGmYOea7pgIPVHCWbuVoKaxloGhmSae6i0PzhXMJ5t39uT4Uhmp0Ayg9JooG
	MpMJ/OV4hLsbUPaWSBJrZ+nq7AABL+RGFbWoQ+V+HNu459Tm+kcIBxOj/6rUlfwIS6aZsV12fmT
	tmbhh9TQPz3GRg2K1S7qgJuI495Bs0j1+IYh/3yxETWSyeVAzCC71xcpvm0RTMslCLq+Um7KGk1
	CpHvkwywS6hmbjmyNhFh9KDFexHVr69XxtUk0/mdxczzPQ2Fa9Cwk1hWA3xFbhHOd1NH2Xt
X-Received: by 2002:a05:6512:3619:b0:5c3:9015:7726 with SMTP id
 2adb3069b0e04-5c390157815mr722075e87.1.1796565686627; Sun, 06 Dec 2026
 06:01:26 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203104315eucas1p11120dbb54f34d4c9685d7ab8c7482a9d@eucas1p1.samsung.com>
 <20261203104241.101453-1-yusq77@gmail.com> <16b23dbc-f929-4e29-b7c9-0418aa0d8915@samsung.com>
In-Reply-To: <16b23dbc-f929-4e29-b7c9-0418aa0d8915@samsung.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 6 Dec 2026 15:01:14 +0100
X-Gm-Features: Aa3M54qoZCwov9zVE2OFi9dGcuBq2oP38_Bbb-cirFT4bxK3SdSQnpSiCuDkjz8
Message-ID: <CANiq72kvA9MMAo-Bt43Q75OKMXQQpMKHc4Uozh=SSc1hkxJypQ@mail.gmail.com>
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Franklin-Qi <yusq77@gmail.com>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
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

On Fri, Dec 4, 2026 at 11:19=E2=80=AFAM Michal Wilczynski
<m.wilczynski@samsung.com> wrote:
>
> I don't think this needs Cc: stable, as there are no in-tree users.

Yeah, it is not a big worry, but in general, we do our best to
backport soundness issues where possible/reasonable:

  https://lore.kernel.org/rust-for-linux/20261020163358.176088-1-ojeda@kern=
el.org/

Cheers,
Miguel
