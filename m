Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972638;
	b=LVhB/zuH25kitaSifrJXb+oD1CLetsslDZzWEaSYvFPWpgXp6tiIdYmZHU0j3dvruYak
	 lwaie5Ic+ud1cC5Q9xZZa71jkOiV3bHtNmL7MxZvSAefSCEPlQkMgfETxAGjXlLIOn2cw
	 ZCuujmrc4LbKwtL4IfZ+jJXoM5BHsCvd8+E8t8wi9QrE0EnzKmyKTLjK1JEVUo1Uuto9X
	 bR+NGwRu/d1MaQn/rElyfCMZ1E+ruAOSJYobIh+VHLGKg8mzbF3kYAN1QIc/TqnzyYOjk
	 XX3fE6rVPdKZQC16bJJ1JSWBl55w5sduOP9yqxS8u6dVeF0ivp/Tw6cZjHtmy7fv9aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
	b=afnHfp8Gg0pGTmqkmUit1hTVncDI2iy7tmwwb4ukMMDQMFOG5V/oQkwTVoc8C8PDzToe
	 azivyTCNi6W6U7BMGPfEd5duIdgC+Q9X+jgENpVh1OetZUDBEdA2HGzCkUVEcZNnZRWOc
	 lXJ3W6Ji410wTOSu1WLCzvMKgAkvSb+7GomZom2nq24HLAkW6mVda0zTg5wuFfXp0ObYq
	 W2b3C4P5oAcnsu3Ws3v72uNG+WwYdhtks6DBvnyrVw0OgZD07FW7/+bmMutyG/U7Ha1Xl
	 awHQtYbuAZpD/wWPcM9qMHM/VIwA3b+ZaycJSw87w5Pq9st0uciXabKSN6UqV0Knikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABCB606A338
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 20:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABCB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso737429f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797972636; x=1798577436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=npyWqR67qv3vF0i7djuurDb6QcSbyDrIfHMM8MqyMXGPgG3Ns9hBp76rjnY/xoNrxO
         XkRaULsNAZf8IRtD5JozGi1q1ZYgTteWKW2JRYaASIXc2NnI5liu9axZwUr5gyL+Z6qO
         DMDHenG30EKdXTjwEZukErmTNUB0oW2hUp07Hpo0TH6y1f3oF7t47e+fFjfWQ3IT2HKs
         Wyjl/z5B2gJV7Ox3aFI+ZO9Q6LHaWIjgN4s7e5uIHgnvRj9pwzjY4pXL8NPaNc/ydn8h
         wnqwiDA5I0SSmO/XTpsyRGFJZcA5fqtQuBVcwak9x5AQ7sfvhecbMlWAeHZghheVPnL2
         atRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972636; x=1798577436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=PPULPgtZVm9AJ9P17aYj0J6dDpfysQ6xGvbknac1koGfxaDgAc/6onkTE5aoYCTxzq
         dlr9zx75YxWlGMoa/gbGUdelJjfAN1N7JUquezEKUyiWVfM0o9acQUXOPu+gTN5VeuoG
         f/GdewgCEu7VgNY+b3PCWgxSY9/wma941V0Fh1WcLy3NsnayEnPPZK6Lpkimo8QR1pS3
         g4oCGiuMJFSyMOJ5fEqceXpW/1IbwOfJla7i3GMU4Xm8cXQQnTUO1dJKWJPyBDAL4miK
         p8nmZ++6/G3lQY1fDARURrNXb+sr2V+2d6PaEOMZk4QWUFSHD1Ds4B1QtKiFrrDXqN/q
         wAvA==
X-Forwarded-Encrypted: i=1; AL+hErFo6OWGdJ4XBkTZ0ObWCRf5mIZksBILNNCzqJJS2I8iGuM+NnQUmUxI8umZ5Zdthm8X9PV5ymgtivDyS3IVgDHFeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLpU2mlzVNtgOoaA6lqd1aTKCC4nbW+23FGrAPVnIYMj8kU8N8
	2u2B1+lPlQqw0TgtHWS+bFObU0XsEvDOnJ3pZBs8erTdT7G+xAJOEzJTq46ouYgPQDo=
