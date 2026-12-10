Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878260;
	b=gjnQQh1w3QVciCFDiSuHLBxf+N3vvaw1c9cwuV2y0h1dAh0sRUqVjioSeOsJW9SznNEx
	 z8OjDgl3c81/8ISjy6mYf7Gm79NaIMFt2ruSaw8EQr4sRiE69XYslCf55CHKnDKFB9lEz
	 sfxq61OG90QHDFCyL0+/IfnRdfFzCVBk90TZtYONCp7TAd2Iw6SOr9TmaFJZibmWAxnGZ
	 FEPifMpei5lvxECy/78a9GUoQujbV6aJ7mBE8e3F5p31/H4E6qJOHcrBjzRTAxTejmUeM
	 LZQRzb/00wZ8rSbA68cR2hB96NLT7Adzh6mhxRu/YjkaTT03WeU/xG16NdQeHWNj+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DdO6fzF8C0z9ImIhYPiFQwMlvZ6Nzp/lBiqnVFY8Z1w=;
	b=DXd/WUirUcPmXm3d58W9phW9udN244D2rH7eRuFqAE7GJFhL9TY+GxoTDd8IBRq1sEHo
	 NbAsnM6/MoWcRKhElwdCPEPmcoeFRnMCMPLQaVRvbBaRsS0dwjNx8DsEGQ9BEO2rj9SFH
	 j0EE2o8ByrvcpDE4SOqcnNNmH3guJ9pM6zULKPvxgu5Q6gnrMRkObO1DOH5JRJNNCe93R
	 cG9UAHGO6liSHvN1zYOo79kVu6BCVJxH0PsHdTVvoEeboGrTy7wAYLT4OZfZHfRDMq1Fv
	 OSMEUGlaoilb+biAUyplKFM7aL2DuM7Pc1kjgN8lZeVwMhI2QH/6TIbOFDkIQy4fnew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orjiK29K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E46606A31A
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 04:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orjiK29K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090EA1F0092B;
	Thu, 10 Dec 2026 04:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878260;
	bh=DdO6fzF8C0z9ImIhYPiFQwMlvZ6Nzp/lBiqnVFY8Z1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=orjiK29Ki8n/nNhmUY1W4xD0rfzGYefVl62jG2nDu+uxw5r4XGD4zucWWVfopGzu6
	 KxJydf26KlwEs3QJMWWTGgVvIe6r54vfpvdqGvJ3Hq+rUdgQbaU65M5/welv+uGsFB
	 TqUOEIktUfPNObMEEjPG/0q6ICnqHT1/PTkPGgqcfWl8GvWKoMp8AQb4/SDKHFeU+4
	 LTbmjs35+R1CB5hQM35Tbq6EJm9LHdSSkcO+t05+aEJQQ7BuaGbgIduaug6glE84kb
	 dNYdAkw1PGxxzf3E4f9JbFIeWYelt7G07WAeKTLQUttZS50bE6enNkneDgLWIC2ZxC
	 4FFBM70dP0KoA==
Message-ID: <sashiko-outbox-260208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] pwm: ipq: Add support for IPQ9650
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kathiravan Thirumoorthy" <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 04:50:59 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-ipq9650_pw=
m-v1-0-0641124dc69b@oss.qualcomm.com
