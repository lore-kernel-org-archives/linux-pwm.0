Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896941;
	b=Grzlc8Rhl/YkJyu/7AUDfgW4C15HwoHk0leMyOii3vuHuLPfRjqRYDi1IB9o0WFqEKoc
	 XUf8Z5JavVTOUAyUXxoQCUnoZO63E6aF9DTnIy3bo6QhhZHmvxJj1Dg9mltXfM47rxVcR
	 zIppDgGYKHume0rRgXjwLgx9e3W8LxCH49UznyI5rl1U3e68NHJgnI0vM6d3smO1vvl3S
	 m4CRMSdWT2tHTzH6+84J4tPa77wXAF+ZlvpgvRel/2wWhHhGQ9aNfjzr559pR6T21bFJh
	 cfvYnKEQzAt9h0mqKrnNEHHoFy9iP6ODhOJmnPvpWfCe6gq7D8XR77YPeDXTdgEtAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
	b=FXPQ3t9ol0bVmEE1kBEdvKRXx+0euNhxTGiXp/4FHJc0HaD03/HuLaOVUtQiPoWwYiXI
	 9uLuTKikSeJWJQMlfRVV955gf4hT3UFJi6m1ipJAzI27YnDFElVm1Zgd5vrGx19aDmJtk
	 Jkel9mdWPGWee/TLJg0w2Byl1bjLfACk+odTV/j0tUZl1P+QqdHHlQVoqRzEGoOuZUqKQ
	 3k7NQhm3Q3HhFuhaXwAOUfK4P4ORAGXBhFtOY+qxdD0TSvEf42HdwcpbTh8C3UwJ1fIFD
	 AShRaywzqA/TbDE5ZX7/RCr7mDMn0Ob+kt2L37b/lHG+S54VHzJf83Xa4yL6BD0ZEPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9hiABbs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWbJHa+4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDA560A2635
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDA560A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9hiABbs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWbJHa+4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J14w3177846
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=; b=X9hiABbsWKLaZVb2
	aRMNV1k5diFJR7r1KaOy2W/QgcsO5lRCMkqYDTkcK9geu+nAsFspevltX4DPXFN3
	RZtM5AIRzCNNo5x2RVZodch7YMewJ4emcfTP2Btb6JKoM5JBIbH6EVTC4OQzOb0Y
	J74mxRVh5PT1ffG8uk4Jdoae5MPbk9YKTuPF91xvtzxA8HIXEBh6CKKps3IkKJgy
	PsVAfYivzGmtikbkkm9Ncmo+yqVKJt63kze+pcN+lwqoAUPu0WSj4DPEcI6d7bVM
	sSftKaWCNuKhXBzPEZv5I4u3vvqpSZKUkxT/zlWtz52nm4jNVAOAALuWFrtxNwGm
	7F/k6g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gkkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b85f5db031so447637a91.3
        for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 02:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796896933; x=1797501733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
        b=MWbJHa+42YFbMmRRcnJ3P6Rc8YOiy96yEVHVOUc2ikXjNxRdt2wb8M78VHBo5AHRjs
         /kuJ34WvKZpxXUDuAMEd3lzAgERtv+IiBP+f4dnsR6/fYpZ3JyiYUF6xt3beCVT6by2o
         eY7a8+EHcDD2YqCPccQTZd9012q4Rw6029/4eKDDVuL68mejJbmcYDWrrK4VAxw0KPs/
         mirQKi52BNJSoSBSgtjsdLW+AOS65Q7LrEaofZwm+wzOLYLlkdvQi+m9j9PU9kDG0LB3
         Nzp5FuD4qffgmdg1nd9ewedtxLhVfoFIKM4c6+fBY91cNhT/acgDXvRjIb6t5F7GdCXc
         zwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896933; x=1797501733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
        b=KY5USCyMRmR60YbXEpHt30QFQXJKhVuYrGDpzVBhLCsJb7A3Fd07uvwHVk+R/ddp7B
         j1Obivtz0NgsNqgkoHBb5sn1lLlQN8G/WxBly3hN9gpW8y+wHB9/2edcCMP4B9bIxfm5
         GDpZiC62lM4wnUzdBr4RWddq+Zn4woMmGI0H1I3g+LNLIxLkELZZTOc4hhqrmKOKaDmB
         eNW2CB4vXsOh8SlbBQCAU20UoPKmvdBFJWRUzB7jiWZikaXsJ/M48OZL0q9uVtJnUiJY
         Fh3HONx9A7Ua+KCwazp9zzopHMBYt44qi+9LnEs8eRoIgDhQEKe2EnZRd7sEqMrBeks+
         ydIQ==
X-Forwarded-Encrypted: i=1; AL+hErF/eayXmyB4jua2I8ae59e9T88gpJc2t2MKj9kdzXSVpvqlvxRx+Uvglk7/jiAROF8HEyfKziO0Hng=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9b072vwhFPyEsXIMBTR77fAh6/tLZ5KB6LtrrC2n8cA1p7beS
	z+WmvlJKj5RV/Ck3K+/sPpI0uoZ8mpI1VO1HAt6KcQTYA6SuztIGH8mkcrl/bl4Ys8WqeBb1ziR
	Qc5lPr+MfWSoa7v+i2po6BOHOKKhOMZfk6ejJ4YPB/ep0RMNTk8ymc1NRFaWMzgI=
