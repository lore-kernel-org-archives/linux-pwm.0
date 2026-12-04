Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413397;
	b=YeIv8HlAfg8yraLHIy3/iBuQHjGCB4jTxSTJRm+GaH7Fc2f+age8KQ73pp9L514NLO8C
	 C0o6k0YJ9kNpPltL0Xos149WtgsGUj4frCNLyMPtMKEda81BkgmgAzMXJaKaMOFbIFQsR
	 mtXh+/L+S/5CnDGBuIyYvkRYKIFazsIycIgf/FeUvPT05ydItouWJaGcssZn7nlFd06Pb
	 P2Z5NMRMpcN7uK75yEz5pGwrfVIMG+VVAHpNn/s1mqDA5iq0AQcLH3aHMjYOPsrBqQdPf
	 W4tZvTzWcHAWHDW5K6v07XT3adfV7w2Im/tDJOgL9DB/V8Mn7lX/cWo97+A9F1+jeZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413397;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7WJyF5YjZ44ffh7VuQjmuR6S0QjuLaEu27o35eRYW2o=;
	b=nza014U76DSf5De7UPq6lSZjbqwb92TB0AwqXjk9qM9EGwUIYPtWaTed0PudbazYknko
	 zL1aNSRzlZwIc1OPJchblbyEbWXYGbRo4askekpjTY02sToaenjKBKP9Oz+y7yD1K8YnS
	 1XKOsp7NzEOsy2DYS16ffXRi/8Ap/FWetw0Bx1ufKehguZXGpUhiVjeYSt14jTJNXMgeq
	 DMeeRM6OH7whF6r6DGyJV+kOPqEHp61A8L/uJo9h1UCgx/ttY41CUOkrpcPFL3qA4ZmY+
	 v+2La4FJ9ma7SawhEAP3kH8d8UoeCBcv1Ph6YkYznOotVjXCmy49n5U2zLV4pQWe5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9DB606A68F;
	Fri,  4 Dec 2026 19:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9DB606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1400:b6fc:d47b:9d03:18f3:eea3]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZZBX-00CjxZ-00;
	Fri, 04 Dec 2026 20:43:11 +0100
Message-ID: <02e18efb-3579-49f0-9277-77f9f3977c2f@phrozen.org>
Date: Fri, 4 Dec 2026 20:43:08 +0100
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] mfd: add Airoha GPIO system controller driver
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@kernel.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>,
 devicetree@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-pwm@vger.kernel.org, mfd@lists.linux.dev, Rajeev.kumar@airoha.com,
 upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
References: <20261201194434.3132187-1-john@phrozen.org>
 <20261201194434.3132187-3-john@phrozen.org> <axErH3IMK3iNrQt9@monoceros>
 <20261203161833.GL98551@kernel.org>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <20261203161833.GL98551@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 03.12.26 17:18, Lee Jones wrote:
> On Thu, 03 Dec 2026, Uwe Kleine-König wrote:
> 
>> Hello,
>>
>> On Tue, Dec 01, 2026 at 08:44:33PM +0100, John Crispin wrote:
>>> +#include <linux/array_size.h>
>>> +#include <linux/mfd/core.h>
>>> +#include <linux/mod_devicetable.h>
>>> +#include <linux/module.h>
>>> +#include <linux/platform_device.h>
>>
>> Please don't include <linux/mod_devicetable.h>. I work on removing that
>> header and <linux/platform_device.h> already gives you of_devcie_id, so
>> you can just drop it without the need for a replacement.
> 
> Note that, for one reason or another, the original patch is not in my inbox.
> 


Odd, you were on To and the server took the mail for your address.
v2 is out now and has the patch again as 2/3:

https://lore.kernel.org/r/20261204193857.3801624-3-john@phrozen.org
	John
