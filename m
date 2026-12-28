Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470698;
	b=yqTGPSZLpUr5Xj6GO4aGQN/V0QZr0lfFDoK3qe2lvKnsyTrRnOYD8VgL6VZU9tLQJWBI
	 QZajXUTK2hfkXUX7chVOWjSDKl1Xfkx4TuAGzeUA2ydttKmG7Vmcl3vT2SelXxLlFSBzq
	 aSU5h/fKWT853PMuTErwHWpMGMYADPftVTdpyVwO0xZYmXngOkoigCSMHATgVqiln04OZ
	 b1gTTdJzJHcMmhpTfPK5kDGluyjHJX2UC6EMFobgpFwrvoPvtGW6/9sr4XFCN4JZuXkUP
	 lo2nqT3tFrcArxAvgNiOhdyEvMFMSa1Nf8mcv/wjL2rU+lbWfAgano1P5bzQE2klyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470698;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=t2gt4TY1E8/oZM4vJcK2UFuXP5DpLu7NgePhDFQ6dsI=;
	b=ynSIYE5AHU9JDVQy06T0KtBmKzlrLtX+m3JZo8uPkmNeZauqKg4qNEnC85BLZjHWC609
	 7ec6vcNpLpoZjvyteO/jJ3kLmNfe2IFg12kfCr/2ifJ4IaKDAQJdVmD6aGwR+FbyVaWXI
	 nWFmBNVwFrK51D+DG/Hcq1tXx0dpxy79WAQ/QUPVjzez2Kwkwp13CjDwQPuU1TagmdFwe
	 fIgow5+8ppGRDOuiGpV12ZRiJPZQx6hheyX2GnEFB5ulOLK7MIXOJKIonZOEXMO8R+vG6
	 JmOX+tKJO/1zdYZdYDS7zRUwOs3hKDL2Z3mBet74xZgj5Hv8tCHFBbV1JIfTANxVMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="tQT/5mPe";
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC24606A698
	for <linux-pwm@vger.kernel.org>; Mon, 28 Dec 2026 15:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC24606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=tQT/5mPe
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261228151136euoutp011a1441de276dd4c92c855312d5873d79~1c5G_eF8v0419804198euoutp01K
	for <linux-pwm@vger.kernel.org>; Mon, 28 Dec 2026 15:11:36 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261228151136euoutp011a1441de276dd4c92c855312d5873d79~1c5G_eF8v0419804198euoutp01K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798470696;
	bh=t2gt4TY1E8/oZM4vJcK2UFuXP5DpLu7NgePhDFQ6dsI=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=tQT/5mPeeU4rzXbg/dttKTHAxGHfDBtH3+nHufhIEyUpTkWA6bzEp3QRFxCE+kSTu
	 HAha6Z2AHA8p8XArPVfsa5/EWF3rnXd2Br4F1FJpOIyKChVsvkdkmvexTU9MgiXsMN
	 zC1g3cB3zRD1i0Ffph3ivTFDo/2DcNO5xX3+y5Fc=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261228151135eucas1p232bba7a38a63b65bee3d5efe15452452~1c5GufRsS2231322313eucas1p2T;
	Mon, 28 Dec 2026 15:11:35 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261228151135eusmtip25d0c72cbc4d71d15bca341a2c1e52ba8~1c5GdJE8H1077910779eusmtip2E;
	Mon, 28 Dec 2026 15:11:35 +0000 (GMT)
Message-ID: <3d1a3d6b-0e16-45b6-81e1-b92a38a9b4ec@samsung.com>
Date: Mon, 28 Dec 2026 16:11:35 +0100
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
Subject: Re: [PATCH v5] pwm: Don't read the chip after dropping the
 reference in __pwm_put()
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	shyckless@gmail.com
Cc: linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, Miguel Ojeda
	<ojeda@kernel.org>, rust-for-linux@vger.kernel.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <azGhf8TPpW4fqlHb@monoceros>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261228151135eucas1p232bba7a38a63b65bee3d5efe15452452
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261227234315eucas1p21c5dd284d357cae1442347451a116fe4
X-EPHeader: CA
X-CMS-RootMailID: 20261227234315eucas1p21c5dd284d357cae1442347451a116fe4
References: <20261225-pwm-v5-1-6d77a02b349e@gmail.com>
	<CGME20261227234315eucas1p21c5dd284d357cae1442347451a116fe4@eucas1p2.samsung.com>
	<azGhf8TPpW4fqlHb@monoceros>



