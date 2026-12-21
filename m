Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856903;
	b=ZMIH/Y1gIXbeJwxvbZrKlWunhwhFlBCoDe6R5IMQxaXA5qB6HJpLPQBI9DX7B4z85Asc
	 Mqz7GKmYTDkG6DpQv0b2Y75D6x7T/OTxNgVUc35Hf3GyfwHIhORNZshtS5rlIqyOxW1kH
	 H9ytwlLaFcpx5q4NoDEJpnjins0C+FQiapsAwFQq/vSFg2bwvPJ2ASV7dxl7q215qt6Ap
	 ny85We6rr2CDua9C8uCzXOt+dru+FYSQQQxQDWsR5FycWDf8yzrmRwGlVIrKjdp5/zfPE
	 adPVqgGbgTR7lZf/hDMUJJelPiBnaQbhyJMdyI2rXvKBr33HdvLLGBC/arcuuqYQzDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856903;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=aQAfMgv6mreWw1liQHwW6PgzFsTc/UGQFVTqzX+AJSU=;
	b=4JzVnQ5rvEiz9LPA8tcneyqula2+TFs3clTNxlUFyOjB10babDrJk6jnliuAPbImTolu
	 Wj5RpNIEXJ9QqqrFD63V5WcV99bHf8wPmXTKX1KnT1U7IU0Zo/xGRsFwVzUR/ziY32qur
	 EcqixXLcgFKVBTakL5vleQKRrAwvKy9h1PQPBJi9cS+P9WWX/RXT8DFuggCt8hl0iWH4v
	 sTjDwVKtLkqUf2cIZVCHMHS4sl0oWivo2VsWdz0NBR6YGBY1I0dnSoLB5wvAVE41cz8cV
	 PlLnlyb1iyUZXq8d9TlMqb2HMDRe8H4Zwku0PBPuwfpUK930avvDC42CVuOmknYkoXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=gxXd23mQ;
	arc=none smtp.remote-ip=156.224.82.184
Received: from mail-m82184.xmail.ntesmail.com (mail-m82184.xmail.ntesmail.com [156.224.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4CC606A31A;
	Mon, 21 Dec 2026 12:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=gxXd23mQ
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b2f5ee8;
	Mon, 21 Dec 2026 20:41:28 +0800 (GMT+08:00)
Message-ID: <57486e89-4035-4b5d-b328-5652e2574455@rock-chips.com>
Date: Mon, 21 Dec 2026 20:41:28 +0800
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 4/5] counter: Add rockchip-pwm-capture driver
To: sashiko-reviews@lists.linux.dev, William Breathitt Gray <wbg@kernel.org>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-5-damon.ding@rock-chips.com>
 <sashiko-outbox-281362@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-281362@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2989f06f103a8kunm1eb8ebec2180ea
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTB0fVk0ZTEgaTxpLGkxIQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=gxXd23mQ7ojpzVWdEkZVVkOZ2A0ymrFpr0VXpBLsU1lYzXvG1K7VafHWCeqQabQnvqf39L4bVCeq8gKJfE9Xq4xedhwK+ZlCg/G0IWF/54OQibX7qtljom03Ahk/TzVcW4qLSy/vTo9CoHw6jnscCix5pUwfkEY4aAYhNAR8LCU=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=aQAfMgv6mreWw1liQHwW6PgzFsTc/UGQFVTqzX+AJSU=;
	h=date:mime-version:subject:message-id:from;

Hi William,

On 12/21/2026 5:45 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] counter: rockchip-pwm-capture: leak counter ref on close
>    during remove()
> - [Medium] counter: rockchip-pwm-capture: rkpwmc_events_configure()
>    remove/resume races
> --
> 
> commit d0f60d1010db0093121b5a4a36b84a3a9b3bd42c
> Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> 
> counter: Add rockchip-pwm-capture driver
> 
> This commit adds a Generic Counter driver for the PWM capture function
> of Rockchip PWMv4 controllers, exposing high and low polarity cycle
> counts and capture events via the parent MFD device's shared regmap,
> clocks, and interrupt.
> 
>> diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/rockchip-pwm-capture.c
>> new file mode 100644
>> index 0000000000000..a63f5d544a14f
>> --- /dev/null
>> +++ b/drivers/counter/rockchip-pwm-capture.c
> 
> [ ... ]
> 
>> +static int rkpwmc_events_configure(struct counter_device *counter)
>> +{
>> +	struct rockchip_pwm_capture *pc = counter_priv(counter);
>> +	struct counter_event_node *event_node;
>> +	u32 int_en = PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false);
>> +	bool requested = false;
>> +
>> +	if (READ_ONCE(pc->removing))
>> +		return -ENODEV;
> 
> [Severity: Medium]
> Can returning -ENODEV here leak the counter->dev reference?
> 
> During rockchip_pwm_capture_remove(), pc->removing is set before sleeping
> in synchronize_irq() and devm_free_irq(), while counter->ops remains
> non-NULL until counter_unregister() runs.  If userspace closes
> /dev/counterX during that window, counter_chrdev_release() calls
> counter_disable_events() -> rkpwmc_events_configure() and skips
> put_device() on error:
> 
> drivers/counter/counter-chrdev.c:counter_chrdev_release() {
> 	...
> 	ret = counter_disable_events(counter);
> 	if (ret < 0) {
> 		mutex_unlock(&counter->ops_exist_lock);
> 		return ret;
> 	}
> 
> out_unlock:
> 	mutex_unlock(&counter->ops_exist_lock);
> 
> 	put_device(&counter->dev);
> 	...
> }

