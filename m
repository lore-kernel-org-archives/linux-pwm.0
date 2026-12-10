Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892066;
	b=GGgUQ8EOc47/mjwsRn/9JR+ecWKAZj9VczT1n5COxoDRx7QGDXvwkz2wfJAbcWTjIFzo
	 RkyqoBxl3k2UWiDmENPuM28Il856tpMQemOSvvpIlAbf2C1HG2/FO/uJfHDIVF08Hw2NJ
	 Yk6Km9DkMfZbj/F1DxUWEmBwZQULBo1Hbhy2GjffRfzD4zATBpwF0XTq9Dc7MvjmUuji9
	 CTtVe3rerGIQ1Oe0Jqt+HoRO/FdDKNvcNP1y2cU106g5yTXtK0V58i1in5im+iRoQjVB8
	 gMhXsLzt2RT2J1pNcSj+MeStoK+gGszvEiVhLAyDYAWAmYLWqi7dbwVHlG4ZrksEoVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
	b=CTzZmJJxv6zx03fCJDqzJiI6cndbuGMZBzFzui3rfI+EFEi/hwWdKRLCST547/gCtHdH
	 UkRqWbBSx0JOg5S1p4aux4L2CUlETDwjU23Tvk48gwFM/BgPely2Ee2xt/R1zoCS4Brb2
	 X2JPIFXJrASf+2ACK8hilP4e5hSnrhWCbOeTRl73cOm8PAjrFASKVzBG0X7XwaNu83SoA
	 +KeJkOX6Y5VDTCkDF4i9wTVWS42KyrojS5bpuRPuIoMskd5FYlOFr0YSTsCVWmxHW63KQ
	 Toe5Hr1HHhZbxAzRqFe17FJZuh9qNNesyC+7zL59KFDCwMpLgVNIGdo8RQoH9P46UvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jkoIrORi;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB00606A32D
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 08:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jkoIrORi
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so3327905e9.2
        for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 00:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892064; x=1797496864; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
        b=jkoIrORidujcwIxrFy8laD8FmqA6IKskNLzMup4dpvnD8R7xtJy4sjt3yWcpEZKVAL
         U6aqOjfS++J/K4S2tkOsqMuEzOdcjvudnVwKBu3LUj/HFDpUvDn60nUiBmf2UBu2cVTf
         DMXjXhvqGLL5uH2jjSjzM4syJuo7yA4L6ZaBseIkc12UypVjNu6lG3RYksDjFs7V8Pe0
         EEJW7LHs0BuzDH4L/c0XzKLpQSmKaePS9mCK4ao0n2tODdFa3VK82i5bBuLpT+Qp2SkU
         HQvUGw2+Y9fcYsroMx8CFNmmCVWASaxAH8m+gtZsrsgP1nygpF8+6ahZ6Onb+Q9b6Shf
         I6mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892064; x=1797496864;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
        b=vKme6Y01N1RZfLYRNX4MWAybLVjfXd+5jPf7PntdKDDHNUNYWjkOjMPq9LSus1lrrk
         Q9XKhRzMgQ8LjfzYyqLshJwttTHG9LeO2glR/5ABzVMqyUhhjhq2U+k3GdylSat84xjO
         Ye1Itrd2NPNpN0+qrsxCX/kgnsnmkRVjULYy4U2EOPK2BSKCFlbZ49DyJB4LdeGrbBVW
         K7ulVgRJHSK/J5egET9mDFQj19LiLHkt5Qil+0dZgoTJj8dnCl413Eb3/tdv7SjpHujR
         LAV0olTyjjHTAqA4LQP2kUshCSCKUHgUy06kEimvR7oXShAoSxvzdpax2RB3i5Rrl/xO
         15VQ==
X-Forwarded-Encrypted: i=1; AL+hErHjrlLSIBix7s6i3dMBDP/xT0WUOCB33u1GxkW0J1WwX0MFNunFWXyoeX0K5Ju+rFwJpZoVRHsnM8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FHqOV+vtnPLCKR07k6O2xu6uLaEA77sUnJgLMVwLzZzziEjMk
	r6GYtR3LRSReR3Y9gKT7FZBmaSWrw+BxeJxFmLPVPaUzAjQA5C5Z0T/AWFyMrDY88Gs=
X-Gm-Gg: AZFdTZdWFqMdbT7UL14j9sEABVyNmMaoDP2MFTJ6iZG4GLtX5tcJ/2zvQg8ULXwED2p
	1SCnOLNV/Hm8hUOJJC9Lh01IJTfQI/g+aMOrN22IL9aD1DJC1VNLYpJhgm3exP+mJS7WFVuznCC
	xvAaTyOtMA3d7952YAUdvB/6pyauNcXq0slC6i8bR2HvxTFSuMGK8oO8ePkC1ZuBOZ10Qw0ZpJE
	QE6dpzt1wgATV5Mso0cG+SDKV7NfLRtulQkKzGGspibw7CXncDP+QV3Bf2hdtjuuibp4p1uTEOE
	X0KRHxjor4IWVPcYDzTe0Psz2MhvNE12ORtrAIBnsG+8antbL8le6+H+kuedIySQZ5vtDCnKVW3
	eO0gs/XkGaCKBjr0ijuZ/MdazJ/Qc2qnOUFvR9p7IvqazO6BTGl2FBxitEg02p7z9qQRPlwtH1/
	csS5oMNPhEh+Csi8o8tk9+aTVhqiNjMX+/m7HF2irclvg61M/lcmr+fAKl4yG7sg6VlPciGYgyR
	h9THaWc73fH2Hf7/gk3YwmsYyaXIYiXnT0cmqIw5EPXotXDm+NqPEB/HyRcEe5a6KW1XZk+11nf
	Fe97xnY/l4jeuvZNUAW6+TGdEt1yXrxiU8C6xndIExge7+ES
X-Received: by 2002:a05:600c:c11b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc0ed2f058mr70225935e9.5.1796892063402;
        Thu, 10 Dec 2026 00:41:03 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm6314985e9.3.2026.12.10.00.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:02 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: Jerome Brunet <jbrunet@baylibre.com>
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: Maurice Hieronymus <mhi@mailbox.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
 <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
 <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
Date: Thu, 10 Dec 2026 09:40:54 +0100
Message-Id: <179689205427.3916230.10839602287104560653.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=808; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=mRbJQHdN0jYEN+1ouhXtqCbntdwQIegw00FrmEWRbCs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqdNK4lleWV+aZvlF9E7CNNV9b+KybtyWYVeTOFbKe
 //wrAuCHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiI8H5GhuldJsUXz02Q3ryn
 mu0vv6py5EuWGZs/qG+eZWW7wEwr0o/hf7Tkmjx9jqVlElY1/n8Cd/csK7zzU5edlVWqaRHfQpk
 gTgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-09 18:37 -0300, Daniel Almeida wrote:
> Jerome,
> 
> > On 9 Dec 2026, at 18:31, Maurice Hieronymus <mhi@mailbox.org> wrote:
> > 
> > On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> >> Based on a patch by Maurice Hieronymus.
> > 
> > Sorry, your question on v6 got lost in my inbox. I'm happy with the
> > Co-developed-by, so feel free to restore it:
> > 
> > Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
> > Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
> > 
> > If it goes in as is, the "Based on a patch by" line is fine with me too.
> > Thanks for carrying this forward.
> > 
> > Best,
> > Maurice
> > 
> 
> Can you add this on apply? This version came out today, a newer version
> would be spam imho.

no worries, I'll take it

-- 
Jerome

