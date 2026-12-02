Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204423;
	b=Jj4/NRb283dIu+rWycWYuy5b5nX4d8DKdzPJvIOSt2OZwOLfrn7r3mLMsrvdE7Z+WQvA
	 sgnpP3qpjpI1BqsyZ4pRC5LGIqVJgTS712Dt4xKwES5hJVUVF3IZtRFlBbMZMd+aMnNyg
	 6lVYDnKt4GdZqsBNrocLQ4X9sW4DWSvOc1wIm21bdk5+WaMfAMZ3fwNE1th0evo9FKDIq
	 0vdhOoow6Dxzm9mqb50viIq5EtF4Muk+QHe9eqTYZrVBkrGj3eaj/LLsYcfMaFTllRDfl
	 Mo85dz6dYms0uv69VpdLmx0sdlW7OXpz+MYrbiev8hOHOcTGg3vWK/78TY108Xz2kOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=D96zsgLVwXRW7QVx39POmenwdjC4uCtdpKNWTO83FvFSHXrDKI+DYm8I475DPA6TsxbB
	 m87tTbEyczvaLTaymhlC6NwKqj+jOTyIUMFNFs2FIsW4Z++VGsd+YWBgFHMatiSuM5btK
	 TWLDOmCp+855ahl1uLSmm3B1P33QC3kLIzuQp22xlT2FcN5U0Kk8miMmUqTWFv3wfdD6s
	 YIdEEyylvkrWwXI8cZWDrHwJ1FMm1BSU+o/KzyOwmDmyGactMKCF3VDlNyEQTGrDQ6SEJ
	 T+Y/u0mola7JNQRwZ3EB+Jn21Ssi9LmsFAU+uZBZCZAiUU5qi+gRSk0pGMh3XX4LPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGCGEIiT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A99606A31A;
	Wed,  2 Dec 2026 09:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGCGEIiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F391F0089B;
	Wed,  2 Dec 2026 09:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204422;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nGCGEIiTcC5j+qe9xONgb8rgTIBoB9XDgN6XzbALWNABjY9WP1wmtWkMeTkfd+UpU
	 54kkEiv/oEIhTqU+tlAXjvp3I+JEqOYU5ZQdCcG3Zz+u2LcUc9SUJ6DztXDX/4zHlF
	 bPnY1UrJfqim63WKKE2tGSO6pTXC+ezGvTPmzswCjDZfHTPSlhdQDiuSUbnQRoiuxm
	 GLQ+fd2b6grIAdGZsZz3lFwvdVTwICkJGVg1+SDgW62a/mmgrYpECfcJ9ydTum1kd6
	 DFt3uIzxQri6eGQFGS3MP6RfGJVatvPWzgYdzwWKDQxMmH6SnDIZGcp4kDUrWSuOIm
	 eOiUiRQ4faHcA==
From: netdev-bot+sinfo@kernel.org
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: =?utf-8?q?Cl=C3=A9ment_L=C3=A9ger?= <clement.leger@linux.dev>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, linux-renesas-soc@vger.kernel.org,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 Biju Das <biju.das.jz@bp.renesas.com>,
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH net-next v6 00/15] Add ETHSW support for Renesas RZ/T2H
 and RZ/N2H SoCs
Date: Wed, 02 Dec 2026 09:40:20 +0000
Message-ID: <179620442043.3305.9546084950446284309@kernel.org>
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
