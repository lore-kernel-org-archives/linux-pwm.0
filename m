Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515258;
	b=iIZWb2L+PRbs5z6s0rOUWmcHnrAxcTv1z9VfvGjESppRz+Ico+sL28TJA5LKB3KK+UHa
	 NUeudR1NXqGQazcSpQ5wjuf24iDZnbLfSk57hjE56500lsjniGF39mrj6/sZjPOKpspBY
	 72okEl1SWM9AWK0O41jQ+uaPaB0t7MTlYs+dHJkjxQmrX7XSKzdwKilHiBhWCws4zJmvZ
	 XBPrCe9Y6ouAEioTpv/TD2gEvA9d83w0+ZSB7U/a33vx/ripNj+u3MyAVT5YJ7+2CndPK
	 d4BQ2keJeaQUYIT+qi+iGAGtTLwzBSTllU35OcE8mUSRRJLKR3VdsBKaSbQnduV6hrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
	b=CPEtBC27R+FXzb4TE4qJDET92CLe+X69OpbpaWaJhxtKpoN2wGrxNmzwRe9rJwdK1erj
	 J+DVC3oLPqgX+qzfxWq62s5VBMsi0LpC5/TLuQCV3je3dvRimSvYIBhJCtpdjZfDPZ0Uy
	 GjMrQCUXTP25Bwzs0gB69BYF+IaOreP65fS9E/9Ogx84juP30VNAs2Gg8+KjtFOIZfEkm
	 sG8IgeOZdG87LnmNNjah1uOlomTPb+jVOqBLjOii/uS0n4rbWcOaSWjcBpdQXROYrNP/1
	 7Zv6/76KDcJp3EO1ydQAEf6FTrXUuAbYA7ff/MV8a39XqXGGnUVnQQjHmDMZ7G/XSVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jC2wZSmO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdNFIcnn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14A4606A323
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 13:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14A4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jC2wZSmO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdNFIcnn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqcA4090880
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 13:47:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=; b=jC2wZSmOLPB8Uqy6
	9EqF+4jRVh20F9ma1zx4QYds5kFHUhEAZGEPmq9uy918MTweXr2TTrHTzmx4OS0B
	HQW/K/EsSI5IVK9p5fGLzjyTj2gFwZY+zS1+eSLv/J+cvB4CQUJ8J3K2xK37fCtr
	D9gkZQBTWABPrKtBby9xU8z0wpyeHHFpFMujEnR9Xd+k1vlz3tPMcQh3KdRcDtFN
	iX7zaabxAx3kyeLhWizEKRmDxsavi0wLA5bmjnmTWl4xC1+455L/4UBWXFB+A3Tx
	fHVUPkj6SiijVO8KLY6hfuKpFb6gUhhlkUYxn0fAnjdSwNm0FuI4fkNrHmsVl4fh
	n0Rhog==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8vr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 13:47:36 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f02c63901aso8649735ad.3
        for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 05:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515255; x=1798120055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
        b=hdNFIcnnimKiWlBmdZXg7wOdbMTqGDM19aRCcd4zEZU17p6VetNIPH89hsyaxQTqQl
         022elamqvWGo1o+e6+lx2RK7vBjZ0YvHII7/rtlsonnumpZ1QVBAfQhxWZV2TXJKcvHF
         J3FyBYx23RAAyewp+tUfKkzBUs66lp13SGpOQUCtvzk48G11fTaynCTfl/vBfN5faJgz
         l+c/mzpxG7Vax0QBxqz45Xy+Up691awzANRLRSfGxxdu0dVwa9vGtbb1+7hmOt+Fuey/
         RgWuA2WDkyyziKnc+U0umHpwzD/7bL2ZkzH0q4+GZx8cLIq4ldv1rd0S7TiFVv3xVvpZ
         ICeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515255; x=1798120055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
        b=cDfawX+RZ49Bt0e5KYuDEfvQSN32pBYJsw/Ql8dJF8yGZOWkOQrECsMe8KIf5Wc0/1
         Ux5sA3lyDAM87/R6XWIeVC6dnyr4Jy1D+gTz/KUEY8ngY5rhXiGsWjyNg5vJuva6l0XY
         F+2/oiLbjgIDxwDDHuaoQjTmRJlDyHgijDRpHsWM8H29jR3Q5aN4cPorF8jy6604hrzg
         JQyOe3ztqKvXbiaBWEeAVWamtkZGS3Isz7oP+t9J6nLktTLlaFMbgivrXAvnPPdmfsxo
         4QUBnJX4Nf1ROXp2pGqFzyQZJef0R5hcLknF7AEmiik8KBrgcBHmArEeTtc44aAHQ6k6
         MCig==
X-Forwarded-Encrypted: i=1; AL+hErFVA5IazjJ5NBA4eYBFa5KbzbCGyFnkmKQYlpZKP63LOx1M9eWcpo8Kluizt4VwQwRrubrvK4G1cKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT3AcMq9DKik0+2gR5269luAYxrSN7bI4uhTVhd0cXuNkc1be3
	93rte+QZoDTWXxUrqfK4EAjIDLz7geHo17LNw/Nm1AGDI4WOwbR09YEci++/tK7jL9Qy1tDo3hl
	vq1G20GiJI6zY5QGOKoLZgDhVFEWGsQVnYpHr9adgLxaACLI45IvhpqtFWs0roJI=
