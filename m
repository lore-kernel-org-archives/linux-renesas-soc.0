Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489792;
	b=PoCRTy2Zv9R/nWFg8qsfzdw6uEnVKKPbcZecW0NVpClUXCm/ZXESy9xv8+5xDLB0W0qE
	 YPTAoOmUXifUt/v0dRL8dAPLCdzmjjvdPeO5rNT/gYANIpazTQIjupOG07ICIp5UAbS06
	 gyeiD5ew1WBNCEjiIBN7Ddo0VlrHSXRQ37zxkwQay2R46WqtQ8oFs+SvDvreJyPeMiOYa
	 MIEUfBglwbTIldJtUqZ8Y2spG7hQ8rClDq+jt4hlnPFNHGVlly15xEhhTQCtYrLvNzsfW
	 a3ALo81EUX836PypEIMwkUKouy+ToGuO4QwxUA//K3VNSaVymaY1sDGMG9I2n0gDjPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
	b=jcIeKWORdye8KLo/FO0TZoPv/R6+aNUvhq25Ya6fyzEirwhxa5CKmd0QrGdX0SlRNmoz
	 tOt6owr0zFhkmlRGkh7fJSVQ/Dl1rUPAh6OhGL/vH5zfv0jG5svc2+Y4M9nyeCth1iWQx
	 /o5DodNVycMS16kgEf9Co0ur5d9KoPh63mQqBxMxgI8MWgGfsZQzVRyRUrQY8KxePkbTA
	 kDzWMQCm94YrBM26j1nw9MU/WnuRWsQZAyXD+BJxHRGbyNS/jkMsrzc1oYfqjE/fGMTB5
	 nnAJ2ZpmjtsF6VWQfqiar3HVp+jjnkewHoF40NTjzEJBeBUYVIL36vUCJOMXPggS8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP15iKSN;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E585606A330
	for <linux-renesas-soc@vger.kernel.org>; Sat,  5 Dec 2026 16:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E585606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP15iKSN
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso17585335e9.1
        for <linux-renesas-soc@vger.kernel.org>; Sat, 05 Dec 2026 08:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489791; x=1797094591; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
        b=lP15iKSNjV9OiqyvMFGMNSqxOncvHMivmRrdgs9gu/wxXUmvFRzhyHGbaqhTyMyEWC
         jkOZT0SEWpdgKo9c+oSQcsK8egMQFqAKOWiyNHIWmjMN+87CrBDq5IuQ36qqhbWxiVgX
         RAucut5WxHMElk18kv+280doepC5nNOd+4YPf+zgnWHe1x6kWWrJa8yeJofbb0+felWa
         WvFdTLhNry0B7LZCdxSp0GoiwLJT1sd2Inw2oQpPz8+KlOCcF1jt7MfgUr/wJbqAja1X
         5MmeH74xxAJ/dYgzcnTXV/vPiz0zFko/UGGm4HrqAYj2BI5sLbrP8wawpGc2YoGuzO5i
         3Wzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489791; x=1797094591;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
        b=0101rpBrx0JQ2BwlAeWXhRZWOLulWD6rx3oedlZIIGjIqxzNcG/FcG+lxvHItL5lNd
         9ubG1o0aT3TlYRPymIDtK2BxduVglH9f+BKzhPKq8fg9LoUQO0MrX4m/BSFfKCPL0J4I
         HsHd8ATjNKVxQb2M7u8WQTdyvxfCSJxjwSUUrobloa+VyUBdSlXTzWx+M5Z7msPIQcZx
         rQOZYJY4Ak/CHelhx1wjvfb2aDRSzfD/KDWSD1B7YZzde44mYH4QpF5SNtPhDfTa/mJ6
         VzBQSs4R+HKLpFrKPTN1hg1JXgf2pFpAkcfJcHUPu8FgBGPTdeMJQrsByGxIrk+gg498
         q6Vw==
X-Forwarded-Encrypted: i=1; AL+hErHZzzGuWAcggvBQPEDNU/QkGwcTIGV5gKi3HpxqTQgnFsz+La/dfUnSAX0anXCrw4bPrp3evVeiBJJ69Gp5tixw/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/WNLZtuseRAJe0GKKjjEQ/oVBZkRFlLARGRShp9BWscLVndsOX
	R00+bt4LkTLP67GcYFqDovfmqUK+uYaniRYnHeP03hCpjmG6I/gfk3a3GgG/3g==
