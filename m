Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486249;
	b=zmyTE89+TyMFIESR6KJQSAhzIAH7hTuhbjoSADJmbWLhsA8MHivlcVZsG2gHJm3Bmmdn
	 tvp26QnpSFbjhFfgFplgcusDx2kr6tAWQqBMgrReTQq09wt8Om5JOFUjBkA4b0etRpZwD
	 GcsYykMoqdwlJGOBz6efY/vehjz+ysNicbRse3Mp+FdOW0liDLmfTS0SBCemk5WnkfRwy
	 ZQhOKDJS5VQBtX25SYWnHoMuDOy6UsA0hpSkU8tFy9Es4ZKNExnRyvZOSGw3VAao2GnTe
	 DQgQonYOXCkId3UxeOctFnE0KMNjiHZt1L3fs7FK7dS8waDqg/o0qAl/dnYO/lBwSWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5gQik1IwzSorg4aRDOWQLz+kGKq3lOYpmMoCqef3qA0=;
	b=yBammJcUu9nwkciDXzvCgZtOwBl76hFUp60PAuXuG0YbDjRVOPFZg//GyeZeGlyqyaC7
	 3AEbgtc01QM+A16FYs4plJderm6eV/lM791uMSTZn0+p2/bYUFJuPXIOQp0tJHBHn0iIM
	 QQehV0GrsnkDZvjGKAUIMZApnszo2CYKUUVkXZb1qLw4iPoCe0dErrkp/Kpiz0ntuxdB7
	 YjSha3HkuYbLYTUsjVyMiJDFVWGAYLqy+jHwobGYI9Tnkl3TbccMjW7SdWGgW2mFowdS2
	 PpjXJFgxEGCaOF1YPOhusOOFPN4SIios+5vckz+Q5xaR00XN4Q3XGiM7lwHoK4gv5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WA1182or;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E05C606A689;
	Mon, 28 Dec 2026 19:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WA1182or
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9571F000D9;
	Mon, 28 Dec 2026 19:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486249;
	bh=5gQik1IwzSorg4aRDOWQLz+kGKq3lOYpmMoCqef3qA0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WA1182orG21dFznhnAEcBmstvRDFythGhMp7YShrwWAYFtwmGQapGhaqvNgw5TGZT
	 PPtYGJEy56VsY/4NBDfY85GTg41Zy6eSZNlP1EpdOz+1KbDhjNsK/0qpTqiXPFaqU3
	 8nsI10aF8F67Z++z9O1pi8FuoEERE1ryvPBHcjoTipdYSk+a3mVKYjS4mKUDECUDz8
	 zJYhRFPgAbrS4Hw88xnLF7zD4yO6dgJwOk6+hKjVR4qcCIELSmDTiL62EbmPWsj7W0
	 0ujMFt3j6+8thUXFIbj7KPj2Kn1wY0OAjmjlKPZqECsPRh9gMvAVTaSkEp8IVhXEqN
	 cG2jXZDtm0FbQ==
Message-ID: <sashiko-outbox-290775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pwm: Register the GPIO chip without holding
 pwm_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pwm@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261228190659.818652-2-sashal@kernel.org>
References: <20261228190659.818652-1-sashal@kernel.org>
 <20261228190659.818652-2-sashal@kernel.org>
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
Date: Mon, 28 Dec 2026 19:30:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pwm: leak chip->dev and module refs on gpiochip_remove() for
  shared/active GPIOs
- [Medium] pwm: race between unlocked cdev_device_add() failure and
  sysfs export_store()
- [Low] pwm: unsynchronized data race on chip->dev.devt in
  __pwmchip_add()
--

commit 6e721a0c20f154885d765bafacb81b6fd85f2ccc
Author: Sasha Levin <sashal@kernel.org>

pwm: Register the GPIO chip without holding pwm_lock

This commit moves gpiochip_add_data() in __pwmchip_add() outside pwm_lock
and before cdev_device_add() to avoid a recursive pwm_lock deadlock when
gpiolib requests lines during registration.  It factors out
pwmchip_register() to reserve the chip ID and delays publishing the chip in
the pwm_chips IDR until both the GPIO chip and PWM device are added.

> diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
> index 91647cbe80e79..597d991b5d19f 100644
> --- a/drivers/pwm/core.c
> +++ b/drivers/pwm/core.c

