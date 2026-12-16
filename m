Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451168;
	b=QS5apdyxVtYKqm5r2iD1YCfS184OsEe8f0NUupn4a5dAQYUp7qThK5Gg0QPlduPvdbUD
	 Ut2pD771w7ObxOlAttLYmlkN3u3B40bo9Pp3/kPHCAfC7koG/cLD0UgyW749oOyCTv2Y1
	 8JTBdR2uQXwCS8XBPkIWbYc0gjRw7CI19CXt8OzjYlToxOykytj+e8e8U3yMl2kf6MhKS
	 JiwzdKTaibs5QQq4RuJPLlbAoqNXCbxzNQNsokwy5kGnrnV4ambhEUV/0X+kjOgFcx+/n
	 w2dJzOWn/TkY2Idrh5kRoMj0cFCrSP3De0OTUY6MFGqXGxW2lHC/ByKQ22MCQvMBPTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KTRm5fGT4omEPxEGkyFDXDcNPbTlfaVSamLoWdpZHlw=;
	b=WXVC4p7SwHDrulftHZfTM+Dv0o/j1z0zLoJVvdT4fgnVkLx+4sgAEK86wq2BPbZLiy89
	 TXldOqxGeakckECNTfycoTG0NkgZf5LVU5D7kVkGH4LQ2egaDOViTFyuQxFx8UL2OeZJp
	 iMWZoKq8b8625eP+vksLg0f3jnxmnpLJ5c6PaB/VlJXVNHllnKJzBajJQjVhYsSOQ70ON
	 vprHOECicT8ygRoGDXIxYWpQytTMOAukMDi/nTeQpxFVEAgL1+rtTH2oc2e6sz/FLw2g1
	 IZ+T4vli2sqAgop7mSpEE3PdS3iFkMOleNLmeyBx1RqFAxS0jRbONPACs8Pnwe0P2nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7eKTm2l;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049DC606A320
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 19:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7eKTm2l
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso110785e9.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451165; x=1798055965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KTRm5fGT4omEPxEGkyFDXDcNPbTlfaVSamLoWdpZHlw=;
        b=G7eKTm2lOisOViEZT3vQOGcBKiIaJ+CqHvjIOmy7doshlH9OfaWIYeHDFIM4LdVxWr
         3u8phRUSCim2kctez12B9OqINHMvRlaK1//nSWoNhfR5SewlDkuwAMn9hk+E5p4dEu/6
         7aWRg3hOlSaUcOBkSoE3OKX5s6s+EbnQ2nh5Npx/8x4tf6wupUHzrHSHzwrIoi0jKtL/
         zJl8O/crOjOh6QSfF01k8B8MPVmuUazigPD78hAiLuThRRO64aUEGN7EXIYK6jWGIXL2
         /3TAQFZXN4nojH9BqF1GozkQpe68Eqy4mM1GvoyegFgNESjCSD+Cq9+YvNcfgrXCwnyV
         63+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451165; x=1798055965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KTRm5fGT4omEPxEGkyFDXDcNPbTlfaVSamLoWdpZHlw=;
        b=dajPIOkjtnpIWOWGxkbn9+BpHfZnTNVvsvgQ/v72I8O6uYhLdZSjPcYo1EnKp5A1Pu
         BGWtFkxrlcZsYOisAyBfeXvM7V1sIFBcHLxF1LZlg/os2dCzqi75n7fRaEYqwNqrL9mC
         0KQq4HQcuK8Av9D4RKLCQRFw4hCZx9P590ERxf/2IKnkbgJJPgIPW1FOac0Yzs56Xuq1
         AN35D4VhewKolTPFC9DYyHPU/QGBkU/rOxU78adTaStrt7zf+gk+Mj3bFHpf0a2l6rAG
         VUQ+mR0N5/Ua6nZS45sVX2OkJM35cBOz/WMobcRvPCpwh4nWfn2iZSlyc4tLd26eaXYs
         4E+A==
X-Gm-Message-State: AB4q+uFqP5XDY9W5GDQ13Df1gQB+EJNh9OehJYG/q8d3vWHHK9+uVOg3
	aOs3bssl/KKBWnIPDTnWLHVDvqo/vrbkkDHaQ2ML6iC+IHhd+TK6QcG4
X-Gm-Gg: AZFdTZcl2xTpV8G0mMQJywZ9prwHdmhZDkyVKSQc487r/jbqke1sIB5cvm4RBobcZ6B
	uicZv9J56td9MOZPA/6rVp96l0+kxV1HAUZdhq/Io1GzApssUs2mVZpJw4bgXab2Ex6GmpWrd+E
	3ahJOU4JeySf36Zmzcm5mWVs7h0oeDghZQQGjjced6Blw8yNmfEpVJX/uqhoh6NiA0P4EZrXwdB
	Pd3bMxA4jeXohuxe4iy8bHYluijqqPkpAvQvGmoFU37hZJjtDvaRf2h9ahJUj6BMKi0Gop9JlZ5
	uMa4IVIVivdAEUI6RMCf15d25D8k5w+c8fstUwiplc5L4Gg6VX3Lfmm9HT391gyDW3t+68h4KzJ
	flxemye0LaBABT232INYGatusZBZGCL1mCv3HsVrbdV3XFpmdLaCJ/HSvlwDkXRE2rsPZ2upirB
	Yfpq3Ld6yiVqet263GUhfgRayrGS2qts5whPM9Z2zhRWDBCLeDwdXWj9D2neoEvA086E+bPhQQW
	RBUYIO+n5SDn/qdz+5l1FHYVoJgOxRDra34IAQV0ilAIkCJIunpWyuNiSpS9gQ2i0C8Wi9a5S3Z
	vrG5rZWEb8mi+s3xvN9+mB2zrZp2gceILKdYSepPSOTn32OjO+vd4b4XND88b4KAxTHcpZ9T2FB
	LX18TWsiBeDiBCaMqdw2H1/zbrIS8zTixkryozplWKJtDyWWbV7aM/mmXwqxVWcChq3eNVaKXdS
	QTW3vk7Vo12nxoRAzpHh5HJjy1WSU=
X-Received: by 2002:a05:600c:a08:b0:4bd:9711:25ca with SMTP id 5b1f17b1804b1-4bd97112749mr45775615e9.0.1797451165371;
        Wed, 16 Dec 2026 11:59:25 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec0fsm32242835e9.3.2026.12.16.11.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:59:25 -0800 (PST)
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
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 0/2] arm64: dts: renesas: Enable Mali-C55 ISP on RZ/V2N SoC
Date: Wed, 16 Dec 2026 19:59:08 +0000
Message-ID: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Hi all,

This patch series adds support for the Mali-C55 ISP on the RZ/V2N SoC and
enables the ISP and IVC blocks on the RZ/V2N EVK.

Test logs, https://gist.github.com/prabhakarlad/6328ff46ee624b8ed638664389df7141

Note, binding patch for IVC has been posted separately [0].
[0]: https://lore.kernel.org/all/20261216194727.3026064-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

Cheers,
Prabhakar

Lad Prabhakar (2):
  arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes
  arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Add ISP and IVC nodes

 arch/arm64/boot/dts/renesas/r9a09g056.dtsi    | 47 +++++++++++++++++++
 .../dts/renesas/r9a09g056n48-rzv2n-evk.dts    |  8 ++++
 2 files changed, 55 insertions(+)

-- 
2.56.1

