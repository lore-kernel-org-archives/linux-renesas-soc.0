Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950175;
	b=fEgspP1uScVZtIPCR9jwZ5EK55YgSEOD6JA19wlh22aGBg00pWRUhmV8WvwrurKlzov0
	 FA5Ke6gKn/WRXhk6H+jHKElOpkdlUd2VLHIjUL/6wS1+cZQ6t5UTmBggFskF3P3LXxvvn
	 zuffJt8cSfRhlY1sHKsvAX61BB6pEvHU6Fy3Z3kNMV6v9GPrqATbAr6OuzfB6yssbq7uN
	 zTaecogaasvl3s4KNuSCrS9viec2mobuTk3IbAV5pYAsCytIED6WRoamxPo5tguLtbSKT
	 fy/+Dge1CjlfrERTtgogphqsrggAq9sO+2DhIEphWQ/loVyD4Z7vPwHa4HFbSLL0Tpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
	b=ALnaeHCE7CrYnltGVO2bUb1e2UKeqd8jaJczmq+52W2Jcj53MP8B6sUFpaWCsPc80yOJ
	 KHIQLMsiL6fZLxjDNlL1G2dK7xIfXokY71B2BoIF07gWsp9mwiDTfBavAKZjpMHyLEGBa
	 3HNkcd0RiWzRvMfu0VDVq2krEeJx3dt6Du7eaJ9jQQxdy+wQu5zuGYp/ZZPSYO/4mNXqp
	 xMtopRdhngJa2piB6219pnDsfyu49AqxGS5xJVfCHsAyoRelQDJ/pKmY+Y1chH3g8f6YL
	 Yg5HOUqN6zqaKc/whhpWr/jDh/+qZ1D8kG46DhsHZsYzRn2k3U/JZlXcGei1YapaJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUppeI54;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B027606A323
	for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 11:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B027606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUppeI54
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4204987f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 03:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950174; x=1796554974; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
        b=zUppeI54lh++Ch4gTW0f7WKoQKlGu55ZHKCQ9ZVFR5dxAhX62PJdhw+KIc5pFDAXIa
         7DNk+rpWEAd2buj+CtX0dDCHNhV77pnkuwRuILPCwf9ySIZqqKAUt/yYLGtKxK1ebCEH
         6DILsI+FCgH5fa/c3+MYw4da5KyDRbdGTl5cBnUoKeScTN7axlFfBMS6pwJBYg/AbyH5
         K/qEIo/+MKS5VbQNZ+JQCck8teu8avq24utMFitpGLBnZaqZh9/D/ODHJSm0Ejnn8R1C
         cJa6kXqEpkX6gNdq5CIckch2WFzce4Ub3nzpHYHShR2r7YRRHQ1wcCtSU+UL+ZFbapZh
         jnfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950174; x=1796554974;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
        b=bqXpx/U2AQBNInUkN78zT4uTVwFVZ5INK70tyBLD9PB7lsN7SHSikud/94CeAnY1wz
         XVmo2+9xkO53XPWbvYD88hjTQhcKWA0pDdZxZhf4hGz0vv2hUxhTILNLdgcz+FZOdMeN
         3TDXCrXmNUuO48Zu2/Kie/StlOL25ZRjR7kHwGFoJD/9uPKsnC2gQhz5lmNYURbKxAA0
         8FnSUnKbdrpVt3W2ivzI6YAXAvjcdt/tKOJroDfuPr3G3da2vovzEympSEZ7z/peQjug
         /hDCRluqq0ajbYizldUzxz5WrouWAyNpqxEtvnpm5yoAn3KjoTcnuEsZH+xOiN2dTdSJ
         /kAQ==
X-Gm-Message-State: APuU4Z/Tl9tBDTx2jJcPQzUuHSIvy1jm8FaGaJfPA12IOco76pwvnn4h
	qQhjE3RmJ/UxAi8lVQFey+Nwu7dA2eWQ2wTnFCFbwONkyqa7M9w4zJIr
