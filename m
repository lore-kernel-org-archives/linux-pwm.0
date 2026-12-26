Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309544;
	b=1klvzwCot06PWPxdO6Bfy6Da0e3e6Nr9hzdAroQgoHy4okOHrBnGak7kF0JV2DLdQMbv
	 YpORukaDOTse29705zq375F4jkrgYPajz2EWG18sKX5qw9Up06KAMyYVlJOQGzbstl4wi
	 tA838/AR6tUQuA5BWTF3bBXf96q6G8YbgjYi5AdqnwekYZ3n8Lv2FzzXV+xJdfEACUPy2
	 k4tjRZ0+/e0h07VD38l0FF6wk3mSggAbX/zuBrSvwjYmXf54qKU6LPLKoJzeIvRQZHwlw
	 GCVby5QymsSv5iH/LEaaJlw4L2ERU9u3Dz9nEe0Z1rfQp8QN2ac07qcQCpwAFrABYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q9lQW2WYJg42diIEyRywh62EyIbNOtyxkUHsqRgb4cI=;
	b=nXTXAjsoTrDOjMO8oet59g4GK4Vfpt4i0CovJaDuudY/dtJexZzxurqSljWzPhwo93X9
	 b0au8m9v50PRSKQPkG8tUHLi8BbHjgV30pJqRSOiHZaLlg+uy1A1LX3pqh1qCWp5r5Vc1
	 DItE86hDuAY3g5WDxA1Vllexv8m21z/AwPm2lVl8/gtk/GNmGS2NnwVac4CilMmnzlawy
	 bObc3logFNquzFne+ISVtienpJMEUO0LWKvL53g/fKuImsX15ZpCe75pOcKE5nrohg7d9
	 FHvQkJcMQH0/+6wyKc39ZP8vmORLOo1p308vckLzuH8u3K+p0QIZP1DQS2i+8dHHteQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1Jkin2h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1C4606A31A
	for <linux-pwm@vger.kernel.org>; Sat, 26 Dec 2026 18:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1Jkin2h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68AE21F000D9;
	Sat, 26 Dec 2026 18:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309543;
	bh=Q9lQW2WYJg42diIEyRywh62EyIbNOtyxkUHsqRgb4cI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q1Jkin2h+wZ+T8XsZXdbppHKwjC6mBcDakWg73D7EqW5OWkoL+1mhZT6/BBc4zFlH
	 3Iy34DBqGyMPo8wAtszFLXHWxWF1cDPncRb3C59CAHGN7znw5nxo1b6Bdne0OGilyw
	 n8SUJRwow1KET8XtxMmvPj1P0UwTFx/zmt9oAx3ohAa11UN4HnReUEZVe28miAYG9I
	 IEZZuBfUKXfPMmNwMltcDQ9nzw3RAtAqhI2fLVJPA5ZoVdV9Giz5a0Ln/9/GkDVgxp
	 xl06mbRcXmMoats3G6azGlhlTfSJ559P07iubOBVtuHgJvHJQ1Ibeq3XcUecosc4Mf
	 tyY9ZLfivLr1g==
Message-ID: <sashiko-outbox-289167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rust: device: fix parent device lifetime assumption
Reply-To: sashiko-reviews@lists.linux.dev
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261226180315.879739-1-georgeandrout13@gmail.com>
References: <20261226180315.879739-1-georgeandrout13@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:25:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] rust: device: missing inline on parent_raw() and is_child_of()
- [Low] rust: device: parent_raw() and is_child_of() should be unsafe fn
--

commit b01dfd74fb9f5cb57ea7442a3dd902c67d2e1ccb
Author: Georgios Androutsopoulos <georgeandrout13@gmail.com>

rust: device: fix parent device lifetime assumption

This commit replaces Device::parent() with raw pointer helpers
parent_raw() and is_child_of(), restricts auxiliary::Device::parent()
to the Bound context, and updates the PWM and fwctl abstractions to
match.

> diff --git a/rust/kernel/device.rs b/rust/kernel/device.rs
> index 1f6bb58396e2d..2a46d43ae90f6 100644
> --- a/rust/kernel/device.rs
> +++ b/rust/kernel/device.rs
> @@ -266,23 +266,29 @@ pub(crate) fn as_raw(&self) -> *mut bindings::devic=
e {
>          self.0.get()
>      }
> =20
> -    /// Returns a reference to the parent device, if any.
> -    #[cfg_attr(not(CONFIG_AUXILIARY_BUS), expect(dead_code))]
> -    pub(crate) fn parent(&self) -> Option<&Device> {
> +    /// Returns a raw pointer to the parent device, if any.
> +    ///
> +    /// The pointer may be null or dangling.
> +    #[cfg_attr(
> +        not(any(
> +            CONFIG_AUXILIARY_BUS,
> +            CONFIG_RUST_FWCTL_ABSTRACTIONS,
> +            CONFIG_RUST_PWM_ABSTRACTIONS
> +        )),
> +        expect(dead_code)
> +    )]
> +    pub(crate) fn parent_raw(&self) -> *mut bindings::device {
>          // SAFETY:
>          // - By the type invariant `self.as_raw()` is always valid.
> -        // - The parent device is only ever set at device creation.
> -        let parent =3D unsafe { (*self.as_raw()).parent };
> -
> -        if parent.is_null() {
> -            None
> -        } else {
> -            // SAFETY:
> -            // - Since `parent` is not NULL, it must be a valid pointer =
to a `struct device`.
> -            // - `parent` is valid for the lifetime of `self`, since a `=
struct device` holds a
> -            //   reference count of its parent.
> -            Some(unsafe { Device::from_raw(parent) })
> -        }
> +        // - For the device types using this method, the parent pointer =
is not
> +        //   modified after initialization.
> +        unsafe { (*self.as_raw()).parent }
> +    }
> +
> +    /// Returns whether the stored parent pointer matches `parent`.
> +    #[cfg_attr(not(CONFIG_RUST_FWCTL_ABSTRACTIONS), expect(dead_code))]
> +    pub(crate) fn is_child_of(&self, parent: &Device) -> bool {
> +        core::ptr::eq(self.parent_raw(), parent.as_raw())
>      }
> =20
>      /// Convert a raw C `struct device` pointer to a `&'a Device`.

[Severity: Low]
Should parent_raw() and is_child_of() be unsafe fn?

Both methods are defined on generic Device<Ctx> and perform an unsynchroniz=
ed
read of (*self.as_raw()).parent, while device_move() in drivers/base/core.c
mutates dev->parent with plain stores under device_pm_lock().  The safety
comment in parent_raw() relies on a caller-specific precondition that the
device type does not modify dev->parent after initialization, rather than a
Device<Ctx> invariant.

While no current in-tree caller triggers a data race, documenting that
precondition in a safety section on unsafe fn parent_raw() and is_child_of()
(or synchronizing the read) would keep the safety boundary sound for future
callers.

[Severity: Low]
Should parent_raw() and is_child_of() be marked #[inline]?  Per the kernel
Rust abstraction conventions, small one-line helpers in the kernel crate
normally carry #[inline].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226180315.8797=
39-1-georgeandrout13@gmail.com?part=3D1
