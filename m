Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657515;
	b=KdhMg34HJjWC0TuvqULClIPK5ZXDx1ScZgjTHY3NTyPg9Dhd6V4rBNsmY9TBNRlxfK9+
	 ffznw4YMEjkv1Ch1nAPeWLrQGPhCjltGTcfQD4RCX0J70TgKMDY97NoT/BKQErAotREY2
	 xJiKoZ3rBW3sQHmr3PQ2lqzEPw/LnECYDSkeDY32PXuZBY0ipXPdWz2OHuxCZyEMcppxT
	 xA00J5IfblSEtNBe1Y2VK5h+EzNRfWRDt0ls8RDRZVv9M195pp2CZg/i8JjGXdvcSVeZA
	 hEFmuH3yZ8usA1F3eVjnLy2zo44te8VEraAAu8r60nq0HZzZJ+OCR03bbjrLVYkSfyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
	b=poPRR3DhJ1mntg4JO8nZ4V5Qm7wK2iXFIT0Rc85ULYblE1OlnlvCBfsbqDT3gdnh9+NE
	 cjZyEdzk4EzBygcdESIyj/2KAfL9h/setFo7MUnCJJulA1QWQEps1hGG/fr1altrjtiri
	 e/5XKlHBQ5kUS9q/fxECqC9rybW9mhQm23fWBTQN034h4e6doONeFOYMHZnFNVbVQqSPi
	 4uVmC8nyPPzD3MEKIqWBUw3C9xBJ++G/NiP5yIvTQB8gKGqCJBsAzJSX7Xa5ecn6Mn7ZM
	 xbVXsWwvNDwYjTVrE5rJhe+bSPeAQbNw0NJcPzDTcgGwpCI/wIr8G0qS7v02ylYAbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avKqmkmS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aW0XgttE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9F0606A33E
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 15:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9F0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avKqmkmS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aW0XgttE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVnPr4120463
	for <linux-renesas-soc@vger.kernel.org>; Mon, 7 Dec 2026 15:31:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Cr
	m1BKFDcU=; b=avKqmkmSNozCQNuSXHzyyubxgrpixi2/j+OXN+bE+4dupUWCwhv
	AbMHsLqEiu4kzR2dbVoJTajVIHblzFONBlZD1OMO2SoeZIouO3btDg5t9DhfKBoR
	c6CQmwIKVubPmRFeqwH3YURnpTyrnoZtDgjVorcwM0aqN0HAmKIWMX+k9RMsW5PA
	jSagLm+HUGtCbxZcdBA9ZuoYt6ndwGO+Y3wbBq260iYko4mtYgK+nMASR70YrL//
	uoG8SmShWvugHR+rDFqeXpYnYGWUvR9NVFtfi5wG27NdCKhqdVFBQNUA5WhpXjCJ
	/NoOTldJ7nAHOnDydc6gAUVG/E5jI0Vhofw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh13mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 15:31:49 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db0d4cd685so1271781137.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 07:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657481; x=1797262281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
        b=aW0XgttEpSstrrUREuRJSSF9ocR48dLNKChturjej2BL7MLxUSqcxItovY/RBoKyFi
         H+6J5mOBIGe/lzmeI/oUghhQMa2Y4KGUphdnDSmEFmeHbttiWJNbERjgA6NDsYd/kgrI
         SIYOxAu32nJoPl8h78ug6K3q/mzaIwu6mEgM9ledERY5F0Hl6XaY9Jz94sHgp3QJR/6g
         p9SdfbdwkOAkHYqnLmtGf1n+kDYH+h6EftYWWBpaP76TBnnhXFmw2iw4cI4Ao3r65ync
         +4yHw4KAW43BFX8PV7D7Mh19BzmobEjlbl2Te7sOPCad9KuI+Gv8qoOAiTGk2QNOYxVD
         rVQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657481; x=1797262281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
        b=Wo0n5GRfhtA9tDqlMffHSETZYPnNJ2wiajGI84984SPS5+ge6HDCIejWAlVBOQW5WK
         FuX0tAhPxI3RmyUpDIYRplezaD+tAUZxwC0ZzdFY/8O9TnLL7Wd7BIF6muFXCjhv1U9z
         GEtm/gP4eVagqEBqZnrFt8Op6dsMjMbUr8zd+kIbPm2baTD7jRMJs0FJWTCxi7yv0fad
         KYEiQNy2AZkqU4XW893V6oxjJmbLErOmo/ZIzjGyt71nzOuwQvvjJRAVCecQc7w9rKZ1
         yDLbrL0/dAjgVIWtp1uEb9AZbXVUCSJYCRaGJfoKZ9qR6lyv8h+4nc2aE1hPKnATJgwI
         CoOQ==
