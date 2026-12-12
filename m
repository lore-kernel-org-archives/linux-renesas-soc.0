Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119188;
	b=i3g0hVuYjRoBIuRoAZ89HaVsIihskaD0Ao6zJTTTLqioN6M7eYOKPwzgHBLxSUIInJUw
	 IIoWe/QkhzFxKDJ1bSQkDLlAfY8ckW+pLYMDEtplfOP0aiRslzMteEFZpG4fTglx5KpF1
	 RjaSKofZNCEAtkOr9ui/YNq8rCXxBn01069EegctR2y7RPI71bNtakMifFRTdaQ5QoVcq
	 neY309UMlgBG/hjt6QlmBK4nZh+tp2lzWM2FtWiaRfKp5X5SYwmF90jMCZHQW7AvmVnB/
	 qcj1EX0Oxxng+uWqt7mMuh+wyFnTR7UzyiE1OEcEVNoD2IO/EQcH7Hv2OrPHSdIxhIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HwEnt7JRWrYb7ippZ17yp5AHrmNtPOiI1jjraowDBRo=;
	b=w7aVWGIdCUdjLRyX8S5mgAUPy+/OBBrEJN0sUtrzceM2HMQNUhpV6UmKDX36j8lStK2K
	 PnnyvPVPvf/2f60UaHCsj021uBo57UxTHMg0mfvIXZhIvaC3nFKmVkJhOqoygm2EDlP4L
	 gbQJE1z92a7Zoirv7FVFURZXf01PrV6C6ZSO2/PyiMEDkDBtxKOVdIv7b/yHmC43T+sct
	 gyUp9CmU+zzC7i3x4yNm/hmZ+uUkOAkXtiUWak21B6fayX+H/t+SlNBtAN9Cdlgwhrkcs
	 ee5loeJTqRrv09ZTObvkOXOqQqKjc8Ew/gyVyPAqudv1Pf6OceKzKQY4o7g5lCcR0HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kD9RAVAN;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A20606A327
	for <linux-renesas-soc@vger.kernel.org>; Sat, 12 Dec 2026 23:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A20606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kD9RAVAN
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f27b91so2323825c88.1
        for <linux-renesas-soc@vger.kernel.org>; Sat, 12 Dec 2026 15:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797119187; x=1797723987; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwEnt7JRWrYb7ippZ17yp5AHrmNtPOiI1jjraowDBRo=;
        b=kD9RAVANL4xlnvN5r1umFif8v63Zpt+2PKDGwu+0BE7TlOI+TRCNgdd1x/0Ht9HNf2
         xbexVtwP3kdJKmSnv8b3zcAV2ndI+s7B1TzCsSIuEMjoGcUqUQOZXPJeHV35Oa5Fwuzw
         Pzt4Rg9Z1d6SdLu5iT9HheL2yKdOijUw/S161cunpEC52+fuBjiq1vfkJKs2tmAdOOJo
         3EePV/fLCopyTQ3n6C3mtisGDWIr5hz7R4lEhZrfayH3tLw35AMcBO9cDhO0/Nxhizq8
         8GGFNdQt1Nbt4Phn0OH5Azh0/1Z8MUba0dhTEXkdEqS1act7C/xRbdXjpxdwLT7EG/mf
         vDCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119187; x=1797723987;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwEnt7JRWrYb7ippZ17yp5AHrmNtPOiI1jjraowDBRo=;
        b=1anmmlQ6PTrJ7nf7UTDHssDtacSJGlj94jsD+64cVmPmf/f18I6CrnUNn2Sl2p2oYh
         sPCulWeuLiByN6m7veNLRTizG63tIMwYZUVAfxeOAATfilYmN8Zza17Bz4xBzzwlqGsv
         IVVwPuMQijt+2blOJQpSDteNBTDJDhH1SHf2QWaiEze1DvN45Z6nBShMlUDM06QE3P0J
         iWV3bnaEyQHYUTNYD8qH37s9Xi5QLaD3REf34ZvAtepsaMq8YMcjfwW/d1Ckhn0FcPq0
         /delnMsSTMtMN+JLgXqYZuIS7G3K56USb+ufqdFivq8ge/Fm0BD41j0GiyTcsDEg7HfU
         bGJw==
X-Forwarded-Encrypted: i=1; AL+hErHF0707g0Xtl0YDpOFRIsrWyGc0AmGu7yy3BN+s+zSP/DwBBeG6mup5CwQKmxUMQ1RIxBE4XyLgWicw0/KI7R/a/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/E84Qaghq7fEqWUOPJteFuJ5pKaDj3PKOFexTOo2O67maHaLwD
	jPAdeYSAkdDY/fzPIsOl4t8wUmbDmcvAAHpwkdmOC8LOOhG3ETY5r8rvHjX0DP0QRMW6FwtIQOO
	MtM04Z5Vv1SZRsRtC1bpiOGEjXQV8iw==
X-Received: from dlgt33-n1.prod.google.com ([2002:a05:701a:cbe1:10b0:1b5:df10:111c])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc19:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b62519072amr1321697c88.11.1797119186306;
 Sat, 12 Dec 2026 15:46:26 -0800 (PST)
Date: Sat, 12 Dec 2026 23:45:16 +0000
In-Reply-To: <axmLc_vtDOeFzthQ@lizhi-Precision-Tower-5810>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-3-samagazaryan@google.com> <axmLc_vtDOeFzthQ@lizhi-Precision-Tower-5810>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212234516.3099924-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 2/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Sam Agazaryan <samagazaryan@google.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Sam Agazaryan <samagazaryan@google.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Vitor Soares <vitor.soares@toradex.com>, Frank Li <Frank.Li@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 05:10:11PM +0000, Frank Li wrote:
> On Tue, Dec 08, 2026 at 12:27:02AM +0000, Sam Agazaryan wrote:
> > +	/* Allocate the kernel transfers and their buffer pointers together */
> > +	struct i3c_xfer *k_xfers __free(kfree) =
> > +		kcalloc(nxfers, sizeof(*k_xfers) + sizeof(*bufs), GFP_KERNEL);
>
> Can use new struct, which embeded i3c_xfer, if need a addition pointer.
> And why need additional pointer, can you direct use k_xfers.data?

You're right, it isn't needed. v7 keeps each buffer only in
k_xfers[i].data and frees it from there, so the extra array and the
combined allocation go away.

> > -enum i3c_xfer_mode {

[...]

> Use prepare patch to do such movement

Will do. In v7, a separate patch before this one moves enum
i3c_xfer_mode to the UAPI header.

Thanks,
Sam
