Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990040;
	b=we3QjY7az6QfxchV00RxMUccqXEI/+FotbuhCYdO60ww2IPTv5GpaQXH92fsCgfyUl1r
	 UDdDQ2BTfsowf+tY3ShSwttEenmhzAsHwVZ13z87bYZ0A1VOkEfFc6AuczmiygIpJ2+Cn
	 46gMVpGk/v8wzTK0lRNXi/IskhrpjWs++2X+5lK1KQjTIyDw8L3H5vlAP90AiVb8qgMY6
	 DyoKuWlwlc2cEnm3JNArrAp1wU5BEISIRWrH5dKaaQfSXsXqQd8fcca/JBu+XuicnJHCC
	 JaBKIBaOjH5EtRfoyBsSN53BCHFmXdEuXmNNGB3pPtGOZd+ALi0fUDb3qGv9VJMiuiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
	b=USYgHxiDLDI2jKLjN3Gvg5MwWj1YMb08c67LnG2lVyCgHVt+4FIQjtLz4rwq2TLW+soD
	 XjTiIzhyV7y6nIyizqpgHSrkEkC/ah7YmrXmmPc5dblBER+c6Eh0AbxnYgt2f3ngWHPLg
	 6OrUNm8KTO9DQFt3UTDAvWHZkDl3Qai72Ywaa4AkxgLBN80/Txy8/b9WGDL0OH9Q46vXX
	 Apip/OpXaalKIwVyw+2BY5Fvlv0xq1b8DEW2IfBWIksqJ6DXlq/pCaN4ut96HW6upJ/1Z
	 GM4r62QUwsKxtsghVJ1Eks9qtpfIxBqlmYUX5g2viMrh2yXdjvCIRjW3mssRax3NL9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnEUpQ4p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1CjChRw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF30C606A329
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF30C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnEUpQ4p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1CjChRw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDR83115235
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=; b=cnEUpQ4p/CEfn8wc
	OR11rQcRG0prVeRI0Gh1JD2+mlTs+MEFAACVlS+XNq4WCWB+76mF9Qz3J78mwL8Q
	uUYrmQr50Yy9QBnNYZXsRbx0qdnb7siLb4lpCALToN9s55ZmG2HQSLezRX4CF6vH
	3Z21H99xH1IiG+24CvGqRCTOqv54xj8gHLNe3WnG08dkKcbWV4vQmcq4LJIKTWaX
	umG8UJ/arPIx3kRp8xiDq0ZN/emxbsYB0tKYLT8Ri3ubGDg8biDY8/lao5FpKZ+p
	NkwLLvG4qbDs/8cmkKwFH42+Ak0exdCCw9oqJGpfQETLDQjV0herIkHvtHeCRqRg
	ed2xxg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjvg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so2134511cf.1
        for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 03:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990038; x=1797594838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
        b=N1CjChRwGgBJpML5mgWmgRRoR5aCNZAfE6P3MBm/3j/b018GPaU/2KDmmlL5gB/mxr
         eFFIXhid8Us6Y/8xlPHuok0lHVu4uoqUt0zdT5bxIk3/Dc/YbfokWuZG2KVcsDMoUUxc
         /qYzle73jLoAF+zBD6gKZcp3C+afrDoW4FLg1mAAO6ZxZ+dCn7KhFSFEGJJoCU78gUc7
         a/J5lEaxXlgqoD48WzApwL19VYwiqnyFq9CJGbaLAryqDqmj4JKb/1yx03WXI0R6IaZ9
         PaULp9piSI4k20dSDt1Ioz1/r62ZogXWcIziSiZqfv0SgVJe9HgIw7HbU9eDb/Vr+XUg
         KBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990038; x=1797594838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
        b=IwUT8P4eKr1ckjh/VY2TlgjMgp67XM6sTY6hxAoYIjEkbw3+05cb+Rrt5z7cHeglf5
         AxMS66Yo40sLsqoIHG7I4FUmqBdvLgWhLxNMCXvbvwFz2yUJh9zIYglmy4u63fQvaZPm
         4tcP6hB0jY1a8yzL8Vda+FwlZwxvIuOSbCzTaQOMndwb+oXnhHbiR+kY24NogBRSsl3N
         sQR/FpyFEDneyLBNVH6LgyVU0uGllmN/PZC5ODuzE3cn+3rLkcLn14HAmp/0p9+hejPA
         ePVWw3veNia/Nes3+GAY91wt15K0rpX+t5y8PQS97IPjT627++qsKJCAEhImU+tIL4Of
         2q9Q==
