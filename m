Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039204;
	b=FTpaav8xUXoyUR5NZWQS319Bsq8mosr/S3JUg31xlAdumkqXgLDVAH6o7S4ntox2kL2o
	 Ek2ofqCNt2zI8Vxrk6VaiEDi2wa0novXjKYHQp+m9iIM3ky+VTb/9UzN6ImI5Jz6/PfEt
	 uozXFXqDPyj9p2wjRewBjAb/PtHbmQOe2XgQNPpTNklXjcDx01I2/IcJzZplckKxFa6sR
	 ArxULKfo+gbG3i6B6JeifGwtKMiLLfx3/GynUmefvevBv8aVuLsoHtCWD+f4pdpOH6hcI
	 kXsfoW/qXl5af3jZ4KZ6cM9ixoRhvRI0R70+y5a7VYhCn/5/TwNjoJucqn5iNvcMY0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=awvbNZENtEyTMCNPZiR6dDPWsgwH5sArCoLk3O3Zi/M=;
	b=karDzTahyT+rUBMES1ctNiR03r7zkovxbRDc0FLJ5HjkX8X8IdQMx0mof9pKucwPgTkw
	 n/bpllQRUJgN34x//N21xwKqgFa8+haLEal3bgQBhXUQdMlw4bLMxAzT9CjPcSmRaTFap
	 o0mj2UNzjvtPbAx+kx01zo9RiLeRso5albg+T63HIAiw3kAkPf6gm2lLHngsUuap1iBrl
	 caI1OP7LP8p29Ky/YJqyMuL2CvCl2EXahmu/tLRm5GwrMUwtCBWuws4sDzfVbdbVUjBVD
	 iZBHrGvUF8ulQ9VEJGGszTaq4T9kvrph6AObUwBZij4ezx96EXyFsl9hDgZbbqCfL+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LV6cw+OZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23A6606A32D
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 11:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LV6cw+OZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so6169722f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 03:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039202; x=1796644002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awvbNZENtEyTMCNPZiR6dDPWsgwH5sArCoLk3O3Zi/M=;
        b=LV6cw+OZi8t4faI9e9l9FrEGb6FV9gwSRyCpMSMwfPhzR8Ck4BxzDiyWP8osnpJbpf
         KbgjhhhBap/0VARe84EqzmDhfp8IvHWrGv0Lv/PL7F+jVevUhwglmsMslwMN91JmJBAq
         8oTXl0O/Z9g3sZdWEaADC44CzGpbo8ePdol5DHdTk3DlASDFNX9no6d1uuS9VPCn3s1I
         H0Oh2CWijgXtjABIHmjpufybKAZ3ZTKhoXtjPAg3J4aEYoSC98koANsIUDhxTG1D2aOG
         AvprnImciquzreShZLA7JAM9Vn6nIMpJT6ysinkp2mdOa4dBwdCFItxOos5OMxAmPvEe
         +VXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039202; x=1796644002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=awvbNZENtEyTMCNPZiR6dDPWsgwH5sArCoLk3O3Zi/M=;
        b=lBjSHLSUjtiSHKbLElxQiOFtuVXbIpHuj5duXWMX7W1tLl81rgvzdpxVvPzjga+C2x
         6QQAANZ/tSJZJWcE/8yGiaijSFHF1vddEFuhesCzxJBM0Eis/9YhFJjO9yNTcfvgFlM0
         I8GaJFLcrQJp7Xl2+GukPNGN8D7XMYbbGgmJ0t/VjbXv7jKUZ0Tikfe7RDAi2Ax1s2PF
         XyS7i6aa3OYJmu8jxyRoOpeYqPKG8iIt94GCVTtj5s3Ti74pueo0S0RwYuT9eBpif8eO
         BdTVD4qn8DX+flFMWnqs+0ORn1kfADLj7QX1Nm1r6TvsWQ+aDijW+yzRUvNEN3aa785c
         1iGQ==
X-Gm-Message-State: APuU4Z/80zhoncL1zf/TJrQme0lgbjPiNUdShPFuPUK1Q1NWwQ0TKkR1
	NU31ZwpeWSHm23Yckq8cu4WEOHM0DkkU6RS6fFzgmF29zQH+7ldte2DH
X-Gm-Gg: AZFdTZfl10aPjUhwK2Ocv5ylOOwNBRebqudEJAhpU5gvCJLU/q9mcx0ovYetjN76viF
	2jGlV6LEs+GC9nKYlTMzR3W7tCmdBDfcsWYvRN6p7HBmjPl6Ze31g1EEhO3EeYfzhikZmq0lxzD
	Z1PC4r3Dy87Q36h79eajstkBPUEvFJTvRTXr9AlssqF1U7ls75kI8UEwLA0KeCagQpel3TLSmLc
	y48RA3RhAi7cx6yEAEgvncfbnWkAMlxweYPiiTAF5wWKPI5nwKOeXoEUtFyj5q+dRmkX5q8LvLy
	8qFTvND43YmZqnp8EowRjNpqz15jKTUWBNqBedYFJngNsMnQw51NcTrBRTc2zYP4xH0lMQgw6y3
	XOQj8/0G9tb4TVAx2eFwLASaxsEraTUKVWjUC1JuAYiSWnehbTQBkLQjhLyM8CTPILsLjoFw0GX
	j2KyWxH8M91bnCe4wXLy95WRxFV4Gh0QbxXIPWGTVWsvWeGeZJY1oOrlqqyQxKIrzO2jfkfsXAF
	aN/5hn2T22uD0rn+2z+i7NL2WxYy0r3OU6czohyBiWCUCsIIjVkYCRTrdNIGDWJbYFZ0XUtgzNx
	m9a/4xFtKGHbl7ZDC0NIxAQyqUaoxzS5oRa07Q73ytBuCh8EOKLsFJrKq8fr1Y8OpRFyRJBn4rd
	vqvWeHv7cmlg9aulj2Me8Jrf6vnnw9CmFyZo/SXI5nfrzWMos3WKPaUTNSeWQoiuUnW7dlk5jFH
	1Frpsl01jiBucvhzxdoEA=
X-Received: by 2002:a05:6000:2003:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4c7d3ec3d4dmr2584354f8f.7.1796039202297;
        Mon, 30 Nov 2026 03:46:42 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:41 -0800 (PST)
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
Subject: [PATCH v2 2/6] arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:31 +0000
Message-ID: <20261130114635.2828952-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The GBETH nodes on RZ/G3L specify 'snps,perfect-filter-entries = <128>',
but the IP provides only 32 perfect filter entries.

Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
discoverable from the MAC hardware feature registers. The stmmac driver
does not parse these properties for "snps,dwmac-5.30a", and derives the
number of perfect filter entries and hash table bins from the hardware
feature registers instead.

Drop both properties instead of correcting the value. There is no
functional change for Linux.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - Updated commit message to reflect the correct IP version.
v1: https://lore.kernel.org/all/20261125121448.180847-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index bb69e5e3528d..c67a9955d03e 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -1111,8 +1111,6 @@ eth0: ethernet@11c30000 {
 				      "rmii", "rmii_tx", "rmii_rx";
 			resets = <&cpg R9A08G046_ETH0_ARESET_N>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -1228,8 +1226,6 @@ eth1: ethernet@11c40000 {
 				      "rmii", "rmii_tx", "rmii_rx";
 			resets = <&cpg R9A08G046_ETH1_ARESET_N>;
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <128>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
-- 
2.56.1

