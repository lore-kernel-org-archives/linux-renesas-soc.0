Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938934;
	b=v5z0eOEd+adZxTu7fTwUSNsoUwTvTLanYkb9xQfoDfeRMtqKpyx3r8dHLmjlmOSIUAdK
	 eS23bDYvu0bWcTeywojGwhFv6v5Cxz65y7fkwtZc0YORn71jTg78zoCkYeRuOUENIb1Ec
	 7Km5uGkxlNOwPrWqbLowDOo2TikIMDAsa0f7uwDywhVktnO7huxwDVXImVZTpJovM4Sas
	 A4r4JicszIF4QNdSfIGt85Fy6HvgSsKr9B44ghkUpoOKyzcQp0OSfQTszSgtXz0Spl1B1
	 DT1OTjPMOc+wcXl+aZL5DXW7qkXuDDRBNqZn93RudbPyrCpNMTNf4n38U0M0g9KTNLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
	b=rDJ6ZjohB8VLAPaKa3JqvXWoUYhOnBCFVCb99ypqXjX9qzrNzx+iFhCev7xZwTTl0Rkw
	 jtG9eTEiiMpcHa0kuRYK4Het+LRyl6fHEZX+cZ3piqTux4nwiCgM50LfQUk0ln3snZ+VW
	 SDBxWRFB+3nG2hTLyQSXkF2S2qvY1GhsXB6heNGZwavOgonxLKIAcb8Q0/yjZikVUlmal
	 IdbXWisoy+pv7IoKkrfXquE7mSblMJ6mStf909wLnJgPg/qC4ilagoFH1EjGkFH5v64mO
	 4KoGcAlBrPDfJCSm0uCQ0NTZGivBewuX9q0OUxAa737+e8O29m5cgW8zq4BBnbhTZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83996606A31A
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 11:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83996606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so356285f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 03:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938933; x=1798543733; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=wvS3NyZCDL5RFd6yiF3Y5yhTaRUCNU1/EeW6rg+r263F1fVS6SwGgVk60A/82KUn09
         Sg4mmJ7Kp1vAqqrJOZ7+s7xkxVeNmX/RuDzbUDu52Bd2RoaPjx8IV9YaIvGaxvOlFcPj
         4fIhxbwVhpG5XZknZLgpv3GQGg5fIl4eyayuXRNuvb3P6CTRQ6LAtOUG0JOCKZGo9z1S
         qjJK6k2qC+2eJv0/6giUDF6/0+6jbj46BOGUjv2jd1O/+QaeDovTIniccIZ8OH7wpOli
         vwmM4r5HhULqe0PtRwOlGiHEXbcwA0NcDCXO3rm4M8APuYpjnGL4RcPgu0pNdhpFadJR
         CEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938933; x=1798543733;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=1cDs5rVaN1p+dpfPSTm7OjpF9pc1MF4dJwVwYtVWebXQ3Tg6cHlQ/0bBq9AoZ8mWaL
         BJ7yR+KqqvqnBVVbganBD2yWTdiCmp5aBgS0KIb89/CuvhoW6sGsOZUswA6t31GQPLe3
         qbLpMBF3gbWHZE6ZVJcyodEgdXYO2SOmJpkc6xaVpBmESEBrG6Z4T8Q5Po0CiE2XGYBh
         ruKH4SO7sogBIhdMGZG6xSA0IA0qFh0C1Fh6g9+G9eT4hVcWR3ZF7hfzQGDA+HIihet+
         SzU3IB6BllSD2gu8XubxUl3ZsI1ODNc/Ps7dQwpFIuybFPNKbMZ8Y65ePBLCPdbQsKK2
         rk6Q==
X-Forwarded-Encrypted: i=1; AL+hErGBrykvLEWri2oDJwSCxIHNZJJRx5MaDw+URky9WXzwetoW18ALlHazQQ2lJMGkockhe733roKhfF0HaBS47Kr0bw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCwRW/3g7+G7JTFyhobtrNKZUZd4T2eNYHmiru1kl3mqI5olnX
	GeDZb5If/fDfQgQ8pH7BVk5JZkV5xQSVEyjvPK+DZPRrOVSq4fEtsk3g5d9GSQ==