X-Gm-Gg: AZFdTZet+O+zI1BB/7qMqIQzJIWF9CmJhFPheY3JHAFJC2iVNxmQ3y89/gCUrwkaSKa
	KNhCvEJlaRtFAstMOseY6+dISKh0mfC30qVi1pnKtuquA+inT8wu+2J5UG1owjgHU8ebX5WciCC
	AO2QQqa2m3qRH400aNAdqaqR2lkRjsEsCYVwyjK5m7t1m5puuVfuGybuB+LyXrYxntvuhahYUbU
	p2QPwiX7GNOjGWa1TYo25D73ojMjjGPYCwxeD+1T6gtHDdUMTuXwzyVFJdWZSVCu5uqa8qX7dkR
	R9hm+lCAQSgRjaJHfWZyi0Ph3OTQQq/yfNgakvk2okq7HfhskwLb2EZsBajdGl64aKgY6MEV7oJ
	PoL4T9ypmU6/YbTnnflmI/PG3YPM6KocUPDbh6Wc3fysdD3T7aCDWv/aiYcsT9/BG4Qy2XzLTs8
	cDUOu+R0QEYozspwgnpfSI5gh43+ZJyGc41QGYqGxWhBAUGI7zvn1qlYytlZn3L1T5QMulLXDPw
	L+bEzUCd5RKgstGGMNI/Dyi03uvAnRoc9U+F6nzuMP4kjq02i3AM6sGCv32w2vIYRe8MHXSrkaj
	SbOFnSW53kaOIlnwYjZeOBldt27TyHgu3a1KXSXQLbbRCWL4CYNBFLiQWpHxW9T5cg==
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr102876975e9.35.1796489790645;
        Sat, 05 Dec 2026 08:56:30 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:30 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/2] Add RSCI support for RZ/T2N
Date: Sat, 05 Dec 2026 16:56:28 +0000
Message-Id: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIADxCFGsC/32NQQqDMBBFryKzbiRJNZiueo8iMuqoA22UjEiLe
 PfGHqDL9+G9v4NQZBK4ZTtE2lh4DgnMJYNuwjCS4j4xWG2dsbpUqw3N6eCzaTn0HEZRztvWDRb
 LotKQzCXSwO9f9VEnnljWOX5+J5s51/+9zSittK/c1XhEj8W9XfJIgQQl7+YX1MdxfAHx/arIu
 wAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1317;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=o2Lo1OsmpIBT4JZAmo8fDktSdJ+OHF4WSY6+AMFP4T4=;
 b=ur0JFgUrfaplKglecR2YOjxav7s3UgJiMP+BPnOPnUbYzSbexlnCy7G+/vWAxYTqFS3Kaa+40
 ku9ooJ/vZyUDttLP6wwO1yQTM4liUaCKKkkLsCVBRPuFCQ+HR8Z5ADj
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

The RZ/T2N (R9A07G076) SoC has an RSCI IP that is similar to the one on
the RZ/T2H (R9A09G077) SoC. The difference is that its serial clock
(SCK) is connected to a CPG mux that selects between the PLL1/PLL4
dividers and an external clock input.

Because of this clock topology, a separate compatible is added for RZ/T2N
rather than reusing the RZ/T2H one. The driver can tell from the clock
frequency whether the external clock is in use, so no additional DT
property is needed.

Patch 1 documents the RZ/T2N compatible and shares the RZ/T2H
clocks/interrupts constraints.
Patch 2 adds the OF match entry and earlycon declaration to the driver,
reusing the RZ/T2H RSCI data.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (2):
      dt-bindings: serial: renesas,rsci: Document RZ/T2N support
      serial: sh-sci: Add support for RZ/T2N RSCI

 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
 drivers/tty/serial/rsci.c                                  | 1 +
 drivers/tty/serial/sh-sci.c                                | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)
---
base-commit: aefb2932fc3869865e001ba6fe14e2781f5b23d6
change-id: 20261205-t2n_serial_bindings-692b6f2a5480

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

