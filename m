Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248011;
	b=WsQ28rAsUP3ikyoijwuVPvaEKeG+9SiARwzCpm26ZW0iqEzsBv60rCT3bfdGVxuO/z8s
	 ttUxbrZcMob8IB3Sp9j6iIdhAmma9u/JbO2nOJmczBH9p7VLbERIo3j6DDMdnuA7adJFw
	 ZWaUBV//KYBn0Pfvio+j7D2OfPduSNyjqqdwr9NpSbQxVlmZObDGGmFa5KzzQljVnMB+1
	 wONnARXzcLGNHr8FH41tx139MmoYjqdxSg6bt/pVaWrKP9YzPpSgy7evvUxszIa1rUN0Q
	 D9lhN+JKuhm1+oSx6FjoxeANtXRsVvDzau8h4SPkk7WqGeUo6Pd7VHNuROpG9FjIFQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248011;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=H67sM4cNklmHJRFpnCX2SvsXZn5wEfONGvnpcksNPOU=;
	b=zrcFfj4M6QJKUw+akyNZ3OR1ikneceipWOcUBigjQEEw/WsetWwxP8gV1f/jWc8wXv0e
	 TrZyvE7Sr/iOvDIx+waHFfYyiIequKIh+TN0MpDo2aJfOEnEPLLAyIZ14N8VTbsqHMH0Q
	 Je75liAeP5SIxBb+9gw5d6Qr95nWOkbsOZwC3/Y/ViMAuWVVNbKzfk6hI9mgvmiEmfENN
	 Sqiaf40DhXCs2XVALB2UYENhpFonYBcwrT7+rimy3czuWLfCuD+dnuDzBleZ8F964TLue
	 /kDjvYHN+ZwP60p7ugo55XDyRcVdiccNzeOgMXqKF2CJPUVTMAsywDn16ZuHF4K1ObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=hW7kst+j;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADB8606A32C
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 21:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADB8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=hW7kst+j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=H67sM4cNklmHJRFpnCX2SvsXZn5wEfONGvnpcksNP
	OU=; b=hW7kst+j/CTCv9/HPo8UYQ9lRAuLhKGtZF0RSs9LMTVkKsr+2e9X8x/bn
	d3baSGa8zG3YkZ4CaPQ/prGc5z4/A1PyJVeTFijTUYxbQwrDJAkoPP7qyXNhYInK
	sPvnucvVC9jDGeQ98qTKIMRCBd/Iyc5IRxgBTKUvkvTQC3pQMSBrCVUFN+2XCWzx
	Me+yxRG1H9j+FBSspFDeIN94bTZFjzFnfYedzifl1IaXTJqlPjg4OHdAeRva/dVT
	IpHCF8RW7qdpGwVxb78l+uCx3B5x6xNbaP2V+lTQG3tUZ/+8wp0V51bq4G269t9A
	S6FXA+nx74y8TkF+2kbNVs8UQWySQ==
Received: (qmail 931810 invoked from network); 2 Dec 2026 22:46:48 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 22:46:48 +0100
X-UD-Smtp-Session: l3s3148p1@Yul5lK1h8IwujnvT
Date: Wed, 2 Dec 2026 22:46:48 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v2 02/10] dt-bindings: clock: renesas,r8a78000-cpg: Add
 remaining RT clocks
Message-ID: <axCRyL2WWDyDXBFs@shikoro>
References: <cover.1796221861.git.geert+renesas@glider.be>
 <9eafd2df7879b502d7c654e5daf36b280166cc94.1796221861.git.geert+renesas@glider.be>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <9eafd2df7879b502d7c654e5daf36b280166cc94.1796221861.git.geert+renesas@glider.be>

On Wed, Dec 02, 2026 at 03:55:18PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Add all remaining clocks in the RT Hierarchy, as listed in "Clock List
> (RT)" of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in
> the R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.  Include a
> comment for the already-defined clock (which is part of the DT ABI and
> thus cannot be changed), for easier comparison with the documentation.
> 
> Some of these are consumed by the CAN-FD, GPIO, and watchdog (RWDT)
> modules.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

