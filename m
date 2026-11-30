Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052676;
	b=CMD9y0/pelcnqYDdNQCjVeUXyWi4fNEkIQYyoS4ZUtlvlXTg3CEvRaXV3hsVls/oKamk
	 mETnoiea1O4kID7p7Lv1mNh+w34eFP2zSCxh5jC7Hith/BM/S8VGA7cJQ9utZAUio26lK
	 Tkgf6ZLMlPvamSekF2OjI2CaSXM1nMvBzeRlMksuYF28xE9HdlBkxmFoSNxVcRKH4bLhB
	 uwI9eOOzao7c6cSgYIH/ju5OeLcW0aL9RoUD61VuAgciXb4UYpA4Ew8uPpBIVRPOTm0ff
	 jFNxdeA1ZqAKzHTLkyBbMjuoY9VQDjm4rUvgbwK1HV77UxwCoi+RpPiBM90YsZRVnzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052676;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6Ah2CLrtAbzhoK3Q3uI13IE1WZNATqVnEvT86XvnM0k=;
	b=QQMBjivU0teG2fhnvb7ISejLbHfV4LRQvpyWA5W7w7AjZpClAntocedRhOu/GLeKRXoD
	 bmZhfqO7IUTjozGJ2WcYWRRCtb7NFBC1lJc4SwZf5xCSgYJy97UkMnAAhTtj3wuvd68fc
	 WYPxiUzGiNibc3LP1bQc6F1dIRMF4qGjQUZwGBLBmiO7DBy0N5+6q0GovoqsVPWhnwvVU
	 ontQ24TAX4QxOy2Hg7f8DHnEVebGuedJS/XeL6WFR+Wm/0v9Dth64WTKzZUP+4exZ2r60
	 epe80DbJDXPzJjuHtcxWFOvN+buK0oudsqAZrh/r2uP7G0mhlr+8ED0TVihI/yPQbAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChsNMqB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD27F606A320
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 15:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChsNMqB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57C91F0089F;
	Mon, 30 Nov 2026 15:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052676;
	bh=6Ah2CLrtAbzhoK3Q3uI13IE1WZNATqVnEvT86XvnM0k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ChsNMqB+5qUVW/glaF6s9HE/psxvWlnhcytu1u46yjjDU9/ww/0CL9EJstpcnOvxf
	 EKWg9lX7XZMH3xwZDyqPaxA7uTLBQlHiJVxwSSFWfrVYQPG4oBndTSCeN7pLPFVZ6E
	 GfR5SZ8psgkdeQ6yH3nJ3DIAkcxfXpZrcsL7xae9jiv27kCoPY16Y1AFJIgQHscd6b
	 CTDI/KSAtS32RbVk26AyS21ILIYTWw/u7xFdFhlzZNQfZtmVogCm3IDKujxEd66FmO
	 +aK/aLPPTbM5MsgAs4Cq/ULI23DEX3DNrRkxvsbtJ1d5f/cpSbRZuiiHkN8vvxAXD3
	 MXtTf52clXBNg==
Message-ID: <9885fb7d-4a4d-4774-9d14-a3a1f518f495@kernel.org>
Date: Mon, 30 Nov 2026 16:31:14 +0100
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] pwm: img: remove redundant
 pm_runtime_dont_use_autosuspend() call
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org
References: <20261130-pwm-dont-use-autosuspend-removal-v1-1-aea536a0a3f5@kernel.org>
 <aw2VjdPbyrQjlt2z@monoceros>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <aw2VjdPbyrQjlt2z@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 30-Nov-26 16:27, Uwe Kleine-König wrote:
> Hello Joshua,
> 
> On Mon, Nov 30, 2026 at 02:49:44PM +0100, Joshua Crofts wrote:
>> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
>> driver core is now responsible for undoing any pm_runtime_use_autosuspend()
>> calls on driver exit.
>> 
>> Remove the redundant function call.
>> 
>> Signed-off-by: Joshua Crofts <crofts@kernel.org>
>> ---
>>  drivers/pwm/pwm-img.c | 1 -
>>  1 file changed, 1 deletion(-)
>> 
>> diff --git a/drivers/pwm/pwm-img.c b/drivers/pwm/pwm-img.c
>> index 91e0b19f0c08..34e6d68b1d0d 100644
>> --- a/drivers/pwm/pwm-img.c
>> +++ b/drivers/pwm/pwm-img.c
>> @@ -330,7 +330,6 @@ static int img_pwm_probe(struct platform_device *pdev)
>>  		img_pwm_runtime_suspend(&pdev->dev);
>>  err_pm_disable:
>>  	pm_runtime_disable(&pdev->dev);
>> -	pm_runtime_dont_use_autosuspend(&pdev->dev);
>>  	return ret;
>>  }
> 
> Looks fine. I line-wrapped the commit log, did $Subject ~= s/r/R/ and
> applied to
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-next
> 
> Thanks for following up on my note,
> Uwe

Thanks, I never know when to wrap commit title references in commit messages or not.

-- 
Kind regards,
Joshua Crofts
