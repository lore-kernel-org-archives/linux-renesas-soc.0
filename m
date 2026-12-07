Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656651;
	b=EzG5uejczgYZHJlrxRjwKNu/x6y6JPcJv5S7L5JvYKuDhIbVn2a3x5Qk7K5Oz2rYJGHY
	 xTfSrb+Uw3FdKoPtsm6B7AQS2cvYgHCyJk3HngUK0iGj69cIQhAQTu1hY2WnB79+XzsbL
	 6pJRVC7qUHqsq4ZyjwHSJFkVi7rYJTv1gqKmKzkVoz1Jp0KRczypWc7vXyFw0NdwvRSiL
	 vqutYARWVQfpLeWwtUSV1rpv6fT/FkBxo4knJwLxmluZDebL049kbEdTORrNivQilfZbk
	 6a+ifqkbTs3s/FUxnMRH2Hgezx632gPNQKqSfSZRNDGJaHtZjFjmZKUhcOdVRFEawXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
	b=peTYuzvBLd9dOvPArEksr/BIFIjjsRHJ7CNe91ONNo1dMz8J+dqnflUU5flIgFkSLtCX
	 JiKEaRl7h0KjKSARgEa0TMrHwHPf332DOTBSOQ9uOMdtYktW+t39JFBtae8hgqEqlgBY5
	 2AqZyLUDmpCZgauE9N2fksg7TMH9kk0Qt637sNNr02xM8Ak40X0HUTy+A/3UyaiXOdV6B
	 jJUZ1IVGC/XZwrg3fg2sXOwowxdmndvICdhBACsk/vJO9ktpPDnRhJ0Hg33Vhpgs3XgMW
	 TH9LaxoO6XOjT3Aq3S3LUpmQhsuYIXuihw+/vVpJ4wuoYAUpD8JQertida+yYWQuCQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFqDeXQK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iynlv+5x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A173606A68D
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 15:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A173606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFqDeXQK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iynlv+5x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7D02SQ1751918
	for <linux-renesas-soc@vger.kernel.org>; Mon, 7 Dec 2026 15:17:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=; b=oFqDeXQKj3ESdfLV
	vu47IMBMb5Dpx2qwYyt7B/+1gqGyBl5nc/CuCm1L5ttFN9V9vlRClY3cjzEshcYZ
	JqdJQWYCuO1YycI16Bc1Qq59G1F+T03MYDgxgdDTAbkd39L9h7cVtXZP61MZGAZy
	mChi+ixrngI82RQ+eHo8su1tn2Z5uNwm/799PFw3l6rHANpNEeYQXxIptyHoGnor
	tP+tz8TRNytk/kbjb+MJP0wUI4D4Us6FXJbd+oPx0oihcWFPy6YzlOlYsb8qaR73
	yQxH3w6cOBxYo3p8+3d+2wFRxkovbURPJjUIiNK3CIpTR1YziNDLidkDw7Moo4bF
	7AnFOg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vrhu9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 15:17:20 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so362757137.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 07:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656639; x=1797261439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
        b=Iynlv+5x0DcUGe/ilOJf0Zm8JwmBDJ+89/rh3UAp4ISPjjrm9ahy5PoFCdHYuoS6Vr
         J7AruKe8MZkEVGBIVLQwPxBsBKNrHKtP1vHNdRIQT94rYEXANKr7Iak1D6cyKSWU/ZeA
         bF6rdjjYm0qi6dhos/Zm3Yx/uaxVdtRUCHr6tkPqcljw9ffn+/NDUwXjc/IAEtYHMWD4
         PQJ2x/hOVkm/oD4l61JhgpodNV34lMxZ2FQ74SEfXMm7//l4FxvJXY0y9RXpEnGqZNr8
         E9GHyeUBSL1FUh/0Bu4gFa8m12A8/ORk9VvfcCIbOQRm5J92PEVW9UcylNlqmArU+ie8
         ZVNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656639; x=1797261439;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
        b=zMCRfJjeBGYu4YrEjgS9TC/rQ3WhgCjvCpLDA6WZ7JSLCZvrzPiZT+WAim1z866tRW
         IXnGDzB9LgFReJkGEdjOakFF7x83F/S1xSpQTj25MOe4IDp7EciH+5oh6XoGAEuCW3sC
         LFGdOU7yYxUygpMcVjlH4m8axmAtF2ROacBCZjDkcfhrJOC+KGpyN2CJ4IqKhAuyvoSX
         /SlDpkjRCnKP7vRioB7q/+lMfT197YIuxqfSDYHjD1zzP+ZZaojnlAEx7nlMAfSbU9K9
         qUUJeBU68obAZx41xaOOR36FbtJrMdI+yEKsyRoTSzG7QFGlQ3qNUXeSfQJDq9H07l/Z
         T52w==
