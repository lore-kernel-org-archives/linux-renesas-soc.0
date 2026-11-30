Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039202;
	b=fXU76JNbaMyIjYrh8NJyDv+spviUVaApD7Sro2sKVhLzyj8iWcluKbo/YmM8nEHS0cKa
	 o83tHAfBssZKsFTVECUD4k5XGIdxD5HQftOnH1I0E2ve4BXFYyHKDibnXtXU1bcbaI8ok
	 n202a/0AxkOxfi/iliPmQba5lrmJEPBE31I7Xtq3ZxqKDihDywm6zGu65GiiivbNzAW4G
	 0A7Obdg9Xiz7LNFCMMd1RuNrDbP1X7LB70J5i5XLxK8TpjnL4LZfrDNrsmUiLtIBQCfug
	 sldZe0E5/GF/Ai03LRy3cTYEtHeZSuSrrJcgSZ+geCFrsZVgdewU/vFN46NIPItJIpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m2eEwlHir5AD5l75/8feiPwt7MVfg6xO5Ii5c+xssHY=;
	b=Pi9Z34CZFmEMv7+1PPUwhC1otBXDkZBCa9GDqk0l0+TLj8zPvxgieCaIGxzb2KrWdlmC
	 JKIr8s2suYNlaKJEDy77GvX9XdTuLZPAg6/3I1Ipo57lxnHAI5Qzf/qe7D1EbOjLIS26d
	 2xhSZ9IkZwSngwkTv7IPH8P7DwG2YRcWHRSNKyZwVa8VCQP8bEnctOjNxGN6u7OJ8zn64
	 9jy/iJNdMv+3O1qIqujYW9nREZ1dhLKL4z26VLDe/q7X+TDK/t/2ALtK8U5wHHhyBS8az
	 QYL3fEUJSOFyiYHAD5wk0QSrBxqk+/sxxzUJZoDvlqwIUcfJC5H3wtciw/f6tmxNzpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Efzl/KH3";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBE5606A33F
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 11:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBE5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Efzl/KH3
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so71481085e9.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 03:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039200; x=1796644000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m2eEwlHir5AD5l75/8feiPwt7MVfg6xO5Ii5c+xssHY=;
        b=Efzl/KH3TTy0TxU2I5Lt5L2HW58e2xHtCYV6N9e1pVvsYzBVgKw3aDuUU8sh7zGlKo
         nCrrk0XDSlMsXq0W1J+tPaPP4uIZp8975/+6JzWVWyOhnaBNHR0aNDyeLWB22wpuBJ5j
         Kq/OrTwS7uMBKNDdwH9d0BxDoRc2JgeXuNOOHO7jNjHDPuJasyOWwa2QXS2qONNrj0rD
         DxodOVZqhF7Jnox6G6R8BqGpZYYh0+SbUyf/bRcVhNRUAGCrucphRUxeiYD+wfSyV9jK
         r3KXbImg1eKhxTTlksDr6eWDFIR7ZGOFn2FHZTXBvKP89EnyQs297bioeelI8+ABZZlW
         dh1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039200; x=1796644000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2eEwlHir5AD5l75/8feiPwt7MVfg6xO5Ii5c+xssHY=;
        b=yqOLfOZTpylfzCBWAf73pc31tkXmui/HEXeqaUgdgNvrwDHxJPc93ILTkNPDj1Jdym
         qYK+OGXXz6Nwm6L1HHU1yHUoIK0MsUhFjnlATn9UEg9q9kBRh80m/YQBybglGXVKpepb
         ixY1I9SGPCD/HNJq/aiQZc1nwdSTWz0TNhV0bcBvpTjBZdw3uq7opR3FkQNx6OhlGHby
         nHvbvaOm5egMKk7SpFOF74l7ps3R+RBff0xfGGZbejz9Jm1jaAgKVjFnWxnEaGpAumsz
         EZG8d3Zg4mIZrfClyyhkVZ5f+n6Zrm9l+o6bBEYUo1om9JRYlk7q7qN+4MLjZQlFmtTA
         OVlQ==
X-Gm-Message-State: APuU4Z8z/HkQxEs+cGrXhpxQ79KYvEzZtndiZuMRkHR2JLxLDAH+d7JW
	DA8ndgXqbpcVpCxKUNi8vYUPByakyhBHpSrCa6BUo5KvXi71etxhpQu/
X-Gm-Gg: AZFdTZdULs0VXhKojz6FnaocaB6+EdoHHiwChww7RV8KV4tfL8XHM6KL+tZoB06EzA0
	oIYQXLCfv+SXhUHcTuEtE7EijKsHiRbU/+Oxm3uC3U4vhlVBdrEPq0gtUZ5gXYTjgQJJXnQkDn+
	s6Q0QJNFTJPbQnxF535zO1eLOZSBA5jFV7Tw4XIiiAC6pOyc/4TFmHReO2YNx8k7qMcHzdziQxF
	32HOa5PDlO5oh5vqsP+in7uNj9sCg9+dVikMDoiXWWkDZzwNN8c1ebSJczVECcyOH0L2vySNcAf
	9VDgiQu15dPbzixEA++yvPV8AHLHH8OPyFoSO5gRdrfV9xZbkKKZSM0aT+l2Tc7ixGQ8LHeYbV0
	jMNhfKA86W8cFMQHzFDIbPVEjTdxBDT1yiHQPU24FqVseFACntt8A/ic+WFwyyoMHCV7vhZxE5e
	6xP10q/X2Zrj71549EninVjPnVbWvO4ewzyfAa3w4xXQylijy7m9r4DMHSbVEA45YqHxxiDCPuj
	KaPhPrnlFQ3mgf5V9gDcVkpfTDo85/IaRSiu4vmnvTvpb8C5OmFBPYSvAkVGbo2Z8aUTtKwz7SK
	T40d8ENy57oBQuQJFEQZapo8ZQIcHjsMbZE1tXRP19XhNfSCOnud/aM/4T8NTYjr2sAancs2BGb
	XDsEqpL5SicTLs/ilK6NnsjXuJMGQ1CsdPE3OCO8PtePOfNHjijluZfAsc/hhR+v0ceaZidFPk4
	c90m8zRQwMBsu/rjNneNM=
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr843586065e9.5.1796039200200;
        Mon, 30 Nov 2026 03:46:40 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:39 -0800 (PST)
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
Subject: [PATCH v2 0/6] arm64: dts: renesas: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:29 +0000
Message-ID: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

Hi all,

This series drops the 'snps,perfect-filter-entries' and
'snps,multicast-filter-bins' properties from the GBETH nodes in the
Renesas DTSI files, as these values are derived from the hardware feature
registers by the stmmac driver and do not need to be specified in the
device tree.

Logs:
Before changes, https://gist.github.com/prabhakarlad/5d2530c2508e68d865507aab7f680f07
After changes, https://gist.github.com/prabhakarlad/a4b871a72307a310678c66b803456949

v1->v2:
- Updated commit message for patch #2

v1:
https://lore.kernel.org/all/20261125121448.180847-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

Cheers,
Prabhakar

Lad Prabhakar (6):
  arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
  arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
  arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
  arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
  arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
  arm64: dts: renesas: r9a09g087: Drop GBETH filter properties

 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 4 ----
 arch/arm64/boot/dts/renesas/r9a09g047.dtsi | 4 ----
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 4 ----
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi | 4 ----
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 6 ------
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 6 ------
 6 files changed, 28 deletions(-)

-- 
2.56.1

