Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495876;
	b=vIMS+fVhV88ECDcXqYTO1Q27p3qhUJ7AQPVDcZDuEFZ5ZTqh23HR6igUzE/It86q2kIm
	 W2YalxBVLnVxDKl75zJvBGc+hwzF2j+erb3T2t5XdEeLCgjNmiiwVrygyJAHOf5y6r4bf
	 3FbAV5Kbxqx6KIO7y6bmNSzaoeFGCy/iGHGQAH6ul1bFgOpOimsNNZotkaugee9jWb+Fx
	 /sdbziNKlvMDLqHysy/83ifWE9KA2GYxXMXtZC7DGfa+0xL6fVUtWcnB+6sjv/cukIkGu
	 wb+9EBjw+RS20l6sJDAD4Jg//Ce/cT9VEZgfCc+8A4b+qauH7JAO36xiL3bSafhfWxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
	b=oG+4taeSyMzdcQn254XOBj+hqwlYdzCv8S4I+ha42VZUYLQfsp+Y+yqoSbrJ7CwChlcB
	 wnYLvvA2cLhK29vR1T0u6SqsCTVM4q9axpOMnlGYmOBLFixKz+wM3k9Yj02xuqmeK+IHH
	 CA4MbqSSzY/LUM1Gg2eVP46B/UD9duVU1XKxejB1S6t0HUyOFhV4ff7POUb81vQoKfZQL
	 Cgg1IiPVYLxfDev0T9Kc1+zXcV6NDHAPp5Ja5rv5GRxDOH8VabZgCo9raYNuk/Cgwmfte
	 zgHZSr3fmEIUqFpKwRA9q2eA8xdtVWmar3EubUgyKfxHuoxmITg5axHOaHP+tmeDpjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FDF606A681
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 08:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FDF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso543881fa.2
        for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 00:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797495874; cv=none;
        d=google.com; s=arc-20260327;
        b=BWHjKbUbAkKLkrcDy2Hz1UCkpVoQmMyn+VPxvUzEm7VI2TFHutUbw/VPgw6x+HO31p
         Vtb2aMj+WMjBsn4sXZEKf4aMqEQ+WFeB2z3ASVhzq8qCFddhEkeNyjA+eT66w9HSSEgw
         R4gRne9kcvsp2mFezpqqbfOH50Kz8zrgCUrfUaYEph+FJH8oCaqA/6S91W1Z29ntNbwo
         xczzdgb2emvhaAxRs1QAd+DEze37QP0f48fMUobIiiaFhjWBxiYvqnqMoYSHvcDUFf/i
         4Cu2lj/8TZ4OkJI+rVy8pCaLxQqI01WZ0Ajxnc1jJ8RRDwJyRtyJMaZtylq1q5MwOAS1
         XR4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        fh=oZC64x84cdNv37Cl7ry4HvUuBuxGwhB/LFnRSH2Gfpg=;
        b=AhnTFIGuiXFoVjFUFPcRMh3j7Ih9eYrkiCIj4+XPYl/JRmizsdGXbyxNttISMjGjMa
         1dHl7TkLkq7+Yp0X3mkTt+/dDz+SO3cjKwabNLBVRH1iD6OzcI/j0wRGWfTOQ0gY1eIg
         GzHivt2+SQgD7Q4yPAAyw2PnMRucN9+d2CPDgPx3aNaYm+WWxssrGY/VnwpKewKtjfBj
         +Ce5CPbxLBvJO2sCzozWpfCeCq821Kndl5vtBNibYNDT/pm7+JXgzPHSSgu3vaBmWZUy
         OCqm8OS7r5EyrumYvaAMHVUwnANe0XWk0AatQ9b/k0J/oDlWsGRZg2HqATgQ1sQ/boCe
         1Gtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495874; x=1798100674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=xANvnS+b95jqf+lz0PrriQPA7aYnomEAKcyCpKN26y7pTOWAuLAh6UYujiWmQq7wld
         waRJEF9O9Y9UgiEpAToQeS/UpcnV3sOye1RqpUBtq5UDTbdB5Ph3JunrtQHBkIavV11c
         rYPoawH3fbaTPDBnwK3TBUktZc214GrX4RumNknUh+nz/1uCXsUTyT9ShAfX0Mn5kUKo
         TyYmCnJ6do81pGebWvsjmv9bNZX/QaG1668oDbJTEG2jfA156be0i072BVaQCEerIyf5
         7Yzs8wE11se64HOqpyqRKhPbrmqikSL+KeVdaZmFJ105w3Cqbte5v3f/vh6mc8oS9x00
         FWwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495874; x=1798100674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=xq2WnBXsW6L//hvGMCyQoBl1ww9mU+nqBaAsvt4Q5eyasXmF8/wtaTVZb9HmaO6wHK
         yZEU48VhW/+RaAH1DXdPd8HI3xgHOeRBprOmUH+RuJFMG4Ry0a+YhQhQBa4WIAfhi0T5
         Vj0F7luJHAIxxbj3lnplfA3f9M7wsWEvVuq3cVTr+HRB+/GyHr2tlNwJIwENlw9w4e0B
         H/yQntoCjeWaiyB8vm+oWhT5KKUj1ASWQqwcb/WWjTN5aWaTOMoYa21g3ydhNgmwdL5M
         /sMyp+gV+5qK9ex8vzvqbrlLkDkB2qJO+BJqYAe3Xa9Cx7zlwtU/zWMpJ02WvXj6uE59
         Yj9g==