X-Gm-Gg: AZFdTZdnhSa2r94SOs+JVzXqaT+iTL9qu79xI/GgB7N9UkAN0IcsMXVhAT1A+Bnnz4+
	oHmCuhgeW+SINOKCxv+4P1xDJYCZv7PgZVcNPlIFcnlz1S9H9OVGUQ4ADJ0KSGI66+uwddXw2+n
	AVDipKg68dDteWxQaeBEjAi9NPPnGGAnFVApsFPQumE6lCnAVZNgHe62V+evpdfitMkH1YrWPsT
	2OVqs8/2RSDa/CMdN1imX+NPp7fur9ODcm4SGLuUHPUIRgEVN9FIGQsxSabzoUccX/8ooOlcQxg
	oqkE0qPWVpzBC0WlK6ZL1bVlhZOSiJ/Fl50A3NZFp/QThNlf2EPC7icKp+lcWRK50z9FvHVR4xG
	FUSQE8jY2ulbrL7wBhkUO7k5o70gNInQ403a9Rw7zlxYTSFgAz5jvhnqdssav9pLz8OPsVcAqeo
	Q=
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr5641574a91.10.1796896932570;
        Thu, 10 Dec 2026 02:02:12 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr5641542a91.10.1796896932137;
        Thu, 10 Dec 2026 02:02:12 -0800 (PST)
Received: from [10.217.217.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a8c1017esm684132a91.4.2026.12.10.02.02.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:02:11 -0800 (PST)
Message-ID: <a7508b06-ea31-415d-887a-b4320aee1c3e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:32:04 +0530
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
Subject: Re: [PATCH 1/3] dt-bindings: pwm: qcom: add Shikra PWM controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-pwm_qcom_shikra-v1-0-67ee4553adc5@oss.qualcomm.com>
 <20261116-pwm_qcom_shikra-v1-1-67ee4553adc5@oss.qualcomm.com>
 <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a78a5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=hoXzU7p_9dS_LTsaEQkA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: A_wMlwEkTSZWX6TjeTWMIVfblwQgZkxn
X-Proofpoint-ORIG-GUID: A_wMlwEkTSZWX6TjeTWMIVfblwQgZkxn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfXwK4hDpMieM2a
 2RMVQOT9HhOqwLVtqZP+k39A7s49kCGFYw3yqBKZ8EKSrZNWcW91uAbSQEx7AbR1ztSBTvI83wc
 /VJ+Iuai9YkDhMQ8+o6SJGTf4AnyK583Hw2lsAnIq7NEfcuSUwCzcBbIVzWwqWas1smEd1qf0Ym
 K0ie+8m7TBx+ksE6nSWNLzTT8peFb881ay4ckXFwEklQ+WlOmQ4VgXa5vAptClwDZyyyW3f6V7O
 C6Yk6Dips63xd56FjyLmvexcF+Wq9xr4uunCya4aiwsny9OH5oKREbbfFfdD8zKhDgVzE6AfKn0
 l1mGPyRyKagMZ0SC6ifl6ZKVLSPTiYp5qz22qxtFp4JhfbjMPuWJRCoJR+z5HQ+zQlaoUA/fB7b
 CqhcQ18eeN+xU5dQjz9RtlKinhW4JFKeqFyt9jLLJQi7aRsV+mZq2YSIjTjlE9arUzjO+3WiTs0
 mNYYiAH3jR4x2xYEnFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX4e5+ubZFL6uO
 nKPVvmXrSNgP8cG+fmoIt9iR+Erdh112qQRSuVV96HIfTsREOtkVd3YfF/tbj5Q8FJ4NeZQ/oH+
 ZxNX+8nWI5IE/Xc30lnWiUGL4Y8ssXE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100039



On 11/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
> On Mon, Nov 16, 2026 at 12:29:48PM +0530, Taniya Das wrote:
>> +patternProperties:
>> +  "^pwm@[0-9a-f]+$":
>> +    type: object
>> +    description: Per-frame PWM channel sub-node.
> 
> I don't get the need for the children. The the parent has pwm-cells, so
> it should be enough.
> 

The child nodes are intended to support a PWM hardware variant where
each frame has its own independent clock input. This structure provides
forward compatibility with that hardware configuration.

>> +
>> +    properties:
>> +      reg:
>> +        maxItems: 1
>> +        description: This frame's own absolute register range.
>> +
>> +      qcom,frame-index:
>> +        $ref: /schemas/types.yaml#/definitions/uint32
>> +        description:
>> +          Hardware frame index within the PWM block. It is the PWM index
>> +          used in the first cell of a consumer PWM specifier and selects
>> +          the corresponding enable bit in PWM_TOPCTL0.
> 
> And this seems to be duplicating the value passed through phandle/pwm-cells.
yes

-- 
Thanks,
Taniya Das

