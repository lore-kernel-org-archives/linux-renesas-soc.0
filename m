Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039205;
	b=rfaqFOiQQAt3EcOkkt5sZ3oJeiS+3ILI+EJ+xifyZPtlzWTb6WijSnvW+rK6DExmzZik
	 r7W0AJAJ5xeQ5qAdlgOVW5QZyFHJennSERWZXoSBsVU50u6Jjwb+NuYafm+7s7hiihr8a
	 YoP6GDJgUtGVpdSz2xpPFsL/KiAdw6YQZqqYDJdG0AooSzNrbQK2jmO1V+ZB/PUEW/oNA
	 JmyQeKWE3C0TYiyoD12zWBdZ5lpf0+OQZfywfdBVllvWcItH9282RLKPciwdprDEQnr+8
	 9qTpp8HfFaGyh7gSSwPDtgbkUehQlQlehKXqNlQF0LczvMFmTBVDcGzIPpC3oYhQ5MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r2JH3uAYRe6fuCCoZf+I98jUV+WIrWpwItY5WF+GozQ=;
	b=vwAyjpVcifTtlOgrMRwix5EZQwJjWXR/xfEwkUrrz9pBpR7DXzrrBpK5L/9t1JnTHL6n
	 0XrdnwMzUw6noP7YXxchBWW3iRVY8BSuzOwR9oC+lxVwjsC/zwNdJ1KflgF7lKPT5EUJr
	 8drHsv3Edb7DR8Yuru+9HCq+h2CrJuaJ9cKTHQJRqBw+D7tcYvuOtbnB23pZNn/xPgLNN
	 xeG7ZkTGfh0G7LSKij//Xzkn1XV/5MZsYuxfIVr0zRzTf9goMJQnGIpjOcLCA1tn9RRW4
	 Gw2gmF7NhCiVdKEVMin4ZcFNnRMgFdiHDxkgsm8P5WIC3AvCjnIzhIaaj7ZSroaH5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGNVKrjJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702ED606A329
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 11:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702ED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGNVKrjJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9439695f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 03:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039204; x=1796644004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r2JH3uAYRe6fuCCoZf+I98jUV+WIrWpwItY5WF+GozQ=;
        b=QGNVKrjJ7ZJRQJa3yvbLS4jtyK+RI/+vHaJUpW9F8UyPBPzWLU6v/yXE80RAShADDJ
         7fVPG96mhW7oI87eUL/+fkpvZHVOvyDl4w1VWpJKQU+eCKn5IoKGHHMiHfi1H3pbn9kQ
         d2eNTuNRG1UYQsB6cKtl/in4Q+zXBbSbAAZqMxbHvp8LYWzCuaKuO30ioyzab/hp/ENB
         Sgg4JCEaUwpU7OJ9XXhGUtoOyVf2ftXgMp+o4AOVAdr0lxCVFyFoRIbkcQRH3JUrZ048
         JtZCx62RDx2dfmH+KOXWEow0BgCCsNAuetAI8uVpgQSUz1YOKpjB9lSTqgn6+5uyb+F+
         FeNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039204; x=1796644004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r2JH3uAYRe6fuCCoZf+I98jUV+WIrWpwItY5WF+GozQ=;
        b=PHtR/3kc2ZBZEYxbi6xc69/IIqdBJ2Rboab6RW0h2Uov9Iym1ul2k1M9qotxEb+XNu
         UekR3gTQ8xhueDawbyjf6qvzjvsuf4fRZCHctqqxOifUcnECfi8xKWBGlZhwJq8JCICb
         tA0nZMMFTOpCVgvgVy9UXAQrVKgXag4XDISRtelUfg96iej6aCEcx4yRVNVb3ozDB2P/
         9QzuHJiGYSsXVCUcT9QQFLO8mLIsMuELM3N6mootcAb0nnfeGbPAEDQtS1yfF1jojqlz
         0xp0XhoBkAxGWol9cA6qvxNc4y96TvB352td9QkLkH8NnDY0Jth12PKSKQeXLNM+48Vk
         nieQ==
X-Gm-Message-State: APuU4Z+Mzl9EJ1n+h5lXuVcsOvVa2SigFs8oik3KhFpCVQ2dnmU7sTVC
	gvKdynMlGVO6okaQHC/iwwiKOsl0G180XNYyEc4etxH/t5wDIkrogZG5
X-Gm-Gg: AZFdTZeFUNzxlx9nE3z24q0ss/nUNEtWRfSDIcUS/eHYdwn7iYWIb4e5WBLjP3zR8AF
	Ys4jejnQhNNmqYhYMbVMesJ5w0A1igxy2KjDJ3T5irDD5RuNDG4RLrKWHdE/60SyNNAkJcS9pf+
	NAUoDSVffbLjPf7qTh88t3dLM/9ClFqcs8pTeUPDkslEp/G67S2/trYMDeXxnvi4i6m/Ab6hDQP
	u1XMH56pxOS66dyLircaiHedMJlIDas9M3+frJQoc+Vh41USNzfhdRcRVAxzm2I8AJr1sw+aOz5
	tImSNYjcW0pg3lr/FwDqdQyxoHYX1VhULHN1KLgSH6I0mZ9MURwBnXZz+wRomdAHkopmFMg5HcD
	/hi06QOR+smwse7pEC/HB2RJNl3gSnds7FiENUwyq3EOSL6trmXttYl3eNP+Qp5rtlXWVgNapiM
	h0127vQzI96M4YND+01CVVR5heRfBs6NhqS0HiEjNaelGdazygne7dOl5S9qYmPtU3sCdCXqKu4
	3W6EHRZ/JZrgJqV5VJoXlvx5YCWlC1xho+BxO8I4f1iDwY31JFMg3f5hpu8SP6GXXh1sypGuPHg
	pMf0BMBzc+E5IClQJWkmKnS9dxyrHUZhBuTuJ3Wh9qv4yjYz3MvqhlHy7bRGENgST30w/fZVDRn
	vhFTe9a7B4rtuQvg0xtyn/O5bcD0o4uj9PUol24+gm03OfLxtwFfztJM8YM4UlB1p6o5v7ZHyQQ
	==
X-Received: by 2002:a05:6000:2c10:b0:4aa:5ecb:cd59 with SMTP id ffacd0b85a97d-4abb96423e1mr62596874f8f.50.1796039203790;
        Mon, 30 Nov 2026 03:46:43 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:43 -0800 (PST)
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
Subject: [PATCH v2 4/6] arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:33 +0000
Message-ID: <20261130114635.2828952-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The GBETH nodes on RZ/V2H specify 'snps,perfect-filter-entries = <128>',
but the IP provides only 32 perfect filter entries.

Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
discoverable from the MAC hardware feature registers. The stmmac driver
does not parse these properties for "snps,dwmac-5.20", and derives the
number of perfect filter entries and hash table bins from the hardware
feature registers instead.

Drop both properties instead of correcting the value. There is no
functional change for Linux.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - No changes
v1: https://lore.kernel.org/all/20261125121448.180847-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
index bbaab75681c2..ee8bcd2bc767 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
@@ -1664,8 +1664,6 @@ eth0: ethernet@15c30000 {
 				      "tx", "rx", "tx-180", "rx-180";
 			resets = <&cpg 0xb0>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -1770,8 +1768,6 @@ eth1: ethernet@15c40000 {
 				      "tx", "rx", "tx-180", "rx-180";
 			resets = <&cpg 0xb1>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
-- 
2.56.1

