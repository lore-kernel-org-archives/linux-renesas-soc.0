Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031098;
	b=M+E93nmR3aP7lPZjGVRjWOYmzFKnq8Mv7f2EqFbzz3tFj04o9C1BK+GDqNvKeNENMNNv
	 n8fPWllxhaY+0TNnawm41jGlxcqKlqqguf7iFpHBAtf0/mERK1y+9z1gkMW8HCXmxhUju
	 DZJwswqOV0t9uTwvSH1Fvd4SP0QfGgbjvH0KSfh7og16ynYUnKH29gkehWjyjmE7OIXC5
	 bYjuIe9+fix5lFJdmht0LUd3oUcmAclHMDHNCbmLAw9ef0qJT297LBynWiDGQXFyLvGpR
	 wQ/VSO6r/KtxwqMmF49n5LhQeiCMgxVH5ml9y/i8ZcDFZPDDY0RTXeMZBd2/EHpeJ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=P5LRWViuPOcZQvSXuBlcXAbxDUQwQo0tZ8TeEXynlbg=;
	b=SmKPJw7hA22yHUvDkn5tjqx7ivIy9L7pRoFxkcn8+CgJ7Vhv4KHYvPnRpD5TO7mrZoB+
	 hdLF43iOCSo6N4oDTbv3GkxN8nwYxzXngLVKO/Kvv6xuGKxlT1D73P6P8XhTrCLRjvPpo
	 lvATxKmV8JT8zzUpEhjc66OlUyEU/aXqjIrCnjmQbPmz3IWru3uLiQyrtGhNwEK/iv6Ft
	 2Dn9/+hWKRilZZ3SsfIIxkx0dJ23EOzBeo1JEyc2ufiVivFrdSJs5YYi5fwtlR6fCsfLw
	 9S57Mj8loj5dRfk6gmM1o3V7tjWMu86WuOxN2jXFxcfnxEHa+5xWXxy/uG+sOBpKf+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G0oY/DVP";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9C2606A333
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9C2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0oY/DVP
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1339231f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 05:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031096; x=1798635896; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P5LRWViuPOcZQvSXuBlcXAbxDUQwQo0tZ8TeEXynlbg=;
        b=G0oY/DVPbVHRGt/XjmAsi8Jqi/sX1qzSVpkyKeVA+GFaF+E3AjTwa8P/iVE1XNP9dL
         DiyejcEatkE+qrOmW2TaY/XnSu7uJZtW/rlWzOE/8hpyMl2pg3YYxTpwFSKeXJluL/dg
         zMi0z0FVEe316czlb67gdLIfoh3G3/IEez8taD/um7+7ZDpwmC/oY3BQFvF7uOBHDB7T
         9MxXIPTMWrQLMlpdiwHVs/X6hEyCRFXGkec0ArzUa3jKqekyWg4/jLPVEyGIm7VDA/i/
         HSLQV47oX3GzVmx3z/2891GEPH9SfeCbyBTUOv8cT4r8gMlrFyT+PwmjaqID5AGcfShC
         Cxqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031096; x=1798635896;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P5LRWViuPOcZQvSXuBlcXAbxDUQwQo0tZ8TeEXynlbg=;
        b=rpUcxL8eGZZJO8+sVte74lHSwdHb/CR0TytYUWx+QjyMCR/mwiw0nQfdMwD6dH+FuV
         xT0MwRPai7clerKSBdYJLQA3LtNBcpXeyKKXtvP8CBZzUXdeTpl3MLwdJcaQnBTnNvnS
         EyaRBXtq2LFv9ZIz7xkPHxcqLffCJKCgShgPokA5N0ySql9lTmc+r4ElztoaJHS9TioJ
         B5WgJSuCP7HdBL0OzwGD559bc6CKRD7SRsT4G85wLBJ1HXjubliB+4+p70Wu5LcMiN93
         3zRrqb0kMUc+WIJpULnKuUyFolfMcArdXmK0/fzQ/px45uCErwz2v+qzIXG+SnD1bUG8
         465g==
X-Forwarded-Encrypted: i=1; AL+hErGvgQSj970eM5lAAkEpPn8978bH2ERHzkiosNXHzHfi/vrvw1LaXzZNdHwThKaYgftRsceKE5Fj7Z4MRWaPeam8ww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHm+2Y9SxS3wshliOfYU9kbBzbkN+IjO4kKyC0jrcmdfKp0SS+E
	Q2xjDyBkUOCO+H7MdIgLTYu3SZwk+939is5FT+1MrsM1h/XXkVM9lywC
