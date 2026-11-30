Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039205;
	b=cOXBRyAJMHXXCKNQAOKdE/RUAT2t9NH8szVtnPeTFONYz2eIwtwqgFHsR8u/8mkiyBUZ
	 pTtvbaEkxeysAXqDjisnUwh7JCnVDGUxAfOraL3aMAmsIRcO4WgjAeFmdclv/d5K9fu8z
	 RWMK3DqhqHfCyFBRDiOlDPITsEXk0DmIonjZmJkjwyS5LsD2T+rtytJqXm15hkR2X39XW
	 kX2sC7rHDXrX/jUWyAyM1blqChnR0yHjYV4nJ+IS6LzUTFB9/JF6rHVOJafwDCKkiaXET
	 c/EQK8rLYDLp6afD3WNV6VTinYvlA2q2N94K+zX30aJPOtVGIBE0DSPBDy9a6jDlVZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b/jAe91Vj+PeL2yrAVEzLWxVnFnGgHu6MPpUyRPIpp0=;
	b=XmTuYrPBlTdmOiICWeJKXG5WSZoOhSqh2niuUI7P/k+/LJze9Whaah+46w66c32r5GpA
	 pb59AIIUy6rCD8vOvPonN8xdUfCmFnrqhPH8Zc8vTr6i9/99JvkUAWL2uPKP3iFMmXl4e
	 tLAOjnqqmMHVYwlMnELUY1+P+Q+KirbU+lkwsjzWKihKrodS0bFbryIX8mnnDrWk23HK9
	 9PABlMnW77eC5pwyvtBbLr8zqkh5OsjKcW3SWFuEz9FtEflIYuG/lV07wQj+cD8h4OElH
	 ZtXnoSlNcOitZV2PZvolOFA0nYd8VnUJeM8iAnS19FogKm/19Y6ifWRr5eRCi5uEvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUZeMR85;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1340606A320
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 11:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1340606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUZeMR85
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso14848666a12.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 03:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039203; x=1796644003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/jAe91Vj+PeL2yrAVEzLWxVnFnGgHu6MPpUyRPIpp0=;
        b=dUZeMR85WD3VsUum9A5JlbpGDDjUoE58vSicaMh7rYC5620OkA76ePqsSraru6mcvX
         7Q3bGUKBOfy8cLREYtqFezmGRqkFrboX0Je1UNRA89DWwdQZKQEZeGIHq1xrb+pmbNRX
         q6Bms2da5eKa3gY/Y1LDBOlfxaJRde8pI42IEOeUdiQXODT7bBlN1SfuEnhZsCjtKYZ9
         6Awtw4ihtBzrfVKvQHIdiUshD4v74yezrjAHaHa3Bj5gRMz+7HC6Fo/6OLm71uhn8Vk4
         qcXnyUvExiQA6jH4i1Kqkpyb2mgSPsmHcwo5+pMrL0rWXt6j45TDINnxQC5oBQZn1SEa
         T5mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039203; x=1796644003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/jAe91Vj+PeL2yrAVEzLWxVnFnGgHu6MPpUyRPIpp0=;
        b=fP8DV0ypAE1hOkvv8VmJqFAJM8labykvPgFeXaJnbk2TZPGz1yHNYStnqlmYB3IhPx
         RGwxBNsPZ5iurzvHkj7wudNULiDPRT9nwNKOV+dxj8tGQm0B7q7yO4+XK16oOhhlpiL0
         bRu4AQJ6r6XdXkN9bTMrkZhfXTH8NRLU8NOOmrD+yH9BBDBfd0LmuZJB94WqtGTbjSso
         XIqqUDmfJPDy1UriVP1y2SckMNIm+inO+Xs5GRak/NyhcigrxPqWf6ZZskKmuStFSsLD
         1uX7KIcREvVFdfYkweIQh87DUeiXL32de713Qd0Qcikh9tz74csNMs35yto3d9R86H45
         85zw==
X-Gm-Message-State: APuU4Z9x9PSOq4RFOY7azJE0ARy5qll+UP4bfL7/coYABrzCROJDTfzJ
	BaMq8MWYUiGASM/54vc43/YS2OwzSmsJLUKS+FGQhTIHMM20OPOfXB7P
X-Gm-Gg: AZFdTZcQyFCcD3EhqMHyIlCjAF60DxmKifRCmglFaM1vbCSQCNWWRwHMy005LFfbLXY
	tODvfZLq4vz6uC28au6+FwgvuMkLQrkvsUfRM+iYzTydxRjunBgJTBd53KGFZNhd7RyD1XI+AEt
	Hxv1kqRhbO+yBu4NLsvl5ht8BVo4hVHi8EviIb9xHLzphopzE7GDrsrmmTgZLEUobtx9RxLtRMC
	fiuQNLICj9u2GsrTtd2ghX8KkBSFh0OWw4p+FQT5Q59OFTXQPx5UV42oE+Ef4tZT7Yj9OJweFz5
	p13Ehs/2xZ1lOEagz/J3Xhqu7gBOkQGGEruVIOtYqhd7IiJuIuBy9xTvuZxzLs0aYi+kxmxSrcX
	7/zwokmJvBdfWHjxLnql1HihNTOWAO8v2Ty2ETJ2d/dwFCfEk8oP0TE0mfPRVO5rpxZ+oTE/Ey8
	Ox5p+KsULQAT9a2hi6ws5J7V5aiRN7KU1PZ7buRGbRJERsda4+mSAL4IRGNhwzK99C8UU53nzWc
	3QuVtyq/6E+ApDWB6eDfh4WOh71wbWX5RcDaJ5fxn2B7REqxeeb8OoAgVXZrw4bT7GKwkFWF21h
	gPUJdCpJS6pqHulwdILhmoEbF0JLGAFg2RpfCUGXWD/VVOplJtbTNbb9h5/hZptopJnr/mAQVML
	f5KOqXU5jeGloNIXoYJHta7ZWRJufY3+JtMNoHNYKTk+Vrzw4TuZjvq1FQfZNK59T7O+amjK+4Q
	==
X-Received: by 2002:a05:6402:13cb:b0:6b8:6f89:33de with SMTP id 4fb4d7f45d1cf-6ba37f0633emr22321304a12.44.1796039202973;
        Mon, 30 Nov 2026 03:46:42 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:42 -0800 (PST)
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
Subject: [PATCH v2 3/6] arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:32 +0000
Message-ID: <20261130114635.2828952-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The GBETH nodes on RZ/V2N specify 'snps,perfect-filter-entries = <128>',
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
v1: https://lore.kernel.org/all/20261125121448.180847-4-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
index 175e24c98e11..f4bc722d139e 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
@@ -1534,8 +1534,6 @@ eth0: ethernet@15c30000 {
 				      "tx", "rx", "tx-180", "rx-180";
 			resets = <&cpg 0xb0>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -1640,8 +1638,6 @@ eth1: ethernet@15c40000 {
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

