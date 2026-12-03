Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293978;
	b=JI1tkYrsxuRfCopLLjAmpZ/j4c087qQS142Fckzu4m3OqNKi3drYN8QBuMf6X43T50C3
	 BFgtFLO3zZjpaXBuy7KUTHMg/3QEAYtdJqfXfhbog7dmrQy271QmWP2L0YfypVxCWmWlV
	 lVg5cXyk29Fd16Yi8QN44wpqzQ09PU0WZVn5oogzdzj85Y1rpG9se0eSjeQAuF4Z1H0OE
	 rZsyyUq60aBuXTckk0zXSGjuK5JB76Ar2dGEtvUw3Tcz6L5PKT4LMcYyGwSsLZPWD+l0m
	 FMdHVo6/2HjgigmNqGma2REkQ8wV2f6b3avjsqiXCnr6JNEMwL/rVb+wVQbVooItiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293978;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=G3NclLZ+w6OLDmsgjDD8aiEfOqCnl3SFeX7WeZw4X6E=;
	b=j3dgKMNvfr1tLP0LWz+dGAaXjtdcOHrqbbO8CUgIAw3ghJHTVVrBShNCLZza2K3+af3U
	 dzqW281ontRM2iNN4ouXucJiVVzA30TKOmboj1HQ1hhSi/YW9ikQYpzjx+r1x6CBTIwXV
	 aX6i2X9FiL8k9MnIhinEy7ewQCxXhCKVK0P4H4n7POXrKEC4wk4yr9wfESAKCxPQvzhib
	 sQmu8Ugfd71HL1Cp6rdAowSP+yFgdgbZidY3bifw6hFS2CQzJRYxmdeiJOD7A2IH7FPza
	 l1JAXibEZUzb6sTqOy5I1Keaic5Qa/4jrizv208lFjh52HSMqDJcJByojpSoxBDiHGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=UAVLeEHM;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E748606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 10:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E748606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=UAVLeEHM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=G3Nc
	lLZ+w6OLDmsgjDD8aiEfOqCnl3SFeX7WeZw4X6E=; b=UAVLeEHMAwrpqBd44QeW
	ZtuN++He7CeTidoNbRaOP9MWnkNmBrv0X4FsmypYTfApYia3AtECS7vyKPlJJAMD
	3sG1iwmGAJP8eM+Tje97ZdK3B4QtIG4QJQQ/c3qi5+pnMY2pzH3ajqNVyczNH1LR
	NlxBACFmyH5ZKFepZWQ4MSkLySsUxVts/7gwhO2HbOCfKa6SUT9YKiSm0k3xBRn6
	b+yPO5BPqxRtrF9P/RgWtu/+V/VHfHPpFGS+axKcVXRSc9VU7yQ0ZBX/NFFksddc
	gmN4NulsHYw78idRY3+6Je9jIf28D4OOyDKBcdNeaYHnaJ47Tdpc72XEaA2aVPQ8
	FQ==
Received: (qmail 235154 invoked from network); 3 Dec 2026 11:32:48 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 3 Dec 2026 11:32:48 +0100
X-UD-Smtp-Session: l3s3148p1@ABzbR7hhtnZUhszu
Date: Thu, 3 Dec 2026 11:32:47 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Claudiu Beznea <claudiu.beznea@kernel.org>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org,
	robh@kernel.org, bhelgaas@google.com, p.zabel@pengutronix.de,
	claudiu.beznea@tuxon.dev, linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Ovidiu Panait <ovidiu.panait.rb@renesas.com>,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: Re: [PATCH 6/6] PCI: rzg3s-host: Fix NVMe resume errors after s2idle
Message-ID: <axFFS5mFx8GwDpNs@shikoro>
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-7-claudiu.beznea@kernel.org>
 <axE56diEdsHlzMbm@shikoro>
 <840984d5-d93f-4936-8f34-e81c3efdfba3@kernel.org>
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
	protocol="application/pgp-signature"; boundary="BoFROUYZyV4CSv/C"
Content-Disposition: inline
In-Reply-To: <840984d5-d93f-4936-8f34-e81c3efdfba3@kernel.org>

--BoFROUYZyV4CSv/C
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> Hm... I have nothing against it. Just that, I tried to keep it simple taking
> into account that this will eventually be removed

Ah, okay. I don't mind then. Thanks for the heads up!


--BoFROUYZyV4CSv/C
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsRRUsACgkQFA3kzBSg
KbY0OQ//R9fcgoROQMGsaeMwGLLsf8MJxMXTIaLlPGh5PSq4JUzls0qW9HaJQTGD
Eegw6eLUkd2eLyU+Kis0VkcTW557xV+NZS0RYsjAPTKtHFM9cR0TDMA9wXbZXbXG
qNqFLv3FjnmRppX3Vlw9z6HjQAOyhaKm6pBTK0BqCG7GwtjeVd6EuoRP1+iHdQMx
4jtbzIdkys1ys4XdKI6ckpaQhDWyfFHwjZuXBgc/A9GJEpOMjVX/riKgBK8irCZL
OXI9Ap3dGoXEtxT/+Nq4hYzmPz4DUs1g+rGncfKR2u/rW7ZzZOgLMraR4KafiQtk
RRjnIfOMfzpVTFOwJaCgqEtH1ftkkqS3b9LkqfNpsJeOtLvaRCn0u5LXtvOLVbBs
CJFFJlgG2Y7NFPaAoCpYdMm1iSNVRB4LP7Nra290M5C8mbOnouIGuNs2xCRYDMYZ
YLlgeiXaCmpstoUb6LjZ+8qDUCHr+2xfNTeYtAkFEsQERynVP0/5tkW9ug2xGlgi
m/xDiXq5mZUQLnNAEkaKicngSGHU/bL846R+HyBBIRtzrwaccfe15r3Hf8XuUcf1
aUdofT/1+agNeJn+ycJumZM/bdMz2tH3jO0Ry623rWEsBu9Ys1AF5UQkB0PbE8Qg
APoIp68XPz20MxJ068WL0mnTRG2ZjsHoGdMgKMrHkLLqVyp7Uac=
=zw0s
-----END PGP SIGNATURE-----

--BoFROUYZyV4CSv/C--
