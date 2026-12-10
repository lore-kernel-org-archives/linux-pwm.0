Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892245;
	b=aRZOPvTx2wsrVbL3f9jVpvIhGvLJUaG3leABIewtaZBjqUg1gsE4+isObGP1cLEcKZf3
	 i5dPxVqxCWWRWAMbawTP5580blTqDhgvLITgM+xGE1dj3wQw/uJMA+HJP2dsgZ7Xzlgur
	 uPJxHlNYaHnX4gdjByrX9m3k8vtWPwOgRv3hi3yDYd3hvZSJC3WbDsk3ltJWIFGfJToWm
	 ScXzGX4bVyOnX8Qs55WTq/QxIQbQJhPmQdLlwXA6+5E5eAjA3zLECyzWq77ENX1Dszsjx
	 VgTFlxiZQNqGjVhSC665UvmAzLIZMihzI8F7ONBgo4szLdK1ffQJBhrVnF6BOlRe7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892245;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4LV2GBZu70zTbc1jiMCWbhNVln7nhY4PsMEQZi3HCwE=;
	b=EoBeJ5qttQqpm4DQZPGi2q4az5prYny9dhSe7ouXtda0bIHOQ53b2Px1wBzTd+CrX4qO
	 2OCF6dQDKcChgUFLDavWrNWA2qcgCk4koTKIHWQT39B7siV2ITYSHK5D+df/k/EboCFhR
	 56mqF0e/oJyW6SBsVRCDabIIZ4kI5v2QcBXhfsMPVo7+OSglK6ZGqyDeFVAKmg+06+2Hc
	 cul20aT1EeN0Q4Xsy5s1EDpYI2NfOgjeoU7jKG2OeBLVBv8jYL4BQybIIaWYRMkMoNswB
	 vkDAwvIJNoqpajKwf3j2669Ss8yUd36I9WmdZu4bGDOp2zrZpeL3NflBAzXrxHTSxJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB1PDaHK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06B7606A31D;
	Thu, 10 Dec 2026 08:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB1PDaHK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972E61F0092B;
	Thu, 10 Dec 2026 08:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892245;
	bh=4LV2GBZu70zTbc1jiMCWbhNVln7nhY4PsMEQZi3HCwE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RB1PDaHKncPxxB5Y/Ene4+tLHxgbGxUWtj6k7+dzFXk9+13apBlEREv8qBo/TJrRr
	 4pBoNUtF4wKHmXUl5NVGDy/5Ebldwbjmn1EvMEGd3JRjjmOhglyj58WFj63X4mGjro
	 THTvwfLbilz17tYk70fHTqNzqViaq0ns+KTLCPsr6TrDTKl/c5ESIttbUhwM7JKXG+
	 awSxxMyRYGolnefs/PGR3c9SkyCeFQLk5SmFhaaiYCN1Kcqi6q9WuclQ5zWYPIsyxM
	 1N8+sWq39MSPvqsO1UT3r2rRz54ml0DU9e787Jckr1zQYI2i6Bg/yKVRQYf+rWsvdm
	 DZMGf+Hv0wEVA==
Date: Thu, 10 Dec 2026 09:44:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, lei.dong@airoha.com, 
	Linqi.zhang@airoha.com, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-pwm@vger.kernel.org, mfd@lists.linux.dev, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH v2 1/3] dt-bindings: mfd: airoha: add #pwm-cells to
 AN7589 gpio-sysctl
Message-ID: <20261210-artificial-hyrax-of-merriment-cfaae6@quoll>
References: <20261204193857.3801624-1-john@phrozen.org>
 <20261204193857.3801624-2-john@phrozen.org>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204193857.3801624-2-john@phrozen.org>

On Fri, Dec 04, 2026 at 08:38:55PM +0100, John Crispin wrote:
> The AN7589 PWM controller sits in the GPIO system controller. It has
> no resources of its own, so it gets no child node. The system
> controller node is the PWM provider.
> 
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> Changes in v2:
> - None.
> 
>  .../devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml  | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