X-Forwarded-Encrypted: i=1; AL+hErHks90qHjcZUOcp+jTMFEMjR+RjniZaKkYNrWyeekyTbfzcJFkGMDiHZ5FiJzWz6lSo66BxXKq/+3w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WXyTwJqqWYFEYmhkNAljNXzHljjg7ou/3BKNfdDUZgxPf8I47
	JgdsYOHtYOmp2Kr1f4BX+E8U8FKwDPDg/lrHsxwTbDYbz+yRvl2+Hzi+ss9pQciN78yG60CFOhh
	rJpk8nlidQWefj8uHoMgBNvMyNDXb4o9L165XiYBKlc8RDBeKkbsX0A2kz1Dsofg=
X-Gm-Gg: AZFdTZeFtrf52/s3uWHGorQOzV2gnUyCci5Xy/RUyZLhNjMjaH0UU1lY/8VheLuDd/b
	Bz3Nx5IkOwAVurWzHp19Ya+iTocmNy/722ymyEvNF88rA/7BqyvY8+6Pn0A+MyFQI4b3Izbimsc
	klB24IT+NCuSMgw/w5d2anprfz+qDAiuu4SPiqnlEHEGSzDX4O1dl9wC2wd/FDbjEVAmX+mzYzC
	oN8JnX1mUl4BsaOU5updj1/ld077quWgPbvCj2itrpahhlXK4fc1BhlpVszxCO3a1WngU36op0Y
	M3nac5IOW/OmjL7HvZOUyFFQ94GnjOTZYtq5IsvxaxTTcxr3huOCdHgfi2c/6pteY+7yxZvnKaI
	2n4NwWNUtIhkiAvKk3fXBWXNWT6KzeHLIgyQadw2eTqUbQtXA2zjFl1CTqFvzqXEZchrdiWs=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38376561cf.5.1796990038079;
        Fri, 11 Dec 2026 03:53:58 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38376131cf.5.1796990037490;
        Fri, 11 Dec 2026 03:53:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm71609266b.81.2026.12.11.03.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:56 -0800 (PST)
Message-ID: <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:53 +0100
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
Subject: Re: [PATCH v4 4/4] leds: rgb: leds-qcom-lpg: Add PWM frequency mode
 support
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXxrnNjApoeo7k
 Gi9xgIbEybVrOp8r2tDYVfsE1wE26+F02gj1un9X3dJVMZyO7d1+g5OSXsZJGPtPPv4zrtyQ5G6
 7H3UrQbwjMqSl/Dsd7blPbTSYdO/fBwDbWloeiBOCh2Xj5iC+cNP3wfu0HCf4NWquphFP5DYdCj
 Yh8mQGw/+Q1t01G6BFVPoxK+uJDy+hPlYyYTsDWESq88WuuAEI2KVkfXrnlHiMaHN91hlhayvnS
 boMIlRW6Dj5vHTAE9bYzOIJfrAR/CITCrWgPZLwSzTYNvxVzmp1wkRYqAsD/5kC6GxNDHZitHvQ
 HPOTo1bMZitiuBBx4rtk3k4rYuGqa1HUvBYFzylY8X//636tkmdWJ4T3zdSNsI9xoTSeosL6HGa
 CjcvoyWRtiTH73D83Evwpa//qjei2AHcGCq1u7V4HZJ2/6fbdQRYChbmhjn59zubkg8AIBf+c78
 yXDGrmnRNq4SR6ZcjwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXz3qHzgTyeEC7
 3FLOyNWyIp5fnv4Y19EOrY5ErvTHr7BG7mYHkZjwI74NxqYp5GFvadgrEL8rd+Vm2FOz17r9qEV
 MgZv+pTzpD/DXJa4bxi+lR5ulmggDlY=
X-Proofpoint-ORIG-GUID: _kUKr0gkKUaHK9Js3hBC5XtLQqCif0DR
X-Proofpoint-GUID: _kUKr0gkKUaHK9Js3hBC5XtLQqCif0DR
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1be456 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=3WJdT_42VTS1f28lB-UA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
> Mode (FM) that can generate waveforms with more frequency points than
> the standard LPG PWM mode. The trade-off is that the duty cycle can
> only be fixed at 50%. Add the FM support and try to use it when the
> PWM channel is requested to set a duty cycle to exactly 50%.

Sashiko warns about issues that CONFIG_PWM_DEBUG may surface

Konrad
