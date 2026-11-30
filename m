Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061762;
	b=QwnFbWoJd+FgemBfewecCMLOXVnnVz9kDzDwXRlKQT34E2TImj5IWKiQb78KTu1Hjs5z
	 Xzr9U0r004tvtjV2joB+dHJRITrhAql1ivIUPVZmh988G8pL4q/csOk/Audp0N5qAuWdH
	 HBv4RRU25VdGF2V+zJEXUCRsdx2yMjLj7C7P5WPvqg2Ohw8cKpf8sb+rVwFp1Aa5L2w6d
	 CcJb0WhtPZy3YEokmvYq7E5vScwriWviwav917uNK5aN/XlxH/TvruN7qtNFKIvY4UK/0
	 rtCDbH2P0UVWBAWCSkpJAKvZ8AdQ2uqveyQTBT6IHSPB/G5JYxInnpJmq8oM9VixsZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NHy7c1x4HGBK0+2hu6BFybeQM5ITO46codzEXAAUMIA=;
	b=08cTHRk9TPMbtmGy+1lxhcQFNhYH0s7TXniaLSNqXYIqfc/jxzH8YHzIyHX1oLYXssYF
	 bSf6nFeoAGRk3wenuyT+P3X/d3PW+U4p2KvZzS/e4drugpp4EeIGq09+mdC1M1YmoImwd
	 +2fX9xFOsKTt0IKxY8b0u+vfWboxApdKoS8JPkzGQdRoYh6/QaVdLWvKavOf/7KKvK4pC
	 /puEFCSEL47zitmhayUuphfPoOvOqFJ52N/HKTVW/7+4jdbF8/nJIzEGvPvRdHeH9e2hG
	 tox/GXbmMWCrOIRmeaeJBeWf8vOm8nHkkAzwNQFKwBAlPMokjbRbDUsLxahwDkOvjgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=HL3NSwch;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D544606A329
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 18:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D544606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=HL3NSwch
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so4122153a91.1
        for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 10:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061757; cv=none;
        d=google.com; s=arc-20260327;
        b=iWdpjpx1qfiYLMxUl6IuyObEbwUPPwD3oFpkCcdOCq2MqhKVpeSO4wh6+zvEKU/swq
         6L9orgxoaLmRZoIA7qrt27St60KEHjhKW9mnKP5cYGxbiqFHL+FpHgP5lztiSWdNO5eG
         gjICuao+BAymxcDMI53j03KM3ExA+9k3iT2Mc1ssgDgoq4A3p1QY4PEYKQ87gq/Omj4L
         qfj3rC5jFJYW7lJbrMUoJ0sz361ilRR+xuMr9xkO+UMn51quMkFQOP7PGYkYIt8hK76Z
         48sphi2TMwCLUCgdq6Y2vbC2EGhdGdmlwlbpeMgNstU76iudarR7BQp6gD3X8+1ZLIxx
         xpCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NHy7c1x4HGBK0+2hu6BFybeQM5ITO46codzEXAAUMIA=;
        fh=ZTVp6HTLHDGlgFpqkI8sWg/2yzvGXi7szjZA1+dPzBY=;
        b=hXWeLDznQiud7rf9HIhN1rxrAravcGjWNyENnZPKbVVEHv5kGe/r/rwaM4Xj/WAFoV
         3ivKZj1uHv4NajqWGA6gKkspIcRiXIwPQ5x+rZ+DWuIyhJx80jvKx2eFsvsVqwXrPCZF
         NNxJhBcAqvETN7Cm3VlOXUnqWekCtNiPIrUKGTrUwH6QGqfMGzjf08NUxgfMfs69QHIu
         ljyRXwSPwZdlcCirNGNlK5THF3yE4PJujwuoHty9T/nUV8dcZhpxboqEM4Ie/m54pg1Q
         AlokdRh23ex7NGLWMNTgBQknjMIaeYEOMR/0+E5b6BlTSRsv6HVs3WKoKIZa0BTH+Bwh
         YgaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796061757; x=1796666557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NHy7c1x4HGBK0+2hu6BFybeQM5ITO46codzEXAAUMIA=;
        b=HL3NSwchQAvtZkoKUvgduV4rNHBys0/tLy7+rEbBu0kbraIPZmkilvNY9UaV76R8TT
         /MxmLEjNSUMyzgHfORYaRrxCwdkhNatWX36zmSqFjfZyHEPRUJH37Fuq7h6smfsvnbGD
         UHpKbgx+EsG1f8ouxWOq6wNKsf8qjyUOl3YBgf+DV3tB6KcK5MpVZGTo+MHQCsSeCeuc
         +J1FmEGe/kfOhFukLL1vSpyXhkWV3DpSVE2HYLsdzS80N1cznYehBEf+pofCg197Pub8
         QyGwhy66s+4Z4/Il8ZYTrMZohV4bIt3xqSdSmnW+GV0WTTitOctdvnYK3JcF+Gj/TgRq
         sQfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061757; x=1796666557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHy7c1x4HGBK0+2hu6BFybeQM5ITO46codzEXAAUMIA=;
        b=Ecfp3kIgERgL69oZgwDxoD+36p+XTVR6b/B20Pr39sQpyEtdBi2NX/Zl5HZE2zCZPh
         ChQI5dgvNmsUPjzyaGunsE+DjS8l9ClGiKVHKuhi14Dp9PzWdtyChxa/acKR8p55euXk
         EaNiHub5W+oYBWVCkbp7EfTNSHk2ICeZI5Vjm9TEDmA9OSsUkGHUSoE/NG9P1V5p1nt2
         bj1ngsJSd8G9vuC6PnH40609oFtog6/gToTl1YS/q8OdXTshNJP/uysGeTcCawldo5eX
         NKMd4UTsux/cKXYlrXIrSR31fg51Rpzc7DAQ5X4x9HjKUx0wrHZCLDg5ViBJ8BWPOIcl
         v4Sw==