X-Forwarded-Encrypted: i=1; AL+hErHIr7VuR0wNB4R3uY2JeAirN4HymPgdpk/pam1n486T+WeFjg+loI0m8ot+c/WNGNGzJKxw0Xnzuyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4erP3h4fQRq2UtEAkvvx2qKPFaQ4I99qhJR6tc3gpSV92adO0
	mdFOr/t7MweBluYWEnTNsqq0qw5PAYwyAsTAUSkNc47tJ0Rnft2uwslA+3fqogNQvkcTPgoDr7j
	tV+w40JngGL/0e+6IErj0SmU5t39L03Q=
X-Gm-Gg: AZFdTZeTByNNOV/NgHYRL29KZelem9w4yuY/hiM/j/oKyMYsuNOXP96F0rMgQoTwft/
	RwT2yy/+SAWDlW0FuFkckgitT0pILL9Q0O2x26Da8A9UwN2UqnC4M/gNgZ8hD3lWOIKrhpL2htZ
	cOD+p9sRgU2EWHJ8KLoug2ijb0s926V5ELHNI3m/5ey1vTOsVBFohoHlR/1byHaQPzaScEYzD6g
	064gjVTB+YfA+BF4c6/nvTooaKXIdFKKc+MKg0nRMtv+4vB4XvZfB3d9dO0ipOnbyzeSwn1CE/c
	4KykhZIVqN1YF3kCihXWuZl0q/pznexg9FKBk3mdZ9BwRcc7Nw+8ULO36jyrSWosoV+xb8y1sQg
	u36JDhLZVjzaLbzwkU1xce/KeS4PbEYyd1sLWeb6G+ZXtMOOpbPQmTs8cJczKgPBIH+a8z4t0+L
	4OfLeJsOlv5qZ980ONZNulAmWoikqn9azUyjoZZqnAGhT9GRa+gapbZ+0yZEliu45hB24V4M9Px
	JVZ2nMQX51GAsQn/IB5pN3X29JefJxREciPE3ZFjQsBKWKU8Hs7ED/K6VkddCa8N9W5CcIkwday
	5fTf6AW43tqSt3lJIj4=
X-Received: by 2002:a2e:bf07:0:b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3bb9ec6a0cemr1877281fa.0.1797495874336; Thu, 17 Dec 2026
 00:24:34 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 17 Dec 2026 09:24:22 +0100
X-Gm-Features: Aa3M54q7NKPcFDjLU3dKJywA0HhKMmROkPYQ1YvFltAI9IFi3W-fjCBGIIEenMA
Message-ID: <CANiq72kG8q6oqsS7ddx09OOAS7NRJ82a=8_g_J2jmiPXrQ_8OA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Rustdoc strips shared common indentation from code blocks. These code
> blocks have a "///```" instead of "/// ```", causing the common indentati=
on
> to be zero and thus the leading space of code block is not stripped. As a
> result, the rendered docs have a spurious leading space. Fix it by adding
> the missing space.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

By the way, I requested a Clippy lint for this a while ago, so:

  Link: https://github.com/rust-lang/rust-clippy/issues/15023

Cheers,
Miguel
