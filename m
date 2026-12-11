Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002876;
	b=C+33CHGLMShgS1pXdP+fcNTKFpx0XHJqIvBYymPXEdYw0hgbJ3cNALH3EdjZfihrZjV6
	 k50ZsT/XlsUVvPmu1TLwgP7VhbrWvLlR1naojq5ew4p6yplhze+idhBRxona9xJX0k5xt
	 1chtT2HrzACQOvCzZU7cGt9KdR7mOrUZqZclSI8P5/gfHVUjU1VD5u1zqYZ8IVM+G1xF5
	 hZeISh+0DOl2hyzmFlG/80YUkYs7wNayrlrZG0Y2Hxn9sn6T6NPmNodRIHMRCeVsapb5R
	 ff85utAJocfbVOI5XikR13VuzQssU/1H3Wq2UImB1O1KeXzsN+W4vh3PUfYNzPIBPoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
	b=GWZKyDhafYctA8RC1Zw6KZsVE85nqegPGR30bGdVIXu7LOj2feLICku1XSxy2iHV/++1
	 7RgPNiD0KDHCX7ESaQTumi9dj5zIBWMn8DIgEtQg2aULTf3wmJIPt0MVZe344pJHtdlRr
	 gcrBodjISk4MoW1gCiNZtPljiNubgbeqq1K1KrFUdvFH1vYxCqEWLSCjXvc8DrH41TYqn
	 WT0KhVF0v7kLAF6ih8yFGvgKI1G3AivjYjPeTGQULXxh6Jp4hXDvkYjVBm5OTu2RyT62x
	 0FiY2f4mPeSvnmmMaynfcus3F/UIObU9FPUt7FJLux21k/XIvuzgyoOWxYDABphE7Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCFB606A329
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 15:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCFB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvHtY946330
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 15:27:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=; b=pRqPBwn41FzROLwc
	Dm39VuZ6cjd2ev5V7ChsVjrXZYFueUMG2saG1WStC10lz1o1kbWgEbJCSoM8ZE7F
	nYx7TpAIIrQTbh4SzhH+0IYqgaGzG4FdV6p4YfLFoH2IbDmN7paErDugpS9iQYXn
	hBJOgtvnVdywoJNFQA0V+ZaXHMrtLg7XfMfkHqMfjZdUBbdmMyMgQXQUkJGCbd95
	77hCwTWco0t/sWCokOjdNTYAPovnOzTOqRSj6ReO/KRWNwHN0fbF++BuDUp7VLsR
	MKLBc2Sae/dmPsYuYLXEsL6yHwnzNaNt/ZenFP9W/gaqyUElxILMTDaDLEley4i8
	x5U/UQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8huu0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 15:27:54 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9907539aff7so761408241.2
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 07:27:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002874; cv=none;
        d=google.com; s=arc-20260327;
        b=YoxsvA2v+nMMHlfQ59BsIXOjYDIdnKKHx5BxlS3jqBe88DK75A+MAj13YRKx2EeQHp
         629MXIdjRVGttZYm48x/G4p1G64c9QGgC6Jkv0w0p3qLyKlWDN69luceoqQwiIjOi4DR
         KpBW8VCZFLVEswGz+ZNBDlcmzs/6mHrQUi300sIuYWPzwxpYtAcvvT0S4hGTF9TF0ReS
         0dtbWP0+Yrpp85O6rHdOva8NG8hNpFYKQKQA2+KTsKl5kxwY4bCf9Y+YGGnhkjzO7Ltl
         c1lHuAIVMDLoCe7K1hEtsoM5WWaAF5CpAmnGwc+1Fb/u2DrCsew2PI8/ffjSXcT/jLbY
         DE+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        fh=LePsdmvkM4xd4GQMOve1HGDtT9qACtjYPIJ/2adcRIg=;
        b=KTF5X5Nse0+XGcHx8LQ9CiBudmquTfQEiARybnO/MWWZgVrOtTKaFaYxGuq80YYfy0
         XKBpL/P368ew8f9r5YTFgfeezwlvds0DPZfRlBZCLfFZvDiMPV3aPtgHZa66tHpwdjHO
         Af6p4W7c3rrF5wKEI6MTQykwgF5Ac6Q7iU3jiaBiivQWbCpGEpvu4/q4uKlbKqyhBmIo
         5Rhr4stU/EiP5nm6Pv4+JIDeMv8/qWJ8fXm2073OzOnN2UmAsdF2PmEAJHNL8NdVymx8
         XuA5Of+5AO76Q3/jcsNd6wXd+1QiHAZ+J8QpPMS4vcxpx+9swcrNvoa42viATuucSBao
         2M5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002874; x=1797607674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=KRtJ3xVoDVwnZZY2DMV+JZar/ozeKiMPwkpOdtq1uof8Zfl5W06EeoZdaTOkMb3boY
         mJtHwSFpYgshPfR/oG9LeOveUusQyiDapYHbhyE2XMGsKaKIwBpn/5LEqoXxKpmnSlJC
         64O1UIjrtW2K4RYqmQcCdHQijne3k51xqJPxXnJnVPgNZtco3XZVEEhUQ8OEH4VqLurU
         0gwdf2km36HqobDumhoxnol5vv/3gyw7j9XdkSx14BrfhXQygzdkg+PKj2SP+Sp1H0DX
         f0csdqRU2m/MMpVcWLiYZeYp3WYwF6FVh/LMz31FHXFAAYxlhAe0S6phdXpyaHweUZQC
         eKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002874; x=1797607674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=l7ZIguNo8cWjUEAE4d+eLJ7RyQOU5OFyG/Nk4rKTIrWbVP3OLb9i7ZIa4g8J0ErtJg
         GZmyo8i/9Av+yRroEfKP2tYrs+mX8k2CO6/68iaWBe0E5I4uZSaUrtXxqUPbtcSN9wdA
         f91Nx6UZHKULwJnrG2Z8BomKiJzlbjQ/UlW2E+FdIH9b/xiaqu6Z50mxsE/PuS+jfTIP
         LALE09Fj7f9GzdYM4ESPpbdrQgNLu2NQpqC1lJ3feCSZDh8ZFG3RkDdi3k48l6OnQg4t
         6Ybq69koKv3KG994/jYAipYNCL1gqYJPs6krj/65lV3emv3VtlIocTl12i9HQWMZKwWM
         PdOw==
