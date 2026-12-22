Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925670;
	b=SKrB3DhcStLjtEeEvhXcICDoGrjVsxrZTZaXeo3CA+0Le4e9Ij1TXx/ocDaCLox3mvdy
	 kfL8R9FxxUirfUEnDSVDBgGeXYotSN5ym6RHGtsQC61JAVAmNj6ZuhCqcKj5Xa9oNIZAO
	 HNOCLDSynIv/Q3O0wXWnpJ0mFsKsOWCEAe2kV9PNUb7J2YwKlqyXhDVJsUp/Y+ahpd8Id
	 ugNhxzUQvOOvTZrLxRifDoQQQC3KtsxpHHoHB26cJ9xftqlm3uzCoQNw9WaGxn6YvRvh8
	 yADeX/pnN7jRKT9nc8cPYh5RYuWLj0CR84mkOvw3DA/1eVTnSU2cuV81rG+Cj41GaZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925670;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6SWB5XN0Tc1ZKiWXEjVifNqTxutJk1rK+E37OJo4+is=;
	b=DWFDAj1uBrEwuNFkANGE59bl9eRNe+4L4NTv92qjLYZi06F3/cm7YVh7AYKNh17rtCGh
	 fkMde/QomcVkRjyHJDMu9PNO4b7YowyANWLXWZtQHtLyexEaDb+WWDkNSEGiTWF8JxuCs
	 +FiHAUp+eXtqDck7qGxBGc4rroBCNuTnYzALYk4ixqEPvfYrSC8uNxyjNNMSz4OPO96qn
	 4ek4okKUT+XPGrZVuNAmmjEimmbl74CfIIS2Ll7ayu6okfdaBBZMbWjTBosN0IArpH7pM
	 s/7loZjW7zoKvbjcFe2AkDdlLqCeObKntPpKMv8kgvqBy3K00cTNnjsIRwGLk9Zgqrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2dzhf3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ACC606A33B;
	Tue, 22 Dec 2026 07:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2dzhf3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DDB21F000D9;
	Tue, 22 Dec 2026 07:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797925669;
	bh=6SWB5XN0Tc1ZKiWXEjVifNqTxutJk1rK+E37OJo4+is=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d2dzhf3d4/genh1oXmF3LmPO4K11DSKP52VEn5eDaAw0AAFJ+v0+ZM1kHTUMkAn/p
	 Gf8MkVn8AH1q3dqFCXom9aSS8NKD9ftHV5tidyPDMbY/c+tqhrHPgGolDtqkJnnK6f
	 YRHlWpzrOIUMUbVhb4snf9Qu3lGRbEgyczsi06NbZfteuz63WKtZ/sJBSc8QwyzEEe
	 NRSEq6589g67okWzFSTqtod/2RLteYEEfBfhdYzWI1ZPkgjvfIlzBtXaVMHoZU2J+e
	 C0SF8h6hmD/uwTpjlqPqadtH0B82MZl9pFlB8iP36huK1WLCt+mMQoR0Wgy7QtiJ0p
	 VIYbdhFUcl8HA==
Date: Tue, 22 Dec 2026 08:47:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>, Imran Shaik <imran.shaik@oss.qualcomm.com>, 
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] arm64: defconfig: Enable the Qualcomm PWM driver
Message-ID: <20261222-classic-utopian-booby-3fba5c@quoll>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
 <20261221-pwm_qcom_shikra-v2-4-128cf98b2ad6@oss.qualcomm.com>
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
In-Reply-To: <20261221-pwm_qcom_shikra-v2-4-128cf98b2ad6@oss.qualcomm.com>

On Mon, Dec 21, 2026 at 11:34:14PM +0530, Taniya Das wrote:
> Enable the Qualcomm PWM driver as a module so Shikra boards can use

Qualcomm Shikra SoC

And which boards?

Why does this feedback have to be repeated for every second Qualcomm
defconfig patch?

Best regards,
Krzysztof

