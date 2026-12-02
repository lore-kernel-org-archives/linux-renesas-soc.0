Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204052;
	b=UKl3ucno6exXLy4bty2k+e/FjlR8w6DS4lHzwv66MBkZtXllnVzG52Pql+BXEEAb6nex
	 dtRNeA4vC4ioUV9Fkh8pCnncT44oUEbalF8ff8Dn9Z6JpW02+nmTPahWo0LNep2SHwtC2
	 AZ2esdIyCevhWrs/mF0ARRFmwaQ2EtaBKFRCJz19bN0FuCwBM+dRR/GGbKP2jDBW663o6
	 7s+YyAvb+PClPSq+WAA2kEcWz9Z2LEdI+8tZIFoQhFvcqCJeC+7KsvMswvhLoW5qLsFQv
	 GpBheRIyKNptNDUWfHaMSelPlVdZPb90aobQ3s9yM3rHSMSNdBO//Np91EyP8+qNwYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
	b=EsQ0S7ubR+rSCRCjDOwSLlUnbLH/5WPnAldKRDEXNSQZHWTRtgp2nN7KdEsoMVSxGWQc
	 GdJ6fcD1x89/qpFSQAOIqeC8mYAtmTjHXb21vTpFeDNGolPwY5WUjwr+5sea3+g/nFnUu
	 oY4zHUmAZVyxaWK+fEWYkw4cui9f2RZjGLPOtV7crsbWMZnUl0qLApK37uVHjJXRzPw3a
	 8LLL5Y8yt5wQjPkhikvJsCYWEXcPfFoqOIKqwnOPCvllG5AIBKKG9o7OUMhFHseeJPnIS
	 lPnqPxM4vCCSeACNeyemndiDEQ1jbQZJaFCBvQCAfNNEkn0Kvc/rBtTSgXb8EiIDGNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfGQS6d;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEF8606A32E
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEF8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfGQS6d
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491971ac844so11139251f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204050; x=1796808850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
        b=UGfGQS6dXqa/kTrHBuwMGTaENGImfnxx8HA/T/xJfF7aG6fTTKBJWNms8zmdAI7MHh
         33uxvC6FU3jAqYfwlNJ0VWWfcsFanKcHlTqeM93in0J9kCtXzg5fpOZJk1HChlgPONtt
         B8Kq3aB+9BRF8iUuddHM3HTQ7kXbQa9Hf54Zi/ZH9By9YhVRpB5Bt7m9S9HujsvGso+3
         h52nJjyAynoXHAcy8OAkiJ5MmYcL6bckWpVARf9Pfft1K014R+I+j2PROjD7+b7LUI64
         7OMEEjCD9MfGpF40WIlp7ArkMAC+0f5iaJcj3FDkf3h4Izb46cTWnDs53nl9rEH+/MqF
         9zYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204050; x=1796808850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
        b=p5a+yMe+M+vpKgyXtVXLp5B45GkYnjuS4kv1ZZqz6OaUceYpyLESUlFaRUfYxrb3Lu
         lOEeAquN/xaQyLDCosepJ2IweaAMbMv/1XkzhSsC+GC0SZZOUqQCnKXUtpQQaDTOyRsz
         FiYqsN5HTnL3xUSTUjchp/YRLoyS/w5YL5kGdpNIJ/A2mmqYWC9hkwSzrlGXx44dsn4B
         dh8M/45voEsaHMPqwf02xFE5rB5DsgT3sCtuBW5PWCyrZkO4jT+Ep9bPlY0mIzHttnPy
         QjiX90jKp/GEloPxsDRfSdEgNxmZuvd9dCYmFY/q/X/gqqw83h9zKUpUYVBXpfyfxXnu
         DwdA==
X-Gm-Message-State: APuU4Z+AVEfgxoHuK4sk/RwAFmUKNo6cMhZFCgaQ7FGhAEbNF0GntYkt
	tV7Dd6MlL32JpZnhheRcuSuga9+XqHeU+V/ysicZpXQQa97Uq1mr+Xo+
X-Gm-Gg: AZFdTZeBMJ1rNHk2yjxGk16DmyNm1RipiXcvEz/mFMOmaNQLkFFrZlWTW9p+WWb7UyG
	nC7rlJt+GAjLoXSvjt0SOm85psEmAG8/MJ5ctUcMUiaHUoIYTJIBxrnT874TjGhGQO9c5lW6Mmu
	wWcpRC7xWGhfYJ3YXTUERDDHX5u2MUkAUohrKpDmzmcj9e/FgVgMkt5IQPytmvSqrLZDi+VLVNR
	DmWzq7LtZsTJ2uCE2bffJsgOzWV5epVA2BgzqFLRp3ivy33Apx8i4z3MCfrdEVHr+AUH0QEjLc9
	fHs5LRMPHKqTNQXLLhhYtFlxiOlmfNCRKG4qB+jSAqTxvbcpnfObKXbJdf5chQyMcBCo74i/KpO
	bdZlU5g7lBGlr7wwH3tE6RFzMCpgNgNdMC0URkVAoL2bUtOBYywKl77R8Aq22QC+ZdPfbmu4xKG
	brmmAJkM97R+be6hAkhvuaXagyyjJT1XVGBnuEI24cGAko4PYFWIVrt0RzQ37mgIR/HUNVTJQ5X
	D9mX//IQjDSV+Mvc51kThRR9vXuDmA2hhmfe7PWDhQHFXXd4/h1Uqkpv1DShxKZUy7Ci/mRZy/9
	CuMSx29PAehPDnZPjYYY9uL+rwMaOLrT1xkwiXewwi/8vhXiMK+120LF4MfTfOoRlXaz80wKEdL
	2D271AyhRTKMXjSGqn5TQxR2eapJ7xFawSCyzsWU3KYwFr3SY3UQd1TZHamroYnW8erg3nA/UP5
	8=
X-Received: by 2002:a5d:64c8:0:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4abaa976b7fmr71744853f8f.5.1796204050235;
        Wed, 02 Dec 2026 01:34:10 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 02/15] net: dsa: tag_rzn1_a5psw: Fix RZ/N1 tagger module alias
Date: Wed,  2 Dec 2026 09:33:43 +0000
Message-ID: <20261202093357.15693-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The tagger uses DSA_TAG_PROTO_RZN1_A5PSW, but its module alias
references DSA_TAG_PROTO_A5PSW, which is not the correct protocol
identifier. Consequently, the generated alias does not match the
RZ/N1 tag protocol, preventing automatic module loading.

Use DSA_TAG_PROTO_RZN1_A5PSW when generating the module alias.

Fixes: a08d6a6dc820 ("net: dsa: add Renesas RZ/N1 switch tag driver")
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
Note, Ive not considered this as a fix to net and instead posting it to
net-next as this issue has been since day one. Other fixes which have
been lingering from the first revision were also applied to net-next
see [0].
[0] https://lore.kernel.org/all/20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

v6:
  - New patch
---
 net/dsa/tag_rzn1_a5psw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index aab0ec143c77..957663c7c101 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -114,5 +114,5 @@ static const struct dsa_device_ops a5psw_netdev_ops = {
 
 MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW switch");
 MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_A5PSW, A5PSW_NAME);
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
 module_dsa_tag_driver(a5psw_netdev_ops);
-- 
2.56.1

