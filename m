Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265057;
	b=rfi+aoESn4jRSPpDClAhsDDUh2f0Tq7LEvDa2ePwDSq6WR00EW3nrc2IkCcAbQGPaRkF
	 dWrfoc1mnww2b4i3O8FBmet1C+squO4WEgy4HO3VC8dB6eEIzeHETkyZ2FYpc52MDx0iy
	 CmZ3WWyJQpEyKTrj2Bu8PG1+/J/vUk3MK0YRHx9SUEq6dIDLWW9OhKWeaVko5KV4oot9W
	 NX5UPBoEWnZfTwdlyq4njy9mA8Or5Jgk7lnMHeNSYXRPBWfhmvDpzRSluXjfrGzMM9Blw
	 k48w4a2buaiqD81zHboiULD3sC+eZM+Nie/xVCpWdX5ZJg3QTgrY6o+geyuuEfHdiaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
	b=GpTmebMa13qrLbJ6w96oLLo+qJq5sKwWuHrOO328yNMINXK1uXv2Rv4aCKes+Yge/HI7
	 Uuoz8MH7t4p9CiBueeRizyCHGYEqT2G90tHqaiRqg2wSuLymI3j8OUWE32wguUnFtJfHX
	 HUaK7t3WT9qly3Xkc1w09rlVimw9t77Zjou8yNDk3dxJ0KasjYFp0PHzhhEO/3jkl+pnz
	 fIulUAAIIJTx0n0qoyFAJsj6eUWiueP1JVln/YSsFlw0lAur9kcIvl7nOKWTEGNn9gTI0
	 JwZ/RVTQE+x7YqMnHCF/mvwR4ozDEMDVtq1aqrY/63NdQcNHbMWJVtZI/VVSQTQP6Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukwiq0KC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CatFgofk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9243E606A68B
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9243E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukwiq0KC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CatFgofk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAw9g1464914
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=; b=Ukwiq0KCXAt4pL6y
	Uo8greEcS+iOtsAYCTUm3FM7xlOswTghapCeeDbuS5EMo0rvW8dzksyp54Mq/rqZ
	C8mc0sQgjmqmkyiCBtm6MGiX0w2p4bEtcJLNduXl0UjK2O40RMyYs/Q3rsAAqAEx
	WDm3Oep5YKfzpAiqS4qJTwodaICzoPA7m9mR0YgRZxcWg9O93FUPAH9Vi/AobA19
	+YACemFqFsZyRw9pryLHtWY/mnk34afTJK5QkhFu9Q7MmiZlKv68g57esB06eJ/c
	eHLuw3Vdhgwz4NbuHrE+xhTTCLwHW+u2sGj4t39f7F+L1suX2MyyUWY063MvZ5at
	U3oPjQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphtcw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so1447125ad.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 08:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265054; cv=none;
        d=google.com; s=arc-20260327;
        b=n4ALY+qKbU9FyKLY+fMQMLm7jEAjUPL5XKHZcG6/eRQv65CGFbFzaXOpYnBv1OVJnk
         iyr5cR8/97gr5FlUQPwilYVpc3JXITmspDoEW6KjNc2dqWWDKgSy45JxBI2RcP9Rr9V9
         7vQYIOVmYBHPA4PlERjzRc7U+2XCp7r3Y2SPGENoHA0batwLn2PZjS8WPuIPyfisa0Bm
         a3drNwkqPrdi8GNNDraT98Qm4rtKAsrCk4xkHgxPmVrRF7GDANEzwrz0gZndmUDxBOC+
         FZSVgO0U7hWmoNoPXmpSM1/R6Qr41VtxWtBVZwfmb4Y1Ee53+9IUT3TCTKXfDn4nNXAd
         DQeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        fh=PmvQTfwEnm6rP5EqkkFMssA4CQfN9ZVgpSiawS1RW5E=;
        b=J/Q9G9CS80WrIvq2rps7qL83hQyP6Jqn6H0a/knsFJFIIkwHDr6witBPZkavAaKIdp
         3/losmx+v05wkuUzTxDi+ATgdB4ePbfTUhJJZ6xgD+Ncp3Dhjqhzc17go3LgQBM6UpjL
         rYWJ14al6/H5vQElNDbDwVl28mwJytmJLfKPMg9TCulj7bCWvRgSF5nZ1CwT2LGoXgGL
         pAzjlD9eO/TAVyuw3cj3PyyFigcO1ov54jU7sFmQDCDpIW+d6GhgjoiLo+4200BAMZEO
         JIhPG13za6c4Dc8rDp+ZHppwO5eqWkfyYOeIpvHfyi/q1PvUnPcf0k6EekBvI9NDcdgX
         ox+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265054; x=1797869854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        b=CatFgofkizVaAuBjZAs/dSHmsn11+xPMq2/5vDGhWXYPtHkexrlOSPUefGmyeETKBr
         iDCeEVvG2QryFSRtpWajX3vAoq4WKJ8r3FYH6eRpVpWq0Y4FzMKffxfZtrqGTZXP1GdO
         d5lfAUxNg1unBMA5twNS7h6PtvsuKU1i7z9sf73FhvvDy4ZhiNhRc8WzCqhuxoPxEcYR
         w5uChQoB6pCbNjoBYMkKzLxrVdG7BWbf+T+dQBZEiY7lIko3eWV2Zylteyz4zyKL7j3v
         4rdTRcWFJl8/7R4KJJ1HMItH9xAkhPrsnPjOGUc9V0PdGVJJakZ1qprFHKQCsVh2YTps
         GnQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265054; x=1797869854;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbmgR3bTOGwNuWNua7kPzah8cEsmncfnakii20Y1c0E=;
        b=mHMYNNJyi2QYfyq9leGSjDByCHzHTVSZ0Lp4WhGVMTRNIWhXRRIWePDWFVQKVpxs9y
         TajQiR/cMAvZp/3Nbo7q6mLUfqR0Lr9iiEYfERlSi980vfsNF3EN0FQswUTrxqC4rx4m
         tCThs6Qj9Jf1MBccPHgS181QurzX3mMeGSBIFMqeZJyctlldEkQMwaBf1SJRjmnFZzCZ
         /vw2WtIDccXIIrJYb+OoUvgp3WqkL0KbkYLStSWFWlHZb3URxPrD5TNwCbK8iZFukjrI
         mKTDPPwHbT8WusXoPvcQfek4cegutZb7HJ3Wxq/uHAV75Tde9qtcpAE1dluqV45ipOdH
         2xRA==
