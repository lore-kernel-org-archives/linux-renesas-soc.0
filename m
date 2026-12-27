Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396057;
	b=PJIVkW3WLenTcJn9h3lBOBxfLv2jIWlDvDa36/MCE86+aFEmjtoW/hQpUPaymMDjVPuz
	 n4Ulc7OP1WTYlPje7PN3vmx3V01ESapFrPmanoh1/5kgZHQV0duzmAUpGObuv3kHEDwa0
	 zPb15D9XovTXcr5YxOQkob3CAEkkQJU+QE/1gYerrzrlTQfBgRJ6zAhpVk4FZO9dQF1AW
	 7JXimI7EUFy1fj8FuS3uKZnZYReuFFhxon4Le3IaBZcc4RJgB/BEXI/jicffLKEoE/jnc
	 61Tt+eDJjlutvrglfPNUpLOdd8/u3IWXB+43i7nqCfdHKFf/Y22Ee0MOeZ4b8pl4Szw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
	b=lGqWDE2OXTAq8AlMlzC6iunapuuNBdlRXIfqBVgJlksj09i7iWy3ADiC/7Nk/mpAf8up
	 agL7poZ1irptAEP1P3Lw55MZKC2rh74nVbNwsFQWuckRi17yIjIRJ+DNj6VC8KshEpfLG
	 uY5/HDvgQE8I2II9DOREYwfoftVW05AjWtfgssPcj7GxDXQkNRt1RK3wcUaO2Rl5u7In7
	 inNNzmoi/uqLeshHLMSxBieNpAedHkiGhvP308q44+9iCp2UZn2K44Y9olR1cmRF7nXv7
	 4kVrXYZMMP1uJC9WOQUOUHoKF+069rIEjaLSkznf8Dap4MsV1SwwH273uDN2TC6TmVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwiKNtM;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA39606A31A
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 18:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwiKNtM
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2268993f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 10:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396055; x=1799000855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
        b=cGwiKNtMMIolSqUunuWvH5/PkJgKmDf4g15yAfxmQfV14psVVNNEr01Ift8e5aaPJs
         qAWJoxynBDMTI/I+oUnvRuZgIaW1PXrR0V7p5RSpyFmky5CPUuwGtg7GnM0AtLjmMq2y
         xKnCwG0BYgiNccEURqq5OFwlg8CsrrWJ5TLs5PywuvQITHHLe5T0bwmU/nlANYQeSqnM
         aFgT/f9tNGxLYh47wPnzucpSEjSu1ukOiwmocdp9+kLRX5b5YwOVdMi18Fi9Nm8nJ1eg
         8EVupCPRH3UF6ZFJQuOQ7g4rE/9TC54FESpT4Vm33qHDhTsjBZScwgTOOhzagr731n9z
         SVpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396055; x=1799000855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
        b=TlKhXedu045XwODL0vujKhoGOViSkKyfRmcQowWVpEOXQbMaLgA3cysK0eZj5uqHCW
         e7mC3FagSig8+pxVFI8u4mjzKTllEFNJDkG/zn/nKAyyRV5x0rbk85T9yGNOEOR85hoY
         /y3Ipi6D+5CkisgXxBf3sEUCyemMmGsYSRzl1+nlDGQjZoOCnJIBBFulRL0A7zBURSg/
         H7YfeqL/6d4EIxVIb1LOR/i6GP9vyPH/0c5ULfRibF171gkm6lIHfcrAjzMyWRaycNho
         EgCAaYzkUiVDoL7kYJXFcdco1nOBUtEqu8++uSBiv764JswtC6AfamcAuoU4AEiY0o5K
         pcrg==
X-Gm-Message-State: AB4q+uF6kuYyD0NATiTaeChkRvplM5LJ0GtLFWoUGVjl32JXRKmIahrd
	ZtX37mxBNXW7nqAQWUG+Jc/MoM/om3MPvtIsbQ6c3CAIKe8Vbwg/E/vu
