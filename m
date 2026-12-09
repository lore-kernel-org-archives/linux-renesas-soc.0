Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817821;
	b=hn+jHcXUVYvVZbOWEwxFxQI9oo2btm53yC7ipZ5RLSfLVkX/sfAr+eI9TYrYjZoFfCaQ
	 5pd+12pduOSwCRg19zqcOKRa0GiT6ZcZ6kgPggxwSxfie3q+0SxKMIF0LV4dVidHg3JCx
	 hPCcMoZMqs5gEE7FtV8CLJEqsPLMIBArGKvr7g/ZWHX5bdELWFUD0kKpFlpccbVTXB8mJ
	 ggSiwX0D4StBC5TDM9ihKuW0UB7lUFflESV609HR+9W2ZXF2L/LvDnaLsB+UkRPegLY1G
	 axXy8VW2Z0RHIF/pe6O5gH13uGKfVZ6CrcY+KJFnl7UMcXhC0waaR7sJWuOTPq5nbuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
	b=B+yEpXFgpHB2ybh17alwvP2iPLlrTwSMMLDrw3+QPxq0y++lquwb3DP9EQ2Gj8Ve3FQa
	 XGtkgvxz8cSStDJcIpFrJIAlU9z7MCmVTYswKhVyrrqZHk+9AnlVnPbGUVNELMorPtb9V
	 FTY6k4ZHmiY02X+oZZHVJ5kHGFbEMxXiw0pvStbgHsnWpcUvDYw0OgH3FnuRo+Qpx6ZM3
	 hKZi4IZ238JUGk01KoklHg2KmvYvbgtFjvWuhNYU3pfEBQKsDZTW1SMQfsjSlnzyxsEL+
	 zFMfF5GwteqbmoAj3bTjsS5gZFqWkwJ6cg6DXs9UWYUbM5/Sz0VV9h4YUESe3mQEIOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB6E606A690
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 12:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB6E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so622519f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 04:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817819; cv=none;
        d=google.com; s=arc-20260327;
        b=e/UcaKAeEpCl0GzS3qAmRqIdw3sc2JXZeSznzIxVh3raLDz/yM7mpqSyZuV/oISkcM
         R3s2qE3/+iaVeBCeFCjWiHFLM1L0H85/toEPYZf5cg1Dqztw0VmDGAqmkZTgZGSp6KS3
         ZOuiAitcL/CzoTYaOsUHJFUfDhL9AM6YU07CVdInKUQ8YgNgubftZZpAZEreNITjHN5F
         VxsR9hDC7s2a04ArxLRfIvpnT7/uzmFDrH2b+QRUchiK8FREqF7TTsGwQwGSjs0BxXDk
         16aolN3L3dl7YHP9d02y8ETgGfyTdJzeB+npdi7FcTMHuToksBzz01d+9NmiD3uDQAIY
         VL6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=RiOeOW8gQCaEecJeKqgb6yz5qOCFjbChFs94oB38qGY=;
        b=PcBq+mC+ys0J6fE9P4WwJ4w4/BjfNCzTGTYW8iXsiCPlQIApF6aJVcDegow7ukdUAp
         20NHjFeyelyEAgIwyfex+dluONa8PByaWq+3r1lxcwtp6R5zfoEyJ35+SSlaJhJYVP/Z
         bZVeXOeou+1YRdrzxbZ9jzPz4GKJs//ZcHAorq6HgEU/kSSugrm+ai6g2f1QosBvQ9Yf
         /hjDyClh9/hdM9aDafQrTcKmRXQFopUHLzT/3p4STJSCZrWTLXWKO6tOrv7a8MDsVnBh
         rIpHTUA3nthKnCk8FS9bMByvoG8dtNhDrqdIUmE/AzYEaUtPJgusrpB/qFRrJ6xjjxs2
         Fxug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817819; x=1797422619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=Ni7+qP6CiTRHisShr47wp2LmlifcUMpSy4pN6eS/xzccQqKJLFTPkGYXSou/6DeQ/c
         kavu1YFq89geg0tOmuREmLUaFtXz4AWt1a2nwZBhYrG72Ce1myEsfhNtCN68zSu4UZoC
         O6MNmCvLAMSMcJQR2GgAf+0BCxSCxFHGjl0hEqSSciFxy7g/oWzwts4LBt2raQCyno+u
         g03Qhb/lfaKz4Nchr/zlxxpxwuQTklM10l6VMw3s/oKSBblNiMR+xFy91f0TmxpWgQxy
         dgrz4pCNEN9N+EdoYVIOr4eI4Wda71BMjeJWBebGh+Z35zmwdkxq4SFyy7683l4bBqVR
         gLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=UYeFXbYWMHwbNdq76+PXdq7AEv/uoAFuv+84lFo0n2i+ZN5KXDizcpDCjTrCxu8pQQ
         hMQ3bMfvkbeD7syEdyR9vCDooiB4s1SwXNdVINUIgfLUsUsUBFWesVmuNGi9cDnCZCaP
         gb28DmUEARPsiyDXKOvzEPC8+6+9ZbZeBYzUev9gUclumlyoQxTQh+THaocUWcU0eYzl
         8F/6hKZ69DnEOBIuPyHi0dGy9oUHatfbWFftcK++VhXHkJVDPXAXUQ4zwWXs5jYKRU/g
         6Kt6INIuMSj4UCERqpopKkDiIGBuRFR/rNrwG72DRs91Q/JyoePuuZqGxfv5cNLxXOro
         DL2Q==
