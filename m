Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810400;
	b=ZK9F9hev7IilstWzpsSWC9yReMaN/1+cHRgKYYosrvPz2Fc/L9OajtPjnmvZ9KT+8chR
	 PbT8RskJQE9YsD+BnumJIlle/dOowRVvIHuZws1sTbP4H27rSg+t9V79LhHQYQySDzEzV
	 YEXBc0FipLAdbwlMbFL2uJ6wjIOr13OYmldFOq7lNSrX7UtTaJKBnxAPGCM8GF5KNYdPI
	 JpP1Rdfzkqjt8BLUnTz2E2nsjA0VAkFb16l3e0JzRwmYkAkTsk+fHs6twSAcfshRn5iEt
	 J+rUA07peOQy9odH6yfZnE8wi6S1n00FimugRqoY7PIUyYbzM9aqyAVzWIpk8xsgFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810400;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=Vj7lBEkFx35vUd6aSO1G3g3oEHSHa0XtCkS/yB7CEZWAt/Lg+pedhpTBjFXtNFtCbdrY
	 lrWBzWl5GdKbbqqjPO1H57kMfajCrIdQW7ALj4EbQ5MpN/+rVWPYvg4TX9ZD1T1cPg+e3
	 F02B1U6oDGJHryT9Nq6MdKBmaQsD9zoV5ty6yQ671dh4OtIzvCRpulGo9pufcIXJXIQX2
	 JWOv9E8qY+IZLtNsp7L6e8/dTu7uqBfCTut4azCfX9SqJYxklBup8bYllZnb7UF0zbV73
	 xtHULsnqaWNjYJHl+1ToeXsRpF0QumPAeSw3we6ftOXYByMAafJUMxxcvo0av3JFIDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=fxEFcPK5;
	arc=none smtp.remote-ip=54.240.8.62
Received: from a8-62.smtp-out.amazonses.com (a8-62.smtp-out.amazonses.com [54.240.8.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1176606A32D
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 09:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1176606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=fxEFcPK5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810399;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=fxEFcPK5+a9dik/voI9gEJMVGGG+UvOcumwPgNv6CD7Uupr8gT3xMjCRAHDNaSkl
	uVZ/m0P4r+dswz+drAKCbkzbd11iNkjycp79BvkK7zdHoX/yjPJ7QarH6IXmAtW1WmM
	J1yaQ1ckhWoowbEMorg0On2Jck3PS42CoBeBBWBI=
From: Customer Billing <support@mslogicmx.net>
To: linux-pwm@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8B?=
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3edc62-237daa5f-de55-4d6d-a32b-443d74afdffd-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:59:58 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.62

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8B
