Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797455798;
	b=WSRwOYsCv7KArNI6vnkwesFNNhionH3R3Z1ka9gtfa4pXs6AvaQ4k9cL3lXBp/3gxW61
	 URD7Iv4sIrrg0FpNEleZw6eK2A5igsrKq1mBdRf4GjBXyjvTW38vVE1mxJR/tTLK55w84
	 yH/2aEv2O6aICjt87zfyGOHcohWIvw6QWTWVv2viQ0YB1lcHi7K6uHQIyqhr5CeC6df9x
	 4fe87qZXnpX8Qjnejc36sa8b8u5certz2Q8n9Ft/cWTB3IQ5n2Vn650o4SwokOKhJFoBw
	 umNgAHnYCHa5RGkswFioVeIhBbiry0+nf+kK8taB5pypXSql6IdGMMMZS2mS5LYIZeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
	b=jWkpbuVVvARPL/fdXPc6TroX4A2C+TlmeK6kZzjZXpyj9NCx7n5Bl2IpBSjgUWheEMWC
	 pHh80WhoVm+E2ShndhMrJzzcNTVDZm9dUXa3ukuU6Je+ifFd+sop8e5rs7TfD+vH99+iC
	 UaEOMXVUNS2yENrzqhFhsvh0GB4u+0dPJwpYUEFBMoL1VIH458todNdajy+LlPbqvyeaz
	 jK0VbZhF/5I4yyRHbLDPovIIwg+wAKSOeTpwEPQJAna6jyh0kseRPSSKcrwNFlNvup996
	 qnXHZuaDtAcHwLWcrf1/bD8IIDoOYZMuq9msm8TuMfYDfRLmY1iUNhj+8oaonXXgxgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80559606A322
	for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80559606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so263548e87.3
        for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 13:16:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455797; cv=none;
        d=google.com; s=arc-20260327;
        b=hLiBUvHiWw6+q5a7KxRZ8yjOtw74Bn/bQrqSwPwNksNzHlrRVtnlaH0o7vfg+SwG8s
         gZzDIBh8cAHFZsArjNC0hx+HDQElyGHM8WAgSB8gxiioMbSMKv2/n4puq/OJtpCgRZjr
         8n7NNzLhQTDMobD9hkV0QgYKjVuqjymUNwOigYbOLPl3qmZy3HA1bJMYLiqBEmGlUud9
         kvRIWz3SZ+PEkv8A55uLrDmAj7r39/elXMYKBFIc6abf56E6cdwpCUyN+XlvLXnSo9Sq
         gxLIKo+vOmv+vyng/zrUYB/Yq1mtY3IL/Vg/AUUtk+8Sg6AtuD7jzH9mGpHCXlQa7OMU
         FGhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        fh=A9G5wXhIwtNC08JFakiahAFzkI6U1qS41OuDfiXNUfA=;
        b=lCWErY50fDZiVixRD5EBR7N+IU3mNPb4eLO5sEqXcqwH3GV4HfW0SKWJA3gfjkN42F
         iyE6GUN2KCdTCWod/+Jcc8Ya9qjJfTGqFRUfDmsBSkMm7R+aGyhGzaZG+7MV9ICGQvL2
         HIqsTl57yqLvUi9mNM9bnqNheKf3LUneb2bv8LsJithnK92TZG+1Wc+aMyp5l2c4x1Hj
         cwo3ASHfoKXVLH6heVil7wmr0NH1xvyAEC+cLhwc1O/HYbjYg66ly4cl/eXDSOINurKB
         LlgHpEgfCfwV4JwDW7WkR+49BuBI8m49ILR2aXM6PxG0E75Jg0Liit3Dz/59kkkOwKlN
         mQ2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455797; x=1798060597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=vCll19sjrjmekOQZcEusdjs3f7tVNx6wGWIZaqTaKv5Fruo/8X4ayPcwX5I2PMHafY
         o0Ss6gyGIEDjPh4yzh83DhKUmYF+KIiuWq5RdRfF8BBZaxCZ8jbftT3ywcnbx2B2q+Mr
         ePG9rw9Ee1A/qUZGJM5TGWZH6mg1fv4mqB+FebK1jBJCGNHZFDiDdbAkcipl7Y5KaiJp
         nrCPhrc0I08dC1kpPOjO7rOLAwY0bDYaimb5xnU97cpdNOfRXG4PbF/EupHxfwcvNlot
         I/bV5JYaGvA/kM7SWFummiwh2CuEVpm3SQ6onlo8zuvomqkBlXLaC3lva17wHUxtM7mq
         3JdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455797; x=1798060597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=SVtuTu/yEXVa/pYfPTqSHhLVr2gmtai7EmFcXttzBA/xeOjrlWgaCp0m13N08mdsCP
         K+/2H0n0PtJ27ngkYXNO9Hmyljz89vC8U4iX076ZQ+BzedQYJLcQMCbMN9d79yY8yvUi
         et9zsNkNcJLB1ELUhNbJa0zkY6pZ6ubddFTIDhpC/tBcfd2xrS7GvnoPKZpR9KW0ULE8
         nyGKW6pHC6oKypLhrgtKc4I08jm5nwTiRiPL74nVq3CXKY9CIPtFUF0moZSpqcdC5ufR
         BmeFH+k5rdUp3wIscYKWaN6l0XStlElYtXgzpN6U0FWLYeF8q7ErrArwGuZkwaabGtdC
         I3xQ==
