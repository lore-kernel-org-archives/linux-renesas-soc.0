Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203775;
	b=iLDuiUoU05r6hQ57vQnDmumVjhAyryUknYBOsTUGLt3Zk8HgjsHfC+q1F+sQ1Gbw3B0k
	 OxRHHSBe4fKyrwfi6myE5b+yiZmpB8MQwRKbRc03Kg9sM0aApOmkAQqN3/42ul9aqB356
	 3qWdOcw/ahnzvDQtsAErIvIAEqCzmoiti9+oBIOIIuvQegpLjuUvtZflQ3YuCKCaxGUCA
	 4Qw37kjer2H/Jrp0NRrwJL3aR38f9a92M3Ga2O97A9bGaORZkq/YBvidhmnzu3PiM/0si
	 ovdZAfD5sgJs5clXqQxs5eGt6Cnt3r0xu9apyTJa+AXvg9yY3TPd+y1eATJI7w/+1kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203775;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zvKSSfbP9atklR2eS/1VzkdDswJWLF9cr+GV1R8HFwM=;
	b=nd67TnIG0NDmVtXUZiDwSqvTEuBeucL1n2Vh6c/fBqrXNJ5LdB2PSLGUhgsbDOpal1+k
	 uEp0UpLvH5nAZw2YWvpHSzwpyh9POGibw7xyCtvEGZ7+KWsf+pyyqJOszqlBy8+J5cAfL
	 BBuePFB8dZNwFZhWR4v35g1vmUDNTOyCqjnrpwBPfHbDfpNDsqXON2wj+cZGnKC2pBQtb
	 ZMO2p7Pi11T9ZACs5CRrb3x6oSr9C6Aeg1KIAuZGE+O3fDLhpktTUn/dZ4jist40oBzp+
	 WReVs+VSrCQ6mJJLsDi4jENigxLcFAg+qOdUsAWyeAANG4cLdN6HDBlbLCeHvBxR1zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=F+SztBFR;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9274606A323
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9274606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=F+SztBFR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=zvKS
	SfbP9atklR2eS/1VzkdDswJWLF9cr+GV1R8HFwM=; b=F+SztBFRglSciZIoJJju
	QsMffQ0qZzrPGIndCOfpvG6Tvhk5kSrHFtK0r76m1hXXdGLZjkLZ5MMqcTT0CtzL
	cE7ellJgXqnFq4LE3WMXYkqUQslmyq1Erz/jwjas20W1Ks6AJMZH7ZvgV+Opha4L
	7iEGfISxTvDPs5dsLSEDzS/ntqbLCKZbYZ3jS0IjiU2Ti9kRY75O8+G6oCUywgPR
	26mwKG/HbupGCsHtc1HDFiaj2eY3W8Dgk+Cb49snp/jmCkDMNYrtx8Nwvl7Adwsq
	Gu3F1I8wVwQs9i/5/yfjc+F1IDmb2IzMFsDRPgKggDi6bk6eIszPQN/QzIXGDRi3
	xw==
Received: (qmail 679702 invoked from network); 2 Dec 2026 10:29:31 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 10:29:31 +0100
X-UD-Smtp-Session: l3s3148p1@jii0R6NhaqUujnvT
Date: Wed, 2 Dec 2026 10:29:30 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH v7 02/14] clk: renesas: r8a78000: Replace sentinel by
 explicit ID map size
Message-ID: <aw_k-pg6aN_IsjSw@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <1949584a3244023110420b107aca495387b99e8f.1796043912.git.geert+renesas@glider.be>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1949584a3244023110420b107aca495387b99e8f.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:33PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> The use of a sentinel in the clock ID mapping array will become
> cumbersome when the need arises to find out the actual number of
> elements in the array.  Rework the mapping data structure to fix this,
> also improving naming.  Add a CLK_ID_MAP() initialization macro for
> brevity.
> 
> While at it, drop the check for "!map" in clk_id_map_find(), as that
> pointer can never be NULL.
> 
> Suggested-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Agreed, using the proper size of the array simplifies understanding and
the naming is really better. Good one!

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

