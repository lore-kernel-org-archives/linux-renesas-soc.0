Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527589;
	b=TUkwI24Tx/yyAJickL5Xs+qCEyBFInruIHFivqqAQ9I6D74v4qKHfrq1QA3m1Nmz7N3E
	 dyaD4enZSY42SIMOVKI5Zsq5FOC4AA2HBPPkdVbLeQAOE3Qo88JLBmOXbTZhKqPk6zz6d
	 gwDlEjD/Yr/Okiq1H/C7Ry3EcEIzQSG0iGDa0sJNSNsA7GEpL/wSzKqHGHPXvE5mmss4Z
	 WlXU3FqU34CgY8YlqkzFmlj/U7O5oChTvaHV+2PvBh8cKubTLV7845aTg+8SlV45B3Oc7
	 okW68VQlAbukDA6xZTQkcUqn8Z+mx8mUpU8tnni1nX8/w/fgP81fD6PVEw/yZv6ZfWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527589;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=AsMZl7Z8EwGn6p701HvUQFM3V9S6RQX1eRaixY73RPk=;
	b=L+3Nawh7X5iacRjrynDzDKdG8cosBUew3cLAvmpImgWXjhicr/We3GfgTytg10uo8EUG
	 BXIOwUfmsoZmo7oBwy0aSCtFRCS8EtKoRHLkkO0bU45W6zht7E77LyPL69hs9srZMvDTz
	 n4E+uAUDkv2EibrwZJ0mHGv7g60ocvGpkqEpHtdm0L+POaiuvGj/4ZmtqIaFLYAM3Y6jc
	 1upw6Q8MTuxjCnrdPEdLvTtGP+BhqYbufXBNIGA+aAGnYzkhXQ9Ebtp0SgqFv8TKn9hDD
	 5fJQrJKlSJJHjfDnDZwN2wqs+Uy6gvQ7XyqbtlusbgNFHptgJ09Ch9EXITd2aLOFy9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wl0lE+XK;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F17606A33C
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 17:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F17606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wl0lE+XK
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id eCzox2ortVK9UeF2TxFkx5; Thu, 17 Dec 2026 17:13:09 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eF2SxSCQePGlCeF2TxOgpm; Thu, 17 Dec 2026 17:13:09 +0000
X-Authority-Analysis: v=2.4 cv=Re2QC0tv c=1 sm=1 tr=0 ts=6b241825
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=LDBv8-xUAAAA:8
 a=_jlGtV7tAAAA:8 a=ShBTuuorD6rrYWrDawwA:9 a=CjuIK1q_8ugA:10
 a=DZeXCJrVpAJBw65Qk4Ds:22 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=AsMZl7Z8EwGn6p701HvUQFM3V9S6RQX1eRaixY73RPk=; b=wl0lE+XKr9ALB7/lnH5daIzFIg
	PoYdFUg9eOydXUzlZKfwiKCQxxECp876wBuE5grNg4UGLSFWWvPKeWywoT57bC6i6Degu19JnRwiP
	NwkCZzoJsSzXgsLsE2QI3uPE2ifId6s9K6iHVhzl/8yVCFDKMd0bFZ5V6xmKV65dpRqUL8x9j4E3+
	5h5idG73XOGhT0DBo5frI+rjG+anPsn85pxfGgh2eCTUQy432lqaeJ9igtxOQmA/NM/9f4q+VOqtc
	hPp1IiUqt7/G/1np/xZuA1HktVIYCUWbkM4xVaFLtmSBaah+rm1SjRh+fz5XxBNVULGyC738aAdyj
	ZUVQLyng==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40596 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeF2S-00000002qSV-20XS;
	Thu, 17 Dec 2026 22:43:08 +0530
Date: Thu, 17 Dec 2026 09:13:07 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: renesas_wwdt: add support for R-Car
 Gen5 SoCs
Message-ID: <93112bf7-3bfa-46ad-aaa8-ff37344912bf@roeck-us.net>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
 <20261217114329.21153-6-wsa+renesas@sang-engineering.com>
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
In-Reply-To: <20261217114329.21153-6-wsa+renesas@sang-engineering.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeF2S-00000002qSV-20XS
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40596
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 27
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHr+Zg0oR84Yz1TXncjOJpLGWaTeeTDLOEO39V8Qog15W8rnZYKzAMln99gQzDMvcTg4qj3/m8NdqevzHSyk7n4Ada6GAoJzJwvxdWpqu+bxUQcSBLbg
 j9gReRjFBkbM0VyPO7yWn4x1IpyfFq1yCIVpLmrESHiPtFbfysR85vhBQxeBV06clR+/FgBieuJLaZdc85M5FzjtmmsqByttg6eK6gdR3e2S22yrpSEnHTFe

On Thu, Dec 17, 2026 at 12:43:31PM +0100, Wolfram Sang wrote:
> These SoC utilize only one interrupt. Adapt the driver for that.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

For my reference:

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

I'll apply the patch after the upcoming commit window closes.

Thanks,
Guenter
