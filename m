Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958637;
	b=MWE+aHXV5Bxsqa6477ttsK0MKXgqE1VtPWt91qupHMVNRqfi6LRn6fumy1OWexb9Rk1w
	 3kg1S6xhp3vrC4vpWLGHhY6AOqOQjUXk0HxJN7wOSh0mNGGHlxzPNz6DFu9S9XiIhfq/+
	 Ad7z5GMuxf2QgtNQbq9O1osWhVdc6rpPFeYKuDA+TIwHZKYqpWWE8pYBFao1r8gqBwPPr
	 LZhJn9PO5ZNudVpSBYQKtrcA3b/nFK6uMsTssG/cBAIHATvL/TneZVlG2HHg4/asU2jkL
	 0mioJUI5U4+LC3/9pobNtgZ1xDoWX5ytq9nn+HHzkMk84usCpBcCR02uZHYZB5e5/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958637;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dO7sbw7IDo2If2lvgJlH0WdWIFfP5vUZ4hoR5Is3ZIk=;
	b=LJhbeVvM/L/9L7HfnIRxYkAwfTbGHhjsqW9ZAuJdrDfkPLz0J8WZqy08B/hBCPQ9KEOu
	 Evh7Hsm0z6Ea3gFqL9IxRpGBcdgOB10EYWJB0Zq+w1s7bvuFYJ7wEyfk10TvBkIaK2Gtz
	 OhmM5B8sGPqpzbTOQQKVJ3gcz3mdoQCfsQpSD1yIHzFxxaDOXWsdJLoFTTaajxoZrPVzp
	 6xzr0Z2W0/L6swnIZrS7k5GV7Yk6feTVvIFN47DxaXw1abrc3Fzsbbs9Grx4YGZydtxgE
	 lEmsPluorNUMfEy/JTyH/NMQuzQQ58sj6g8BmAn4OW/FpchcAVGKE+FbCqyUDhipdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwAs0wP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6399606A31A
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwAs0wP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB3E1F000D9
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958637;
	bh=dO7sbw7IDo2If2lvgJlH0WdWIFfP5vUZ4hoR5Is3ZIk=;
	h=From:To:Subject:Date;
	b=lwAs0wP2GsiPXcDhBOnTU3jhnSvBdWhxg6L/gAoqSCYzpmus/k4cN/yPg28xMX708
	 fyV/wIvn8J3Y7wB0owmdPpIyv8urKXYVAWAR422aQwtgsL1uhUZ7ZNz+0hlnrJ1YuK
	 GlQt0s6zRb9zHni9lidmTOvL/4SSXGfNLz2X6Aeplf3eIhZ97TA8q/TM8vILq3ShfE
	 jonDZrViK5Ssr1HawTGOsHcn3MLMIHbBDRn2Z3RGmsxrhD1n4j6NkceGYw6zf4mfEo
	 MiKt/g8756PibIG8Ynbv9ZcSgJ1+6sxx0jBmQArKKioe5vs4kEXQ8v3QHVjTI+jrTc
	 QTdH3KVfHuQFg==
From: Geert Uytterhoeven <geert@kernel.org>
To: linux-renesas-soc@vger.kernel.org
Subject: renesas-drivers-2026-12-22-v7.4
Date: Tue, 22 Dec 2026 17:57:14 +0100
Message-ID: <20261222165714.1342008-1-geert@kernel.org>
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

I have pushed renesas-drivers-2026-12-22-v7.4 to
https://git.kernel.org/cgit/linux/kernel/git/geert/renesas-drivers.git

This tree is meant to ease development of platform support and drivers
for Renesas ARM and RISC-V SoCs.  It is created by merging (a) the
for-next branches of various subsystem trees and (b) branches with
driver code submitted or planned for submission to maintainers into the
master branch of my renesas-devel.git tree.

Today's version is based on renesas-devel-2026-12-21-v7.4.

Included branches with driver code:
  - renesas-clk-for-v7.6
  - renesas-pinctrl-for-v7.6
  - topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-wip

Included fixes:
  - [TEST] soc: renesas: rcar-rst: Enable WDT reset on early R-Car V4M
  - ARM: shmobile: defconfig: Update for renesas-drivers
  - [LOCAL] arm64: renesas: defconfig: Update for renesas-drivers
  - [LOCAL] riscv: rzfive: defconfig: Update for renesas-drivers

Included subsystem trees:
  - git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git#linux-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git#clk-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git#gpio/for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git#mtd/next
  - git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git#main
  - git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git#tty-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git#i2c/i2c-fixes
  - git://git.kernel.org/pub/scm/linux/kernel/git/andi.shyti/linux.git#i2c/i2c-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/i3c/linux.git#i3c/next
  - git://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git#master
  - git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git#usb-next
  - https://gitlab.freedesktop.org/drm/tip.git#drm-for-linux-next
  - https://gitlab.freedesktop.org/drm/kernel.git#drm-next
  - https://gitlab.freedesktop.org/drm/misc/kernel.git#for-linux-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git#next
  - git://linuxtv.org/media_tree.git#master
  - git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git#next
  - git://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git#pwm/for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano/linux.git#timers/drivers/next
  - git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git#next
  - git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging.git#staging-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/rmk/linux.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git#irq/core
  - git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git#irq/drivers
  - git://git.kernel.org/pub/scm/linux/kernel/git/libata/linux#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git#watchdog-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git#for-next/core
  - git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git#next
  - git://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git#next
  - git://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.git#thermal/linux-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git#for-mfd-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/herbert/cryptodev-2.6.git#master
  - git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git#driver-core-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/glaubitz/sh-linux.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/pza/linux.git#reset/next
  - git://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux-mem-ctrl.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/deller/linux-fbdev.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/mkp/scsi.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git#fixes
  - git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git#next
  - git://git.kernel.org/pub/scm/linux/kernel/git/andy/linux-auxdisplay.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git#for-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git#char-misc-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git#togreg
  - git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git#for-linux-next
  - git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git#kbuild-for-next

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
