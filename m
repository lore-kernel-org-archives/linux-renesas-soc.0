Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624494;
	b=oWI+/7iHMDIz6vmiuZouDKvmzl5Cpaf4nQnz9hwa5VLBKSQbw4h2IQMQAphMS661h6Uf
	 IFF7eyh8STW6PqaUFflxnahurW+/mkkfuSPfOohqepfFNzwAVRxS4koF1PGHwCEkkNio9
	 3fyhLXG20ggC5PO8wAVdU54CjjmH+G6rcqHH+fXO4Roy0bCayQI+wzBcPCdTB7X3IoC9Q
	 rq6LxzWN5VVNu+2os+GjzrcTtkuR1b3NKSbDSX1Cbk6fLUs/RfV/8UOzE3D3ZF7w6SW9C
	 v+2uvRbatCJ4W3fIuTGQlYYtgYCkytIwrdOjA7/byU7qSdrP2gOfni6LvycGWHWmjBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
	b=TP71nVLZ7zAlX9AiK58pN9QDJWk5guBYd4noVNsTekcb+FoamW0CccchZX8nR2zAOx0Y
	 7SHXRJuOMLa2vEmQbFwAzyvJmFTOY34uujjcrAFm4WQPtk4KAjBjHcXAFO4M1dDA79XSw
	 nWy0eBn01u+APK8/sRLJcE1caM/Tn+4X1UXQhzz5HwtJrb8dsr5aXZ01rIUqd5B8yKCgG
	 mkDYZ8es1c5wqo3kDV8G1zXY21c8pvsSHLqo21Q+NArqtfhkobnJOlx733DA2CL3r9qwx
	 om0dnaQXFf+j8bYoU00xEFaZfg7doWAdngtHrJTAezbThqZmWehwppQeKUmoJcehCtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0316606A332
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 20:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0316606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1659582f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 12:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624492; x=1798229292; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=IKVobB8v0wxPb9fLknktdZ4/C8DQxztPdBQVYPGiHh2rHEG/kgFxRgYzGuRbySZlFF
         m9Fsj4Ircx4pjet8UogI5g4tENbAu32L7dNx+DqQFxNWI6fwR4421ppFyV4lbrGnXyKH
         PC96XzHKJw6TXLhTH4NgrA7N+V/xyT7mYsCHaIGDYjv/Trgb2boT4A7TsEdw62aScBjY
         Hh15X1+Ml+Zr/DBCSq1Nh1uJE6H9m1v8TJ2K8VSH/YCLgcCk/WEHsekoO/Et54zD7xOa
         bF2f5smWjVG+x8brILmUd39zMxdQTOy4mhSSWfLOyz4+2vmbGd+whybkam2A5Wm5EKVM
         BKtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624492; x=1798229292;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=mb69LRfNBMuFoUaQsCl8BaiiyWAyrvS186xTO75kPJBJ4aybphWxeK8gtA+yQsDRZt
         qjWhHUCA2BROLutg+oW7d/zp8h0QaGZfLAuPwqXrQ/B7paCZ6pX7AAbNmTxC8RMcm70B
         80CHiVb8KRz8eVVzD2HVMaU5LY6s8TIHyGnZVWyNOQ3ZH4lpwZL0oSY6e/wUbeNEwFTA
         bBEkUSqvUGmxH+3lueqjXzR4gk8SahuU6OKw1FoL3gFxWeCnPdTJTLTsHUvz6qiogxFB
         pUK6jQWqnjoushTrAuj8vzKthnLqvwlNupi8w16V9BN2Vf4JqehzzZjGK3uH2mLiWizR
         zKrg==
X-Gm-Message-State: AB4q+uGZpqea7I5kwEt6xtrRA+aG0DDokK4/wLNT64rbxNdFZY+1Pw5c
	rLc4Y22RG7X5AvvEcRYT09HQxdzlN0dzfO83gga/IwmMgfbkkuXt6rO7puZQYA==
