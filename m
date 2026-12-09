Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817878;
	b=J2g/rtZfMThkifQzx4w01+re7y/xHzYbuzBiIqC0qltU96Pynw1x9yI6SLM8Nwz6xyBW
	 B/Q1sFmuzFbQZyNh2f+y0dswTgbeJpmilD8JQ96xuHR1mvcyiLXrPX0CCBUo/t+o4xwop
	 N3/ozPnmx35lGV6ExFSlF7lVSbPC/deMC5tWmDQ+UrPN4NcdCAoMZA/fgGmlPqVIXEQTZ
	 hxZTZdFJ69ZgAOr8pQI26kg6C3lU3JIpeUjOYbHShsefaa8uGLeSMCqc/8KiWsUZOX1J1
	 EVHo8VIiOSTubyDnU5fv15Qs4JzUhLlK3ld19bosOKGccn7/jhCX8tJiFNPjKgmfLag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
	b=1AMBrAY73x2fQU6LHdVlZ5qXUlSq9fCFIXa1oAKW19y4/nME33CRdZUaQci5Yses2ZhR
	 pbmYxdzp2NUKcN56wNetPgW620Wuviv9QYkiV2qDZ1BJBTPjNCkQp8l3b2LgpBMW3D6Hx
	 iMKTcOW8QNi9qKcUdrS2tz5lW9Ww5F4xZ92L6oyNuTO21LA4jAgIQp52zTkUxLsNoQFms
	 r17+J1Fhs3J6KAxMS4a7UD2IDHSur8Cxf3abCrrKRrEL4x0wJdE4okX5BhIZ5X/8mNs/w
	 +YYHtpGgwzhJ6QTfolXY4xhMbNV/q+zPCOD93NP3FWeuwZVJ1/vbfmxK82VlTvmU/nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A49606A33F
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A49606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6087515e9.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 04:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=Y0IZejz06BFNj5rFa1PYPe7Fd6PvflhklcCeeh0GwSpRFJ7bEb54PU6AzQISWtRnjA
         vqzMtOA6zt8QR8Ct77mTFGNEDXqO1zFPQAJUNmx244syzdS9goyQSP1lYfz/5gMhK001
         usrLzNJtPWcnT1Oa+bXG4jZWY4zi/RGPi1QYWYi28Lyehcyyj5FJ0t+iKu68W+WqPRgi
         z0IBCYlnhiQC0CuR0S9rosmsTrayWAgcJ++rLs5ovsFbad1WpssSZRx5iRApVQo6It3m
         S1b/pNew3iJeCP8o1GnvtXQ2qJEkm76oYNQQztRzXiU5tJC7g/2qXBFqNAA+0F+5Onqs
         gVzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=4ZlNM8rbQ8QAUkeZ29ixVPJdT+lhLjkHbRZjAudXN/c=;
        b=g/vWezDkaZp+2l3gTUn7oDL1aMz2KSoHXOJvJGGPoqcaO35Uta0YQvoOBa6bjkNOt8
         7kLUZ5vYR+oSOVHD8dhUS44BZcevxT9NfIzPpYx71fQlhDRLjuFohWIweKRIN/llzOkD
         K3+QkB/NiVj3MR8nBW1HoZtpyKTDJyD9Y0T3/o2t1TJrpaIN+1uv5Nwg1qT8iB8MRB2d
         a//69KD4oxyoZ/V0xzjNQmoFDPJdbTixjdte44qMqISSe/3gHsp6kg5PEZPFF8mG1p13
         Y5Y2mtHAdYOHBTFt43PVt4JawcIA/LjFOley3MT8s8B48MavNqpU7rYHsJMhJ1Cpo2Vx
         9D3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=YUkhf0fWAw2qmGgoQ0JjsWv6hDlYwKJ1PP5l+DV6SfpIQkIEUV6UjavuJRdb9Yqjc1
         32hhZ3TgoIzyZUVUrLLaKqy5NBzqI9kPDoBay2BA/hR7ylAhVnGJA7alLqUiNtZDQjH8
         nSa8uQhRkQOMBlJeHgeEKKXKzOrO2lIFCj1GEE3qZiIS5nREOA1RsdHaZKqQTT0F0v8P
         fLix6jPCqxl7Pjd3ss/2nn5z/Z3YQcMN6R6fehAZOVrXkiwJYjaBU3GlRX/Xr+tKpFoG
         4K1B2812YFvW+W9jyG4MP4UdH3WyABHbilgphzhOn5o/lAB1QixKFeIVLJUqWuT8hG1x
         UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=NKUNfByMMou4PaMyORWPRQhffcciP6YedesuEJKD38qlu6kXmRxzSICcr5ovb+mr0n
         Q2PrOK+c/8wTRt5HohvgGp6QD6jAQlN9V6VaXqoD0CC/Egq/IiqZNzdTfWwnX5B7pgso
         WiZNWWLcNElJaKMLcawk8ZX46bzCIt5Dp8Td10Jx2u+KgS3Am+5QynAWPW/Dm0iBMP9x
         cV24xTlSIxYIz1X0P2L89rPpekn4BD15nQdFOcdg4gZeK1L13Myldw6PMlGDtoFDmCVb
         kxIZLr0jDVIhj0SwOGovdxJnVZq7rI/uLmOUbvaH4k8140Uu1KB923Tk6SkVavWrnBs5
         h2VQ==
