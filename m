Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925483;
	b=gStXuBzAibYOGTBC+lLQLPUA13ANmoeOZ4bUWKq4y2k5fwsMtIXnwk9PCyzi/b+4Cppj
	 PXXyUyR2layUO6t6M0BE8OIa+QR411sKBdFGNWRISJsGt0ybVuQxz+BvBuzjWaHxkONLN
	 qzAjX3U1bgMhCfOdT0FjeNdsFjOZzoUDelPoRkCfU6/KE4NBSkemzUg2Xp0k0jBvomDmo
	 IVMrWFrwaCjXmTYYAeqwmyRfSVVBQYxvmj2Ex7m83m4XQwGMPqLa31t72+QCwrmOx4yLb
	 Db7YQjqCqXtsbYl3pTKaLlb3fIuq4Anjkn+8UP5DyQB/qpuJqBspk7mxj3alpM3LbbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925483;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jlwKogzsu04oOuGtVFEP1l2ouwnr45u940INQ6VMAig=;
	b=SnTGtse9S8ojHiWhUaoSJofca4i0oY+0TU7hV2HYMUjP26hP3pKL+VolIMrFLLqovwSI
	 i5sK0dboEI51wfuXlY+LdvRD4buw3X0o0V4rl7oWOtG1wKCs1DgX4+GvP+HbJx3dxDeH/
	 XHtD6nHiYyjw1IDnI7urLaHppNN1tD1f2EMPrb6OczkO7TpshXI+5oYhOcIs8x3OVkDth
	 Ph/ZIOmE9tNKrocHDSpyZE0dWL3qWTLn43OC0s9Mi6E6wjLcDp/VlPJTGriDr6FkufWEs
	 JrhOurPfgpTARbwXeFasCiBYfQYNBSKu1VcfN5yXgBRByLi7iCRoMgNg9lmZabYUUMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GIDVqB/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF31F606A333;
	Tue, 22 Dec 2026 07:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIDVqB/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1EC1F000D9;
	Tue, 22 Dec 2026 07:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797925482;
	bh=jlwKogzsu04oOuGtVFEP1l2ouwnr45u940INQ6VMAig=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GIDVqB/qqc3CF5xVWV7cSkT2IN7bmlrfkbor5aTHp4W31bXUTbf5AioZM1JHXyCij
	 z9vGISNd1DP4FoB2d9g5RwLpf0HzIg/aWDRQrCFLuS+xSuKWiJeyJClA12juFpTLQx
	 M6UCfnOrHUgJArlrrcwau6Dd3wbXS2vRTaLCnerYlSB+nTjsHqDmc/DCrWiVLm3Ldq
	 iXI9Vu7viRPHlM7T7hq8s57aASYopZq0P1aQ/B5oWgC5dF6+0ui35W4phTqRYnBK5B
	 Ut60b8xBfUxAfB4HvJo6sJe+Jpl36Zfoim8BEBzF9WmKxF9Q3IpN3laMhXkBqG6i3P
	 ea8dd/EhQXXHg==
Date: Tue, 22 Dec 2026 08:44:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>, Imran Shaik <imran.shaik@oss.qualcomm.com>, 
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: pwm: Add Qualcomm Shikra PWM
 controller
Message-ID: <20261222-sloppy-strict-booby-a2a07a@quoll>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
 <20261221-pwm_qcom_shikra-v2-1-128cf98b2ad6@oss.qualcomm.com>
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
In-Reply-To: <20261221-pwm_qcom_shikra-v2-1-128cf98b2ad6@oss.qualcomm.com>

On Mon, Dec 21, 2026 at 11:34:11PM +0530, Taniya Das wrote:
> +examples:
> +  - |
> +    #include <dt-bindings/clock/qcom,shikra-gcc.h>
> +
> +    / {
> +        #address-cells = <2>;
> +        #size-cells = <2>;

This will fail, drop the node.

Best regards,
Krzysztof

