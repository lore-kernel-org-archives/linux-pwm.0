Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850028;
	b=ZvFgLkRcBvw++OsCS/b+YoYIQexYwQSYBGMnCDPTKAA7XdNKMMQU+ph53VG6xfNjDoPq
	 Wh/4x6t3+PbrDbXqiyrjvoIg/zuYZvk/XgYZQuKbxOk+u8Meze1SBwFepFKdwcgfxNT9W
	 tSosQ9syA3GsrfS+ZdSjafcj7fcI5QXErSaNrnzOkjQwJNKGMfnSSQwTIpqPTtN41+Ats
	 e/r2ADiY/VcHYzk+yjc9+rtpEYOcFtP95TbuTlGxtrtJXm7Audx22COqU9TDBsceLcmZC
	 lAU//pHB/r48eq3EVWg7r279Udjd4mWrqkTdfd8sdFfPHlmB4twY0NzEkV1ERyvIZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850028;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lVKUk1h7VJsGcLkqy6j6h7oFCMnbT6SgK3TF6gOAWJw=;
	b=UANmTKhWnQI5QwmhsfLCS4Txu4HeGoB7dG6YbhPUuNYZmIUUItlpxLBXjwMGvdV9/Kdr
	 JaKVfyvShm4bk6prPGI/QumK7SBzZhjmOWYnkIMI5BeL++hyI0YUdJBPK5amgCfiEih65
	 pqfZyvXF2Znl00cp7sjcE1A97/yjeAIT6oIH0i1sMts2IISsVIN1WPFw/4mnmsShRts+s
	 oR3EaAEtWWublqSdZZk8zECqC5APGlj8S4CMYPKV+Mef5ZploaoCjUXccwwuKvD8gt5D9
	 m4L/XTU/Y9fOxMij/xItKMh6aR+E0G+Pe6EzAXuQP3gkH7YSMSZCiM92V9SsfdYpsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIrfISou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF615606A334;
	Mon, 21 Dec 2026 10:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIrfISou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7851F000DD;
	Mon, 21 Dec 2026 10:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850028;
	bh=lVKUk1h7VJsGcLkqy6j6h7oFCMnbT6SgK3TF6gOAWJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YIrfISouJjfqA380HihLcEcaWwjQqdK/a5gN6QdRBA+Vz4BahCvXMZ0Y1Y1y9xbNp
	 ImE0bK5gEBfhu4T/LBZCrWYRF+iojvnw9LeQyKbQB+/EPXt5dPEF20erOlyOAeAh90
	 JMnAETpwiTbCAja3PPMM7zgISNJVOfB+S/H2RFTcOx2eXY/WZL362dFxU1fbxf3pIN
	 vElDFcV8JAEBRo+7LrkkuIGZ65D7XNUzsy1R6+4wNbxROKuD1cYa9//TRPA8/BTGRT
	 L/ekeQ+aEq0MfZEEQ5M7HjUOu5H7rmTcQnE9fFhuzk6c/o71Og0qRiv5ML4Fmmx9F7
	 167Am2niXT1eQ==
Date: Mon, 21 Dec 2026 11:47:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: linux-pwm@vger.kernel.org, 
	George Moussalem <george.moussalem@outlook.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 2/2] pwm: ipq: Add support for IPQ9650
Message-ID: <20261221-calm-brass-stoat-03b1bd@quoll>
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
 <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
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
In-Reply-To: <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>


On Thu, 10 Dec 2026 10:13:59 +0530, Kathiravan Thirumoorthy wrote:
> IPQ9650 has six PWM channels instead of four. Introduce the device
> data and identify the number of channels based on that.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---
>  drivers/pwm/Kconfig   |  2 +-
>  drivers/pwm/pwm-ipq.c | 27 +++++++++++++++++++++++----
>  2 files changed, 24 insertions(+), 5 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