X-Forwarded-Encrypted: i=1; AL+hErFd6KXJqNxJAmbd3Mcp7uq7P4TUSlzmgnz6yu+JjJLfrWu/Be0dxr19ol+J6CmCQxvl8q+gKKGsk3LzhaqLmBAz9w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xASJMaheGxBSkPovSvSgSGqxIJLTbc2dWKQ17dwKahq07n+OB
	B7gZHEjKvUkrwODcW/HxSWTRPk3Fe9kxV5Hm/228RsVkDrb8mdtTs7Qx9k5q+XCneG0yugyjtP1
	ax6bQPPqbXEQP3Rxu6rgBo2GC2OsF6IQyPGOSiPtG9r7vz57JwySWEKDz5tVxabhzspIuRrpfLt
	XrHQNIpYGhZL15a0y/XVgdUtaEXw7g3pl6zGad0iTfxmp3lU1b
X-Gm-Gg: AZFdTZcUZZZgvagQU4lseL5Zg9eBdcxvAC7naA7zs7zQJSf0jlurZY5OeHuzgAWA0cl
	lfqK6KpZog9sXGFK+qpBXnNmHdPUgoQ/AlgHU7w0Huvrm9/3EJ5R0BHVyIKHYFXtTDcAsLZ45er
	52j+txyvM/T//kCraMFhq75Fh2Ml7zqUqNvrfBdXBPiWxo5Jl445m8wPNBIK6lZuwLCKhZ
