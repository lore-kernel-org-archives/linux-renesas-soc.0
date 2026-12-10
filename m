Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885027;
	b=v6YZ/beBUpRjLpTQsTodsx6/Sqyw5CLEeyPFYhPM1YCbTuKlK8py4ocJMiliHmH146l6
	 BZ/EntFv2XxyfIMB2IIDIQ+8/VaJYfkkny8F0WyTO3a41qc1Dma2+17mpdLir57PtsTxV
	 gSq5vKRf84YK/YivVBWaIu4ZG7QkyqZo7qVktSdr6Cxfegj1j9AbjHgIHwCjP61FN+Mob
	 T+2K+JXrKVzE1kCVdTjF2zVtmwZxUI8ZNrl1HH/C13zR7s7pkCjTULhBqA5h5ZYQtsb7f
	 ++0tAeOvEN8juhdd0ln2XDCTR+k1R36qBnWtq88dn1YfthW+ceFB9ushxgMchRKJFxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
	b=qysEgWaai4FVxVjsDa2EnQa2C4yWFOWf13WWXGJ4tVdrW3BJRoVEnvHgdB6q5DHwC9i5
	 F8oW+1LcgELV0yL97bm9h6Gck0LveMhAMvPNUuQ3vP1b+rgK3yE/uqDpaLU/jKKnb38YW
	 bpD/Jvmv3nogyc+PpbZTuXDPje5UP86fNHED2bGFo16yP554TvaOE7xnU1kTDQD+GOibt
	 CQnymq9bGru7szjMFvIeXvhuvw+VrwKbc43occje5Btfef/r8GdzfizJLTHLL2PLfvFLg
	 PY/9ajyVQCk55xnKgId6hICT6itMTkj63wRrZmR/voWCwET/n37qjAZTKqvY/41pPbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyC1+j7E;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78A1606A325
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78A1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyC1+j7E
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so334201f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 22:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885025; x=1797489825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
        b=zyC1+j7Ee6jz9mR7DhJ/QUoMLk9RvdyxVb7Dc+1xQIx7FJvV63DflrUCPMGghjUjiO
         8jgXFqjk3/yykSaOeiwZaeE45hz+YSnqNfPndtLR3vw6gbICjumZ/aurQ2OYAvrVQegf
         VHJ7Hr6oLvDanaN/sDftYADE6QjHk2mwMjuuoNpDNou/kLeEBk6GTiVPt0sfwDJTymw0
         A71t05LpB+XMYLoATejLRuWbe9Ei4YVGsw84vvvt92NU2sxExXTnNQT0SYaa14gkbwkb
         9XEoqK9MdodNVvnz+kLfyBpHT/TwHw0e3h6OYtB7mRaiPn7BGc1Y6NT0G4m0xjKGjgxi
         YRhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885025; x=1797489825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
        b=K2YyJx6N2SKl1MEomziQswW5u8YwSaWL+kZifzMcaLrAKnFbFIWEShUEvyWlS50JZA
         eyjSwNhkg132A+zDkzSmdsg2t4YvpuII030AqbdbQ3UlltemiwidxVaj1kl4lRSeG/ZV
         2RZtFaSgiqXMwpg0UWwRCNYu8cvq1WjZSDqsSSnJFrexyd9f6Nl+tlW5klg5jbaPo28r
         6CBnFwz0FFy5dxH2r7tDrm61VcIyendIuxyGfJPIs/kiZc1g0eKLw4RxdE/xhjv4SY5b
         bDXVlIWt4w5khdmXVr6wz3Fe7i+5nioOVpGz3Qb0gu1rMUpG3euehzOsuXl2eeMJW0gg
         EmgQ==
X-Forwarded-Encrypted: i=1; AL+hErGc0bbFUkc0w0CO4cw6J/3J5E8u3alE8/wi37J0Of+TonKIqzBlW90iHPFLU0KQFXCyrd0ZbWLTv4Eo/coDeRR+5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXiP+SESNH+NO9mrXVWaUEmatRKLmahFuQHN4mn868kmRiFJzU
	2BqTvGb2cUrWsLno3oLuUYTuCLuhcU/skDrN58KPdsgo3kARdeyQJvyg