On 12/28/26 00:43, Uwe Kleine-König wrote:
> Hello,
> 
> On Fri, Dec 25, 2026 at 03:25:00PM +0000, Suyuan Wang via B4 Relay wrote:
>> From: Suyuan Wang <stevewong@hust.edu.cn>
>>
>> __pwm_put() drops the chip reference the consumer took and then reads the
>> chip to drop the module reference:
>>
>> 	put_device(&chip->dev);
>> 	module_put(chip->owner);
>>
>> If that put_device() drops the last reference, the chip is freed and
>> module_put() reads freed memory.
>>
>> Usually it is not the last reference. An open /dev/pwmchipX keeps the
>> chip device alive, and a consumer that is linked to the provider with a
>> managed device link is unbound before the provider puts the chip.
>>
>> It can be the last one when the provider's probe fails after
>> devm_pwmchip_add(). A consumer can get the PWM while the provider is
>> still probing, for example through a pwm_lookup table; the device link
>> is then created in the consumer-probe state. When the provider's probe
>> fails, devres removes the chip and drops the provider's reference, but
>> the device link only becomes dormant and the consumer stays bound. When
>> the consumer is unbound later, its pwm_put() drops the last reference.
>>
>> With a test driver that forces this order, KASAN reports:
>>
>>   BUG: KASAN: slab-use-after-free in __pwm_put+0x21c/0x260
>>   Read of size 8 at addr ff11000004b85530 by task swapper/0/1
>>    __pwm_put+0x21c/0x260
>>    devm_pwm_release+0x23/0x40
>>
>> Read chip->owner before put_device() and drop the module reference
>> afterwards. The module reference has to be dropped last: Rust PWM
>> drivers set chip->dev.release to a callback in the provider module, so
>> the module must stay loaded until put_device() has returned.
>>
>> Found with a static analysis tool and checked by hand.
>>
>> Fixes: 4c56b1434b81 ("pwm: Add a struct device to struct pwm_chip")
>> Cc: stable@vger.kernel.org
>> Reported-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
>> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
>> ---
>> +	/*
>> +	 * This is used only once, but it must be read before chip->dev is
>> +	 * passed to put_device() as that might free chip.
>> +	 */
>> +	struct module *owner = chip->owner;
>>  
>>  	/*
>>  	 * Trigger a warning if a consumer called pwm_put() twice.
>> @@ -2038,7 +2043,13 @@ static void __pwm_put(struct pwm_device *pwm)
>>  
>>  	put_device(&chip->dev);
>>  
>> -	module_put(chip->owner);
>> +	/*
>> +	 * module_put() must be done after put_device() because
>> +	 * rust/kernel/pwm.rs sets chip->dev.release to a callback in the
>> +	 * provider module, so the module could go away before the release
>> +	 * callback runs.
>> +	 */
> 
> @Michal: Is this accurate? I wonder: If put_device() drops a reference
> that isn't the last (and thus the release callback is supposed to run
> later), can it happen that module_put() drops the last reference and
> thus the registered release callback points to potentially freed memory?
> 
> This concern is orthogonal to the fix in the patch under discussion, so
> I'm applying it to pwm/fixes anyhow.
> 
> Best regards
> Uwe
> 
>> +	module_put(owner);
>>  }

Yeah the comment is accurate.

The release callback lives in the driver module. Normally it runs before
the module is unloaded. With CONFIG_DEBUG_KOBJECT_RELEASE it can run
after, and that crashes. I reproduced this with a minimal Rust PWM
module, insmod + rmmod.

I can send a patch for that when I get back to work around 6th January


Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>
