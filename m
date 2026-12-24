Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117476;
	b=28EURbSSisWSttsK+Axm2TdjEHryRDY9gNPd74RMxwZo3vDp2dofBCVF86L28dMGny/l
	 DAhVcNaJ4qtCLqo7Qz2RS73sLTp98NtWLTikl88cK1aPwiWv5hC/xghvJk3DEGtYdjbeY
	 7ON7M9J1seAg/xeFfcKQnFfeoHemZwDO5HEi1igBLlxNt4fwJnYAD+lYwOo+OMf3NpUF0
	 KgFUWk9PVlu4Xoj6m7S0fmQBvUYEdbhUhfswWPEp+N3un9gH7qGLBsmWACMntgzVa1BGP
	 InlX+1IPiP3CgZNuZnFtRgQW4iu4ixLx+LzioSB8cn+SDbA4FWo9EQo7VXj04+OImLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D2i19unzjjXjfwT2PbZd+aoVM1xJS8ju5SGIviti/38=;
	b=PPruznOBg/wMvVs3tztclsnm7f/iEgnrPREu9BZey6B2AwlUENodd4KRQnGfShQU2UpO
	 qOi05lI+Bfq4QbQ8Rxmtpih+czUOwQ0jXTh/FHUy4C/HE0et4QpFyfZOsl+QnRq2wQQAX
	 /zMAVnd758vGGZFTjeH2688ajbyY2CvkIUXVWMCnFRY4pL0ZuhzjJZm58bh+x2fwYQL12
	 XWzHa3zDjwKBPWvLJdXnsI2ECxJUWmEPd6OMR3CJMmWD3JEwpgxwKSPYw1VrrDC1n6Ew2
	 bJ2kMUjNK+DF1nQdSWtw9RjW8r7d9SPywmSCddd2xD4s/OBMP04bMFd/rjrUOs39QuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=P02uR2UY;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED829606A31A
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 13:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED829606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=P02uR2UY
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so23156405e9.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 05:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117474; x=1798722274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2i19unzjjXjfwT2PbZd+aoVM1xJS8ju5SGIviti/38=;
        b=P02uR2UYL5cmPNBVKSNuXGnlkaKWrpexgP56Be//CE9W1bigP/rBoivfUIP5Dr3Tj7
         /o4X7E1772c3ZBmJ48DhtuLTJKcAfMv0NoXYkKExuvN/6ogxAZJVEpkeExRAXxapRp14
         VK17xJwu9jJJUFlgTBozoSlDVHwwhCnSJ44HdIWpcoLEn/nGTqxHltTYTLr+ObufXPMC
         iDAZjYLgmZb0xK7/m7m8UTsFMqF6Qw6Q9+mKXdtywccJyyNCq/bXVXiJmgTeU3XumUXz
         lGPXBrp0PlMRCSCziOvka82BPnA1qNtQTsxXlR/eLi0jm4MPCq0k/0AC8tbQEeEa7bgg
         wbzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117474; x=1798722274;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2i19unzjjXjfwT2PbZd+aoVM1xJS8ju5SGIviti/38=;
        b=vYSibILdL/UKDr2UwVFXlg23hbOTIcBBq7fdSZEEdud3uCk0MqeyIZFSskte/uNHW7
         DWheWSYYF9xbhFDt2iaa4x85nUlqKLWkTYOjnIOePJw5LSM6pX+5YpYpqfzYQPbjvMt+
         P7t1thQGhb3reWo2LrTMCF7IsIflFa6/8GXMz26S03iu7vl8gVpw06+J0J0oWo9F+Fg3
         eaALiVyCm6iqWFhUfKchENtjG8Wb0pn29RxvoDi+n0g7Y1ssOFYYV/1zza4YkseoP4D8
         bNJ6eAC4jQ3i32rvCd1FxyAvOHLngtlx6ZjcSuPVZzFBhkKJs/xGgdATfJq1Vifwrly5
         CpDg==
X-Forwarded-Encrypted: i=1; AL+hErG7Ip5usnPNvabtZ+kl5TVUqDQ3Z2bi/wYn46MHgT67ZCgKd2UhM/zgSR0T4jl3KaVwe9+znsfs7OOH4dbmPObU9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnLJkA05B6XfKrC43x8A+zYV9EP0O/SZWCcFIxJroZe39V8VtB
	wga1Y4wlO76EMDNs37Kk5D+ZY6b6WWSZNRTajSg4kdUBxg9ktRfKpXxi7wT9Eyn+S7M=
