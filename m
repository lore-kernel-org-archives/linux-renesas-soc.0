Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655521;
	b=M44VIeNWAj6uhk6jgVSokn+VIH9V6bgwN1r/uOkA6mcBDlyUhdNDrWhtU9T7Hm7B6PAi
	 gthGB32iSB9jh+6XTZe5rwNQ5tAf+TkQwzfwYPcU4ObtZmvCX/5A/HhGIa78w6SWhzLYK
	 l4PC346Xz8V9qVv0vauAITmhHTIUL/k+oodwe5b8BZ2M/qsG1SrMOCwIEdV7neBF9bqk2
	 eJ+writvqItfL4q/s4LYG/tHAuR5uSxt2hSwy5mIDq0A/h4vrVuiD8sxVnn9z9zPFyteD
	 uiSlxGoHUEr8zY6ZY6FwmOLA15jFkk0nGD0UeZqeoOUZ8nDrwryedeP2rzq2PEYgiiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jD7dsJwO0AYeWEFb7Y1zU7tkr65pgP6am0GDEF3ujYE=;
	b=3Lo8wZ+F7UDElNWC7AvX8aNHJOblEF6bpsem29RJ3qowsryr+edfIorTg00y4HjjpfMq
	 CGf3isGo6n16wyU7NGqjm5U//NQvm0UoY6CSUElZuT5c31BKwptyyoQCBAeNyP4a6f8V4
	 O50tSaBw2uFVFrHkkyfbah/EeCxNLYQTA6R9Me0+mU2fYO2qGAWHhNu6l6tE2NoA3JnNg
	 F1Ht1MaEJOl+tfMzOdHOxnx17lVjSW5acDffUU9of4v7scEViw+iPl5QIxlYnty+Mm1f6
	 nsXBZdrHmWBmwwShe8nJNc+7gN7vEE5Bv2jfaEi1f/3GuIDp5nsRRqtZLdWITu1VmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYPWVJgU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08663606A6B0;
	Mon,  7 Dec 2026 14:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYPWVJgU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A091F00A15;
	Mon,  7 Dec 2026 14:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655520;
	bh=jD7dsJwO0AYeWEFb7Y1zU7tkr65pgP6am0GDEF3ujYE=;
	h=From:To:Cc:Subject:Date;
	b=EYPWVJgUjrmeFOubzGXOY4UxU8RUH0lXBP9uyasxup9pTduqDaw0tWjjLDseDtzQv
	 X7Tdrl2atadCBd5TDikt4JSpeEY5QQ1JjCQyfLRxk/vKjy06eVnqUy8t7Y6uGQ8dgb
	 p0UwegKNB1AfToTnicSX8x4H+F9F8SFoMgwrfFabD8iiuC6BZBByJEmc6lzNzVsTGr
	 XNACxUH9MTaoDDNw7XJFpyFGroKFeXZmhz2e75m5PPfDjquVhqWm/GwA5oOQaVsgrw
	 AntZ0GvyHgK+JuWYybjow5yIspv5fau4jv2IddaOZ8mPkGzz0aabhuxFpayG/iv7Tp
	 b+U1gMwEXvvcA==
From: Geert Uytterhoeven <geert@kernel.org>
To: soc@lists.linux.dev,
	soc <soc@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [GIT PULL 0/2] Renesas SoC updates for v7.5 (take two)
Date: Mon,  7 Dec 2026 15:58:30 +0100
Message-ID: <cover.1796654055.git.geert+renesas@glider.be>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

	Hi SoC folks,

This is my second pull request for the inclusion of Renesas SoC updates
for v7.5.

It consists of two parts:

  [GIT PULL 1/2] Renesas driver updates for v7.5

    - Instantiate the power sequencer auxiliary device on RZ/V2H and RZ/V2N,
    - Miscellaneous fixes and improvements.

  [GIT PULL 2/2] Renesas DTS updates for v7.5 (take two)

    - Prepare gPTP support for the R-Car V4H SoC,
    - Add Input Video Control (IVC) and Arm Mali-C55 Image Signal
      Processor (ISP) support for the RZ/V2H SoC and the RZ/V2H EVK and
      Kakip boards,
    - Add thermal (TSU), USB2.0, SD, eMMC, SDHI, and ADV7535 DSI-to-HDMI
      and ITE6263 LVDS-to-HDMI overlay support for the RZ/G3L SoC and its
      SMARC development board,
    - Add ADC support for the RZ/V2H and RZ/N2H SoCs and their EVK boards,
    - Add GPIO support for the R-Car X5H SoC,
    - Miscellaneous fixes and improvements.

Note that the second PR includes DT binding definition updates for the
R-Car X5H SoC, which are shared by the clock subsystem and DT source
files.

Thanks for pulling!

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
