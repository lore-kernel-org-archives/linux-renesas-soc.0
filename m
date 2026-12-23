Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063640;
	b=ivZdYtusUVUmYjAf7qQuq6HnaU4O4aabDH6KmedcsV5b1vl1QzKE82Mi1K5a7N3Tf2Y6
	 61oK/8v2nav8mgM51Ujd8ZQe8DNG4vaeEIIDWxQeA1DOsfs6BsoQLJgKo0k8VwgJ/90dv
	 53c2qxrxRgczfUp632MsCQD87F8Tmd/98ZqbizuElWGjXxz0PJh5oKYfCRFl0vjAuRQcq
	 IOJ3dfaaur2OmA+Cqtb2ATAr0P0Jjs7ZChXCYlepHev14I0O6GCL8lflsEiglmIJSeNuU
	 B0XyCRb3DUrXASv30NtS4RAc4LcwBS5TOyO+pb/fNcf6jf33zuyMj4Tnz8yHAuOm1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
	b=PtWVr4jaPzc+Q+/4JDOjlfLQWT1wQ8lYv+QUFebnugflADCxscoO9tjyrt6U1aG5/wYR
	 MCYVIcxAWLO7l0lOiEMP9xWEcGUHwmNfdH7Xg4YeoDkbVmKa8IK+XDxFPACSLxrEilyG5
	 tdwDWa5zUcKZJoLCMiYjCGy4JFp1eRiN1mCpLuiaiwEzpyZGd8TSXLvzyE84csICYikQx
	 1JIeTt42ilvFRqrYq0/wzH56Wfqqt1cbCRte7q5p28IAyHcIVOrmeilyvNqYa9I1DKcub
	 hWE3O5i2vOnUewZ0IPeUaYgoPjBCm51MKqIcBB1A93BJQId/arWgt4stYJ02mbYol5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPQ9NWTQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96389606A31A
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 22:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96389606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPQ9NWTQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1849522f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 14:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063638; x=1798668438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
        b=qPQ9NWTQoUeWOAc0FRQWFh9YHyMPDWc3jtWhAOQz7hCke+ABgVyCT6QOTmscvAHe59
         RnO5Vj02RX/NqTbJomx/7wlkqcrnQw2BVJ+PWkrl+3+hX4RtaM8MnubJO/yGUNA2ejGU
         Od/0jRTPvRiQCbndhbElucvWl5p6o7rA/Q7QYQlK34UrnEEwhnSPEh2fHejixJBVyq1y
         kqB1/aCOBx6/i7eLVKBpiyMO95rJBZWuXK900UVXJNOytPvWclVeed3sBM01kMgCQvgx
         fVolu9SW94QRYZ7dAiywC2ols5dKHdOhOVDuqjN5nV6DNG4YK8DCi/W54wJBAPy08qGX
         e70Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063638; x=1798668438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
        b=nB8vuE4wSe2orO/T4geZ+Pkuu82GYwj88ygMmazXp4/p6IFubJfCoLTdaOgyJueO6t
         IaWoBPLPc+fAuNeZ9DYE+soiugiJqTHikWKfAh0tog/c51YgcKjiv5BiztPsd591NZvB
         5h0NMTA6MfN7VhMWUc3V1a0RtX1gxeiEONXqNFbUYbLhd7F1gG/rwWeCY/L5G5IY9DaL
         QMnoZ4CDX68FKd9ElIn4EDtRz2/ib9RBXzoMQ2R5dZ2PbobdQkfiww3Vl4m4359yQlrj
         qxV/3sfnYO0fU56RYZZigTRoDXewwhj1wwADlpqBba41JFR4GfCjji71b9ycmQol7ZWu
         eduQ==
X-Gm-Message-State: AB4q+uGKOtaXBlBN9fdxNjLjV9MLuaQxf5xdQky4UPY5u5CcY657xDe1
	6b0zfT/jYo0s3UkMQRpa8TcOVq5PRzGl7gtP1cl4Wyy31FhjB+Hssw0c