X-Gm-Gg: AZFdTZeT6x9ltzTQ6gHliCdkCM+HPQr00c2NSW7STLOR6RP/WANc559OKeZU08oAZPc
	80lWcGCPPS/HB84LphkfTqW0TyVE7byBUDaL/GP1jjVxc27VdGqcIeR0noO9MCDOKSdTD+2LDoh
	+5g26g2rjN96dQMUeIE5jW6AAAuUH1DogBxbldrbkpl8+DQYtddHfOP19maC2jfvVvq/xw99wAN
	NJasJPJWhZPrs0AV37mtUiOkzlmFSj/bBvMq6dMS2gAkbhGLmIhly0ct3nq1pqiK5SUxSfnSgAO
	MCQn3ckh7QVGbjA34d2yI70vs2vbxQqqiwTonxs5nmmfBS9pHCGuiT3CGx7EKDosbQj0z2BrbCi
	FXR2NZHCFz44ygXBpaZ0r7/TjiqV66kwl8vYqwFK4fCiPTS75LeWgFLWCYcNPZRUvDGATkh+lFz
	xov+7OuCyQl2ag
X-Received: by 2002:a17:902:f687:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f548eb9538mr17620985ad.14.1797515255362;
        Thu, 17 Dec 2026 05:47:35 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f548eb9538mr17620745ad.14.1797515254844;
        Thu, 17 Dec 2026 05:47:34 -0800 (PST)
Received: from [192.168.71.28] ([114.86.41.194])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm75258565ad.64.2026.12.17.05.47.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:47:34 -0800 (PST)
Message-ID: <65d768ea-6bbe-485c-a90a-6a6700770c11@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:47:27 +0800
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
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
 <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23e7f8 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=14Z+uvjUFvAVHm3tEJatig==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=i9ofsdO374xpHJJDMUAA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: BrZ38PXxMo0xV1iqPNMeHbh6Aus6B0x0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7tVvT+96yRq2
 dQv2I+1E9n4zHMrHgpr5UoW6behmRELqgZr1viytsRY2gmPq2PCjx7BG+35UaCGP62JisFAjULz
 NCWhoUwCWu48lGdtoquEwBJTmGkg1HI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX+q8tZG/x3reC
 XTDtQS2UIzAVHjZAHOXJZb1C0Qwa8W15oMA5pEkqYxZ7EMe+GMsC9W9ZIz8gWwFxLO9W16Vg/ZP
 dTuWaql8aa6JVzhes0BntpVNSBEVPHNHRgsku5SpZTyMRXSj/IJlUJNI4aG81yDOQyqQEpmIrHt
 xUeOkUBVYgVIj48x7tSDKbaP6S+qi2Lg4SJA3AibTiVMVjRvPsAUu5m9svCnmcVGjqV21fbUlEc
 O1lj+qOpNdxvw+sqRcv9gK7PAR31Fkh+MIrUCx4gNQq3x3EQ5qNv0H7SQkeW8YBECdXkkW31+so
 /PK2YROgiGexgzs4nQNF1pbwfN1JWHYpstf9iY3MNQbk+CFTqF/8qJX8AygXCy/frNPiNWWcXcK
 NpWvsXFyv0BGHhzr8fNjNJPF7kKPCfX8cIkloGwLj3fqdIX3cB2ZzaKNNykyB32JQWAwJppjlva
 1rz9M8VbqPIJwj7pOSA==
X-Proofpoint-GUID: BrZ38PXxMo0xV1iqPNMeHbh6Aus6B0x0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054



On 12/11/2026 7:53 PM, Konrad Dybcio wrote:
> On 12/11/26 7:34 AM, Fenglin Wu wrote:
>> Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
>> Mode (FM) that can generate waveforms with more frequency points than
>> the standard LPG PWM mode. The trade-off is that the duty cycle can
>> only be fixed at 50%. Add the FM support and try to use it when the
>> PWM channel is requested to set a duty cycle to exactly 50%.
> 
> Sashiko warns about issues that CONFIG_PWM_DEBUG may surface
> 
> Konrad

Thanks for the review and mentioning the Sashiko warnings.

I will drop this PWM frequency mode (FM) patch from this series, as I
don't have a good approach to fix these concerns.

So selecting FM by comparing its timing accuracy against the standard
PWM mode has some negative effects which couldn't be addressed.

1. The period is no longer a monotonic function of the requested duty
cycle. Lowering the duty cycle below half of the FM period at a fixed
period might fall back to the standard mode which has a shorter period.
And the output duty ratio maybe not monotonic either.

2. Any request with a duty cycle at or above half of the FM period, up
to 100%, would be rounded to 50% when FM offers a longer period than the
standard mode, so a "fully on" request may produce only 50%.

3. Switching between FM and the standard mode would disable the output,
and caused the signal glitches.

I will drop this patch and merge the other LED fixes. I will revisit
this and see if there is a better approach, maybe only selecting to use
FM according to a devicetree setting when it is used for a fixed 50%
duty cycle and frequency-controlled consumers, which is the original use
case when the Frequency-Mode being designed in the HW.

Thanks
Fenglin


