Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820995;
	b=XuKqZWuE1N64iOo4PsEowJ8+vFjGWOWy2MHwBHQf7J/5MZ8foXMn4a3zhOl2MV1v7BqR
	 XChawPcL+eqpk/wn3+TNoL/djIgI7vVo4xr5vUh8B9a7kqZcpM00X10pNJbbj1PXlYxW0
	 0uln+TfDpFiX8oWGVY6E4h7hatRPRcp7dQVhbQxVgXRl3hIe89YhgC66ACg4FBBTw1Zd3
	 4kio3xLoMd0Ob2sOfmx662WpHRo4VSUAxBm2FrJ3Q2xQkNY4tEN5VDESEKEMkv9Z2EVq3
	 GbpLwYwixwA+lpUhkEV0NgrvOQS/q19mkC7BGm048HiYIktgt/Y572cCGVD//In1zyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820995;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
	b=10sPR+tM1mR04LEihdXEjqmcHd+f2NxWtztRa2DLQuZqrGfRJqWXNv65JbdYaCmNfESD
	 47HJRiofNQQxWQXlinbu7HvZV5AFe3G/x4klhRITxkZoYtcxv2lotAm+UsN0ovLdvW4iZ
	 kSYGwZyW34TZLnBME+Y7PvXznzvCTXeNqNhTPJgR11QPLybAoVZL4ZNFPV5m1pOX2xkGy
	 5qm1i/3Z91YIIFKuFtGNgqo6NloQMjR+KApTvN5dBBircDx7IdukeM6DMcP69pDevIL6X
	 R3ZbHfTHlWHVnLDi07lRJ/mtM07r+/N2EqT3aGn0NWoDc6ZwfDrMGGbbv9YQqzjnQvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C5A606A33A
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 12:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C5A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7cc53938a8fso490612137.2
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 04:56:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820994; x=1797425794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
        b=WwKgT/Kwte6s9n9p8MPhNT+cnQtErGi6zrbF48CrRqYOxeXuqlUJX2Eq7qF/C9Zn7V
         M64yuEFH3qVXW8ZmMlWt4OvQrRUHMQvAw+MKm+r5PkYhVfsur9cr6oDBFfe16i98+znX
         /9K+e2kaGmZOSnXd2CMJ9xOJZxxBMd+oE8aQQSdYq6D/YXUGRb2Mf6opyr3tMa+laLvv
         TiwcxrRxt7o1sCmNzawmKamwbPCYR0Bj4XrPhOLCwGzIcQiSKr8XWZtdh4MtleZUlOVd
         fgjTOUwc7/YIH6u6LXc6TRN9zNjxVOeji/RDI0MTQx3QCFuTslDPsYWdPXkTM+DDZyO/
         OTcA==
X-Forwarded-Encrypted: i=1; AL+hErEUFzgKK/ft1HjqVG4Skiv2Fhda+01QeBixRXX4W9NaNJ2asQbaVyddXZAqkLeuHhuRyQGEkOt/GC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLV41EkD147Q02CJMCAK00aaOUQR9nIAFPqUDc2XSrReyZGbH7
	zKnB63TssMy1TjkJF58eCo4x+v8t7KhsjMJFQaCuOwt/EYuaZXbEBbBkHiW9V0pj
X-Gm-Gg: AZFdTZdQUVFYsu+twHyGtCaXcLOm2LyveiB1Y+CQd9XUosacTvF716nyqknTunSCyQb
	+FO9YHp4P08SgDeLnFA4FbSXoH4DnqjrEmB9YAqou20WiCsrOpgmgRa+aMxk3R+UfrsB+ItBLoG
	UHSEzNEsp4P/PaQChYw9bQ76rxMnvESXiPAR5enBO230xRm/QPECuRd03Nz7g3jBpccSlkdiB2e
	vtFkAlWAWMQZ57fHDz/okJSUjcvEuf+W87YH16dhquIDYvVmInwPkhMVJ5d0HKRDz0UYt2GMw5w
	MFaUtlUa+kxr6S8HzSf0be35/RasuRassE+yzNBQ9GbDv1BiU9bE6Pj8POW08k2p6wKIw9KjX6j
	o2bHwU3wCVdX80yQvejv/hK+8sTVmFR5tlrmzV2q1gKfsQ4ecNHbTYubkrfbnm7n3qNgpcnXZLm
	GRHoHwxz6UWUNi0RUDQ6s3WfOWdbabOoqFzWq35ffBVO4ieUuLCqSrbtT4qpfpURLYQzEGsSpCx
	/vGzMlGoMAjl3gyT9/vGMHuhICZ+up6vmHpPg/YNa86sCbNaJF5l2ir0XpZN1ylhr2ZjkbSjFyV
	KAeighO1gaPLdlfrW7IVNJVmRKWulnKUZKHjGc2xKTD5qR1xXpIiTSEavz8tdq1koA==
X-Received: by 2002:a05:6102:5490:b0:7db:2e75:9dd6 with SMTP id ada2fe7eead31-7db48edc872mr863798137.17.1796820993878;
        Wed, 09 Dec 2026 04:56:33 -0800 (PST)
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com. [209.85.217.52])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4847ff1esm830647137.3.2026.12.09.04.56.33
        for <linux-pwm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:56:33 -0800 (PST)
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7cc53938a8fso490599137.2
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 04:56:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZBXFkOchz8vQMS4E8VxZ/rZCWke4NGaBxqP11hw6zUXVLZdTmCP4/3acpAkjKS/N2ZAaNwyIj/1E=@vger.kernel.org
X-Received: by 2002:a05:6102:3f45:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7db48ef7712mr975112137.21.1796820993160; Wed, 09 Dec 2026
 04:56:33 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com> <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 13:56:20 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qlwGMJjKlpCYmrEHPeh4yGyZSmjW_rYIJafgrsKMH1BaZDdHc4eJKJFrU
Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in of_parse_phandle_with_args_map()
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li <Frank.li@oss.nxp.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Herve Codina <herve.codina@bootlin.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Leonardo Costa <leonardo.costa@toradex.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 at 11:24, Ernest Van Hoecke
<ernestvanhoecke@gmail.com> wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through =
a nexus node")
> Suggested-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

--=20
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k=
.org

In personal conversations with technical people, I call myself a hacker. Bu=
t
when I'm talking to journalists I just say "programmer" or something like t=
hat.
                                -- Linus Torvalds