This looks like a bug in the counter core rather than in the driver.
counter_chrdev_open() takes a reference with get_device(), and
counter_chrdev_release() drops it in the !counter->ops path, but
returns early without put_device() when counter_disable_events()
fails.

Would it be acceptable to include a small fix for
counter_chrdev_release() in this series (as a separate counter
patch)?

-	ret = counter_disable_events(counter);
-	if (ret < 0) {
-		mutex_unlock(&counter->ops_exist_lock);
-		return ret;
-	}
+	ret = counter_disable_events(counter);

  out_unlock:

> 
> Because VFS ignores the return value of release(), put_device() is never
> called for that file descriptor, permanently leaking the counter_device
> and its associated resources.  Returning 0 when counter->events_list is
> empty, or unregistering the counter before hardware teardown, avoids
> triggering this leak.
> 
> [ ... ]
> 
>> +static void rockchip_pwm_capture_remove(struct platform_device *pdev)
>> +{
>> +	struct rockchip_pwm_capture *pc = platform_get_drvdata(pdev);
>> +	struct rockchip_pwm_v4 *v4 = pc->v4;
>> +	bool was_enabled = false;
>> +
>> +	mutex_lock(&pc->lock);
>> +
>> +	pc->removing = true;
>> +
>> +	if (rkpwmc_hw_is_enabled(pc, &was_enabled))
>> +		dev_warn(&pdev->dev, "failed to read enable state\n");
>> +
>> +	/* Deassert the shared interrupt line before freeing the IRQ. */
>> +	regmap_write(v4->map, PWMV4_REG_INT_EN,
>> +		     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
>> +
>> +	rkpwmc_hw_disable(pc);
>> +
>> +	mutex_unlock(&pc->lock);
>> +
>> +	devm_free_irq(&pdev->dev, v4->irq, pc);
>> +	counter_unregister(pc->counter);
>> +
>> +	if (was_enabled)
>> +		rkpwmc_hw_put_clocks(pc);
>> +}
> 
> [Severity: Medium]
> Can a concurrent rkpwmc_events_configure() race with
> rockchip_pwm_capture_remove() and leave capture interrupts unmasked in
> PWMV4_REG_INT_EN?
> 
> CPU0                              CPU1
> COUNTER_ENABLE_EVENTS_IOCTL
>    rkpwmc_events_configure()
>      READ_ONCE(pc->removing) == 0
>                                    rockchip_pwm_capture_remove()
>                                      pc->removing = true
>                                      mask PWMV4_REG_INT_EN
>                                      rkpwmc_hw_disable(pc)
>                                      devm_free_irq(...)
>                                      counter_unregister(...)
>                                        [waits on ops_exist_lock]
>      WRITE_ONCE(pc->int_en, ...)
>      regmap_write(...,
>        PWMV4_REG_INT_EN, int_en)   <-- re-enables capture IRQs
> 
> Because rkpwmc_events_configure() runs under counter->events_list_lock
> without holding pc->lock (and pc->removing = true is an unmarked store),
> it can pass the pc->removing check before remove() sets it and then
> re-enable capture interrupts after remove() masks them and frees the
> shared IRQ.  Once counter_unregister() clears counter->ops,
> counter_chrdev_release() skips counter_disable_events(), leaving
> PWMV4_REG_INT_EN unmasked permanently.
> 
> Similarly, rkpwmc_resume() restores PWMV4_REG_INT_EN from
> READ_ONCE(pc->int_en) without sharing a spinlock with
> rkpwmc_events_configure(), so a concurrent close via delayed_fput_work
> can race with resume and have a stale enabled mask written back.
> 
> Calling counter_unregister() first in rockchip_pwm_capture_remove()
> drains active counter callbacks and removes the need for pc->removing,
> and a spinlock shared between rkpwmc_events_configure() and
> rkpwmc_resume() would serialize updates to pc->int_en and
> PWMV4_REG_INT_EN.
> 

Agreed. I will add a spinlock in v11.

Best regards,
Damon

