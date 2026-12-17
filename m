Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531153;
	b=jyJN5kzeRCdwFZQHHEWV2Q0f8n/xDM+smzxHTefqsp6WwlyhVM+7ZGF+6w+qwsZAmUWT
	 qrguxYYvXtW6ITJS52kAIS9iS72SjCS3aOv2Vkk+yBvQFb5h726tby+EUywTP9t+53j0K
	 vU6zVbN7zlhA4KEkSrDDIEAHfyOzfTH/3sAAqqlJKNKkBmYq+BbN1/a/YnE0oPui3lxcH
	 zLcOAhaR9rBJAd9vKyI/owE0uCZ+Vphnx6fEPNN3xsMinlT2TvN9YBDwwEMQ4Lo+fZS97
	 EmGHQHR91wgBB6tAWrPWwnHbqt3S1HEQqTYEiuflAZjJXUBi0aPj4W3PM0TCLQ0FeRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iboLJTv1YBvpktUUn61HnPUN4tZ0dFya/VpqAR4w0JY=;
	b=L+iZWB27Z9Oelr7ZEey+uEuDA/nw5fmL2v/u/TX8gs2k53AiQ5crRXauSguo5NI8lYsk
	 QhQxy1vmsYMzus3JDRpAUqYwIKOtRqlUSoYxb63S04OdGnQDmgMMHKcMZReiwXKqTF7Eg
	 J1KnOqB7FRrGzm3f79tmA0HYZMCqc6WcSrjGpoT0dy5RmmyFcLGUn2oiiMqQzP9wIrGFE
	 QXN8dmgpzP8R24QSizpauNP3qJtJq/LnqZ15z8RZK4Y59k+P703FhmoYl90Vp/S8MZlUb
	 G6tksdDbnydHJG25GmbpkHaKytheBbWvB+QwCJ3ca+R5OjQT0ShhHzYfNzJm3vh1dcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhVZb1qm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DD4606A31D
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 18:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhVZb1qm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008151F000D9;
	Thu, 17 Dec 2026 18:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531153;
	bh=iboLJTv1YBvpktUUn61HnPUN4tZ0dFya/VpqAR4w0JY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OhVZb1qmj65WRaDAMnLuYWkMXWJ/gEEC1bm1taC8T0Gj5HYT/KIN7foIdAfVO+0he
	 CgUaU+p4d+rqCf4s5FMHjObe8yUG6iDF2HRoCpuC6VSLqlhK/byDSlv85QP8VPc25o
	 GPkqMm3HSfU55jaoupqj4ixjOFi3SveQ1EyEEhg+M1Z9pDjSTG/dgC9PdjsXBAbXxw
	 pFQ60iBBr+2EBJgNYiZh8G5JwbSZFd4TkyYV+g/LpLNW8yE85ThgGgEe36vFu3EJic
	 DOKHo2hVL+AMmbLy2HXtQhrz/M60TAydXB44t5ezGCDWJKsrWjTeG94dT0xTLbl85g
	 reEekHS198csQ==
Message-ID: <sashiko-outbox-275877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] pwm: Drop the module reference before the chip in
 __pwm_put()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261217-pwm-v3-1-7b0fd5aed642@gmail.com>
References: <20261217-pwm-v3-1-7b0fd5aed642@gmail.com>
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
Date: Thu, 17 Dec 2026 18:12:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pwm: module unload UAF from module_put() before put_device()
  in __pwm_put()
--

commit f14aec35aa94e40294fd334c00a6c841a53da2c6
Author: Suyuan Wang <stevewong@hust.edu.cn>

pwm: Drop the module reference before the chip in __pwm_put()

This commit reorders __pwm_put() to call module_put(chip->owner) before
put_device(&chip->dev) so chip->owner is not read after the chip is freed.

> diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
> index 4c6d716e5fde1..4e8dba089261a 100644
> --- a/drivers/pwm/core.c
> +++ b/drivers/pwm/core.c
> @@ -2036,9 +2036,9 @@ static void __pwm_put(struct pwm_device *pwm)
> =20
>  	pwm->label =3D NULL;
> =20
> -	put_device(&chip->dev);
> -
>  	module_put(chip->owner);
> +
> +	put_device(&chip->dev);
>  }

[Severity: Medium]
Can dropping chip->owner before put_device(&chip->dev) cause a
use-after-free of the provider module's text during module unload?

The commit message assumes chip release only runs pwmchip_release() in
the PWM core, but Rust PWM drivers override chip->dev.release in
Chip::new() (rust/kernel/pwm.rs):

rust/kernel/pwm.rs:Chip::new() {
    ...
        unsafe { (*c_chip_ptr).dev.release =3D Some(Adapter::<T>::release_c=
allback) };
    ...
}

Adapter::<T>::release_callback() is monomorphized into the provider
module and drops the driver's data before calling pwmchip_release().
For a loadable driver like pwm-th1520, Th1520PwmDriverData::drop() runs
module code and sleeps in clk.disable_unprepare().

When a consumer holds the final reference to a removed provider chip, a
concurrent rmmod can free the module text before or while
release_callback() executes:

CPU0                               CPU1
__pwm_put()
  module_put(chip->owner)
                                   delete_module()
                                     ...
                                     free_module()
  put_device(&chip->dev)
    device_release()
      release_callback()  <-- use-after-free of module text

Jumping into or returning into unmapped module text causes a kernel page
fault or oops.  Caching chip->owner in a local variable before
put_device(&chip->dev) and calling module_put() afterwards avoids both
the slab use-after-free and this module unload race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-pwm-v3-1-7=
b0fd5aed642@gmail.com?part=3D1