X-Forwarded-Encrypted: i=1; AL+hErGLJ7nwDvBAVznJG5Omraj5hmkwM8f+2mDI1mpeHO4DtaB/WoYErhaw6nBkBUwaRA3I/C0k/gIvtrK5cPg8GTaQ3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHu5iP2dz0DXWoLPpSS0kM/6eSHXswU9GSntpNwDNawWDEP1/gv
	1BJDsZiY669WJWumbzzgjnfb+cf9v7wHA3zkn8zMltby1ft4W9knhqrTyluEo39Vt9lMIgOtkz/
	U6C5gW+nvjZdg7POXGjB37py+GFCDxn2fdUIYP35VkQ==
X-Gm-Gg: AZFdTZdBWtDmY6Z9ULVoY+58WQ3jNewyx4oPlzugtn0MfylycUFtEfZyyb6rwpPZUEe
	El43HZtpz+reFEowgSyKo8tys4BD+ejnlLuz/EQQ1h4KbqssEQy2lfT4DPRbpqVIsOVCShft/is
	cm9HJtjvo0aoOLAqtfkdBCmwiX+Dh+Oft6QrceU7IFSEcTXrSsBOBE0XknbZsCutRsUP8KCDCax
	W6JYmoJXEG4ljI+n5EbTtlJqqBhcyCAudKRr+MGe/eDPrC1dl5kZoaga1vyGvNLcbEGuNjt+KzA
	xvjhnt0yE0yqn2nKFi2e+ZBo1d+nhfunfuOylsod3NLdYLaw0u5lfu6scFjypk1CHn/x9eTIbLK
	XFd2VHikPUmGMEASpdleflEzZeV1YgtBROoEV8bo8apAuc81BZyIXfMnIhvSLVgF6teQYIzBdc3
	Q86Y+d3Vj5iE+tclXTohOE0kaAPcttWQDM/OiSbv3RiJl2Tx8/PNlIxWFr
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
 callbacks to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:01=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The RISC-V SBI idle driver registers its hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but its state name ends in ':online'. This is
> misleading because this state belongs to the STARTING section, whose
> callbacks run with interrupts disabled, and not to the ONLINE section.
>
> Change the suffix to ':starting', following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidl=
e-riscv-sbi.c
> index eacffd4c02fe..94e9c54ebdd6 100644
> --- a/drivers/cpuidle/cpuidle-riscv-sbi.c
> +++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
> @@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct =
cpuidle_device *dev,
>         return __sbi_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
> +static int sbi_cpuidle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
> +static int sbi_cpuidle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
>                 return;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/sbi:online",
> -                                       sbi_cpuidle_cpuhp_up,
> -                                       sbi_cpuidle_cpuhp_down);
> +                                       "cpuidle/sbi:starting",
> +                                       sbi_cpuidle_cpu_starting,
> +                                       sbi_cpuidle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
>
> --
> 2.43.0
>
