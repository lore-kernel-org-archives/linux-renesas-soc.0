Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826255;
	b=Rpa5xtDB7Ue/nEoR9nGpw+QyzjI21HpxhfKVqojlXo6rli2rKrCSu+oVnah+1bz06XgF
	 9BCGB4r0bLNy3SbkYr729FhT+J4nPGy68RqQDVG8Cwnb3xUd3dYC5h2WwEcwAfZi9+Urp
	 YJXoH+ccocBtIs4RSwUGV8xv2giXavxF03uwXK6llqWZhH54l2OlPBRs1h1ElnEYKQ+Xi
	 t73hd6pFVU/SDtunpNIp7RAbEpToK9h/MaOShnXa7rNExyeXnr9arB9zQWbsUCJEJXp6q
	 wTWyrjX1AEvmw4q9j168DwMxtXY0MpgGb0pN744FZDnGC7Aoes5W1nKse2Y8Y58fK3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
	b=CCJbaH6undxjXxYkP9kAy7dhlA6OvBXj+NWI1oE7V5qRwoZ3ToP2Dhf/qJv4qRP2/+Ha
	 K3lFgk627pFZflSQebWfeEv5ajOgZPBR2SeDcYFRMKdKqR7HsQJ4ccEVkSFYr3skCUao2
	 wSFPgvq9gHEmU1Jx4GAuYfEbWl04McND1zK13LX8Q2zVBm3T79AX/pSjwz6+Bmr0u2BDO
	 mkgrQn7UtotZx1xehvoE00LK4TuoblmDuUh/QCFaFLSoMkeMuxtCp/G87GVdlQts1ZpG2
	 yp/cGMBQDtOHrll3pc35NUZkchM3xko9/2UtwoF/MdzaztBpOjXSCgHFsbSNhzrB7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QB648xeF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fgsnCv+N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8124606A335
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 14:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8124606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QB648xeF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fgsnCv+N
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmvx2234452
	for <linux-renesas-soc@vger.kernel.org>; Wed, 9 Dec 2026 14:24:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=; b=QB648xeFk9n6EqJ8
	cB7R5OlzK4Qs4qytTVmChyfavujUZpDSzQ28QmbCwsyJngQzz4dJiqbfcfm4H0nz
	Bnw97AkEP+LkRStauBu5e4d1sIQMqW8Sx3E19j4J6xWprliufmpnD8y7AR9FK8fs
	lGZOplSCxI8KtvmKoJV2OKGn7ekeIXMZD1mQUIlGKhPch3n05r9DNqvil5t/UK8B
	OBSt8Qd49XgfwVjeUVRdzzKrbdwxUy7jE2AhsUiNsGGLp8dZ69FdZbEw2l1OlYQq
	FV3OPpCVd5nRFN/JuF8/E1fwZlh9TSbck5ULqMCgUYaClHxuIyztdJa+9FNKzExp
	uA2mzA==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjr0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 14:24:13 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-863a494dddaso2211491a34.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 06:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826253; x=1797431053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
        b=fgsnCv+N22cXHn+VDOirRcqv2q3kFV95tPxDyYq2wZQo4+nJMxBn2jdyBh/TenHbcY
         z5jGjdys1xQXZIECbvnU/QKuihAbimDzeTDen92+PaL82QHZOsjkLYFA1aWL/mxUZ9Tb
         DUcxn3a92ekYSCTWGAv/gxlgQCs2+E7Ncj+RxfoqoTzkOsLZ2w7JSKeawSYgybttzSrK
         szy3pQzr2VIom5dv3WKu6NWOBRZgqpnp/o1IA1lQGwcCCrrtWbMefN91y2wSUL+ugdrk
         UbeUR6/juWytId9xMiRxCbpGb6SJ41kDnlTfJIds2WCGwjMePnhd7qQdY11HdIuuxaF+
         h9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826253; x=1797431053;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
        b=vtQ+bDK1ZerEyZI8yE+d/MTQW11PPwmxOI4/W84JboD21QBSvpY2Fnc9MWvaXroYOj
         JNaQ1f9dG+JfGriJ8ZlTzbOrKOrYFNOEfYkWjhY3ccUOFieqZU7fXY+ku7kI0QnhXlgI
         V6xLThTdruXzW2IH3Y1fxsevOd9GMFDe4umSQYirvD7r0Rj2ZpSHsTcQnK4T9DO8fDZD
         R6Otx/zNi4Jepbtp2g+jCfK7KKTXKMOcsMkvh2UOORZe4c2rjL0zXJNoDwFU+ay1ieGQ
         cAkbl5W7g6mbpbUXHAX/D7akYnixbM5jxgjPMjVO/mVbtvcaltcCfAL7gjHvze4rHda5
         XNxA==
