Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221061;
	b=MKNEDW93AHNVzD3bHslkxz8W03sF4a0fu8F8KkRHbefs9iN9geMPJ6hH7rObIhFu2rnz
	 tuIq9MRh7IfzdvbZ9KJWdlt7wlVoGNZ52bmlgQwS99QgNJs7Qaxe1PRWsTVmQmfl52GvW
	 n4ljvl9an7DyM7BSQiS0tUBqivAhoYqKMRWip1i4QaeGcoo+5QEXt2tJ5i1X05jic8Jqc
	 Ih1ok4NiC307pAh9ZXlbGFkEePns5zP2SSK3OV1weLp9YCPJHPasqYdR05HBQCjQs9kJx
	 moYAEWWFTncNQ/2+BHCXcuCzpnvPJoYSitKK4XkjNtijgfm4HhFVLQJGPC0zF+fY7Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221061;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kOMWnoo3qmKPgs7S/vELBrUQEy5ht82xQAUEco0h90o=;
	b=NZGggM77TUCVa1+kxGdUmi2byUEqlH92TygIw/HRWjZUUU8rDX8pMW+x0dkfhg1LCVJn
	 NfYYNYmy311a5B8QZJNrPC/d1zFM19ocdMBF+igoRCuFBC42uDN/TZm7Iql06hdu2Utqj
	 7mCJoHiVBN/t+Wo+R4MOOuXGMrkr6Vi8UpoqQOVRACXpKLKXXfmUasfA02ez57I8KoKpW
	 LBIS/i4mRKrlL5O9kAmWZrj0R2VJ6AJKL8dadI8P04gdTOwreFu8Zm+oeQ5hrdan9wzEl
	 dCesmeNhDXapA2o9F7134QBZn6ErDSGzY0JhO2l05FiZC71AxAhanOxEls8YR3p0PEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L7i3zR/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DB7606A31A;
	Fri, 25 Dec 2026 17:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7i3zR/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627E11F000DA;
	Fri, 25 Dec 2026 17:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221061;
	bh=kOMWnoo3qmKPgs7S/vELBrUQEy5ht82xQAUEco0h90o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L7i3zR/h9uNbJfepD5W6X9u1jxNY1Zw0G0ZojNmGygBcOfUo3W3K3psSXcmD4G3cT
	 XP2kIHrC06YxAA211FlZU9W7VaneDSg3LyjAybwVTF2X3gZJXULq+lshE/IB6FwzHR
	 5UCNlplYUddp2u2dfRVx32ezw8rPwWprJxJFuqlsltqTecBnIbeIEfzBEFOt2hBZlE
	 VrUVlUWXcOdevlrfN5KsrpdeAAT1OzPUIZ/EC7agy34n19y6ObJ1LN4i0DE1h3S+Jq
	 GNQmA2RFETZz6iYJictSzCbRrG2juPjm/ia7Btjul9hycnulyFuk+5hh4NGQYTNQun
	 YIINL+U44rfrQ==
Date: Fri, 25 Dec 2026 18:50:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: dongxuyang@eswincomputing.com
Cc: ukleinek@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, ben-linux@fluff.org, p.zabel@pengutronix.de, 
	linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ben.dooks@codethink.co.uk, ningyu@eswincomputing.com, linmin@eswincomputing.com, 
	xuxiang@eswincomputing.com, wangguosheng@eswincomputing.com, pinkesh.vaghela@einfochips.com
Subject: Re: [PATCH v15 3/8] dt-bindings: pwm: dwc: Rename snps,pwm-number to
 npwm
Message-ID: <20261225-smart-shaggy-otter-611cea@quoll>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
 <20261225094310.335-1-dongxuyang@eswincomputing.com>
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
In-Reply-To: <20261225094310.335-1-dongxuyang@eswincomputing.com>

On Fri, Dec 25, 2026 at 05:43:10PM +0800, dongxuyang@eswincomputing.com wrote:
> From: Xuyang Dong <dongxuyang@eswincomputing.com>
> 
> The number of PWM channels provided by a controller is a generic
> property, so use the generic name npwm (which also matches the name

That's poor explanation. If it is generic, provide a proof, so this has
to be common schema and you need multiple users.

OTOH, this is not even needed as should be expressed by compatible.

Best regards,
Krzysztof

