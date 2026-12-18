Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601380;
	b=epHWrwvVJjuBOwyMyBFgZWLHPEbML9U2bHcGaXKRJ5OIBVprtvzsm3ikcgc2aKNkvuUI
	 gMkBvdA57LIoOyRqAkTqIAgrDj9JjU1KywU8VaMNXjtY8aMrFEf26JRaSnqrBPKBoxmdd
	 7Dggz+BRfhc7ls5d0Bt4UBIbcRxdhg0irXDjXpSumG48TwPdIUAiyLQLmrmhR58c9geAd
	 wbHCLSDv3eyGRKd/E09tkeKRTcOVI+gENSicQQdAHfkA3qfISRc3ZjSO0OU1ri14bq+r0
	 ++1Q9Kc0Rl3tb1wUlJ4cb0ghqOMSOlel5j4lnKNVW51JkpxPxjX3b00Sh8HEvc881GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
	b=khyA4SWHlzx0qmgphzzsYhRudNQ5D7dkfPUsmT+RADJywOeI5IwOpe8qfwFI9hES8fDV
	 dX8bomHmg46c5jKdvV6YX8yIGG2fG+X8UpseQK18TDJgvG5QYWXFxtXuVq8HvUZpaT1bv
	 rjDjIBvNpcPwD0jG3N9/B9d0xzqvidQ8pYf1y5x7ufMSQjEF1aRA/xuJN63VnJZeAJBCA
	 KxU5x8OQTYkqaYr9RI8XYGQXreWJCI54RahhJvCslZxHYH6dcAC6C+rbDH4K/QOuX5yXY
	 bhuv8i9RPgXdDUHdNX39ROe/jf+1AnSV4Ra2IeNjXvjzi8B4DMCEhuDTuF94ixht6ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5F6g+5;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDC7606A337
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 13:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDC7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5F6g+5
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso18228795e9.1
        for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 05:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601378; x=1798206178; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
        b=Lt5F6g+5R1IKBVDmnppDKb+t2reOsF16O616C3945dh1scJv9qW8apKOFsxBKFlsjB
         dIodhUtLgyGpj4AqGfRVbglF3eemtWqrW4IZuPxT0OXzvNwlzPQUTcrbkdAbSw1Q3S7b
         FSvUtzcO4WuMr3KMbHa495dF9P48cuOIWhhtvdnKjFXnBdALy+oTIvN6U2CH7kRYsB22
         XhwhJJnOPHBDAV9Y5791bTN0DQtyRuBRuMd4iQN1HGGsbqXTys+Jfw52dSVpZwvKqVUS
         74it0gri1zWgir8OsCIWanpLVp6dMSnIX85ixfQk3Weh8BOEMK7/jeYPM4PbrzVePYzU
         As+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601378; x=1798206178;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
        b=IB58jZnd8wjeMNaHo0bzwGs4ET7GxzUPwLyjTvAqJlAzNvTJVJMCMn9fF9wfpEf1xP
         tgksCqfyxkGHI3jmRIg0zXLMREC4Tix6R1XGjxJdErwDFMBwJNaHZs1lpj3JQNUhpnBp
         DyvpGxuTG2uqk0JReqPMUrRx/+ZPTOoPOCt/6YsVigvxNYHRBTVtDp8XtTegguCeeO39
         UJ4De7qMJUc2VLc6I3x2WaP66CL2N03qOGfm596wMEJokPayKfT7QlceSgF1JzuFmJR0
         G2xooFfN6hw1uCtdnO7X9OqinVQRvCKr38Y/OAG+GW1UtVAfa54Yp0/dPpBxTYxwfe1m
         ss3Q==
X-Forwarded-Encrypted: i=1; AL+hErF0vPcKdQSBx/oIRxneNR6PEF/qwJVK1OUH1F+wBZSDoc6P8EyqLYirK4n+KF6fKvO1uoN9OigPZ6phZfHCAiUPzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXUI9rEsk2wv9fcw1gIHCsIyoDon4jrEj5IgUxw5UbxARyXVdu
	93U3E9etG3PvWA7T7KEiTaEGfkfoB12jD1UPNo8y+ugyqo+aXugu+GGZ
