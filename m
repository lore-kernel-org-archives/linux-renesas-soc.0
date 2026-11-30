Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039203;
	b=eqSd5DsCSD+dJVWkresiMZ/lXYws6APKWwRNWkI7hU2bivYOJbtSOYbZmOjcnpcMpceZ
	 RyWDY0M8RIoqT2AfIVC3aK+NgWkT8YRP84cCIDyMrnMWV+wPgT3HFGjYQ8Rz1A2ZYoLMB
	 KdCZHBMKZ8d7RUftXFf1lE0aIUbJflq8nCg91R5PGEcgMZ5k/lrZMfEg70yzAceVTS5lD
	 wudXp9UU0bkgTPUmC9EHI7etBzQEcwGZD2FHY3gf/tz6oEa0+PYSHzLjjbMxe3sGvs+St
	 GIIB2r4loUNaxx2AHZXifiDdOSCNN00S3L5rtByzEE3/q/kR6IL483SC4DtAT+uXpzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ypSnuInYkx7nTSiihLmwDWDZwzKhCCpcypbPNPXVVME=;
	b=KNHeDAYz7SPFLZvN3WeqSi/wCcoYwXBZ4EK4/9KUNYfpOkxwp2+uc1aYhB3V/Jl/9W6p
	 XyH3F/pOde4px0Tsxb5d/mupZMp3kl3KTiPutS3u+n+ChS1YcAdFbDuG1xb2ph0RrVc8a
	 Et2V8O/Y+UXJGl3xuRg24ayJtHYsP9Si9SKlEK1lMsBCich0M4vCCSLXCW8DCoqBb2W5c
	 4vM6LjZzhaSez9CxBUGRNHggmjkGZlilCNovLx1vmrUAA8cCtfgIKHNMaNY9++fjcOWpR
	 n3o5SqOChxR92/BfFSCFXbZ55irmETblIKXfoaXMbZo1plbY7yq0+OALHu9v0ogVphA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLuPcDyd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3494B606A31C
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 11:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3494B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLuPcDyd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso770326f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 03:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039201; x=1796644001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypSnuInYkx7nTSiihLmwDWDZwzKhCCpcypbPNPXVVME=;
        b=QLuPcDydE35WO3xPIVEfPZnC7XgfQs4n97YJaIx0YJIU43edt1a6pOzKrmd1l1aFsJ
         co5K13Y0jJAOA5V7jgxttSqgrbTV+AzjF0SCx4oEsjlpNhsQyl0hcvRK131mv4vFop2t
         q2xZNU7knGj3Lpzt415+DBLN6x1MdGePRDyI8kTqRuhyyBTGXzueM3ntrNH1vBkCIqyo
         dIjaBMGdkVEcrM6i15/HtEMiXMUjiE/mPoVXflz2ghtQ9K2X8dwA7t0jetev4rqq+Sep
         93I3izSGjeHeIJRmHDP08f/977YdqhyzogoK4TNo9KLhykzylltNqKkcnLuImcZUYd8I
         1qtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039201; x=1796644001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypSnuInYkx7nTSiihLmwDWDZwzKhCCpcypbPNPXVVME=;
        b=V0Jdyam7IA2nx4yQ5knzJBHl90O9pxyksl2fytHIV+YoUMVAz+fScPb1h+gJ1zBXsL
         2QJJy3QX2Sjs7jMuq0GhWAapdRJr65+fqJDlQACjgKLwEXiojRtRCD7hZOK+OsF7PbHd
         oqCzY8DulqWwpmzmNfXibm/3g8mIEXQRDcUB6Q6SjoE21b//lQl4sFGbP3lkhd2/Dv3Y
         GPiEWMFm/MRnz4qKTi4XsLox6gVUQEIxTHInH26umSiWB56NL/TEcQ8u9/G0yJu99T/8
         HTvdio8Aa+UYPNLooFgkA6b3Nw8sJDCwoZw9X0CLgGfluVpSvSo5QxWTFwmy39aVsAnQ
         7GeQ==
X-Gm-Message-State: APuU4Z/51k3sYlQTsSdgqG+gPk8TVvUVFA1XT3UP6vASAOWqOx6Ot80o
	pMTX4Gch9QLkSJD8AcvFDkWVL4LQ9+tUnyksiTzvM0wVoRtCvCKcj6Qt
X-Gm-Gg: AZFdTZf3VzJ/1HHXTepWTMUmtOKeHwjYxiCp5SCFvhUjGgn9LjY+hVfoGtUbWyMQ8Qj
	JRp6zN90z0NlTaJPcrKkekXd2VUd+6CKQZEzoi0DFogIdQpQXHPV+/blkV+SGsqopvYc2pUvYwL
	6/29WL32iO+1CY/n95XvSNyH7jhe0BcoaQrfbIUIG15jwgOdhsP30PDEZN07nhfkIdQhAz2aA89
	KpUBkxOBak3OLl2NzTQ921T8xrMZSaK2HdPsCWncAj3zFTdRpngjjgn5FqBwo7pStjw7PuDGFhE
	X3Psa9+LwboYXYljvWg7AqCzJEG0pUiXrFTY9eP33uCRVd6jvJz4bY1z1jkNO1Ft37U7FdGTaF3
	bv7qyvMxLa1STIvbZiAuyznwnSSChPHjWiV9QIHOnb/nPlXVLzXW5YWQ+jFxs3sfE+U9EuGAR4/
	vjM55nLC8t+TgN7ncqd7cAN7Q5s4cMeJlQkjvNOR1MlnBkh9jh4rzVeI0Kwgt1WkkZ2QqEflOmS
	cn/V/eXOL61/3mtTW1lgpvkCcYXYvWZuwYADQ0Ad4t+ukhPxDJ1iSkE7uPoj+vpi4eOxCVat85i
	pgBWtwxTY1egNui6U2ZqPssatpiwxuro15mDEcuN439Xx6ziCNtdHldqOXHPucS3Cs1YpdjJ80R
	fUYztVtRifglnRhGd1dw8TbdBO/fp/2SQ5NA1FUuEj9XkQVpT8a5gbynaLiq7s4szhxy7GOiIHg
	==
X-Received: by 2002:a05:6000:4705:b0:48f:c4fb:6bb6 with SMTP id ffacd0b85a97d-4abb400bb83mr63705255f8f.12.1796039201548;
        Mon, 30 Nov 2026 03:46:41 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:40 -0800 (PST)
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
Subject: [PATCH v2 1/6] arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:30 +0000
Message-ID: <20261130114635.2828952-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The GBETH nodes on RZ/G3E specify 'snps,perfect-filter-entries = <128>',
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
v1: https://lore.kernel.org/all/20261125121448.180847-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g047.dtsi | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g047.dtsi b/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
index 737bf1c60451..fdedcfce8e9e 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
@@ -1987,8 +1987,6 @@ eth0: ethernet@15c30000 {
 					  "tx-queue-2", "tx-queue-3";
 			resets = <&cpg 0xb0>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,mixed-burst;
@@ -2092,8 +2090,6 @@ eth1: ethernet@15c40000 {
 					  "tx-queue-2", "tx-queue-3";
 			resets = <&cpg 0xb1>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,mixed-burst;
-- 
2.56.1