X-Gm-Gg: AZFdTZeDTwu9VogLiwl66p5ARpoQbStMa5zD9Sks1Sr20h2YAiub53l4lyhIPHe/m3m
	G1Wx3etKi9s6D8BPpDWZ5nNpbBQ68bzGL70/wXixVJGSkSDdbrRYokEYVdbdismyqPW6ApU6qRu
	MOgapwja4HrXwpDPCNtbOjf3yW6CRiMuSWNPDeUvFzVZAUjQaY8RIxQPawMJe5TEzYJICYHLyRl
	aiY2hA8Tn9B4Qo3pW+gimU1V25M4Yge2VVsmBCd8v1UJ0gQ6A1XqjPCblCk+CvbO2G3ve6IDx9L
	g9+WgyJgFNtgnFqU2qir0r0ILy5z2/w7hG3/HaTo/UamdK/5prygqcxKmJePMlnnrPtq8MZPfy1
	sU9TVzYRQ846/Lc7qox9fIoTTSRHhgBOS3PBDdW71/+6/HX6AzTAggqLwo5yYKeugyj0qcBnpBc
	dpWzlXJQnxXuHmC46EYIBsF0z/6WE+bdxW6kbXgOAf5wQc2kbg5sdLxM/B/roi3WBYZRrQmVFYG
	n2zmzdYoM+unLol4XxIsZncWaBtORgIhKOViD4dbrvWmb+g3XX9HH0vzZoX6v2WYmmkswgh0n+t
	7XaJz3hvVY2Ta1197Z2oawgS1FCmEakD2A7wotn8jePsSOO/wz1ul1Y=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr61525965e9.12.1797972636152;
        Tue, 22 Dec 2026 12:50:36 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26651213f8f.59.2026.12.22.12.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 21:50:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
	Pedro Sousa <pedrom.sousa@synopsys.com>, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Wang <peter.wang@mediatek.com>, Chaotian Jing <chaotian.jing@mediatek.com>, 
	Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com, eballetb@redhat.com, 
	echanude@redhat.com
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Message-ID: <ayrhfWe9YcS5ggNy@monoceros>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="26wtxk5j2ktwlu6c"
Content-Disposition: inline
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>


--26wtxk5j2ktwlu6c
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 12:34:04PM +0100, Larisa Grigore wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You can just drop it as
<linux/platform_device.h> already gives you of_device_id. That way your
driver gets less unneeded dependencies and working on removing
<linux/mod_devicetable.h> I have to handle one driver less.

> [...]
> +static struct platform_driver ufs_s32n7_driver = {
> +	.probe = ufs_s32n7_probe,
> +	.remove = ufshcd_pltfrm_remove,
> +	.driver	= {
> +		.name	= "ufs-s32n7",
> +		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
> +		.of_match_table	= ufs_s32n7_match,

Don't bother trying to align the = if you don't do it consistently. Just
use a single space before a = and not the tab and space mix you chose
here.

> +	},
> +};
> +
> +module_platform_driver(ufs_s32n7_driver);

Typically no empty line between the driver struct and the module_driver
macro.

Best regards
Uwe

--26wtxk5j2ktwlu6c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq4pYACgkQj4D7WH0S
/k7PYAgAqLTNAG2frv8awollAms3Ll4ImdsdUrT43OpSCcn2zpDumSuiWQG1SJLO
aUKtsojU48bELaIz8NTiLr/TNN6g/SarzwEOG66eOtqwFA3tj7eCPrisXucMcILC
jVlJxGedzpGrBMxKQok/IHtacpr0735TyUC8iFsaqtZafCE+wJEoyCtNuuepRBFG
og3UTpVFZTAfth2TT/EzHwVpwUq/M+lDLZgJnsVV7XTf0kxWhlaQmpqFM8ONsTBo
lU4f1gkktu3+Q55suJwbTdQIc0xcfSpNnIuB5242peYO2SC0M4fcHlr5LbXxDxXv
JUgcN8efHATco0BAflaH83kGBABl4g==
=L+bF
-----END PGP SIGNATURE-----

--26wtxk5j2ktwlu6c--
