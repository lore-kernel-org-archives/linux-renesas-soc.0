Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227327;
	b=jgTv20/yE4MHErNrV0xILEnl5wy+cL430JEpk+g9gw7+eKYmgBIYhF5PmumeheebsPnu
	 7Upf1mxK6ko2u4Zd3cFwjQV+ajQWvhCgkYlk7o1VZmVLzj+LErcIYbLBMA7yWJLXxH9Mh
	 VDKMsh42d2Wir3WnB9wwx/BVuIaMqdOJKa3erHEg/Ou6SebnHHm4rAixJz9Xs730Woidj
	 eqdf4XcCa06WZhii7ZrRC85RzH5LvJARSYSkJh4DrAyQM71KdnyGLqUIlhOe66/YwLNWP
	 WtLbsMtmWAeXcxFiBJt30rgauFXw0ST4XVRhPNuFEQw/VMyhtFqlamx+kLyLHLUhYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227327;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ghWMhO1ZM2QgVfUJGs/fgRkurmtUWMB5GODoNmxz5VM=;
	b=nnR9rJLhkkkRRXisvss/NxenTmnSZsf83NJHYRANa+Z054qqcFlXldgHDurflTWfD7Ag
	 RVNEcPrqdFigui5Sx5K68SpdAHTMZDRZpR5scEhrd5+CIKcKSmEmJ4Z0kcM2ZHQrN9Lv0
	 wDTw+8ZExK28UoC+DMlJjQGFMkGFAo53ziHDbE/LTdP9uxsWaTKZ1ZwlM9T0uQVCzoH7X
	 zcdnh3LyJ5F8tvM5dvOebMRdkFjSufn+jYNlP+QfDyu/KQ5UtA98X78Vu4b6EOsO2zVql
	 OVv63EpRjYX3khyGpA4xclT6rO8//RZ7dSnmIoCB5Z1/R2DmCDWJ1ZWqfLhh3MFd4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96901606A31A
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96901606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-716b58a4365so7406868eaf.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:02:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227325; x=1796832125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ghWMhO1ZM2QgVfUJGs/fgRkurmtUWMB5GODoNmxz5VM=;
        b=aXqQKmmc8OiSKI3vSyAJA2VaD+P4JedTQpFjQ27h15ii4NToHhtZltR+UWe2pVbzTr
         6lHE4cT6+cQx1FGWRPtY15j/+LTel6PSThF69nu2V/I47Q3iTIwOLQyTp3vONsTRye8o
         2zmfk1vIgaspcKXjza0yE2NQygu6AhMjbL2ZcgPDCVisL1+zovwfG+uxs1v5IFSKOXed
         y2AcoAWqAXHbH2TIWAD2CL2b5m4++GA5k579LKFrePfzL5PLvnLsriuL1zGJdzgg6Azz
         aJsj32u50t2359KnIFbrj5FbVwcQUC7pv9UCDU26P08IncaeF9L2M7tvNOBAvQUm6jTi
         gU1w==
X-Forwarded-Encrypted: i=1; AL+hErGiSI2s/IYuEJgO9HhvXMWDwQlCCckQQGPKJka6R0gOTlBD/9cgVDdEGybY8t3/NyecDk4VFdOIHH4BITcsIloOnw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+TVjDPrfgGis12wl56Q/C2iJQsUSt8o2vrNvsM/2veVWgGsuio
	tAT8gO87FCeFg7sWntF1qnSYArGOCKNfJnc19tU+3ZIR2/B1gUV89qdle0S0+fqS
X-Gm-Gg: AZFdTZeUOOMx46hfsBgjyhFielsM3PGZzgOCaAUtKbNX6xqeZUtk0E/bpXPJ7Y5BmLG
	nWuiO3Oqob6KqCqyGfpR51kLCkNdy62dtVEJYKfLrAruA6B+grm4IZbcxnSiyCLLMcRKH+aBB5s
	wBAtoOcIxSUsOzC07yxFBmK8kX2LVWDDDLCJSDn3qgNx8vtd7i+MZU34wR2NFNMc3vRTGyKhDjX
	J4jsV+gKX61D/VHwGtaaLg/iVj0eJ8TCXk/XgrgCK3JIHIR/IBm7o6Eu+tZL3ry1lT2uTeR9IwE
	NIXsTqppU3oz7Tq7LknI5pGfsJEL+0G3WEEZvb1afFLSO8Gx0ndVZKLdlI7IOZyG4tWoyHn1VKr
	u8ae2HuXc18cAmZjqeK9eZuvIkuMbnoLTXM68KqFuihXbbwdWm/bi4wbQuOg29d2R2AlP/t2aaZ
	Vo6uX1Q8tl0cLhUIGyr+yuzo2UsXv6QGTHpfY4wbTNgJj0Yn91O4LLwH6XbT073wD0vvNLUhLM0
	2JpUcKbZBJIpKeoonFXHVuEPYTI72wcIA/na0zJrKUB2AGoOpfxgT93qV6lqjXippGOjBsln6FT
	YwyI2b1h/Xs3o0rXSnRx7cRgEn68MOi3Rzu/Iluar6Y0Ld6dgnj02Ju4GW59cxlh/g==
X-Received: by 2002:a05:6820:829:b0:71b:845a:3340 with SMTP id 006d021491bc7-71b845a3cacmr20050260eaf.67.1796227325359;
        Wed, 02 Dec 2026 08:02:05 -0800 (PST)
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com. [209.85.160.45])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm13557045a34.24.2026.12.02.08.02.05
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:02:05 -0800 (PST)
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4ada9579947so8051771fac.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:02:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKyV+LRAACfTILNxq0+45cj2HrQYJPIyExIAUgESHzWJWs53qFAqFXzCnVD/w9jopYftZDqtdaSiT9Xm12bE+iqQ==@vger.kernel.org
X-Received: by 2002:a05:6122:e44b:b0:5ec:b4ec:e93f with SMTP id
 71dfb90a1353d-5ee8aef5b41mr24770578e0c.10.1796227304479; Wed, 02 Dec 2026
 08:01:44 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:01:33 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVPU+TOA56+cnSH3SnDjPcdJVCuZocQgMAkh=jkMP2Kow@mail.gmail.com>
X-Gm-Features: Aa3M54o2C-bggEYBfVgdtsjvIwkPY4JRSDGdWrc3Ywo_oNp6j5ErHKhytgAs0y8
Message-ID: <CAMuHMdVPU+TOA56+cnSH3SnDjPcdJVCuZocQgMAkh=jkMP2Kow@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] soc: renesas: rz-sysc: Make power sequencer
 auxiliary device name SoC specific
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 9 Oct 2026 at 18:57, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> The SYS driver currently creates the power sequencer auxiliary device with
> a hard-coded name, which prevents SoCs with different power sequencer
> configurations from selecting their own targets and consumer match
> callback.
>
> Make the auxiliary device name part of the SoC-specific initialization
> data and use it when creating the auxiliary device. Set the existing
> RZ/G3L configuration to "pwrseq-pwrrdy".
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