X-Forwarded-Encrypted: i=1; AL+hErH86snUvn8neoP1xOY2oFYA8G2UjKqFHXWnsmvGoMn0bIufh6YtxtM98CpX85c13g76K8qUgRZyqxpeHC5i/59A8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uED5YBZid1FYhd5tFjLlelMrPIGnOYzxkVdchh/kA9PhS/gndeB
	XBTDaDp/RSB6eZpHFqCFhCOpDphpAjvRguSQ1DjMCpDpeBoySCKxok3Ne1WPEFNZB//BSDM4DGz
	gdSv2bxZDoo7UveYCrGNsBUG9ramWMCT1N7YLyktDGjoxzRo3IpexiiapimdRSfL24oxfBR258g
	H69QXUPziDe0Mrg/JsjJNmaxhNP2zg8rNldGAfxPsxAmrczhwZ
X-Gm-Gg: AZFdTZdgxFhUcljmd31HLQ6suxqAthLOdAnAc9mQfjWucwo1ki73qEg09Ys/zm/uTZN
	0ncCRSXNX5vXM6umeMYm9Em3VOIlJch1P9mfrY8J+l04h8p+gmLfRWvJQwc7jzU19Co/ui+l89h
	4rVprb/VAEBGH3DEi9zO/rGRHdVMj+/ySljfyUqmGFGouOuwAP9WsKJXJmFjxrs4lycSrY
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7db732f461amr2462165137.20.1797002873922;
        Fri, 11 Dec 2026 07:27:53 -0800 (PST)
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7db732f461amr2462128137.20.1797002873420; Fri, 11 Dec 2026
 07:27:53 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796043912.git.geert+renesas@glider.be> <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
 <aw_55_fD-XbwhzjA@ninjato> <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
In-Reply-To: <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:41 +0100
X-Gm-Features: Aa3M54owLe59LY_V6JwaEudtqdmzTd_R9QaJ0vhTPTfQXhNrkOBg5wmFAhA0nfE
Message-ID: <CAPx+jO_0PDx1muiCncr_t=kQsLmGWmpkbfNR=x37A1HasKqm+g@mail.gmail.com>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
        Vinod Koul <vkoul@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Marek Vasut <marek.vasut+renesas@mailbox.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
        Paul Elder <paul.elder+renesas@ideasonboard.com>,
        Cristian Marussi <cristian.marussi@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX4e5TDIFTQh+L
 v9fbaPp7CGpnUx7S29gbomzlnpZQrnqLXwnquT4YxRUHKzGX6NSutqAVuvv/dgeSUwuoejKAT+x
 SJwpLWG9xnw5wAFjMOBJdsobgaFLYNlFflQQJjHXR1JaAEeFV4bwjGZhiXZEhbciJTamL/aY3nS
 FuALpSgXuWRRuZ1BapPmWxtJVyZKQVGAX+ODFnpqE64CIQ2YCttr96OFEgf9kmAQEoynPVLTHtX
 NCXP3vm8iqyRlPEEeM3xrt7JUeuf7ZHcoZk5Kfe/7BnQVFUFRZRmqaUrNUEAnkB4RTH6lhJYh6P
 Ho/yG2ltx72PkmGKPCLPBDFW0Pstnc3YPs2ESDCeclWvKOLsrORuVHxIEpaXVBVwSInJb6dlSDL
 na1hMzK5vLNoYX9xFrnuv2CCAPtGZjyy2ug9TIn1pt8iSPEEY+XxIy25c2WY5bF1Ji/2SiP0T62
 doeK99PeoMvTMlS/7jA==
X-Proofpoint-ORIG-GUID: zjZgIpZYDql_xsihUTqpVeAKpzGtOUV9
X-Proofpoint-GUID: zjZgIpZYDql_xsihUTqpVeAKpzGtOUV9
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c167a cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=3tNNdRPdIHCmiYMDWxEA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX7zXmDTdpr7ia
 mPsZdnJVSxZk761o9NqcNaR/uvBJACThsZYp7h6PTkonC28Dn5uisTFwWY3atCKCIP2ATaocQ3M
 Qwc6kNrNoUnpcrFNWp2sJMAgSJ5tXUs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061

On Thu, Dec 3, 2026 at 5:52=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> On Wed, Dec 2, 2026, at 11:58, Wolfram Sang wrote:
> >> > Dependencies and merge strategy:
> >> >   - A targets the renesas-clk tree,
> >> >   - C depends on B, so both target the pmdomain tree,
> >> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to b=
e
> >> >     postponed.
> >>
> >> Are you happy to take patches 6-13 through the pmdomain tree?
> >> Thanks a lot!
> >
> > Agreed, these patches are good-to-go from my side as well!
>
> FTR, I have queued patches 1-5 in renesas-clk for v7.5 (with a few
> more r8a78000_cpg_-prefixes added where it made sense).
>

Patch 6 -> 13 applied for next, thanks!

Kind regards
Uffe