X-Gm-Gg: AZFdTZfs4+rQy3HyYCDTiMVrqs+M8MW+YkZ9ELVhZ/PD24KZqeniMEk1vLx1SEp0RqC
	25nAIGRWvwJufgyBcD9cyjWC5sigy6VcM7ftO5AgU0qJnwhoPkgYVJVjkozgrrJZClMIX9ZLR85
	7V7/ZAvsbBZ5WqVHy2Rdzqz2/OuUg/KoDnf3K2ohayn2Onz2+IaOVoXVhnzcCgfNxgTsNkR5u6D
	hm5+7LRaJ/ZYAlocAQQJ7P6XEd4jJRzVmPOhz2I6LvvHsKeFBqWcLsJsu/3ZOjuo5ZJpaytdTgR
	dooe6wW2K9Q7jiIdgiOqht715VQpEX9aPXgPN8N3FeLeXcojYS63jXV+mK9CEiU8R/eL0fdugpw
	0YoRM3OkaCl0IAssuGaj1Qn7X92N37EjLzV4CKlhTp088opLQwEYa6IYGyA2EZha+xo3650Rtrq
	wPJVReOHn3L7k8jF3nla6kb1iLgO1KDYgfU4x8sjuhjoZ3gYY/EssgS4tFAfIuhZC9/U0nX+Ne2
	6fu4W20z3w7E4EZJ3jGP28ty35Fq3nS5j0Sti+PYbKqgYf/gZ4DUKktPgbRjIA8TVzUEmnKN8ik
	VrMrVnWPyzAQxN6Er7OifoImRS+qRZffZwkuCjBqf6vLbDxctakWsKbV77825hWvbVq3Fk0GRvY
	GFaYm99tdr1+4JUq+hBUSmWPJ769lX6F+Cdmek82RyIeqzSGcK5UB3OYOyYtMWWkNU57dPmqbhQ
	yvNJ5XpR5/tLPkbo0a12o=
X-Received: by 2002:a05:6000:2486:b0:4ef:e4fd:acf0 with SMTP id ffacd0b85a97d-4f00dc08533mr24014330f8f.57.1798396055031;
        Sun, 27 Dec 2026 10:27:35 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:34 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 0/7] arm64: dts: renesas: Add ETHSS overlays and switch support
Date: Sun, 27 Dec 2026 18:26:37 +0000
Message-ID: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

This patch series adds support for ETHSS overlays and switch nodes for
Renesas RZ/T2H and RZ/N2H platforms. Patches 1-2 prepare the current DTS/I
to support the new ETHSS overlays and switch nodes. Patches 3-4 add the
ETHSS mode overlays for T2H and N2H EVKs, and patches 5-6 add the ETHSW
nodes for R9A09G077 and R9A09G087 platforms. Patch 7 enables the Ethernet
switch on the T2H and N2H EVKs.

v1->v2:
  - dropped including dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h
    in rzt2h-n2h-evk-ethss-mode6.dtsi
  - disabled the switch and GMAC0 in the LCDC overlays
  - updated the commit message to reflect the LCDC overlay changes

v1: https://lore.kernel.org/all/20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

Cheers,
Prabhakar

Lad Prabhakar (7):
  arm64: dts: renesas: rzt2h-n2h-evk: Share GMAC1/GMAC2 pin groups
  arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
  arm64: dts: renesas: Add mode 7 overlays for T2H and N2H EVKs
  arm64: dts: renesas: Add ETHSS mode 0-5 overlays for T2H and N2H
  arm64: dts: renesas: r9a09g077: Add ETHSW node
  arm64: dts: renesas: r9a09g087: Add ETHSW node
  arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch

 arch/arm64/boot/dts/renesas/Makefile          |  44 +++
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi    |  78 +++++
 .../renesas/r9a09g077m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode7.dtso |  28 ++
 .../r9a09g077m44-rzt2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    | 125 +-------
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi    |  78 +++++
 .../renesas/r9a09g087m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode7.dtso |  33 ++
 .../r9a09g087m44-rzn2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    | 126 +-------
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 293 ++++++++++++++----
 .../dts/renesas/rzt2h-n2h-evk-du-adv7513.dtsi |   9 +
 .../renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi    |  31 ++
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  | 175 +++++++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    |  88 ++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode7.dtsi    |  89 ++++++
 .../dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi |  11 +
 .../boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi | 260 ++++++++++++++++
 29 files changed, 1308 insertions(+), 290 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi

-- 
2.56.1