X-Gm-Gg: AZFdTZc+8HZKTWRcVIKJ4QJN93cms/qKejf8XcwfTgxfH0f/qXOKj0vWJNkPperzu0t
	Rf7bzFBKC50f3RtmgrNyw0Y9qw+r/y38KlXd5x3JQ1aUw5S4AwgEAoIXi9wRcp6k5IpNzfxYcH9
	j+diPGHXxuFbisJVBYFUAPT5jzYl1D7ts7nhBZeHHqltCtqOwagAf9kGCdeIk5DIw8GhSUwKrSJ
	RzM+89u4FXKySupiu3Pi5buhwDDPJ4+4I+52dBfk5fjmk+6EL5VP2/DNkR9bPsIHAPVd4OPQH2A
	m3ypBX3VswuuQQxw/CpN6ot1OCVy5Iu27+L9iGW9jNCF8ETTxHwQsWPcNJzucpuwdRXhxUXB9Q0
	Oh3SF5oHa8uaZbbrkZJaOSoA5H7gyRToG15SrhR1F1BSMZvTkQ9NQWMkRKABENf+kedCDseVzVl
	SY30hVaPbXJOCuvqmjhqxWMS4sLnNYJVVtiVedYRm4I+W+aETmhhuJb4KXVHrBbs8zmD/kaWC0p
	dwxPmnLG7hm90G6X8KxBjyLRwQ2LX+2e73vzJQTIF/ris2qnINi25xbC2Qhf+/LK6ip5cAUdMKJ
	Mz7FBJZiQc7blM0wj1G/wGUqgxu+P8S0U9qeW8IOvcI/71FxmrMle3ut8/W1H78Q0B78B2YEP5s
	sh5D3AKB5+eAkeTfyHGwnwupJi9VIgOMON6ixaRdI4AMZT9+H/3oakF3C7UsJwdSazU50Y+GDdl
	2rBsMUsg23jtBH1qBqciIm+FT+OXyhIA==
X-Received: by 2002:a05:6000:61e:b0:4ef:d98b:c084 with SMTP id ffacd0b85a97d-4f00dc0148cmr14955002f8f.23.1798063637829;
        Wed, 23 Dec 2026 14:07:17 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:17 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 0/7] arm64: dts: renesas: Add ETHSS overlays and switch support
Date: Wed, 23 Dec 2026 22:07:02 +0000
Message-ID: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi All,

This patch series adds support for ETHSS overlays and switch nodes for
Renesas RZ/T2H and RZ/N2H platforms. Patches 1-2 prepare the current DTS/I
to support the new ETHSS overlays and switch nodes. Patches 3-4 add the
ETHSS mode overlays for T2H and N2H EVKs, and patches 5-6 add the ETHSW
nodes for R9A09G077 and R9A09G087 platforms. Patch 7 enables the Ethernet
switch on the T2H and N2H EVKs.

Cheers,
Prabhakar

Lad Prabhakar (7):
  arm64: dts: renesas: rzt2h-n2h-evk: Share GMAC1/GMAC2 pin groups
  arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
  arm64: dts: renesas: Add mode 7 overlays for T2H and N2H EVKs
  arm64: dts: renesas: Add ETHSS mode 0-5 overlays for T2H and N2H
  arm64: dts: renesas: r9a09g077: Add ETHSW node
  arm64: dts: renesas: r9a09g087: Add ETHSW node
  arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch

 arch/arm64/boot/dts/renesas/Makefile          |  44 +++
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi    |  78 +++++
 .../renesas/r9a09g077m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode7.dtso |  28 ++
 .../r9a09g077m44-rzt2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    | 125 +-------
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi    |  78 +++++
 .../renesas/r9a09g087m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode7.dtso |  33 ++
 .../r9a09g087m44-rzn2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    | 126 +-------
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 293 ++++++++++++++----
 .../renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi    |  31 ++
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  | 175 +++++++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    |  89 ++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode7.dtsi    |  89 ++++++
 .../dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi |  11 +
 .../boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi | 260 ++++++++++++++++
 28 files changed, 1300 insertions(+), 290 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi

-- 
2.56.1

