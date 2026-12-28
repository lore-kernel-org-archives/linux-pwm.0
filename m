Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460717;
	b=D4DERuJVYcxJtZuI4TOnr/DjSVSTXBUaDaU6mLJocZomgqVSQy+0jiWJh68UrlxpqLvR
	 OmKCQHXwRAql/L+KqQSx/qmxoNpUHO3XkHdLyneAUdxwEKMBb7Nu0wPz8md9+PbHHNBk5
	 9OF4iJ4aWoCRfeqo7olU/Q0XCTh6ics5NNAgmBN/guq4iuYMb3LMoraZ4hLLl540XI7Bh
	 AUkHI5Hf6f6bVGiDWPAEI0di02snpthl4um9+hQa63OVchSFLmooNbCybiVGqN/V2vLu7
	 kVFbnSyv8MhLI2ufqASI1jpBICZSeop4jL0LWka38n6k68E+rINi8CpkS9le+KFFcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460717;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c0LtPCejriB5PrFld5E5YlgnyYVA7jU/2XK9oGoU75w=;
	b=HsWFDaQlCPVG4eOIa3cC595NIBcFRHfo/e1hi0NaXRBuSGUsNFBHKJeKW0v4AOpvA9fY
	 tV/RGkioK5RrQ2iOONpwT+7yEWTWHKPD6jrPVn4yfB4CrYPxWBhWr7hmYTkDHrvRjGjtF
	 E/Bdzj4nwZMC2chYZqjNT+2+8upN4H1qXlTrbEo4HmOn8TA1CA8+pkk/jllLzeHmEl5yz
	 JHqXbfFt3SZI8osyXiIMkv32Cx5Jh2Q7zyt6/se9ZzURItZRHrEEZJcyc8bLE3F42Npaj
	 ujG09m/NQdP3Zm1JYeFTtyr3mapxPIZqW43nbBymsrcwRlDWILYr96vbsj77ClKw1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCthfNuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F3A606A31F;
	Mon, 28 Dec 2026 12:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCthfNuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D8B1F000D9;
	Mon, 28 Dec 2026 12:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798460716;
	bh=c0LtPCejriB5PrFld5E5YlgnyYVA7jU/2XK9oGoU75w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FCthfNuN0N85DcYCeU1BKdDk7ndTN8cUZrXGAYuS70QaqNQXDMU5PdZhiGT5Pmviz
	 d1QKmYrqyWZ8X2HCUiWka+BIEoKHE11SB2mXdJYWlzJ/BwnqXabql9FX6xPjeczqz3
	 7DsajwmnToZ6z1V7k73bdtd2GD390mRlZcJDDEg2edCrxGOEDJUqOgYCfucXVgVOUX
	 hOHtif7k3gMCMdHH/xYOW18TUn+NI8y3nbHCyEJ8KRKCG7TqfEp2dAHX06f+m6eIZz
	 uVyv/3jvn5gXpmtqcLeXtkwK0lChhPBdHG2qK0Yu66wEmMpZHthAHH2jjxwmF8LR5y
	 b6GIRS7iOkRcw==
Date: Mon, 28 Dec 2026 13:25:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>, Imran Shaik <imran.shaik@oss.qualcomm.com>, 
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: pwm: qcom: add Shikra PWM controller
Message-ID: <20261228-influential-amigurumi-galago-747047@quoll>
References: <20261116-pwm_qcom_shikra-v1-0-67ee4553adc5@oss.qualcomm.com>
 <20261116-pwm_qcom_shikra-v1-1-67ee4553adc5@oss.qualcomm.com>
 <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
 <a7508b06-ea31-415d-887a-b4320aee1c3e@oss.qualcomm.com>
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
In-Reply-To: <a7508b06-ea31-415d-887a-b4320aee1c3e@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 03:32:04PM +0530, Taniya Das wrote:
> 
> 
> On 11/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
> > On Mon, Nov 16, 2026 at 12:29:48PM +0530, Taniya Das wrote:
> >> +patternProperties:
> >> +  "^pwm@[0-9a-f]+$":
> >> +    type: object
> >> +    description: Per-frame PWM channel sub-node.
> > 
> > I don't get the need for the children. The the parent has pwm-cells, so
> > it should be enough.
> > 
> 
> The child nodes are intended to support a PWM hardware variant where
> each frame has its own independent clock input. This structure provides
> forward compatibility with that hardware configuration.

So far I see nothing stopping independent clock inputs to be listed as
clock inputs. We do not add binding constructs for devices which are not
supported. If you wanted the binding to be complete, then please post
that device bindings as well, so we get complete picture.

Best regards,
Krzysztof