X-Forwarded-Encrypted: i=1; AL+hErG9DEF+A2KA4/N5V4F+Q0zMoPjy3Zxhu3IKZ1+2e4Of8xuyC/r3Iv7kv72Ij349Eiw+ulRvhncpNvj87BstCODFrw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+UTlf59YoMaWq2WmNwazN1Ow33bi4kX6F2tnmORChDWm92gMBl
	Ge4ELlBIkqokDvDFSDmkNTkf9Qaeb4ZVbEPsrkUTxJk9tyvbTrESuQ9KqWzV/5yN/GIeUSo7SP4
	BwUEklyUYvrPNorE55ePK3oP0TrTlIn20Rp1DlW4vSLjWWQsou4BGeEVR/1YkIewrj1xQXRUlvA
	==
X-Gm-Gg: AZFdTZdpCzLt3KU38SkgJiKp5XMGvKPSeqCiqqyTPNR/Q3ZxtGIzg/ILmUH0kyn4AIc
	e/Mi0nh3WVhd+fjCzrB2hMG9Il16cyUifNYcVpfS9T7Z6xFRulWpmOPGhChn6zW+6VhTZpo51S2
	JkciwQLuyMrO1PEe3y3yY3Swnsv37TYRAQJZcL+tadUygAd8SCOOhJwsb9P+F0B7odVEfFrIIrV
	FUjiZNJx4IN681UTZr9L/w6xJBn6yZLjWpiDCgpJ4ytypQLuROaszFDAFEG1+01qLGY3j7rI5v5
	qOoWsJMn4CAg6XBEXvkSDECWdsfTaIPEAMSnC6UfYwQ308m7Rv6pTnN8IWvgx8rmkMhMFqaZZO7
	El9AWu1750XVRWBbKNxZ3XkMYqKFzRJYCVYZ0aFHSaz3oY6C/uyaeujsb5V5RdNlRiwHB38P9j7
	qThEmdObvHYvSvozo9+SLdKBK4uEv2FDWhok5afKrmm9JRI9p7KfOATDeZyKMw1w==
X-Received: by 2002:a05:6102:604b:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db3188795fmr2606295137.28.1796825872522;
        Wed, 09 Dec 2026 06:17:52 -0800 (PST)
X-Received: by 2002:a05:6102:604b:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db3188795fmr2606282137.28.1796825871976;
        Wed, 09 Dec 2026 06:17:51 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm7083361f8f.16.2026.12.09.06.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:17:51 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Geert Uytterhoeven <geert@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges not required
Date: Wed,  9 Dec 2026 15:17:49 +0100
Message-ID: <179682586203.61145.13805377291510368609.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>
References: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 5x5v8oV8u2S4SjMqfDwco9ER2173O97R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX7wd57V+GPrti
 imnD59wHZaa+pTXaE7vBFcsoXmUEc8yDYzBRWSd1ndgXaH8Y5Jdd/qwwE6Hrv3UiwDJB5oiUeOM
 eNt6bu849pUy1QL6TNTLkKxLBCNjyEU=
X-Proofpoint-GUID: 5x5v8oV8u2S4SjMqfDwco9ER2173O97R
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b19648d cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yxrlNf7Q4sCypE848fQA:9 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX8hvDS/qCuIod
 5rkgpu3NqvdNr0yHmfsR7e7IuPc8hbb66K2ftJqhGRXhV/60JCHgnLUNWxrxxVPxJeIo/96iigr
 2bX761pV2Gu8Gk8KS4DB7KUafY17FYvEg8vKuwYi/KKxSv0dUUO+Q7IvO8AJ8Cgpva15jxyE8xu
 lEcy/gh+BkJx9czXqsOH2nL17DAU2u8km0H63flpYmrLSO6f2vbbe3lF0BlpXUMKB3Ibjqg6P0M
 KC1nQTtkrAcmKezhBPnvs6wfnOeFGt5sAEFPvajwEWcJy68eGgjZAUHQ9g4/4v1SS+sVanx1h2D
 4/xWUuaFW2a03jY5h2PFRzdH1d1hafqCjWq7JXvrcM8s7Y6lIFxslSq/tMKFVlwsrlZl3k+hTVZ
 EJ4zMnu3rVXteVkv5y3gD+iN7CUHQPA62Y1No42cx7iz7jyUf4l4KHe0HaKYCA7LCgQczeO2d5R
 kj39dJY/XsFgFXeMKnA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054


On Tue, 08 Dec 2026 12:56:58 +0100, Geert Uytterhoeven wrote:
> R-Car GPIO controllers are usable before pin control support is added,
> iff the pins used are still configured for GPIO operation, which is the
> power-on default for many pins.  However, without a pin control node to
> refer to, the "gpio-ranges" property cannot be added, causing "make
> dtbs_check" warnings like:
> 
>     arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1080110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges not required
      https://git.kernel.org/brgl/c/5cd90482f95b661214e90c78791b1961d5f63c9b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