X-Gm-Gg: AZFdTZd+6nVRVN0pjWlCrTvxtQxLIVBULzmXP0PHSkKuyQvKqv80n1jYhNR7zdbOVtg
	/KsCvQzDyhCBwVvaisdiaC/4DC9s0Lz7cVkCWbdCZQWIMvwWXy9swA88YEcbaH6M62O9D+esiIg
	UscGI4pGIyYVxecSbKW0KopK5a5LpBFMG3KHSPpoL9m/fQuBnHCLoijZOUKgbOXUDanrUJK9/aa
	6z6KBXgEHaf17r6fQWPN6rZmxv5q6LoPlzUm1hOFWOCn4gVYV/y1BS8M3QFZU7HR7nQFyHvdb3N
	mtPWAI2Zka4iVExdT98Kf0Ba9/AdTzV/oHJ1zXL4l7TkGiwjr6HWDvYxTSXpC0Gmu5LHKDtVkTw
	un25DBtf07ZX7S33SWdo9NzJU+96eWCOv0xQFwDU7GqDm4TolAEtD+/ojCd/ZGaOrV3cPPHw4rB
	uCpVY4sUcl9RpiyBOCiMLACQ/Q0YJ7UsKlAEYN+sNv4pIKIg/eHsJsaJUqIRXY9K9u+FIOR/OMM
	sGOX8P0fhdJcVxoaLyQzR0fTcKXPNUlx7joEp7dTCHkljfzGJL8wdaG9rgpOrbSnJUbkgL9KSTO
	XNDdeyBXUuyG8eUr3XYMK9WamwG5vttGi94sZ3xBtLg/ChI2Y4a+nBqjeiJKHeQPDWQeuzeB/iO
	x7w==
X-Received: by 2002:adf:e00f:0:20b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4e1ba55c18bmr1899092f8f.21.1796885025111;
        Wed, 09 Dec 2026 22:43:45 -0800 (PST)
Received: from localhost.localdomain ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e22346a2e3sm1851701f8f.13.2026.12.09.22.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:43:44 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Biju Das <biju.das.au@gmail.com>
Subject: [PATCH net-next] dt-bindings: net: renesas,rzv2h-gbeth: Document RZ/T2N SoC
Date: Thu, 10 Dec 2026 06:43:26 +0000
Message-ID: <20261210064339.8476-1-biju.das.au@gmail.com>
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

Document the Gigabit Ethernet (GBETH) IP found on the Renesas RZ/T2N
(R9A07G076) SoC. It is based on the Synopsys DesignWare MAC (version
5.20) and is the same as the one found on the RZ/T2H (R9A09G077) SoC, so
use "renesas,r9a09g077-gbeth" as a fallback compatible.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../devicetree/bindings/net/renesas,rzv2h-gbeth.yaml         | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml b/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
index 1c084aafa8f7..aea2d72e5256 100644
--- a/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
+++ b/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
@@ -14,6 +14,7 @@ select:
     compatible:
       contains:
         enum:
+          - renesas,r9a07g076-gbeth
           - renesas,r9a09g047-gbeth
           - renesas,r9a09g056-gbeth
           - renesas,r9a09g057-gbeth
@@ -40,7 +41,9 @@ properties:
           - const: renesas,r9a09g077-gbeth # RZ/T2H
           - const: snps,dwmac-5.20
       - items:
-          - const: renesas,r9a09g087-gbeth # RZ/N2H
+          - enum:
+              - renesas,r9a07g076-gbeth # RZ/T2N
+              - renesas,r9a09g087-gbeth # RZ/N2H
           - const: renesas,r9a09g077-gbeth
           - const: snps,dwmac-5.20
 
-- 
2.43.0

