Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373482;
	b=gzLNibwl1WwkMcwIvCMr085FdtRm4+pC1jKq+Gg/z7tzuhuuFpwAhYbZsygiOBi70CDO
	 xNxQpJxsg4gSw88MnUE1S091sBgXUz6qSuKV2HfMw+Ofvw53s44/Dj/WuDZEx350bRuHv
	 06rUhhyLhyk9x0p353Zr7mU6labOkdLD9ZzQvmTNvBSE5BMXl+QiZds8lhsuORic0JMxL
	 O6ac2uBO+zrrfBbURAKiNxL4DCUsDDh0oo6JutY+WQDgCBq5wG8Tk+W8fbPrluYMsRcq2
	 6Ebc2otbA7+xus6zWheJeb16gX0jGD4HcTrH5Sg4GNEC85fA1K8ARaTwBlffmRteJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373482;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
	b=MfSl4fSm+7Z/kM17pba4dVSPl658+h9aoaCi4Xm0N8eJwsCwM3yii6PPIkbVCgFjopME
	 af1jKxjb1EZ0o9ONaKmP07soNTrNy4xL9sfvlhiCFEicn7FzJM+M76FlsOPti/IOtwp3S
	 FrBv0fP9TH+ZqunHG/EGh/mwtAN5H3JeNW49M1Q22u+o55PEwwB8HuiX/Zv+4wRY+V8c4
	 GDDOeKf1/CRs1iU0Kw94LyEhYPj6PWBQ4+v4Dbc/ozAoHGC7vwP7Db3bZnsxLHEkPJ6J/
	 42XPu3O1vCtzPshhziBcMsnAgPjHvcIcfwWrMI4MnbL5Q8mmMQ8uHRyIl7+MsPG6a1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D3C606A6A8
	for <linux-renesas-soc@vger.kernel.org>; Fri,  4 Dec 2026 08:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D3C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso746805f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Fri, 04 Dec 2026 00:38:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373480; x=1796978280;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
        b=ZY2HN5bIBxXTvJpzANmlb6X6aSde+J/AfG0ZpoO6BuI7B20N/8QT8fyroVTsOanagE
         LaXNo+JBVORe29o1RcN3UEWcRv8kfssnNFnYjmJBskzgUyaWQ7/qU9Y0OGPq4/AHQXep
         QBIryVkCwAegUqwYuHcTAGZSXc8hTqZ22cKUlpuTheSrIs5boz+3lbEZOF4yFU7HsWH8
         8OLdRAMHgCXF41lBcQeDPWDz/WQ2fPjqeU4AXILej2M1kGnpadL6//tnqqRYMigQkkFW
         Dvz+Bzz076vet/Lry9rh/UekIfYGoOJ9It2omGTbtMMqU8ya2O+nECZwTstws2SKMJnW
         J3vw==
X-Forwarded-Encrypted: i=1; AL+hErGv03CiLMDukgeOOFhzGq0yKyTfzQsiN2jgRwADkWNaOfshcGTHCifafJSspy/Mh7hMeI8sdlAMsCRG2mbrXj7cRQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8gzb5RE5y8m1jykho8WpcAf8zeih0gNA/JWWd6OIwdsgCOCmhz
	zog37d2v+/BtsKhgUoHve926l8fJD6wR6UkF7w3DULLPQmiPMQQQ/t6aI+HYV0+iKIo=