X-Gm-Gg: AZFdTZelmZrM7Y2NuYat5B3vYYHIh4KbilZTSopFQwBFGnHBHRrYQny4/RP3ryObHx6
	7stx/zK1yU6x2REdfu/AXRiNz/IKGYbcJNB7Z7SpaM5D1d3Kmp5KCf3zCU8Rzt8pbGD5paLWBJs
	uO/rEFHbK93iW44oxC6IBqVzBoyZxsWWNSNwNb9QqNvG6HeNtzbxjC9FLbjnTSiKCqHXrnGW/iN
	3Zt1Qmf5QvnwZqJsdVOsbAI7PQLDrpQcn0WVRcQdfFRiLS3tKx4+jgzxnz38RYe2PP+VMyJRCNw
	GX3R4oi+kZlL6pBZTg7631gt1+pueC52jxO6cksoU0fn1d6cKv7rO+sfCvZn40A5QmMR0d5Bx+V
	EY8tvdBlbkfRCgIIWb5oPJ/QuPbycu8XQtniigDQ9KoAlJmXdnM/M7x1I0KDh2VRgyfZ5LxHUQg
	fDTO3G94EcBRvUf3p/dH7SjSAI3YHZJLHHU9QW8Gi4SFRMphiH592W4K8yqCcBt8Rh9FNbpbtvt
	6cY+cc5mzlwlanhExquWd59pVSvx5IbFsAg50lGx95Ia35/B5xlKjJpTRc4+da0m6Z3HwFwl1Cm
	vbjpNUftiy4+wflk/jm2kgVuMnKeOQ1AxBYtruD0lZo5LTtYwnb9YRJxHzUOZPiLuuPL5ZPhdhD
	AklgWpBCqEF9rQ8IR8FVKZwqyTgtc160Q2PE=
X-Received: by 2002:adf:e00c:0:10b0:4a6:4f35:336b with SMTP id ffacd0b85a97d-4effb7b5564mr2328570f8f.5.1797938932819;
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/6] Add xSPI support for Renesas RZ/G3L
Date: Tue, 22 Dec 2026 11:28:50 +0000
Message-Id: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPJeKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Yrigsz4oqp04xzdNEOTVMNUoyTDVHMDJaCGgqLUtMwKsGHRsbW
 1APdNtmBcAAAA
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=1496;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=JcUdOX59YWvWqodxCR7FQ1IY3dd32gh98M2MSy60BYo=;
 b=GfUZeYwrP1JMkNGRnjL8rwjzpQW6BC74CRFvY9itPFeX1tP+dTzSv9nYgWYKtutbVcGqhJBa6
 F30uuGPypAZDPEFnMOjpjj11V7o0pIuDJ5F5YER4Q7xaadww+6USA5A
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

Hi All,

This series adds support for the xSPI controller on the Renesas RZ/G3L
SoC and enables the SPI NOR flash on the RZ/G3L SMARC SoM.

The xSPI IP is the same as on RZ/G3E, apart from its interrupts being
level-triggered, so RZ/G3E is used as the fallback compatible and no
memory driver change is needed. Clock and pin control support is
specific to RZ/G3L: the xSPI pins have their own I/O voltage (XSPI_POC)
and output enable (XSPI_OEN) registers.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (6):
      dt-bindings: memory: renesas,rzg3e-xspi: Document RZ/G3L support
      clk: renesas: r9a08g046: Add XSPI clocks and resets
      pinctrl: renesas: rzg2l: Add XSPI POC support for RZ/G3L
      pinctrl: renesas: rzg2l: Add XSPI output enable control for RZ/G3L
      arm64: dts: renesas: r9a08g046: Add XSPI node
      arm64: dts: renesas: rzg3l-smarc-som: Enable XSPI flash

 .../memory-controllers/renesas,rzg3e-xspi.yaml     |  87 ++++++-----
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  22 +++
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  50 +++++++
 drivers/clk/renesas/r9a08g046-cpg.c                |  39 +++++
 drivers/pinctrl/renesas/pinctrl-rzg2l.c            | 164 ++++++++++++++++++++-
 5 files changed, 322 insertions(+), 40 deletions(-)
---
base-commit: bdbc0fc2b9e25ec827737a8a44bc2cc6091ee0fc
change-id: 20261222-xspi_rzg3l-f14e1e2b1e70

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