X-Gm-Gg: AZFdTZfACllGUSF5iMFTfvAiiex9GYvu1IRc2nmBlWP04rjoA5fE1sc1nx9qSKRF7VE
	N7fpnWISHJmDNTTa/19zdWndl5s9FKqWj4FBp40nnmEQCfdUuWwP4utF77o5pS/of+A7gnbEgFY
	Kpt3d7wbU4NSKaNa4Q6pogYKRSV/Mz1M7rGSatZ+VnfkzlPLz5RyVwvO7DrTVUPRVhzK8B/sy6+
	TxHpjvG3N5dAeX44EVtA4iKGlTFS2mRN2tbZR0Zwcw8TT6ATzs+Jf5Q7PfEfsg2ZDuDZPSxYwDk
	K1MCiLRVqpIjf95zjnNuCJXZLj4yNDZB7TnC+VI50BMzP20bNbbKvGd3b6Ixh/RYvx8wS9joEVc
	Sd4a4Or/Fw2QJ5JCGQb2z7nBhQ8039bYUGtt2dKQmzGZCt8jt6Z4u/Cyo4M6B2h9s2z0Bm3nWK3
	6Vd8bX1HEDXIafO5DfznkNhKEn/xBC1O+3R2D0KQEupEcbGTJCny6nsMKUcUzDV7AEeTDj05o9a
	G7xkctqoBku4nKJIq7lVygvzL27+7NVdnu+6ujokQd60Pb3N4CVsXhOYIi7mb5/5pArr83jn4GD
	xMhWwVKRkBEExgaQ714hDcwb87zVVE9Ygew3XVyjHfC3iyVB2JpEmtmUMANzsYPGv5NHWEKZZ+a
	4t/tsWl3/+Eo=
X-Received: by 2002:a05:6000:290c:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4ec1a883bb9mr11848571f8f.3.1797624492097;
        Fri, 18 Dec 2026 12:08:12 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:11 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v2 0/9] Add RZ/T2N minimal boot support
Date: Fri, 18 Dec 2026 20:08:09 +0000
Message-Id: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAKmSJWsC/1XMQQ6CMBCF4auQWVvSThGCK+5hiGlhhFlYmhaJh
 vTuVhIXLv+XvG+HSIEpwqXYIdDGkReXA08FDLNxEwkecwNKrBVKLVZ0NxvYTU8v2jO21NRDVUk
 N+eED3fl1aNc+98xxXcL7wDf1XX9O8+dsSkih6lEqa4zW0nTWl4EcRRPLYXlAn1L6AOl+V1OrA
 AAA
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=3169;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=XKqQAWxyhdDzUK0ltBAA83zqKSXLzUeAEW0wzos22Tk=;
 b=4wlD1zduDeTBXESBLBymleGHuIxokzxBO0jVkQD5PS0iBEtoZT6tISfbWpizA6tfxipEVHtW3
 Ye3k1WlGF2wBQ91LfICkfj1qQmfc9OqEjTn8R5Y60Fo4HpGmiLmXd5o
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

This series adds minimal boot support for the Renesas RZ/T2N
(R9A07G076) SoC and its EVK, enough to boot to a console shell
on both CA55 cores using the RSCI serial port (SCI1).

The RZ/T2N uses the same CGC/CLMA clock scheme and MSTPCR access
method as RZ/T2H, but with its own register map. So the series first
refactors the RZ/T2H code and then adds the RZ/T2N clock driver.

Dependencies:
(dt-bindings: serial: renesas,rsci and sh-sci) was posted separately[1]

[1] https://lore.kernel.org/all/20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v2:
- Dropped SoC binding patch as it is accepted
- Added ARCH_RZV2H and ARCH_RZT2H helper config symbols
  ARCH_R9A07G076 now selects ARCH_RZT2H
- Added patch to handle RZ/T2H reset registers in the second bank
- Dropped the CLK_REG_LAYOUT_RZ_T2N layout and mstpcr_for_rzt2n[]; reuse
  the RZ/T2H layout and mstpcr_for_rzt2h[]
- Added the tck clock to the clock-ID header, CPG driver and DTSI
- Renamed CR52 clock macros to R9A07G076_CLK_CR52C{0,1}
- Added *_clk suffix for external clock labels in the DTSI and DTS
- Serial node now uses the fallback compatible
- Updated commit descriptions and collected tags
- Link to v1: https://lore.kernel.org/r/20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com

---
Biju Das (9):
      soc: renesas: Introduce ARCH_RZV2H helper config symbol
      soc: renesas: Introduce ARCH_RZT2H helper config symbol
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  36 ++++-
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 124 +++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 153 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  65 ++++++---
 drivers/clk/renesas/renesas-cpg-mssr.h             |   1 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |  29 +++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 14 files changed, 609 insertions(+), 132 deletions(-)
---
base-commit: 4c91ce6673f337919bd8270f69a806216b4b46b4
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