X-Gm-Gg: AZFdTZcRYrK4JpnqWwRkfFsMmW88JKgvwyEkma/d9SCKrWwa9DyHSPw/2dU/WYIrd2D
	SwjjmgYWpa8MH26NjO9sfprb7TXTiL8TRVl7LwThUanbuTwf70V2cbKUPUJ8rlTp3csdW1S7a30
	o500eGzhMXbnfsV5eZS1P3upThX17Zq3zAZfzVVYdlldelppuWPaGDVjYUgf5fjlV4SHPM4rrsc
	2Ba45R8gCHtj3C4bxiWK4uoXaUfGXvXrzkk9//q+kTyiknli9huto1vDpOSb5r+IDwDoRYJnC2C
	hjduRed+c5gBy3Vr8tu6juKHODp68iTiRQxwrsZLp4O5e6E6jCRukpggHMs8H/r533ph46EcWop
	ndZIhlPmj7Hgtds3DMybSAM71zVWjV/Y9OEvmGFRgh0RlDJzzyQgXyhQs9j2+TNe2iHEImbnlLH
	j8HQnbBnG6Uqjz2ENu06c4Re2GjiO1XBEr2JdPFTqePrJcT8oyrDzyxmTnFcZ7/q/7//qxCkmt8
	Ui8xVYH05SKjcWI+D4CiVRr30MHbITkyo9nD7NVbqA+STxjwiBvY9SPlwOF5Kkq5aKXwbdb/Qvh
	mIPlWZEPZhyCsUM/weVvMlPhtmrBUJgbGygirMU5un8Sb5HpbNYAliwr43Yb6Ne0qzj+Gzo6+Ca
	HfCgs5VbJNGk=
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr105697955e9.20.1798031096211;
        Wed, 23 Dec 2026 05:04:56 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:55 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v2 0/4] Add Ethernet (GMAC1) support for RZ/T2N
Date: Wed, 23 Dec 2026 13:04:21 +0000
Message-Id: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIANXGK2sC/z3M0QrCIBTG8VcZ5zqHurGyq94jRpg75rlIh4oUw
 3fPRsS5+h8+fhskjIQJzt0GEQslCr6FPHRgnPYPZLS0BsnlJCRXDLO7ZenZqI9iWCbezkBbrxE
 tvXbpOrd2lHKI7x0u4vv9GYL/jSIYZ8pahdoOI1eny33tI3pMOvUmPGGutX4APVbIk6MAAAA=
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=3126;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=6ii5np9wZ/Ko0N3pRYm/iIjMOTxIs9d+ilH8hxEXSCw=;
 b=jUP9EazGBXVkqmaY0LE111uVoWRFBmaDzBErlv4pqijkQZSFBZWk7os54mzQjQbLIU6dzduCz
 oDsc0p1dOSnDrO/nZ41U/aAhijrZvr3GXt5ByUzpAKWeHHv2kl8z1ab
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

Hi All,

This series adds Ethernet support for the Renesas RZ/T2N (R9A07G076) SoC
and enables it on the RZ/T2N EVK.

The RZ/T2N integrates three GMAC instances based on the Synopsys
DesignWare MAC (version 5.20), the same IP as found on the RZ/T2H
(R9A09G077) SoC. Only GMAC1 is added for now, as it is the instance
wired to the PHY on the RZ/T2N EVK. It relies on the MIIC converter
(mode 0x0) and pin control settings configured by the bootloader.

This series is based on the RZ/T2N initial support series (SoC, clock,
serial and EVK DTS patches) [1].

[1] https://lore.kernel.org/all/20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com/

To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Geert Uytterhoeven <geert+renesas@glider.be>
To: Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org
Cc: linux-clk@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Logs:
root@rzt2n-dev:~# uname -a
Linux rzt2n-dev 7.4.0-next-20261221-gbf474044fe84 #161 SMP PREEMPT_DYNAMIC Wed Dec 23 12:37:46 GMT 2026 aarch64 GNU/Linux
root@rzt2n-dev:~# cat /proc/interrupts
            CPU0       CPU1

11: 37517      41004  GICv3      27 Level     arch_timer
14: 0          0  GICv3     501 Level     80005400.serial:rx err
15: 37          0  GICv3     502 Edge      80005400.serial:rx full
16: 883          0  GICv3     503 Edge      80005400.serial:tx empty
17: 191          0  GICv3     504 Level     80005400.serial:tx end
18: 62654          0  GICv3     419 Level     eth0
19: 0          0  GICv3     421 Level     eth0
IPI0: 2058       3906  Rescheduling interrupts
IPI1: 9788      16604  Function call interrupts
IPI2: 0          0  CPU stop interrupts
IPI3: 0          0  CPU stop NMIs
IPI4: 0          0  Timer broadcast interrupts
IPI5: 998        512  IRQ work interrupts
IPI6: 0          0  CPU backtrace interrupts
IPI7: 0          0  KGDB roundup interrupts
Err: 0
---
Changes in v2:
- Collected tag
- Rebased on RZ/T2N bringup series.
- Link to v1: https://lore.kernel.org/r/20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com

---
Biju Das (4):
      dt-bindings: clock: renesas,r9a07g076: Add Ethernet clock IDs
      clk: renesas: r9a07g076: Add GMAC1 core and module clocks
      arm64: dts: renesas: r9a07g076: Add GMAC1 node
      arm64: dts: renesas: rzt2n-evk: Enable GMAC1 Ethernet

 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 161 +++++++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  14 ++
 drivers/clk/renesas/r9a07g076-cgc-clma.c           |   5 +-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |   5 +
 4 files changed, 184 insertions(+), 1 deletion(-)
---
base-commit: 4469602c322bac8efeaf13c8ddf30fb807121076
change-id: 20261209-eth_t2n-4a713d60606c

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