X-Forwarded-Encrypted: i=1; AL+hErHMEDnSH+V9T4tVvHUkGID7Ofd++f4N+XkMyq9P/3QTuzArW/iIIe7En0j7A9FexigDLuhxMg6ZgEQ8GDCybldK8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/K9yCsabofhyOKWofuoqan5t+dHFihiuNTetRYDDRRbl9pC0b
	REOTi3ToK6Nl3hfz7v18cw0zctBBDVX8EkTa6luvWaR6JgCVBxnU3UdnvR76z3Y7RLbArNRaCua
	wOAFwJn9m/DEu0oBn8H8T+UqiPePCUrMyYh4I1waOVw==
X-Gm-Gg: AZFdTZd2Fq/EHPsgEh5AYi2gS5CsXGAvXRRap8FLKQyk4QpHepmhoAk5vVpHEpxKRRW
	gKTA7hQ8TjuCVyo5bker82iA5UpPsTyRHZi7Ht97W1pai2xPGE1pTQaV8TF7dyA7QgDk8L/BJAD
	p69kRJmYnkiTIF637yYHvuOS6NaF/ovi+5TY0EtQnp6PAKOMI/itZj9Amo+7J/bWsFQbwxMWwtD
	fBZQpUs3+26Yq9Axe/C4ffSs5SkvGgdbuFiPNX+7c7qCkKrWT8dlbpH3KLLaeouGABbRXVs3OPn
	Hnz6q3eGTTIKciH2OKvSDRdtiCFPNFgHyhObPNAXtExC5EpJGHbTb1f5gmPo1GemC3yDkBhAAwT
	QpbUBR7kEaiPPj/v+sdILtO0ed8YqvZShRvsrJSTHwyAcupWlXpzsZiKUJYEk2W1DfbTIB6lR+g
	hcJz4Ova0VNDI+veMMajUClfUaRgpWXaqYQrQQ1r4BLilS8DSDnZp2PS8ItWNomVom2npfE2SM2
	jFPeA==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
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

On Tue, Dec 8, 2026 at 2:02=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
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
>  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a884316..2b58db452824 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), tru=
e);
>  }
>
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq)
>                 disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq) {
>                 enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>                          * interrupt on all CPUs
>                          */
>                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -                                         "irqchip/riscv/aplic:starting",
> -                                         aplic_direct_starting_cpu,
> -                                         aplic_direct_dying_cpu);
> +                                         "irqchip/riscv/aplic:online",
> +                                         aplic_direct_cpu_online,
> +                                         aplic_direct_cpu_offline);
>                 }
>         }
>
>
> --
> 2.43.0
>
