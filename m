Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064458;
	b=b7q/BJTaBQzxYuXxv+x127cfsHjPj97mXmClos3n4KAX9JmhQ/BOPkiuMa6herwNYeht
	 9wCsMveJjsHG5cYdp7KWo52YGf8LQmNyZf4xHnnTbzb2nkrvdrTv7/WIlWoHhjkO812tp
	 qE4tE5UXEkoqyiDZ/v4d8rb/WwXdgATwPCmoP7isyVJTQaXY8e/jFAtY4/veIerau0FGg
	 l//617wy79C1F5TEBcWVi5xdb3nQn3X8Wcc49DCzDfFDGA8H1xomZBtbkZjGTit9WQQhr
	 8NjKwociFFWGtX6xOzKv/YpazWMdcXrcd8BUzsTSbxlsO8f4Th23eBlSlY1dO35Bnlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mAZ9hZLuA668CvdMjosSDHnF7Gh3RvqE6obmhZFrcDQ=;
	b=C2jAlt3tnfc2DrfJqgJQ5WyFKWJlX3BIOkVNoJ5aOBL/K581IPwQcyyGXN+ZI/39Hxvf
	 VVXxP4US08eeoJqR4MxNKAeE+k4V3EO2yqmjjlvDqBDLoy5f6LHY3ZB69OFTkNQDsYxvH
	 qq9m8hwbXdEzUeEeN8tCpkQzrT0uB+HwPgcYQ2Dso4uwVgzk/s1HOYxehylT2WYWIKjsr
	 5x3RVjlTvHKjtkNm0Xmjjmg+fOpsiCfc/UFHfgnaPSf4oHLlCXZwOiFeLYlVJxFFRFlfz
	 urTIzoH7MSxM3iMzeX79DH4BW49nvFX+rLHZKrJFhLwZ5/ObX9uf/u22D1gVA+AtOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0iVMo+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B07606A329
	for <linux-pwm@vger.kernel.org>; Sat, 12 Dec 2026 08:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0iVMo+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418021F01562;
	Sat, 12 Dec 2026 08:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064458;
	bh=mAZ9hZLuA668CvdMjosSDHnF7Gh3RvqE6obmhZFrcDQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=l0iVMo+SHacX/FKTiyQLy8lGT1lIELnm9M1IB9NzoVQSokxqcCKry+w6x71Onz3JN
	 VP1OgF9jXPDTXjVR1Elph2L+eyMe50I8aKbqqPAYHkEFYB39s5/fg26zOlZk98HyG8
	 bHY/CP/U9kFnyVR17pr1f2Ght26cSgM1s1VF2fufD0lPk//p+MAw8sH2XUhOwoWo7G
	 bLURoFNCq7jx0F1rjgYXYe9g2JNcC+YOL3DkaY/BSDvkfa9AQyidn+0ywoq14j1u1L
	 S3VfflJS7xkm31ATqqf4dqtXIcZC+lMv5OahNXxBUcj1j3K134EtEUTlhVr7/dUL5D
	 Ixx959QhY8ZCg==
Message-ID: <sashiko-outbox-265225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] pwm: Fix duty readback, counter truncation and
 clock cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, linux-pwm@vger.kernel.org
In-Reply-To: <202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn>
References: <202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn>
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
Date: Sat, 12 Dec 2026 08:34:17 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("pwm: adp5585: Clamp on/off counters to the 16 bit re..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/202612121618573235B=
lUtLoTVRlI-1A9g_Rlx@zte.com.cn
