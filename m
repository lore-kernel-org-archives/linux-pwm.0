Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714992;
	b=FOG99+HJhgfPKdp8ymbbwdP7joxdK+weirwYcxxRgP9gYRdyUIvArjLBEXwLmBp3R54H
	 hs4bMFZdPQ8GdJ2klWOcBReiBr+H2xkokdfv1VnHvUM5VOWhk16Zf2Ffs1TWHR68iWQYI
	 OPKbl6p2uHyzRCtK/S0I+LSxDRL4iPy2brG+uW1MYzdUdqzucZsL7xCu5/Ug+xKjZ6bDw
	 SUpJRk7mKzv7CG1TKl9s4fKb5fiKrGRUu/aZOx/mQmiayLYf4R3VVFORKdydt85kVvJN2
	 ZQBS3KsqHuCkhjpL2XOBucC5LdLN0KIcWKzjAJTnjPiGn3tBlyCl2+fpXCd6+Nsyigg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ty4FmoDIeS4yc8PMOcZcu16EPkYGvHKI7pQ9ywTgtCo=;
	b=cuYI6FKznHZ54wNy6DBpt4222VIOosK/IwXvrN6hopG2b/x4qWPP9CDXlX9XNsNsLA0+
	 Yd8X9/tcno+NsmsMCxHl9/8MybVEBR617SX+xo2joOuZuVRvpYaxwoStJSjv+N93YgTQU
	 NbRO1Ya1BEsZwP7hzuAok141ON6sWMc2ndOr+jwU/c43LJURtGw5dDco8lZZ9iYTNcxqv
	 MFbNhitK9opb/GOBI7aM4gbvZm7jsGyQAr47KnbBZxgSUEbSeuFDazZsCrovOc8RIjba9
	 mDUk9t0VvdrMS3QK5g1Wgn9ualIltaY045mk2XE32RJ8LLMH6wqdHaW0UpDDs0s8TuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4Tc7H4M;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7A2606A32D
	for <linux-pwm@vger.kernel.org>; Tue,  8 Dec 2026 07:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4Tc7H4M
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso1629121a12.3
        for <linux-pwm@vger.kernel.org>; Mon, 07 Dec 2026 23:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714991; x=1797319791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ty4FmoDIeS4yc8PMOcZcu16EPkYGvHKI7pQ9ywTgtCo=;
        b=y4Tc7H4Mt9wfWfpS4h/yFgnzbTyL44bDeB68ffIvaqKLNBy5g5qbT5GdMKcKSBl41X
         HDp837SYlZ9ELgcnL76/ZtsCDMqKE0G55rRdnti2ar8Rh6ROeOvKURJukMeEC4yLe/K/
         M5knQ1NW0UgrcloC6nBKRs8k4q9V40wv/TRT6SJrEVIOgGZDja9Pe5Vj4iTWMuUUCOfb
         RsJaTzKDBH2cw2Kbk7FhApeGFptUYIGOt+S2lRI+o1E/3G7QblsJz6LEqht70Fa/ouc/
         zD+dLS22l7DapUgxk/iGZPGsHsnKYwfhx4vexITCc0cbgSzkYro1IyEaGxEFtytrBePo
         YBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714991; x=1797319791;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ty4FmoDIeS4yc8PMOcZcu16EPkYGvHKI7pQ9ywTgtCo=;
        b=L7kUH16Y1MgbHw63Ldfs7pmoPBoLWuZUOu8xaefm27xncNOVxeubZOegqQ3CCS5rRN
         Rm2g6ZSVBSgND0+74EbpG3CzrHmLaaM/0x95hzNYEZKbqvXfXqSPniBabw2bBEoib8JG
         mo8LmVOQz9hJpWZEBRtJR2xrmuTtpm5w1od1mkCbu0D/5gZotVdN2KDaPiy9Zb7Zpfsi
         dqH8R4+XB6DbrF1DZZlpgqUO0du4sWyG6/+uCqT7n+Ekyq2p7otWayrVSTCHdcSJNcvY
         J1cBXswRa/HE9OXHMT9EydtDOyDKwWuy8+AD9fiSbr9Rz2rFOEerZreuI6+NMLtd+KEM
         kZiw==
X-Forwarded-Encrypted: i=1; AL+hErGI2Q+gkz4J3grIRJTsOxOiPvEcZVLisviYqBHd/sYiCcR1Jw/GGTFg46baRKebzERMMndwhSUXA2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEals0d1W68e72CKZbPdhaK9GPuc7gVG8px+XauLfSTledNqgt7
	wJJWgFhjX17i3YY8oy5mSJOErRKFeELO80Yaa/FXtgJTeg5pY711aDJe
X-Gm-Gg: AZFdTZchSbXpwHcXXmtiDRIlF8PyhRbjacO727Su2L78aVN6bPp+PM3xnvBekOXYvax
	ip2Gpyiu/hPSLT8ORKqw+qJEk3dh5xxLqVgIrXAxurHBKVdAAV1db/ORsMIrL8R7nSoXacVIEib
	O6SxPAF/oaNQvjlMk+SUf1zHYhXGoF8+yx/8YNpIW89+ifYKSBAtNSSdUi87/oZQK2cE4BVe9t2
	kfekJtIb+0CeZ38I82YsPJTbW1SzU2NSOBLS/zfImhgxWHe+YKqhpxLSq5dEPs4yTakhjPruSM7
	SZ2QlS2USCV1K0iPSu0HmkbqZD3zdN8QwqdMyn52wE4/7Y9qmbL9+kqD4dkVSmu+eWdHc2CXRBh
	GKKnqydJUFhkeLEGypm20g23NeAbKRm5avPWSyHr525ZTBJUTgmvdhTkeW0+/WlUToo2/CL26JQ
	jIu1pdstiZUSnPTVaubnZJZuRPqmXl5azelHOI3eQsQ8mhaw0c4GrPqFB2WZGgni3M7CZ04u03J
	C5J/+GrXUjqEyC25Xbo5RMwJhjMui/4MX2ctoOfnfgs6AF5Xh2TpWCAG596wIVTInX3OCoi+0n5
	q+vNwXsiQj+6l9sJDzi6vI1FquGVAXbL
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5e0622dc2mr10905844a91.28.1796714990807;
        Mon, 07 Dec 2026 23:29:50 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f8322dcsm1086978a91.2.2026.12.07.23.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:29:50 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>,
	rust-for-linux@vger.kernel.org,
	linux-pwm@vger.kernel.org
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
Date: Tue,  8 Dec 2026 15:29:20 +0800
Message-ID: <20261208072920.7600-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CANiq72=2wOWxjnvhMFR=e-cg4POq38R50S9atH9fuSBWw6j3MA@mail.gmail.com>
References: <20261203104241.101453-1-yusq77@gmail.com> <CANiq72=2wOWxjnvhMFR=e-cg4POq38R50S9atH9fuSBWw6j3MA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Miguel,

Franklin-Qi was my GitHub nickname, not my real name; the hyphen is
not part of a legal name. My real name is Shuoqi Yu, and I will use
that in Signed-off-by from now on.

v2 of this patch (same thread) already uses:

  Signed-off-by: Shuoqi Yu <yusq77@gmail.com>

Thanks for checking.

Shuoqi Yu
