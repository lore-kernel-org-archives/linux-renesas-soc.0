Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796090686;
	b=Nc5JsUHLS02W3smKGRpB7w4qon1ti4iOebaPIXC/6bEm0N/bWR3f+2jIonSbf2N9If3x
	 P1H/07fUBS9y0d2I7bEhCJ8zw7TjIV61bvXucTFwidyUJbrLYyk4wZqiGDrOaktPPzzgm
	 ETlMgLO3DJlz5QQFbKZcfzmAT4lctPMxC5oIRA+NSNMD1DSYVGHKT6LbYdD4ss1UtcmND
	 yL7aHewrgF82t97aPyx2YraJfroAFaWWu6+VjlLtgJJ/GVWju2mfZQIeEvtkrSWew3kLh
	 GNm/9XX7ckjL/GyCJT/4ubBqBFuXCYAp00kej/5xQwutU8YWLjneS+XXcvQxAfkykSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
	b=TicEuMjK6R+wtmfvTfiyJ7DmmEaU4/BlG1QYZtP/acsz53FmuNt0BAJiO/Y6wDAg/w9a
	 jNqvcWOx8yLRsDW8y4CYIvTtzLLCmfZZSopjz+BGhxXhigdzxDdJwVe2ZV7EA4z7d8lLu
	 07H1P9rjmkfwu0R+6enmhyepnuHRiMinVBz6UKHi5ps7TdffSjBba0xM2x7BK0O8BTebM
	 QonEwuu48yxH9aGDv4eAWxhjttNeIOJbGCK6SYqBRAN0z3XRggljShOG6yAC7qgx2wMuh
	 Hq1rsCp2g2qIDBve8q16SFXs+A9lQMKAvvCoyABaNG5M3HgvG8PoPlHkpssyHVlDScg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXXWPFoo;
	arc=fail smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734F1606A320
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 02:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734F1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXXWPFoo
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so4652809a91.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 18:04:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090686; cv=none;
        d=google.com; s=arc-20260327;
        b=WSYaQbpEXM+rahByI8HmbFRHTyPQw2yAZRS6sG6QK+EBEawCNN6qnHvkn5q6o+Umgn
         I5M/9RwnwFeGGFsHKqlxrPR4cz8hCAoNnBzIWVxqLXX5ExGB99VWEBIfvFZBQnQdeKpg
         bIh2KCMIHkoIslGXSTplW4pFE0wc6QxJBU1YfBr/3ZcMdFqx2EZShvtiJ5vPTmNVUi2R
         hSuWsiE4f8ie3qBn4ys7zRJtoh1VIokeIdjwVe1OIsqHzyFvIJsg2x3zsdT563rfCaj+
         5HCbQAbCkV+EJnsLe0F8zj0JWX2LUGjTQRDB3OgQ5Xvbpz4vcSRn/R/4tZt8yBNezEYo
         ps0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
        fh=JwQlIZfVswwaKSdqVqAt8TJrYq+eV4Ob0KBxa1xjcvg=;
        b=Qz5ijVflKU7wJTFJhPTwsTia9CdSB8cYTOlZH+u4LiT02t6wePFW3BSMFp5bwPlFOn
         B+U7kzL6t6y/itleb5r1PF0ZVO/b1xx74K8PlYtZli5k7z4ZWKXHhMqYRqlavYKKKN7a
         vmQuBh8iPUbjvLc6rH1yen6nrSIkNpOxFm2ewnMT6b+BgA4Sa1RrCVPzJVi1R87NDgtm
         SYgT0t0Qq5nYkLUobl7ZepAilO0XTP64S2fPy6hRLIU9DvOf7E+pQzQGOBdRoTS6Ex14
         SGsijJaGBPV+7TfVimXrg3DobFgowftDSmnJbBqhlqZRkCVnroDZgP9EeyHtbeaWA2iD
         EmJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090686; x=1796695486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
        b=rXXWPFooxK0v5yTIm2Ea1xn3t+J9ncvyArhbMTvPCSu0mEWlR474ELz2FSr1BVcm0Q
         22sLG2mhi7s6GZ0hTdprq4fZYQO5bz6uXXP9B2MaRw6U8sscEu+RYwwCf05+y3RyFbm5
         jMjD8I9W0kzuSH9OZ34e4m8eYcqBnggGGzynnQ19/e9J78+88+5yrD2Dllch09qtIScw
         QFOPasRtX/Ru7Nql6FAGSowXTGqyOpqW9JGpoQUM74tmZ4b6Me5aRMUA31zlMZAJ+/+d
         BTLEgs/j6UXpSCW2L7HHF0na+oi34/pNTvltjcRjc0D9JPaEvyzl1BACzc1/ZSD6BkH4
         suGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090686; x=1796695486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
        b=uRFB4tGzzUe3DzkhTBsWEGDgspUkJfZdtiMzp8IWyTITeDyEae1qkE510EpGdwOJL0
         zyL8hTY4Lv5j00iy76fjelqAEa3BxUb6l1rAhITdOxtBvegO9iN8FWkB/KfAOILR1Za9
         av6kIUaTdv1Y4LF8pxSPznHm4YLs9uHCi2tCmdCaU3qIrgIEpgd/gjPZrOn65WuzWW2N
         fbXG8WHKqADdWSkfXcDwVJJRZJQTCpXJvItevf+m6DSfA1kOXX/hHn7ShMJ8qpXtjGee
         WoeyXsfJ1NXNDV+so4OnJJpDfhcf9d0HrHCAI3j/7XzzQ0lNPjt5Ggyor0v5LZyzlMt4
         Y/qg==