X-Gm-Gg: AZFdTZfEPinw3Ut0xDxVQr862p5ha8PVBsT96QDHoFLEcEHc1dnt1e5e1A6NzJonAuz
	WHSNjiq/aNwZhWULeK4zdGFKubyKTWu6sB4oQK1w02N5LyhSJD16zjKHDtkKDnmKf+0c4xMFNPU
	B0i8RK2XLHdMcB3XlLMV4XUCYHDJtnXuz5Qi6SmChF0OrW6QggI9XXHSaUlyXiIFKQSpUBaxHnM
	HEBAlDNwGwSp6HEy36P60KaEeTkHKsdUr5SNJ6JBraJhkladd4stY5j/GVax9bC3Ni3Nlu0RJwC
	4/kLkWwj83HLMfZDFLMI87A2I0bftS5TdqAoWEV3jf/m81XtIhvBgoCUzyJj3Lq0RTks+9MfuJF
	S1ZJKpWKb3PrtGtbZc2JnAywZKccTzjARNn+V0La64VNeUDIKJjwBK3Nophdf9PH4B7TcnYEz3P
	U3r7GLbMJ5r9VMF9YjYQz/aub4PKpvCGqwh8F7XPtvyIrQhpwhZZmU8yn0of+X5X8UyZqThsT2q
	yL2xyGbSOEC08cD0xAXbahFRXSlRTzS93FbGjlkApP+WVe+eSjsHn28DHvftNQJawWZv9Ta8zIW
	C4PbQj+J5dhm+qO82/WoWpAJmBYdA0VR+pGfyUqFn38gPBDSCPMczWAyk0H46fAhE9Yr9GK0vnY
	tVdaQsDtLqGk=
X-Received: by 2002:a05:600c:474a:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bda5f73518mr36869435e9.33.1797601377978;
        Fri, 18 Dec 2026 05:42:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm350790605e9.15.2026.12.18.05.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:42:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 13:42:49 +0000
Subject: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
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
Message-Id: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
X-B4-Tracking: v=1; b=H4sIAFg4JWsC/4WNwQ6CMBAFf4X0bEm7QqWe/A9DSKELbKItaQnRE
 P7dwtGDHuclb2ZlEQNhZNdsZQEXiuRdAjhlrBuNG5CTTcxAgJIgSj6Da/aPeTQtOUtuiFxpaFU
 PpiwqwdJzCtjT67De68QjxdmH9xFZ5L7+9i2SCy50pc5SG6NNcWunPKDDaGLe+efe+C+4WF1JK
 G2HAr4F9bZtH12hTAH8AAAA
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601377; l=2354;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=iEOJgMRV66l3skJr5ayFlrtxeQo2nQ0C9Xg04u/FyI4=;
 b=RvO/xXsf2pwQ4+gzSc55JQUlmp0o4b8Y19NgBCxT2/j57F/rBA0slstQ3h8j6kG5+GFqN9BhO
 2WdrbPXxd7eAT13fv55rKzb3Jk2TTGB8W3siqwQdD0UJEfyqXwtQ8qy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the serial communication interface (RSCI) found on the Renesas
RZ/T2N (R9A07G076) SoC.

The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) and
RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
source mux has an external clock input. Hence use the RZ/T2H compatible
(renesas,r9a09g077-rsci) as a fallback.

While at it, drop the redundant "# RZ/T2H" comment on the fallback
compatible.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
The RZ/T2N (R9A07G076) SoC has an RSCI IP that is similar to the one on
the RZ/T2H (R9A09G077) SoC. The difference is CPG mux lacks an external
clock input for the serial clk(PCLKSCIn), this difference can be
handled by cpg driver. Hence use RZ/T2H compatible as fallback.
---
Changes in v2:
- Updated commit description
- Used RZ/T2H compatible as fallback as IP's are identical and CPG
  mux difference will be handled in cpg driver and dropped the
  patch#2
- Dropped Ack from Rob for binding patch as there are changes.
- Link to v1: https://lore.kernel.org/r/20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com
---
v2
- Updated commit description
- Used RZ/T2H compatible as fallback as IP's are identical and CPG
  mux difference will be handled in cpg driver.
- Dropped Ack from Rob as there are changes.
---
 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
index 85ebb3056066..b5a13700d5ad 100644
--- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
+++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
@@ -25,8 +25,10 @@ properties:
           - const: renesas,r9a09g047-rsci
 
       - items:
-          - const: renesas,r9a09g087-rsci # RZ/N2H
-          - const: renesas,r9a09g077-rsci # RZ/T2H
+          - enum:
+              - renesas,r9a07g076-rsci # RZ/T2N
+              - renesas,r9a09g087-rsci # RZ/N2H
+          - const: renesas,r9a09g077-rsci
 
   reg:
     maxItems: 1

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261205-t2n_serial_bindings-692b6f2a5480

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