X-Forwarded-Encrypted: i=1; AL+hErEO9bzVNkxU4qfZs1dVxmfbZHYFSmaADSZ6rIyT2if92h7tRBLmCKLvPW9gkH39+0Px/8qSJ48cxJhDIDOUrEl88g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVzj1e6lxIMRL3SHRVo7LkGNzgqYc9U8OvuEMyYHRI2vQnRgDt
	pLKxB0CIfd4UE3RbU8URb7WvMHmizlbck0YNV4eIy0cdEHIxG3t0MaaoF6fRODFXlXqXwhGuriD
	5FsIPv7xL/QSrAXeqb8mZfNzMO3WZXiMtAgd/T/9Ao0HRUTp5ABAbshdna2iZ+84eTEItWQwjTQ
	==
X-Gm-Gg: AZFdTZcyK+weG5U8W5dWu/6/eMH0bSoHx//r6IwNLLWer+zodU+ZlL31MtAKNu02v4D
	76pVtAFoq1nTWP1xFA0bY+XUJToNR9L7BGhyjzU8AM66TMgG1Xhipqq5y4vexoVhpmT2h5dZuZS
	jin1nRF/83Znz+bDOvhLWU9fzBObYW56JYlBFYJuo4dfs9E8Ph0RKcRlIwAwo7QEUWXFjQJCou3
	9eaEtidne4xtLkKlqk6pnAZBZUHc6SU83B9wcrfg8dffVnNehvtV2rwOXRHyKpvnprYVWCW0aE0
	0JufqlodiHsBP1YxoxW+QGPVveG7z91kLbr8F4VdvoGQiEiixyspv+8np77hED6bzrglKtHnr4+
	xx1SGmLjSE7JHLn8m4D6btisBnwTpFg3leNXOsm4evomimZMEnWt/V2BYJA3oF+CHk5/myviYXN
	XsP2dQKnCT+9uOWKZErEWaW8/i8WKO0X9IBz4GAFMKqu7z9j2OtpTFYdsG5mGGSw==
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr9567019137.25.1796657480665;
        Mon, 07 Dec 2026 07:31:20 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr9566964137.25.1796657480154;
        Mon, 07 Dec 2026 07:31:20 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm24879907f8f.33.2026.12.07.07.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:31:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Chen-Yu Tsai <wenst@chromium.org>,
        Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Immutable branch between the pwrseq and iio trees for v7.5
Date: Mon,  7 Dec 2026 16:31:13 +0100
Message-ID: <20261207153113.71737-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: zK3ZsP00E5-AKhEEKtyZQrohbMYlpVqV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXzJlowxs7lt1c
 lqwQey1ShPHfRHY/pI4cTuZra2419vI6Nhg1pehFOqCLSuUYxX4mbchoQBMitM7SLUiMwKsZ0GJ
 WK3WjOgcdhhfkdtXlQQfifjmfstp/Js=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16d165 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX5WooXE4WXpjB
 zDPpqbA8APOyUeS28pfGpsRj9/U++lO3nsOUl8UIP7G/q9X1/el/hh1Qkmhkhk0q+06tDebd3A8
 5NHUWWPLJKjiTMo+ZZHkucvGtDlKALEB/Rsjv+VmOQKal3ekVO9jk8jYV6hteRdcfNQJJ1mdoh/
 zfPbOIXOiF/s4lAtog+CELA9cn1QV6h/TOns12CalZ2HyxF2XoSbXhFnjgazwlEwMyNDP1bbCTc
 kW8OXGqn4Xgm+L/BQVWhCpMAv/Pxh+ww3Hi27hrxemPXSNAzMFDDbbODml3XRU3IoEakdIGvrYi
 XRq+fVbLQGkO1+gNKeKGoNsKwdQf6li75aPqaY+PzOzmY8BFHpr3WrLgmoeKDruB07FkLeByVlN
 yZ61SUSvBk0UtBO5uG7S9bR3niFX0HjQb239uicd05yYGanB4P3VpvVbku6SiJYjbKXRdsaJLas
 Q5m8XeZB/qWdUukYWWQ==
X-Proofpoint-ORIG-GUID: zK3ZsP00E5-AKhEEKtyZQrohbMYlpVqV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

Hi!

Here's the change to pwrseq enable/disable APIs from Chen-Yu for you to
pull into the IIO tree.

Thanks,
Bartosz

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git tags/ib-pwrseq-allow-null-desc-for-v7.5

for you to fetch changes up to 1c045db66390d675dc595e7ec725e1e7bb116d75:

  power: sequencing: Allow desc=NULL in enable/disable stub functions (2026-12-07 16:17:02 +0100)

----------------------------------------------------------------
Allow desc=NULL in pwrseq_enable/disable() stub functions

----------------------------------------------------------------
Chen-Yu Tsai (1):
      power: sequencing: Allow desc=NULL in enable/disable stub functions

 include/linux/pwrseq/consumer.h | 6 ++++++
 1 file changed, 6 insertions(+)