X-Gm-Gg: AZFdTZfa4zGflxAhjwnxCA1DOd9yuxsQJdmYtNR7humm/rHEjKRiD2uDbkkgSWNrNt7
	p0hkH0UfFLjszztYpDRwjaxChXFMtJi3rCYLQAbUTbqJbw0QoOf1FRQ+hQsVqOb9BaOfBHfAOxj
	DeBXXesb4FNnkLOLt0ddf8VvodaRHkO2O/Ly4K3/P6wMmBsjUkyMJl4cuRgvySgFeppUPjMjZIh
	Qssx9LhPImaXR9ObzZQpOO50v/bDFh4T5v6KEVYtepoVMY2T3Ny7w2ZGsuPnFAbEnlIj4k4iDA5
	aPeRiHhqORXwP2ypkZjS+yJgsEhukJr83nUMxJOJUFBbYJ5qHEEiwRaBYtClAhdNexSczFOjNC4
	ytXbCwCEjZu/lTBChDjDIN8u0YpTTMKZbGkLP+gfBz2YwsUoI8oEBBfLRosDKdUpNiE4fH4TKyb
	9Is38R9zVDMZxyKnaxRnpsk85TSbK93NGxqo8h1+/Y1FLB+Qe6cIGs8ClsUqNlbSBBCLmkX8Hxl
	iXf1tgMFqG4seOXcSxbBqlQVPXR2Yy6g+20h64DUoUfyEta7fYWciTUw8asI6Cn/AZmLy/6GbfQ
	VQuuRlTXps1FzbDb/2jDcp88uU7L1R3vkR7LSlCSOYjQ8XMOHS8WhvOk+gOr3Ezx
X-Received: by 2002:a05:6000:2c13:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4abab02d216mr57346993f8f.7.1795950173479;
        Sun, 29 Nov 2026 03:02:53 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v10 0/4] Enable USB2.0 and TSU on RZ/G3L SMARC EVK
Date: Sun, 29 Nov 2026 11:02:50 +0000
Message-Id: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAFoGDGsC/22Myw6CMBBFf4V0bUlbHimu/A9jzLQdoIkC6WijE
 v7dwopEl/fknjMzwuCR2DGbWcDoyY9DGlIcMmZ7GDrk3iXAlFC1lKLkTzLX8OmKG5d1i5W1GrR
 yLP2ngK1/bbHzJe3e02MM760d9Ur/VaLmgoORorGlcVLok5nygAMSUG7HO1tTsdnpqtrrTdIRZ
 OkKMBqq4kdfluUL/AxtROcAAAA=
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=1811;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=2/jYRA4WPh+Em2dezFyFKSG3TAI34GYttJrfzXD2ZtM=;
 b=BTLgcrUKehS506b7NJvbN4e7CbIn9B8IqXN1dPUHcPMLK6hK82+z0cuxz2LcMPWa2iEI6qAYl
 yELBmZ+/oOFCF9Zj4m3UOjGFPBKBo1eoUuMbkl0bCUP5VJeq76g0Ff1
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

Hi all,

This patch series aims to enable USB2.0 Host/Function and
TSU on RZ/G3L SMARC EVK.

This patch series is based on top of [1]
[1] https://lore.kernel.org/all/20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com/T/#t

Patch#1(TSU) depend on [2]
[2] https://lore.kernel.org/all/20261126134826.46044-1-biju.das.au@gmail.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v10:
- Updated the IIO channel to map to the hardware channel
  specified in the TSU node.
- Link to v9: https://lore.kernel.org/r/20261125-usb_rzg3l-v9-0-ea14d3ab8a53@bp.renesas.com

Changes in v9:
- Restored usb1_pins to fix over-current condition during boot.
- Link to v8: https://lore.kernel.org/r/20261104-usb_rzg3l-v8-0-ab109c4bd108@bp.renesas.com

Changes in v8:
- Moved patches from [1] and [2]
- Replaced place holders.
- Updated commit header.
- Dropped redundant nodes from board dts as it is defined in common
  board dtsi
- Dropped usb1_pins.

[1] https://lore.kernel.org/all/20260812141940.246223-1-biju.das.jz@bp.renesas.com/
[2] https://lore.kernel.org/all/20260925061617.127349-1-biju.das.jz@bp.renesas.com/

---
Biju Das (4):
      arm64: dts: renesas: r9a08g046: Enable TSU
      arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device nodes
      arm64: dts: renesas: r9a08g046: Add USB2.0 function device nodes
      arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0 support

 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         | 193 ++++++++++++++++++++-
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts |  49 +++---
 2 files changed, 217 insertions(+), 25 deletions(-)
---
base-commit: 208b67eb418aa4470514b6ee919aee529c2e2a4b
change-id: 20261104-usb_rzg3l-16fe5cc8a82d

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