X-Gm-Gg: AZFdTZfMtGH1rmLMdfKLam+6FLFZt+ZCjTJbVSFlApT+cN9khKep2/X+nqZJejNSsEP
	UDbpdiKqVPkZpG7R69sA/oEKEbP7IMtpOchelolzWlmz98HyQQVCXgTEMnMvIKJGq86qhPUz2lS
	eSBsHEN/cNfyKkbEsmaHwSb7QZWCBylHdoTtjJYqfu7UGGJgihH7QP3YcbNMuWXyWJiQIVqS5iM
	3CvIsQwq2GpL70MZp6wR84qqmkJxNRgNY80L3MToNLF23YaIcvKFDhgDcSVAAw+m0PdiGMFkj7v
	a7QA6aVlrEqgoPijrCmZ1JbJPdjli0MIlSkHz8GUkCu65bAckOnbwl3GAE6H847H07MeLFhxVNT
	rI1Jey/A459RobgQcNLMI9FKucgZkIlSTk7XBnS6cRSRsavP+6H8BVT/JhtYyU27D3m6k+RiWXs
	5G8rrd4Ouj+PtkCIKR6nQsJlcTI1HyxEyKYAMmxjC1yqCOTw+h0ICWsWPXMU1D9llUYHB3FkMXq
	cKNasau2nXTxeb2hZtDE4+RemDDE+y8/ZaoS2/Z9f7nSGzkDGv+25QXWEy3dLvMADKeDNSvFV9d
	48Tsnn8LCmxqz6tAVkdbZh334KhC7Rt+LjTqbvEPDdcvW+BPi3TLkQroGEyb/zCNHw==
X-Received: by 2002:a5d:6f07:0:b0:4ce:d427:e217 with SMTP id ffacd0b85a97d-4d1ecde3322mr2634133f8f.54.1796373479935;
        Fri, 04 Dec 2026 00:37:59 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm4139544f8f.33.2026.12.04.00.37.54
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso804010a12.3
        for <linux-renesas-soc@vger.kernel.org>; Fri, 04 Dec 2026 00:37:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaJvoi8mb8MAMG/Wl5sgHPZJpLe7puANxhXjBCvKBZnPkjShXV/0QBHnqn3Sa8j38ABwVJS09WaR4Y74PYkoGrWQ==@vger.kernel.org
X-Received: by 2002:a05:6402:5d0:b0:6b7:b12e:1638 with SMTP id
 4fb4d7f45d1cf-6bcc1141f15mr721560a12.37.1796373473756; Fri, 04 Dec 2026
 00:37:53 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Fri, 4 Dec 2026 09:37:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
X-Gm-Features: Aa3M54pMPzzqhLh_FSsEcRHh0M4NjR5zzN-GrgS7tapIVB9BDYwlR4AGFe88JJA
Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
Subject: Re: [PATCH] driver core: fw_devlink: Print supplier's OF node for a
 pending sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:06, Ulf Hansson <ulf.hansson@oss.qualcomm.com> wrote:
> The current message that is printed when a supplier is waiting for a
> pending consumer may in some cases be misleading. More precisely, when a
> supplier represents multiple providers that share the same OF node, one
> expects that it's the provider's device name that is printed, rather than
> the supplier's device name.
>
> Unfortunately fixing this accordingly isn't straightforward, as we don't
> have access to the provider's device at this point. Instead, let's improve
> the situation by printing the name and the unit address for the supplier's
> OF node, as it's a better indication for where the consumer belongs to.
>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

E.g. on Salvator-XS with R-Car H3 ES2.0:

-genpd_provider ca57-cpu0: sync_state() pending due to ee000000.usb
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee000000.usb
-genpd_provider ca57-cpu0: sync_state() pending due to fe000000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe000000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to ee800000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee800000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to fe860000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe860000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe870000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe870000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe880000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe880000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe890000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe890000.imr-lx4
+system-controller@e6180000: sync_state() pending due to ee000000.usb
+clock-controller@e6150000: sync_state() pending due to ee000000.usb
+system-controller@e6180000: sync_state() pending due to fe000000.pcie
+clock-controller@e6150000: sync_state() pending due to fe000000.pcie
+system-controller@e6180000: sync_state() pending due to ee800000.pcie
+clock-controller@e6150000: sync_state() pending due to ee800000.pcie
+system-controller@e6180000: sync_state() pending due to fe860000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe860000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe870000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe870000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe880000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe880000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe890000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe890000.imr-lx4

which looks much better, as the Cortex-A57 CPU nodes don't have anything
to do with this, thus confusing the user.

Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