X-Forwarded-Encrypted: i=1; AL+hErElppexkMmo8oVAo+Barty7HDCKXvyT0Zf1h9V/zoUAncjCwkpfT+Swgrv/ba5Z2V9VWwCMBI8ke2ISPyWGjvruiQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+zz4yCZn8AqpSVl2yU6Arh4zUoIEZhf3q1w2BD6W2rPZgH7fX2
	zvdQWf6ZGSKuKkBH0JjV/8MS0C51R2y5YL6QygwkI8qBkMeNWcdIGRZL1PEi3kF+++d0mC2PAx7
	IBQTQMPXu2YNffZ9/R94g+7cw+5fUK7I=
X-Gm-Gg: AZFdTZcu8fzLwe9RnYpQtHGsDWhcGtN8ucg0Oi+IrTekXFvSbDS1Xnp8u19SPqEOnNl
	cTuqbaSkDsRYokSrUGdFflxJVROBzoFJX+s5gpmaOPEbUMXCmyQa1V/xBhIXc6PMA5aT2jElXKW
	M0KmgcN/uxuvGOEH7DLPHBafuQgfwf8kPwHk2CxOwAqZkbwVI19k/1+dnV/q3ZKWCKWaflWlAzY
	x2e2iGUKsTe1Rh5WV5RD+2tflU+falPCNlPw8TrT3smI6P78PdgVJBPRNWiGYAWze57RVba+NXF
	vg4egoUvH5gdMlx7dB5M8QLtjInQF0++LY4gr0d3IcHT9WCEienr00cMMyx5Ui28KtKlHUvhOkp
	8xCjygyZER1mgP8jgPFrhxSOhigX+Ae30VXxYxSaaRgKmc3w6MwE29EqePUBfLSTttwUx+0KlLG
	EdN7md0ytilvb3pStBt6GYAf3AaRPgmvR352gzuAlHkeoMYQVU
X-Received: by 2002:a17:90b:2c84:b0:3ac:a203:e092 with SMTP id
 98e67ed59e1d1-3b41c7b6864mr32683568a91.1.1796090685528; Mon, 30 Nov 2026
 18:04:45 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260707093004.987846-1-phucduc.bui@gmail.com> <TYYPR01MB66037C880744AAB6F6EA875A864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
In-Reply-To: <TYYPR01MB66037C880744AAB6F6EA875A864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 1 Dec 2026 09:04:34 +0700
X-Gm-Features: Aa3M54q1gH97RKZuuTUijPawJ8qv_-OJsNlALQxC5gEjN9rHpBkJwbW9H3jUqRw
Message-ID: <CAABR9nHpsLgEE1a2UJrJBTDUDjjYjHq+pd8A3EuM9yZ6nX4_Jg@mail.gmail.com>
Subject: Re: [PATCH v4] drm: shmobile: Fix white screen after resume when LCDC
 is stopped
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: "laurent.pinchart" <laurent.pinchart@ideasonboard.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,


On Mon, Nov 30, 2026 at 7:34=E2=80=AFPM Biju Das <biju.das.jz@bp.renesas.co=
m> wrote:
>
> Hi All,
>
> > -----Original Message-----
> > From: phucduc.bui@gmail.com <phucduc.bui@gmail.com>
> > Sent: 07 July 2026 10:30
> > Subject: [PATCH v4] drm: shmobile: Fix white screen after resume when L=
CDC is stopped
> >
> > From: bui duc phuc <phucduc.bui@gmail.com>
> >
> > The LCDC on R8A7740 may show a completely white screen after resuming f=
rom suspend (s2idle or s2ram).
> >
> > After resume, both Set A and Set B registers are reset to 0. As the Fra=
me End interrupt is not
> > generated while the controller is stopped (DO=3D0), the hardware regist=
er switching mechanism is not
> > triggered.
> > Consequently, Set A remains at 0x00000000 even though a valid Start Add=
ress is written to Set B,
> > resulting in a white screen.
> >
> > This is a timing-dependent race condition. In some configurations, debu=
g options slow down the resume
> > path enough for a Frame End interrupt to occur, which can mask the issu=
e.
> >
> > Fix this by priming both register sets with the Start Address while the=
 controller is stopped,
> > ensuring a valid base address is available immediately after resume.
> >
> > Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
> > Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> > Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> > ---
> >
> > Note:
> > It was originally posted in March and has already received both Reviewe=
d-by and Tested-by tags. I'm
> > resending it to bring it back to attention in case it was overlooked.
> >
> > Changes in v4:
> >  - No functional changes.
> >  - Resend.
>
> Applied to next.
>
> Cheers,
> Biju


Yesterday, while checking my emails on my phone, I accidentally tapped the
wrong icon, which triggered a notification email to everyone.

Sorry for the confusion, and thanks for applying the patch!

Best regards,
Phuc