X-Forwarded-Encrypted: i=1; AL+hErGaNNlNwL3fHf/nqo0Pr9+ldwT0JpAs03HQmGHB2fp/Ej70N8dDkwnlp3xQ9niDsNC9XgJR6qhha5Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xw1gr1A0r39D2m3isnWP6SHM69t87zYTx0FEpKS9HtQhSPah3
	f1sP+RfQzf62d6oH8OTNOhUv8/9mqB/Zb2mtIBIsT/kSZ95NUgvnNXqY6IIsQTSP3850P/niz4B
	Iq8jorRKpTIMEspMzay7i1FvvoC0JzHV+sVpA1Z3kXg==
X-Gm-Gg: AZFdTZdMT5YGEukN/T2euJ8D45eyyI29DUDXr74dFAlPAizSkeh6Mz1/GWqgBLsNp28
	HXyEIqL1ZF072k8wo+MNpc0vFd1T7TZV8XeKgDiSVS5NCFZN4jd2XMNBi9+gxi4/qL9tSQBooCt
	7JdbffgeEjCeRg4P8vmZDz7Gp7duKOcJlaXrisBktkDyRZD/M7XM0Cw/4jrjRD2aCK4lZshQNA4
	vO3B1AhovQrTWE3cJnt1btmSD2GB+OBv1BfzmZBUvsfW2/r/pTF9TDCt9yX4CotaXl5cvRnSyIt
	yZZzSrkxVzlqwZ3yMr5I/bpkk0Rzaie1EJ3HCv9JHV2mNJnVR6JpzYHm3+18Z6LAw8aU9SmVPbE
	f874nVcgTOCC0HpqaPkXMIBrdgzlVWBl53cyzDHFmxw6935Ztr3WVoV/syIqfSvYxBCuS8A==
X-Received: by 2002:a17:90b:164a:b0:3b5:a3:442f with SMTP id
 98e67ed59e1d1-3b500a34654mr18190140a91.41.1796061756538; Mon, 30 Nov 2026
 10:02:36 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128032029.9516-1-pgovind2@uci.edu> <DN6YYRN9LCNA.2B6TA03Z7L33G@garyguo.net>
In-Reply-To: <DN6YYRN9LCNA.2B6TA03Z7L33G@garyguo.net>
From: Priya Bala Govindasamy <pgovind2@uci.edu>
Date: Mon, 30 Nov 2026 10:02:24 -0800
X-Gm-Features: Aa3M54oGJnud1hOCjUov4rhF3GUDK2_D5Ohvv_mUCmOSN7_o8pAC9MFlxeGnvjE
Message-ID: <CAPPBnEa7jG9jMJaF1irnQmBQY1LOs3y3ZARAtnKm_AZzUOjceg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: pwm: reject over-aligned driver data in `Chip::new()`
To: Gary Guo <gary@garyguo.net>
Cc: m.wilczynski@samsung.com, ojeda@kernel.org, ukleinek@kernel.org, 
	boqun@kernel.org, bjorn3_gh@protonmail.com, lossin@kernel.org, 
	a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, 
	dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	acourbot@nvidia.com, work@onurozkan.dev, elle@weathered-steel.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, ardalan@uci.edu, 
	zhiyunq@cs.ucr.edu, dzueck@uci.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 8:03=E2=80=AFAM Gary Guo <gary@garyguo.net> wrote:
> align_of is in the kernel prelude.

Thanks for pointing that out. I'll fix that in v3.

Best regards,
Priya