X-Forwarded-Encrypted: i=1; AL+hErHxVk4f3QP+3S+jjhSS2JeKVVaeIB05tXdyY5x2B2BiR4/tCIwkQrnKtVhvRC7NyCsqHe50yBovRK+cD+LSnJMdWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/bGuCsli2f4cPl2TfVBHwggXNd5gWjoWtZSAPAfbC8iZHn7vs
	+r7JSPdrextll8yaypBOeU2AtY9QB8F7/np5x0+bQrFzBSElYVrbFISdXdpFVHMoZTYdiJtPSby
	awiHWb+0Bxanf8JQ5gAjlZc/bx2iwUUXarAVG/YPo0k0qLlPfQe5lwmmf6k6gR1G7PI/zyTst6A
	==
X-Gm-Gg: AZFdTZd2K75Rlx9JTpPXLeMjqhsNSfUlU6iye8rGzULXfL297UgSErWVsBFyBGGrsh/
	oDm5gjYqpWJORWM3eRbEfjEm5Zif0WBflems+pHMllUX2rdpnSVQszSS3/9LU0cKLrDiMd1PZkb
	3Y+V/7icrlLxzpFOeCuQSXw21kMdReoNX4hG+rPSzAkWcXbMTfIBbJZ99qSN7X2ghbNpym2N/Kt
	2/QFHc5AbeM2n/mAIru5r+idvQ4owXC43C1UbL9QIcpn5ODpSLWrD6X87u+dQGekAjxSmO7ZJu7
	il0X4yuoFxjgwuru58Ut8OTik4GNY8u06lgZDn1QFdDtZrq7qcuBzPpffeWawTb8KePZmBr8oZ5
	0pkb/M1ttqrpVUjjneykGHTxOcUXdDUKKMDM05rQj4tbDIn0b/OsqDbXjCtSeJUA4TKNRl7VxXB
	/IUTgslxKN1MLHPGDy3ZkQqkqjkLfXusjUs4334WUOxaM64LgHHq6OtXuV7GdgRg==
X-Received: by 2002:a05:6102:3fa7:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7daec810c10mr8081505137.23.1796656639507;
        Mon, 07 Dec 2026 07:17:19 -0800 (PST)
X-Received: by 2002:a05:6102:3fa7:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7daec810c10mr8081475137.23.1796656638987;
        Mon, 07 Dec 2026 07:17:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm23394091f8f.46.2026.12.07.07.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:17:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Chen-Yu Tsai <wenst@chromium.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: (subset) [PATCH v2 0/2] iio: adc: rzt2h: Make POWER_SEQUENCING dependency optional
Date: Mon,  7 Dec 2026 16:17:15 +0100
Message-ID: <179665663201.71065.13161175594880949024.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126081155.501493-1-wenst@chromium.org>
References: <20261126081155.501493-1-wenst@chromium.org>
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
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16ce00 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=cm27Pg_UAAAA:8 a=EUspDBNiAAAA:8 a=YwRHuolzgfY85gwJZ54A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX5+tyxiILdL2u
 qYXUsxD3+T4xxEsIgsdsc/szloY+BWrvLTU3kZwDyf9cujj5CVByUNafPqrwOIHYb+oZFhLumzX
 dZYt4zmRszGjqm+U0y/qPk3t7h40LnJRFikHEeav/Dn5YMtKbrfZ3ebf+/VynIzB15gmNeY6eoW
 7xkabU+sd/X+cBI0SBbKaEH4J+5bbUm1L8TIOscBiHnxsKRnNB7mxu4NJC+FlOj9ashxh0NTB2p
 1rJk2IFjPECxPPm+3rgf2+OVS0nXWC1j08hVYPiummSskgA7SVkwku7nDFzDLlnyiN12YYDkqd4
 mXtEBL84OuIWeJ4u/bkcRfo3wHGNhSi6O3tbARwbXbhY7ozDZDh0o5nKNtvc/RmM2NBKgKIxBUA
 yp/lJA9UsJ4tmo0Sy1mBvKzsIvkU2DILBaJsFwxahgjOT3Z0Y2qzs30ZM/IVc8RbRQ2LjptFIz8
 EZU2OltqjczADDdsB/g==
X-Proofpoint-GUID: eG6mM4VFmAFbRGiiO3mu0cxzyWr_P5ws
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXyl7ppYLMgG/1
 4LITQ+hj9+o9Eo1sCjwayoNtU2+Q32seJDvlSxM4jqWhJo7g7qzhvK+DarlrPnAh6OTk6JbGfas
 GlIcWcrI6ddplQHZf3YJLa5erhTmpMY=
X-Proofpoint-ORIG-GUID: eG6mM4VFmAFbRGiiO3mu0cxzyWr_P5ws
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050


On Thu, 26 Nov 2026 16:11:52 +0800, Chen-Yu Tsai wrote:
> This is v2 of making the POWER_SEQUENCING dependency for RZT2H_ADC optional.
> 
> Changes since v1:
> - Added blank lines before return statements in patch 1 (Bartosz)
> - Collected Biju's Reviewed-by tag on patch 1
> - Link to v1:
>   https://lore.kernel.org/all/20261123113755.3033436-1-wenst@chromium.org/
> 
> [...]

Applied, thanks!

[1/2] power: sequencing: Allow desc=NULL in enable/disable stub functions
      https://git.kernel.org/brgl/c/1c045db66390d675dc595e7ec725e1e7bb116d75

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
