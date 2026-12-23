Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060236;
	b=AueL1QMSpfB+od6GzIBM+g+AyUZv29mOp8OZ2OhhvKrHsx5kDTV7CPARN0u/8ufjB1En
	 njWJ4pmkSSHgcPqdXC/H3ljPPix4EKxdIDl9aWtErEn8IKXh2/tK2ewdmFF2/iEOQv2Rm
	 3kk3kXk9CVll/+QqP7mPRHm6OFnrJuClk3cz6Up5oxtah4nfEKkXtGfFXGTYMcLLKhfBv
	 jgmbc56Ox7QttGN6SsuqOyPq4uPWS/zDO+PnyyevRXVJaYjAK8ltw+Lg3HBMxDX9IsNt5
	 +GXU6b0xk0l9muH8DrJtJ/VGRj0PhMqXueQj9lil2SYSBwJJMKWrqW9KUWuqzejEH+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
	b=ZKT2UEEg7kMEJrtfRoBYfxmzQVcMkpTfFMPtQkWZlI85Htp5+vqfH6LqX6zn+TOhKzsJ
	 8R3BHMHg0iDTZwNSLojZeUtklbOHfMTirBkMVmmy+inrcmcyiTGiU5S5/LvV1CSMNT7+t
	 leQ/gVi2jwpK07KiafeHPuf61jA78U+4BzeWEE7bTIYrBWteICB5L2FYEWwWiN12Gy+lA
	 VCf8TyCrLmvi02JOnLo99OoPpwEz0zKN6UXsQ/IkJvPDgJAY1VY3HSsxS6p6IihEvzP91
	 vlyB4VT6BTLV+YhNthACJYQF20YBovetCfyeAJBwA7HWV3H2XSAFFV9cqiFbQ0flxQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=bYzyKm1o;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54472606A31F
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 21:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54472606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=bYzyKm1o
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1290039f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060233; x=1798665033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
        b=bYzyKm1olnOZO89DKf2ONooJTMH+hXLJPKSAnwA+kR02ya8qH02yJHLg6D//7olHXx
         u90EPc52DPbYKQ1915+dW6UH2owZ44CTNik7NPFeACYJQEXrEmudnplbiiksb5z5/J9S
         edgWACiggTkATpcuc3Y29T+MiIdngZRkbkWpUjXedBCt6ztfKc6qt0fmyxIILR21fPoT
         cmeOJR7DnNAtFi/qEZOYaBN8AFqorY1SpoaBxjMsi+oavDjK9MJFBtrxAhKyF3UnHjnm
         0ZlFJlEM8mSn3e5ktfBGgEtcrGJ63pP6CZ5EfJvomE0yCNV1Ex7JuDm8MWrwCHHTGOni
         +4tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060233; x=1798665033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
        b=KkBgZRPpZKmbuPcaYDaw3WGmYN6yjWjT8OQUgMMYgC/9l3GRO0j+IfFNKjH3fI8dmt
         BvGv+AeFYyoMkrbGTwO0RA9Bknm4Afqx1QJ9+NcS2nOiJzgcqgrgqL1khGxUOMoElpu2
         E77f8BJvY9m5VmH1tpoQHpw+5bOT7H9sgCrS66vxlOHm+cGibCtxxa3PSukU7KdAw9QW
         7eTE84IgtykThuwL7ba7kVHWwCO5xmFLh8pzOgCDGqWG/F9XT3eZVFrgEjOs60Boi9Mm
         Y57weWXi3dzKpE8e0wb0KMcmo/nAETN8DETbLLgaFVuctr6A4Jiod00pH1XPktPRtjXy
         ZsQA==
X-Forwarded-Encrypted: i=1; AL+hErFw4tmJW6AsY3BODu9zb1/7XBjj9w2/hIF1ieIt5/Io3QVlrm9vQo8UjHJRTMJBm5gsbT55o8Vd2qYVTjxFJ/SHAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJABVZ5PbKEDrTkFmVUN/Aj17r2GnL61ZXMQSVxnbLadhcwjEf
	6BwY8no3qlC5bujQ+ZmtT6pyAzsndci3pQX23ojj1SfLyub0MvEAHOJcwlgbKFNCw/I=
X-Gm-Gg: AZFdTZfqZgFIkGZimC0kyNF9xvu8LLkJiR3BRKIpaxtSqdb6uPeQlHUVGR0P3a0PyvJ
	cNWKlGrpfWM2OuSxjRnGxZ74VA5GjM+4JzVk1jyHQ4Qtpomc8ffi6d8pKuczZgrbvFqn8k/HioA
	USHZan4Z9GFwg48Bv6neNUDS3fKoR0qlgBXusI+xA/MVcFEaUckikodobQKq0oxC3nwuFcel1y9
	PT3RiHJIwdIB9OyTnd/1L0IASLcPQSzHdJuigje+f2C1pVA/Pxac/GGvhyISbx1r1gv4npYy+/9
	5tLz0jMXAW2OxZVQLkbpnHA5pG0ZK9h1l4EZvr7rlFWu7EH2G4IiZlntxQBOkHxABcQEV8FQzEz
	w0/7DXSwKzfZwjQPh4uPPj51wCsELt/80fCwSdT29kgjy/XcEqdAMzgZT8U+bo8rCEStcSpNmMw
	f0RnijjwtiQyl4dAiTcwAnuSGuU5Z6wExUiDeKLbQViS4bgKbwyxtuVhKz9k0///SrNaUQ49DQ/
	AObUnYlfKWxFyxMKgLEuC8cnGtg3szw1ZDILSrfcrRkibGJW3RDJTKRxP714JHxrSle/0sL+fF4
	/O+VdfJ1mSOht4BsNH2IUfNjSj1C0JvR4XLU0YcO8N5upCEcbWLzVs2wWfMOiZ8uep2s7smf6G/
	o3z0kgdOvMoS8QAMPBz4=
X-Received: by 2002:adf:e00f:0:10b0:4ef:dba9:fb42 with SMTP id ffacd0b85a97d-4effe7bc629mr9589927f8f.34.1798060233632;
        Wed, 23 Dec 2026 13:10:33 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:33 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: mkl@pengutronix.de,
	mailhol@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	p.zabel@pengutronix.de,
	biju.das.au@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	tu.nguyen.xg@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-can@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 0/4] can: rcar_canfd: Add runtime PM support
Date: Wed, 23 Dec 2026 23:10:24 +0200
Message-ID: <20261223211028.286504-1-claudiu.beznea@kernel.org>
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

This series implements runtime PM support for the rcar_canfd driver by
moving the control of the clocks, resets, and IP state into the runtime
PM callbacks.

Patch 1/4 is a prerequisite fix. Patches 2-3/4 are preparatory patches.

Please provide your feedback.

Series is built on top of [1].

Thank you,
Claudiu 

[1] https://lore.kernel.org/all/cover.1795703576.git.geert+renesas@glider.be/

Claudiu Beznea (4):
  can: rcar_canfd: Handle close after a failed resume
  can: rcar_canfd: Enable interrupts only while the controller is in use
  can: rcar_canfd: Keep resuming the remaining channels on failure
  can: rcar_canfd: Add runtime PM support

 drivers/net/can/rcar/rcar_canfd.c | 243 +++++++++++++++++++-----------
 1 file changed, 154 insertions(+), 89 deletions(-)

-- 
2.43.0