X-Received: by 2002:a17:903:3846:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f4faf02b42mr4561755ad.12.1797265054179;
        Mon, 14 Dec 2026 08:17:34 -0800 (PST)
X-Received: by 2002:a17:903:3846:b0:2f1:6bf0:af1f with SMTP id
 d9443c01a7336-2f4faf02b42mr4561455ad.12.1797265053691; Mon, 14 Dec 2026
 08:17:33 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123191703.179283-1-lee@kernel.org>
In-Reply-To: <20261123191703.179283-1-lee@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:22 +0100
X-Gm-Features: Aa3M54pgrvKZh94qZ-TGnUBvrX36Pqype1_VgVCXm-quitTEu3UIi3SgSycx_4A
Message-ID: <CAPx+jO84v7nKe7h+x00MiDw1ZC19Q7t9rjwTMuiOO63ZVSq-bw@mail.gmail.com>
Subject: Re: [PATCH 00/13] mmc: Assorted bug fixes across MMC host drivers
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
        =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
        =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
        =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
        Aaro Koskinen <aaro.koskinen@iki.fi>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
        Al Cooper <alcooperx@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Allen Pais <allen.lkml@gmail.com>,
        Apelete Seketeli <apelete@seketeli.net>,
        Aubin Constans <aubin.constans@microchip.com>,
        Binbin Zhou <zhoubinbin@loongson.cn>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Cavium Inc <support@cavium.com>,
        Christian Loehle <christian.loehle@arm.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Georgi Djakov <djakov@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Hiroshi DOYU <Hiroshi.DOYU@nokia.com>,
        Huacai Chen <chenhuacai@kernel.org>,
        Jaehoon Chung <jh80.chung@samsung.com>,
        Jan Glauber <jan.glauber@gmail.com>,
        Jarkko Lavinen <jarkko.lavinen@nokia.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Josua Mayer <josua@solid-run.com>, Juha Yrjola <juha.yrjola@nokia.com>,
        Kamal Dasu <kamal.dasu@broadcom.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Lars-Peter Clausen <lars@metafoo.de>,
        linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-mips@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-omap@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Paul Cercueil <paul@crapouillou.net>, Phil Blundell <pb@handhelds.org>,
        Pierre Ossman <drzeus@drzeus.cx>,
        Pramod Gurav <pramod.gurav@linaro.org>,
        Ritesh Harjani <riteshh@codeaurora.org>,
        Robert Richter <rric@kernel.org>, Samuel Ortiz <sameo@openedhand.com>,
        Shawn Lin <shawn.lin@rock-chips.com>, Tony Lindgren <tony@atomide.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX8VIbBG7QLRdp
 Zx8915hy+2CYT7RjUhW89nQGIGUb5Dt4+hMeEBOPp72U2yUdeHE0xOsc7U4scMes5mzRyXPd6PS
 VdOwVCZscaMqnBnNW0q68TbKYjbAJcCADuwmsxDmBtdkn2a6WKYm3ZRwXxmZHVwdC8Gyuf0jw27
 UoPpBqK8VqAq2s0Mnzl4bZQcrcEuRjthFwHWCt/2ty9ZYqNzeK5iOfHxIAzAeVZjI/M2peVj/4O
 1q59310XwhYWTfbH/AqkwWLyorZG3O9+uHaQLnfD8m0iYdiWGA5nNmoiomegi1yXuC7hlQ2Yi2M
 Dg1+Cd3+XVwKi/3c5i2bG+0mGTDeb9nL8FtUT//O3I2QLxVuar6nNll5uTYozRqbf78R75pncjb
 wY15A6yhkcna6B/faMN6oLLWzTbbm+56M/D46MYPQO+Tap3BJJ8zyuM/ZWiSTsTEsASHtWmgxh2
 8KfdISbsR+tVuGWrVtQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b20169f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=IpJZQVW2AAAA:8 a=QyXUC8HyAAAA:8
 a=pGLkceISAAAA:8 a=CjxXgO3LAAAA:8 a=48XaioKIAAAA:8 a=XYAwZIGsAAAA:8
 a=Q-fNiiVtAAAA:8 a=zAyngx5bAAAA:8 a=7CQSdrXTAAAA:8 a=9qxNCY_qAAAA:8
 a=hD80L64hAAAA:8 a=7_-gzSzUAAAA:8 a=EUspDBNiAAAA:8 a=yC-0_ovQAAAA:8
 a=JfrnYn6hAAAA:8 a=mK_AVkanAAAA:8 a=KKAkSRfTAAAA:8 a=ER_8r6IbAAAA:8
 a=EVRWDX4zAAAA:8 a=LpQP-O61AAAA:8 a=Js0LpgGrAAAA:8 a=s8YR1HE3AAAA:8
 a=2KMo9-giAAAA:8 a=LDBv8-xUAAAA:8 a=mWjMtPlkEEM1H6j_AV0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=IawgGOuG5U0WyFbmm1f5:22 a=ZApkQu4vJy3rImj-Ra2O:22
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=4LA4qAFo6bo561LpWNDU:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=nDOtjJOgdVjDZ0Gs-Dcn:22 a=1CNFftbPRP8L7MoqJWF3:22 a=3gWm3jAn84ENXaBijsEo:22
 a=cvBusfyB2V15izCimMoJ:22 a=9LHmKk7ezEChjTCyhBa9:22 a=IEsLV7pCC3do9GdgVQpQ:22
 a=pioyyrs4ZptJ924tMmac:22