X-Gm-Gg: AZFdTZc+4eOeN16JKu4g01DHZCNCC850GgdfnZU/0Iq0UPUTVZhwx7zy4GAjifD5vk6
	Y/xXPLuzM43wSg+d5N+xd+dFOwBS1/viHxUK76s1PtlY1PXBOz5Wm7z8ofCVWHJ8chMSme9IOw9
	rIeUOvYjMBRYQRUFkE02Y2k12n2j59nRS9e+a/yt5rwadoNu6uAdOm7US2Do0UYVES3SejjdpQf
	dTeeYeD4QAczURIso5c+w8I6IKF23W/BZ9boVvWkwgZ/yVg/oUDtx2mxUamaPJcdf7+ZGn1t5/O
	MQu9nvXd3Xyr6/fFgW3kEe3IOhDPcdMKFaHivbSxAEmhNHjI8VLvqxb1I3LzqWtoj2MqYKqNouJ
	eX0Mw+X3f+A1lSKrbvaxJ7BZqc+r3XOTd9ucNQExEWU+y1E02Hl8mqSanjXZ5W/ZUZVUyows1aB
	2nf9nang8XY8xP2oYNVG59YmcGMu90PHDyE2kRWUgjHIYGiZqYfPGhXTL7HfOivdU8KT2ZLKbFg
	gJJjapxJmXWvBaC7Y3dl1My+WrrbxtZs4ZjQfwUyag/6vKEVY6kLLysDmpALOK7znEXK4ZqREkW
	W6WvTMgoG2+lqXVQIFqQ6NCNOuQuxHZXfk7m2Tv5J8aW1f3rkoNVPiMleA85uDynash48L4IT6P
	Pk1yVcSeQ2aI2kv3x+m/0iTbbFlBWm9Uj4GoxKaMFxJh1oGoVgg==
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr141410715e9.25.1798117474129;
        Thu, 24 Dec 2026 05:04:34 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:33 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 0/6] arm64: dts: renesas: rz-smarc: Add CAN transceiver node
Date: Thu, 24 Dec 2026 15:04:16 +0200
Message-ID: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

The Renesas RZ SMARC carrier board has a TCAN1046V-Q1 dual CAN
transceiver. The standby state of its two CAN channels can be
controlled through the STB1 and STB2 pins, which are connected to SoC
GPIOs.

This series adds a device tree node for the CAN transceiver and links
it to the CAN channels, so that the transceiver is put into standby
mode when the CAN interfaces are down.

Thank you,
Claudiu

Claudiu Beznea (6):
  arm64: dts: renesas: rz-smarc: Add CAN transceiver node
  arm64: dts: renesas: r9a07g043u11-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g044c2-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g044l2-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g054l2-smarc: Document CAN transceiver
    standby control
  riscv: dts: renesas: r9a07g043f01-smarc: Document CAN transceiver
    standby control

 .../boot/dts/renesas/r9a07g043u11-smarc.dts   | 14 ++++++++++++++
 .../boot/dts/renesas/r9a07g044c2-smarc.dts    |  7 +++++++
 .../boot/dts/renesas/r9a07g044l2-smarc.dts    | 14 ++++++++++++++
 .../boot/dts/renesas/r9a07g054l2-smarc.dts    | 14 ++++++++++++++
 .../boot/dts/renesas/rz-smarc-common.dtsi     | 19 +++++++++++++++++++
 .../dts/renesas/rzg2l-smarc-pinfunction.dtsi  | 16 ----------------
 .../dts/renesas/rzg2lc-smarc-pinfunction.dtsi |  9 ---------
 arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi | 13 +++++++++++++
 .../dts/renesas/rzg2ul-smarc-pinfunction.dtsi | 18 ------------------
 arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi | 18 ++++++++++++++++++
 .../boot/dts/renesas/r9a07g043f01-smarc.dts   | 14 ++++++++++++++
 11 files changed, 113 insertions(+), 43 deletions(-)

-- 
2.43.0

