Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668321;
	b=FYf78KqqRSfdkd3lkkpuRacKMuwpiPohZjay+swi+lF3mqEfv6ll2qvqaVlt0ksPJgJH
	 cxU2CUchEBJFZ0le/KTjcN5YR1xeaqGM6kTwwQ5i/rUzmueGwz6K3yqXsvrgQdVvXADz1
	 ZRVKW5kXkiuZ3nGulb7x95wDDQ9Tf4YoxGhT2/YfPIp5wPUW34zF676QxfAyYgBiiRStD
	 p/EXQq7VJjvJZJbf7UkN8isRxDCBGQ1RtKhdbPPc1LKM+wpeUlZu0NKayidp43f7CXedr
	 PbUqQmKa8s3fa5Ll169eXy4KHjNanqyhRg0zoNoosc9iQ6sDYL/KcK9/RbmW2r9LCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
	b=cekDuxs2bBfBwt/GygpFt5HqoQ7934/WYPd7fK292icplAKrhOSmyqEW72GtyN5pFPUo
	 Bd2jCDjFHMqZ+L+7g8LRRd8h+QA22KM6QkPwQR/OH+L4Z8vw2FfZQUAkORvdNHcJ0b88H
	 vmhir1xpGoyaPdP+6CeI8mvb6oTlLzV4AnBjdhh9n3WJW6f9iNSRXbaSsklW3XSlXnVws
	 pIBHIPdLHfselIi3LInXbT9UQfQANyL5xziBYrq7+vcdFWcMxUHIj+2bcTqmlhzLEZkfN
	 GdampF5a2CHATxmKGUkMuEdhlCX3377HLzuHhklqlENgNT4pRkLoTwwHNa+sMX6ssPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1D2606A33B
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 18:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1D2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2769836f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 10:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668320; x=1797273120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=bUsBvVIlnNhwCvARFwGiaGiItSyoNf2kh5UZ/DV0S5hcXjoFx9lgZXPhlzc9+1Dwne
         ID19Hi70VViupj44NLA70C4uiDlUxDP/332SlLnkWZHGThl/2tO/BTEE4uVKbGXSXy9X
         8IcYnp6nUReWK7Ty9rj9djce5BNSgKxb463nX8xghlOJlTbCFxmYQumM2VqEet30ZE+0
         RrXTdFboavNL5p9R2BSdCq/9m1W353PQRsbAXpmxB1MQ0eafSxBiQwVEPs2GtD31epve
         2p50qurfxcIrqew7TGQfhJZ/lBX3AS6s2jgAR04nwgJC6Yk0GT9UtfJf01qY9J5NNMDd
         qI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668320; x=1797273120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=gJ6VpYw+ods3VhBuqydD0J/+jF+H36oFiGLj1kpk2kzkMRndsxCC+83E3cAWtEY+Ic
         g9hRK6JlngygXcgH4MnRIN1Hcm1XsBMMJtfevl7nnjTQf0MniAXEkc9bbkIoHggBk3Z8
         D1r1j2/FrA0WQWyoEB1IYwKYhPlSU+u9JCLo8QFKXl8TvLlWrA1UyEpwdhpUiKHSjTMp
         H+SnZJ7FZ17VTapRaKryx730hR3bdbA8tYrXTZ293bRZU3W1oYbbRbrUI3azGN0kpGSC
         ucPkbqyuVnTjN2RNySTf2fTFNpTKZS5+ytnfAaQw1xY8Y8rloZiRCXYus8EFaQVCqWjY
         Q35A==
X-Gm-Message-State: AB4q+uGfLbwVk5E2NAm9ex05/Y5pBCfyfMhkAlhS4tPgCkgQeXs2K90T
	CAUzlgC8A0D8Mn6UzuUmAAO8zx3RTgNnu6JDCfbOH524tDHEOtXk8o23
X-Gm-Gg: AZFdTZdBq3Y+r9YvalLS3HaSLQDC9x2/KqhSSxt4yQIECE3JpsITEU8RKOBBc2Tvgkh
	uN0AfyeEh3KNHzPOyI/liRoUWuPeGo+9n7SEjPWN8khMk6C3j4RPupT7+8DVhpsXZMISGj8lC/M
	PlXEW1oTqtJE02Vf9A0fEPeLUQD8vXLo8Vw6oNByBsq5+tEZ3D+DPqA7R2GcHc5eWFMr/8bgvEp
	ZBLOS6X0emEB4ig4ZPzuLCS4LViwPIGw8MpdVTxotHV78LQ3o8cmHREk4Q4mMzYZo9Ympmh327G
	wgpzjLsEP73qgpBMmQP5rwhJ5ucP/Nhi3jBwzU+y214tS5L+GY1mCrqrBWCtjNU/IY4tTwE/Kai
	gL09ZJrN4tl1yrYXdLIBce//Jtgqy9JLEWkSAmMfdgLGUBhcmOUIhIjvZyGpYMlTgF+lqFgZsh4
	AwrhD9Scileuyel8LwBRcRsdrEG++2p4b0U8P7q0ZSHqIHAPMUlybfIQPu+3W4Ty7vNUEEeGwPy
	syXNMNx9X8/wV19g1azPG0olgLP6wKWGUvk5+Q0MV+JIbugiQaDggrGcXCAgxuYQkD8jym0iZkx
	cz6YqDnTvf3sPC8NCOtQ1L7kT6T0nj/UJ4ZwqD0W0THtWbqFTSfNVCng4DEFbrSp
X-Received: by 2002:a5d:5f04:0:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4d1ebd95e7amr20635674f8f.42.1796668319683;
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:57 +0000
Subject: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261207-t2n_bringup-v1-2-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=851;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=T5hhoUONAhw8DX307eNEIUu18t1Bg2aRuq8uCPSlwhc=;
 b=GjlSqR6SyuYy0jd8s0S39O5XOhFmZqu2uxGBgBX4UHBF3xB6oMGL0zDwbHkg7ckIB2gf6sx3B
 3Ph2oTENS72A5yrSuow5yanvDneiBBmu+L9994x2NPUbqLPfAASbgWv
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/soc/renesas/Kconfig | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 89cd60da03fd..d6b8bfcc1d9b 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -390,6 +390,12 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