X-Proofpoint-ORIG-GUID: nhTwwHzGRHXdumGaZR84QYOLcQ_V3jiL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXzmg9Wz+LY7tz
 lDne+HwxyEclh1b7THAu9+CbfEI4Zqh/IyxsWkfvgE+a26e2C55bNjvuSihzLgQfice1KOh2CU0
 ryKeHmb4YP/GvwYYgHRCqaJ5ksp+tqQ=
X-Proofpoint-GUID: nhTwwHzGRHXdumGaZR84QYOLcQ_V3jiL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Mon, Nov 23, 2026 at 8:17=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> None of these changes have been tested on physical hardware.
>
> Cc: "Micha=C5=82 Miros=C5=82aw" <mirq-linux@rere.qmqm.pl>
> Cc: "Niklas S=C3=B6derlund" <niklas.soderlund+renesas@ragnatech.se>
> Cc: "Uwe Kleine-K=C3=B6nig (The Capable Hub)" <u.kleine-koenig@baylibre.c=
om>
> Cc: Aaro Koskinen <aaro.koskinen@iki.fi>
> Cc: Adrian Hunter <adrian.hunter@intel.com>
> Cc: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
> Cc: Al Cooper <alcooperx@gmail.com>
> Cc: Alex Dubov <oakad@yahoo.com>
> Cc: Allen Pais <allen.lkml@gmail.com>
> Cc: Apelete Seketeli <apelete@seketeli.net>
> Cc: Aubin Constans <aubin.constans@microchip.com>
> Cc: Binbin Zhou <zhoubinbin@loongson.cn>
> Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadc=
om.com>
> Cc: Cavium Inc <support@cavium.com>
> Cc: Christian Loehle <christian.loehle@arm.com>
> Cc: Florian Fainelli <florian.fainelli@broadcom.com>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Georgi Djakov <djakov@kernel.org>
> Cc: Guangshuo Li <lgs201920130244@gmail.com>
> Cc: Heiner Kallweit <hkallweit1@gmail.com>
> Cc: Hiroshi DOYU <Hiroshi.DOYU@nokia.com>
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: Jaehoon Chung <jh80.chung@samsung.com>
> Cc: Jan Glauber <jan.glauber@gmail.com>
> Cc: Jarkko Lavinen <jarkko.lavinen@nokia.com>
> Cc: Jerome Brunet <jbrunet@baylibre.com>
> Cc: Josua Mayer <josua@solid-run.com>
> Cc: Juha Yrjola <juha.yrjola@nokia.com>
> Cc: Kamal Dasu <kamal.dasu@broadcom.com>
> Cc: Kevin Hilman <khilman@baylibre.com>
> Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> Cc: Lars-Peter Clausen <lars@metafoo.de>
> Cc: linux-amlogic@lists.infradead.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-mips@vger.kernel.org
> Cc: linux-mmc@vger.kernel.org
> Cc: linux-omap@vger.kernel.org
> Cc: linux-renesas-soc@vger.kernel.org
> Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Cc: Neil Armstrong <neil.armstrong@linaro.org>
> Cc: Paul Cercueil <paul@crapouillou.net>
> Cc: Phil Blundell <pb@handhelds.org>
> Cc: Pierre Ossman <drzeus@drzeus.cx>
> Cc: Pramod Gurav <pramod.gurav@linaro.org>
> Cc: Ritesh Harjani <riteshh@codeaurora.org>
> Cc: Robert Richter <rric@kernel.org>
> Cc: Samuel Ortiz <sameo@openedhand.com>
> Cc: Shawn Lin <shawn.lin@rock-chips.com>
> Cc: Tony Lindgren <tony@atomide.com>
> Cc: Ulf Hansson <ulfh@kernel.org>
> Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
>
> Lee Jones (13):
>   mmc: cavium: Remove MMC slots before destroying slot platform devices
>   mmc: cavium: Prevent slot_pdev[] out-of-bounds write during probe
>   mmc: sdhci-msm: Resume runtime PM before accessing registers on remove
>   mmc: meson-gx: Fail request when descriptor chain DMA mapping fails
>   mmc: jz4740: Skip DMA cleanup in PIO mode during post_req
>   mmc: renesas_sdhi: Guard host->cmd access in internal DMAC issue work
>   mmc: tifm_sd: Synchronise timeout handler with request completion
>   mmc: omap: Shut down cover timer before disabling cover BH work
>   mmc: renesas_sdhi: Disable internal DMAC BH work items on release
>   mmc: jz4740: Apply DMA max_seg_size limit to unified tx-rx channel
>   mmc: dw_mmc: Disarm central watchdog when ending a request
>   mmc: renesas_sdhi: Fix SDIO manual tap correction in SDR104 mode
>   mmc: sdhci-brcmstb: Handle absent optional sdio_freq clock in probe
>
>  drivers/mmc/host/cavium-octeon.c              | 17 +++++++++++++----
>  drivers/mmc/host/cavium-thunderx.c            | 15 +++++++++++++--
>  drivers/mmc/host/dw_mmc.c                     | 14 +++++++++++---
>  drivers/mmc/host/jz4740_mmc.c                 |  6 +++++-
>  drivers/mmc/host/meson-gx-mmc.c               |  7 +++++++
>  drivers/mmc/host/omap.c                       |  8 ++++----
>  drivers/mmc/host/renesas_sdhi_core.c          |  9 ++++-----
>  drivers/mmc/host/renesas_sdhi_internal_dmac.c | 13 +++++++++++++
>  drivers/mmc/host/sdhci-brcmstb.c              |  6 ++++--
>  drivers/mmc/host/sdhci-msm.c                  |  8 ++++----
>  drivers/mmc/host/tifm_sd.c                    | 16 ++++++++++++++--
>  11 files changed, 92 insertions(+), 27 deletions(-)
>
> --
> 2.56.1.750.gf70dc682cf-goog
>

Patch 1-5, 7-11, 13 applied for next, thanks!

Kind regards
Uffe
