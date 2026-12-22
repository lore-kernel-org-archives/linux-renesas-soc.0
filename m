Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955845;
	b=nW4vON+bhPjnkzjSc20UVDB3hLsUYEiTlETSymc1ArIwfHWYopaFnxqQFnAC10MFyVK4
	 FWgTBV+A74KXRSsCVjhDtgonivJCntjBBI3iIqqhZwD8RncjJ3DbqG+NZyb+PtRW3ZWPD
	 LMEIUiUzueBxPO2wuBnuRZ8f1duqnoxIJU8j6GiFIg3IydPn6Lk7QBAwa0UZSS1vKFY9O
	 MlayYogh+v2D4jsFaAmzIXW9llCwSZGekDXAB7QxFeLmanmeGO9KArqGnHOsYTAiR4Xnf
	 JmDomLJzeXYbO4fblL0LZ67qcb78y/YmY+6DzZwXr9WL1xk4ut7pnoXKRiZroeytqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gsr3eeWRboRSw5NN4uEzEvPytWFfKW5h82KADwx5zKo=;
	b=5QImFH11JrP4lZLyH1DjmI+kU6XNPt4WNwiyaVB4VPDZFxvm5iPSGU7q5VcpyK0UJE6o
	 rD4xog6MOu0hKxSqwKBaOJQdFoaYYXNyDs6Nz9o9gJg5GvZ0CgosIxDsceiQgpQaD0njT
	 jxDgB9qoSpTXiLPBnkhqciQIH9eOI29J67rqcOp9cNN+fCoAAcTydsUXQueuhZARHBvrx
	 Lw60ZIt6cSb7eV2sa3Z+eBfJTG0c1/zAw7h65Vse0oImmwiVW2w97ghDQhAmtjf/4Meo/
	 ufsX8vzeROuY6H46gLq4sPNrcSnd5iY93jRxqRHaY78iRYlqE62epNuADZ496w+52rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miK9Rn+F;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB446071B6A
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB446071B6A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miK9Rn+F
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so6154955e9.3
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955844; x=1798560644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gsr3eeWRboRSw5NN4uEzEvPytWFfKW5h82KADwx5zKo=;
        b=miK9Rn+FR2paFJcGzSFWbNrnSSDpk/YfnE3nWfoy6hHNFuN/svU5+FwH5elciOQOr1
         MjE0ZBu4wkn2zAtYA8KYzxbwEflco9BkUis7SVFrvoXsMUP7E+HFQm1esJV8Q6HRytLV
         VphgHgYn5RxPXP98N+DgCwC0JVm0Hb5fOlAsFjEd8cim+f/5Fv1XXsecqcNBdnKcOBg7
         6wz1+jhi1Cp+FaQdoghakv9ObCHPGKxCZE/4cXUH9lx2IXdMTAtfOMGSOoGOnaRIQNqc
         HNi4G5/uEO1MDLlAHUdAqtf3sLruTsAgjt/lYI3lDpxQ+yakbSPif78B2XuozvXjhcCx
         KfDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955844; x=1798560644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gsr3eeWRboRSw5NN4uEzEvPytWFfKW5h82KADwx5zKo=;
        b=yUFORpqR5hwBzjN+X4kjz1+/oxRlChO6Ai5DPxD/yzLDgPg4FlX/qfpufC+1A1ggqI
         4/pAUYeJb9FV6mN4tL1imdz0G7xC72YgluMZlErBbsNLYWlpEyjJkQa4dYFUWqyidQyU
         qxEgfl5ezm5ynw2apEQ7sPo4mounBow+oE3+um21Zq4RzdLcurPuR8GSq54v2aQ/khWr
         n90MDe1UC6xjwgpZYk/kTGCj7uQr+Dw63VeNxK6c5PUJtn0xTkuzsjeZuMgAvUcv1K7p
         wcry10J69//UOJ5p9pua0foHBOP5CW4rQMmgReMqH1B2WkoV0gdV5xaMTtTku8v20kzY
         9m6w==
X-Forwarded-Encrypted: i=1; AL+hErE+ndemZsBk9rdROtKu0ickKgr9FiuTEVrqB46wJbEGM0bnkob56zaJlCeI0bJyyUFwUhgH/hnru8TOVo9WeTOjvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH++szvYf3m7zDKbKqxsvP2sgPfboAPK0qEn4DAuVlRXtjwfCrC
	XNQ/a88s/8+tH1h8Bx9aL07jwIaUbUlrfngtUrs0ENOKrjFQzVZrfQFX
X-Gm-Gg: AZFdTZfIavwWf1MmlgB+pdGHjrD/73BGRSgsEE4OXQsrYT/KzK43vFPTVm3hUXSNipF
	k0YbFF2Wio3F4qku2puEdyIWL5b1KfYF3evn91ckCnMx6PB+8XIre9QFz7/yhmGFCo+cWib0AHS
	44TRtucRcY2moBqZWuz1y0ulNDEg5fdkUvrZSJTQ/iwfwxiF4xcZoRCh4xygpCb6iipxEj3pyRo
	/E89mC+EM97d9r9JJlZqqTl82fOFXAWHXqrvQbml9RJ13I6Uqpf8oF0zjdkgeLF4/hLIZzVyueP
	jXuPLmNuv4q+EqcBxByLr8pHsapwWuqu2I4CX1MOOmlMmf2EAUskjllG6waFt25NvhbvqyXhwAZ
	p+M14PINS9VVEXh/l2vo91XhO9L9luXbrlrzBuxmUcuFIZwR/DQ8EFn7iz3AIj0N11PYJTZO8Rw
	iL3PzBoHqR6SrT7fMoRfRhkS/WMU4ACfNq4Yv4q6lZ732r2w5yOrDt3r3djC8Yv4Tt1qAFVb+qm
	cfr9DeOvhv2yb0UvGJOwdn1qxLcgEcOB1njVEWBt7L71lOvyPLyEjquMnv96dO/Qf7SVTExn8BU
	UeI1LWfisMqKZlY6fhzb+uMnaDQV4KkaGyRET92qsv9pkmPXvi4bqG9wp9eMLmvkwy9FeGnexH1
	d5om/gWM=
X-Received: by 2002:a05:600c:1d29:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcf8cc1f5mr43647785e9.15.1797955843402;
        Tue, 22 Dec 2026 08:10:43 -0800 (PST)
Received: from biju.lan ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm194715885e9.1.2026.12.22.08.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:10:43 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Biju Das <biju.das.au@gmail.com>
Subject: [PATCH] arm64: dts: renesas: rzg3l-smarc-som: Enable HS400
Date: Tue, 22 Dec 2026 16:10:33 +0000
Message-ID: <20261222161035.378936-1-biju.das.au@gmail.com>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

The eMMC on the RZ/G3L SMARC SoM is connected with an 8-bit data bus
and uses 1.8V I/O. Add mmc-hs400-1_8v to enable HS400 mode on SDHI0.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
This patch series depend on [1]
[1] https://lore.kernel.org/all/20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com/

 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
index 7d4d32cd9d33..e69113fda0fc 100644
--- a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
@@ -449,6 +449,7 @@ &sdhi0 {
 	vqmmc-supply = <&reg_1p8v>;
 	bus-width = <8>;
 	mmc-hs200-1_8v;
+	mmc-hs400-1_8v;
 	non-removable;
 	fixed-emmc-driver-type = <1>;
 	status = "okay";
-- 
2.43.0