[ ... ]

> @@ -2556,25 +2557,44 @@ int __pwmchip_add(struct pwm_chip *chip, struct m=
odule *owner)

[ ... ]

>  		ret =3D gpiochip_add_data(&chip->gpio, chip);
>  		if (ret)
>  			goto err_gpiochip_add;
>  	}
> =20
> -	return 0;
> +	if (chip->ops->write_waveform) {
> +		if (chip->id < PWM_MINOR_COUNT)
> +			chip->dev.devt =3D MKDEV(MAJOR(pwm_devt), chip->id);
> +		else
> +			dev_warn(&chip->dev, "chip id too high to create a chardev\n");
> +	}

[Severity: Low]
Can writing chip->dev.devt here race with concurrent logging on &chip->dev?

Once gpiochip_add_data() publishes the GPIO chip, a concurrent GPIO
consumer can call pwm_gpio_set() and log via dev_dbg(&chip->dev, ...).
set_dev_info() reads dev->devt without synchronization, creating a data
race that KCSAN can report and that may drop char-device log metadata.

Initializing chip->dev.devt before gpiochip_add_data(), for example in
pwmchip_register() right after dev_set_name(), would avoid the race.

> -err_gpiochip_add:
> +	cdev_init(&chip->cdev, &pwm_cdev_fileops);
> +	chip->cdev.owner =3D owner;
> =20
> -	cdev_device_del(&chip->cdev, &chip->dev);
> -err_device_add:
> +	ret =3D cdev_device_add(&chip->cdev, &chip->dev);
> +	if (ret)
> +		goto err_device_add;

[Severity: Medium]
Can a concurrent sysfs export orphan a pwm_export child and leak the chip
if cdev_device_add() fails?

Because pwmchip_register() now sets chip->operational and releases pwm_lock
before cdev_device_add(), userspace can write to the chip's sysfs export
attribute as soon as device_add_attrs() runs, while later steps in
device_add() can still fail:

CPU0                              CPU1
__pwmchip_add()
  device_add(&chip->dev)
    device_add_attrs()
                                  export_store()
                                    pwm_request_from_chip()
                                    pwm_export_child()
                                      device_register(&export->pwm_dev)
    dpm_sysfs_add() fails
    kfree(dev->p); dev->p =3D NULL  <-- export->pwm_dev orphaned
  goto err_device_add

device_add()'s error path does not unregister child devices, leaving
export->pwm_dev on dpm_list with a dangling knode_parent pointer into the
freed chip->dev.p.  Once chip->dev.p is NULL, pwmchip_sysfs_unexport()
cannot find it either, leaking export, chip, and the chip->owner module ref.

[ ... ]

> +err_device_add:
> +
> +	if (IS_ENABLED(CONFIG_PWM_PROVIDE_GPIO) && chip->ops->write_waveform)
> +		gpiochip_remove(&chip->gpio);
> +err_gpiochip_add:
> +
> +	pwmchip_unregister(chip);
> =20
>  	return ret;
>  }

[Severity: Medium]
Does this rollback leak chip->dev and chip->owner module references when a
GPIO line is requested via CONFIG_GPIO_SHARED or by a consumer?

Inside gpiochip_add_data(), gpiochip_setup_shared() calls
pwm_gpio_request() -> pwm_request_from_chip(), which takes module and
device references via try_module_get(chip->owner) and get_device(&chip->dev)
and expects pwm_gpio_free() -> pwm_put() to drop them.

In gpiochip_remove(), however, gdev->chip is cleared before
gpio_device_teardown_shared() runs:

drivers/gpio/gpiolib.c:gpiochip_remove() {
    ...
	rcu_assign_pointer(gdev->chip, NULL);
	synchronize_srcu(&gdev->srcu);
	gpio_device_teardown_shared(gdev);
    ...
}

Because gdev->chip is already NULL, gpiod_free_commit() skips calling
gc->free (pwm_gpio_free()), so pwm_put() never runs.  pwmchip_unregister()
then clears PWMF_REQUESTED and calls ops->free() without dropping the
device or module references.

This permanently leaks struct pwm_chip and pins the provider module.  The
same leak also affects pwmchip_remove() for CONFIG_GPIO_SHARED lines now
that they no longer deadlock during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228190659.8186=
52-1-sashal@kernel.org?part=3D2