X-Forwarded-Encrypted: i=1; AL+hErGUtbM7ixDUT1vhayG4xunnzUCQSr8A2/+VYNjllHsGSQbKr/dFxjctSd2PzmK1g32Gh1JLmjKemGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTiSW9Li3XgIZj4DYsZQ3RsOGQSA+Tazg6+AcZtoNv9OVtP+cV
	RyvkMddU3GlX7rO+IyNZYbfTnvH+2j3UJNFodIuN8aFhoVgDFOumCMjIuEPU2M6T+TV5vQJuTTU
	Lq24UFUvj1IBrMLsNzI8FKZ47+WfdFg4=
X-Gm-Gg: AZFdTZchIab81TTvaZivZK3O+2gEZPkrmJMFGZIHhvuh59cYOqvuYUDEBt/Bty4lHnI
	/iLBPwc+j7kreF2nx87dkfK0Ug8cXuR+w/UP1hQTx/BHNpTMxg9ITO93ytFzkuWBtFtAXWHyEi1
	AqTxRD/XNHzOYRTvcO4GM40ut08t1uazNWRWPeuxUFtjfo5vx+DrlxKxbTQp285eDUNZEbrw3GO
	CsLROMp74YrCuVl1jYtzZ03WPUJ2mqHV1UAEgfR565EcBTAISsMe0AnXs30u0WZTaH9vHFCFJLY
	kvSbNA8ktq//BNx87R0Rkhl7VV1Tr5UL0rUMZxB1XEISGy64+vhfXFjPHwfbearnKhnilQFyP19
	3EVx244RVwbJ5MzX7kOO/4HIOjite4KsHEQjXBUBHF5KAlU7zEcnYYXbPp9v/yNXJ39rZKq1XFH
	933PUdGKWBr09No5F56O7Z8sAeahJ1j2riUcz/5mFvR2NmuZCQ30FjuS6jbdAz+48IjWJbmDCMj
	TPM1WJz+GwLyoEKeh+j2fnzJ/m/67w62/beUg6LXz9Ymd9xlE2VXH3dmUcAd8hJfne8dBfuFOV4
	NlC6GR7OC/Yes3ebxdkReMCRfrv8JPrXVT0ij2Q=
X-Received: by 2002:a05:6512:3e12:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c54bce314fmr1131847e87.2.1797455796399; Wed, 16 Dec 2026
 13:16:36 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 22:16:25 +0100
X-Gm-Features: Aa3M54pCCyeCmmltWjZKkWg09LYS1Vl1zB3PxcbBjyAC8fMncnG54NASgfUBde8
Message-ID: <CANiq72kgBExcPkzZKTmuBFsUWVUpSzpsOsUmer6HmqaOuuvctA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> I leave this as a single commit as they look like copy-pasted from a
> single place, and trivial enough to be taken via rust tree or
> driver-core tree. I can split this up if people prefer.

Sounds fine -- if no one shouts, I will eventually pick it up.

Thanks!

Cheers,
Miguel
