Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768509;
	b=g5Lw2u3Kif5afAnct8YzxVm38CmOfrTF3JWwgo4vbloq38gOYrUIPcV+E76amFWBKb86
	 mWAGPq2uprbzQFsxq7YKW3Xwbqc1B5X5xV9JudFQFp2XSOKOQIPRuWU3d45oFI3fw7UXC
	 2q8qQftEHSw1xE7waPe11DTgAkzs+6xaLTa5kUp9UqdEh80Zme+5X7KkPFIUFFEtVKKIg
	 GvlirfXAihI7OQMowxTOUyg/SGVCftPTmt0UaOsSuBM4grUTXFmWJ0KawPfBiUN/GzEho
	 Q/GNjuhOpFrD+JIimfWyvbZ38pv9IreRVz/3l1/XXBdjALSC26G/u7RkLGw1sEOAUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768509;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gZUb4c+aTzrTBh3gorUeNCW4TXbVoj8nv/lxR6FNTFo=;
	b=zjYKqSllK0XsccjIlu0YB659/OPqk5DYnJElJWmT3QY8tGC5Q/0+ltbo5G9AqMf79tD9
	 YSlqtaAJE88oBVKKv2fnHDmPaXulcyl4lqhXg49FU/IM2kyAYba5aJC16GopVFkrvMjU9
	 gK+cVrfkYirqgnDsV1nxWn6pRvC6z89v7ORI6ISjOMQZQRkkNFNiuuvBWYg63xXg53dTv
	 su6AkvhmTPWU6+w6nSD1Ixgs4Eym57qB1sUUtxeKjFBFIRifD7OOOvayftoXEAFpo9+Iv
	 2EEiJfvwrZmibSiilkJgL30E1iFUJ3ngQk1MBEOgpl98VoF7pArV5+daMyb2RJqK6xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oVhSbfvx;
	arc=none smtp.remote-ip=95.215.58.22
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0257E606A334
	for <linux-pwm@vger.kernel.org>; Sun, 20 Dec 2026 12:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0257E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oVhSbfvx
X-Envelope-To: linux-pwm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gZUb4c+aTzrTBh3gorUeNCW4TXbVoj8nv/lxR6FNTFo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797768507; v=1; x=1798373307;
 b=oVhSbfvx7aaS5/XScl7RP5vXaH3sPrSdFX799i+jpEdUShnDTm+UN6+33yyFwosHygCH+PL3
 RbTy9ws+e90Wzn2xpS9DOpGcVYlavhSXPQw7+UaYHj3BMCOxskRrnoEyVmb1kuiw+10fCRWRuTp
 otS4kRP7g2VB94E5dZphYDYs=
X-Envelope-To: linux-pwm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 16292085af560b36;
	Sun, 20 Dec 2026 12:08:26 +0000
X-Mizu-Trace-ID: 16292085af560b36
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Liam R. Howlett <liam@infradead.org>,
 Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur Özkan <work@onurozkan.dev>, Lyude Paul <lyude@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Christian Brauner <brauner@kernel.org>, Rafael J. Wysocki <rafael@kernel.org>,
 Dave Ertman <david.m.ertman@intel.com>, Leon Romanovsky <leon@kernel.org>,
 Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Krzysztof Wilczyński <kwilczynski@kernel.org>,
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
 Michal Wilczynski <m.wilczynski@samsung.com>, Ira Weiny <iweiny@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas Hellström <thomas.hellstrom@linux.intel.com>,
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian König <christian.koenig@amd.com>, Dave Jiang <dave.jiang@intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Saeed Mahameed <saeedm@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
 Markus Probst <markus.probst@posteo.de>
Cc: Philipp Stanner <phasta@kernel.org>, Oliver Mangold <oliver.mangold@pm.me>,
 Uwe Kleine-König <ukleinek@kernel.org>,
 Benoît du Garreau <benoit@dugarreau.fr>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, driver-core@lists.linux.dev,
 linux-block@vger.kernel.org, linux-security-module@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-serial@vger.kernel.org, Viresh Kumar <viresh.kumar@linaro.org>
Subject: Re: [PATCH v24 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
In-Reply-To: <20261215-unique-ref-v24-4-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-4-ceae387e3f20@kernel.org>
Message-ID: <1797768503027.bb394381555b4b47b1a5e480fb8a908f@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:08:26 +0000

For i2c:

Acked-by: Igor Korotin <igor.korotin@linux.dev>

Igor
