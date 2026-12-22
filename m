Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942410;
	b=Apw1Dsiest1bgSgAKVLYp7C6o4vXkBwkPlHI/77C77he36zzCELpZuMWhh6glTrlPkvb
	 EBFnOHWUprhYp02s1ovJVBe/a8OWtZ+fwK9lLG+umBWmdoYwkFUfmty4APq3DW/tF3Vp8
	 StJZbXFvaTOOdoMaTJZhjr/RziHz4c+HbeC+X/UvXXFziE6flZxgT0sz+wlj6DSs3v9DR
	 sok2vbhIAFsmyskEmQM2solEbw1GSOHSeXVP/XCGfViqWeBje+8ymg2bpAnxFE2r0d6oq
	 JtzVn+B0W//oxgNXULIslVdvjO43351K1RtxvUXvD7VCE1wfhApSmFQXQRmPGNMFRyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
	b=awj8xjd4MolSUKc0EWs8tC7I1hRNFmM6PeWZWMWbEmWgTFnroY0d931Oj6kSEsWYqWII
	 TW+2Ge/AQWKQBiv8gwEy9ipJam7d44YhqbQXLH3AgZtcPDCpXUIgN8T5RRoQnglWLTn6l
	 OyxlveAqp5OC0Fy/d2dqA9IGtyep8V1UW4v0lV9hZnpOlVA23zA32/7YcYz5crz4z3CRg
	 wWENMLm6C6jR8qa5VGu/jEJglO5GtPFBQTybpT9lZYIdGyYQKPV1xU1FtsgKQWqIAzW1P
	 bRRyMCgZtzETE5GQNtolUzxfzkXtHbbWFUHCplinCvlORGywH3imJvrJMkY54wx2ypA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usNDcIQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C317606A334
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C317606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usNDcIQx
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so446530f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 04:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942409; cv=none;
        d=google.com; s=arc-20260327;
        b=CoawGB/1GjEowuXkC2/SQRG8TO1SrxOj46PIhEuaId4aKlEfl17tau72nOMo9o9/mw
         TFlHmjFCfcvLluA1BEVoD9VzHVxe0ITE2Ro1+tVIcjniLek++Km/Af4WIflcgh+NJBHr
         AAskE+BgveAn8AGkVf6AkaUEq6P3IURFAbTMP/kt1oCvR7jVM+NAvdhe1FIj3jpDDWx4
         k+7XAEAHZHeJaxkzmYMrQEOCv9l0RNQwD6+0xGp8Qppb0iApgnhtp4QT4B99n5qFZdek
         CpPr0Cw37To30/8Wh1vrRtrPHzy9tAggwwGEOj2DgItNMiT/7QCSygRbxwTWSIygHi0P
         w5Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        fh=cU4WT9PX9N6NXNSggEF235V4dZ2MWnie+Ba3g+t356o=;
        b=CKdZFu90ez5JSq0R7GKX8AqeI+EebmgzFpzV7SE/1o3WqX3wAQFINUSCicNTzjRV5q
         umSa2DFPAkHUp5ziCiaJDtjT0SgtnOFNdubqUm1jPPgFQjmVYs9vv2sV8uzVvdy4/Hye
         ZWCBQForkoSEAhJa6lj8gNvt/jBE5ST1GDNvN7Ql+HmB++YLcvXmmfE82wCfBlxQ1wNw
         j4T9W1xxp1csTprub6Og8vJYfS9HSovo+yLm8PUmHgt4iHwK8BzFrlZ8X8xASFQCCKkg
         abvzUaGM0KmG020EJ0I2NCmDK4XJ7lUw2VBbzOgPMfaWpMgbsySECb2OaHKzO1vOcQ2t
         W5tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942409; x=1798547209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        b=usNDcIQxLHZo+Nm2xFoguS+1Ebt15RAKVnEfSp9tkMKcyO9DSQsM9oXWERHwVPkw3O
         zwdih+TtrdtDzEJX3RZchqbBs5QixUVY3kNFn7sFpJkwTfy5jHu7YKsnj6EDaAOn28nn
         9TYFVax6kFB0YMXDM9IDeIB869LG+jp9FQtzFQZmcSifeIYQBSUsrc9LuTJTMWIjks0d
         o2cDQ7fNqCogqA+/W+uutEUm+wXU6ugH7B/osi4k/vPoyc0xf2w/SC7f2noFqhQkyMMc
         7z3t5qTfMw9KKYFwSuswQbe6NtbZb2Qxo8brOgM1INXkvh6g5u0i5zEbf0o1w77NicZ1
         R1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942409; x=1798547209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        b=A9sZ51dxipG7+mXeQubfm9AeAWaPnvbhnoxaadMQkEaEY0NGrsdMFffT2w1mIzQhnm
         MErnROTUgOLQq7qcOSW11XI0qKtaeb0oU+Dpv4WmkFYzdZNTaF3IqstGBqSQc3W5H8om
         5wDVVJWphxbFMA6Dg+6umEc2Jhx5qm3VzMyjmJ7Ub04h8C0iR6uCSQd0k2ST2o9CLh3U
         lgka8csGb4Sp3TW+lZt/oWWj6+H/yuE4PBcFnD6gCOgN9lWBTr83oTWqGw5Rsrs+mM48
         x3PCsg4xVBAAVBV46uRk5aynzjzqi7HuDo97B0vddkQXjS93VBVNTpEOE++NtbDEg5cS
         GN2Q==
X-Forwarded-Encrypted: i=1; AL+hErGePy5pp5+TdZiPeJ4r0rnD2evESaO/b2a6IzLuPUqn5kaR58ZtAupKqXokV2Lvz4hww0/kAr7nhwrTL+Q7qjvsCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmwoukU6nbiXic+LjyQMqTuaY3AL3e0IDZ7mkf1vWgr/bYigTB
	a9tOL5XFPgKrJmDcO5ntd0hKWZTUWJtya5GbqsZqHkGs1X6405gw6J2r0sWmCksrZsNvdJPtHlZ
	sKilczTyY9w6gSfujsroOOt3QRfMSh0g=
X-Gm-Gg: AZFdTZdMSgwuiMO0tp27cNieFtDxMa3Xv4VscUu+PYph67TnpRhrRlXKRnROi/9/tjT
	CKei2jFCzF6P7YWeuwTLWkFvuuVK8kxO7HhPB/OtxT0/t9GEZM9MlUZyd5WlaWAzyniahK0D1Y3
	Pt10wvK/gPLMo9foqAcXXg0POUDfm/gxruw3OHGeIu6qqz3JlGy4kq6xMkb41WMNF7v0mHhnk/b
	35gGJ/tqOCEvq57ayfU1PCyaVxNoSlt2WNAftMeInMAioURnyAaKQmsByVfttqFPeSMPmSBic4K
	qN+SBdrdFBfErMlp9mPcoCk9MyE82QurVxR4QmpraEJh1ktXebYxsn2m9RnIXO3NFm31yso35Gd
	6bzkeoFPE1SQFj6Vx57ilBxLSWgKBaRz66t0QBKwaig17E8q4/1sqQ30iYaPjp3Ojk2E6wP6XEk
	Ow396+vRANHjsR3idZdQPi5skMKCjTZt3rYrRYrU3ue9luVrku3aLYsb1Y8SLX9E6kywgMcVmnw
	3B0a4hPvw==
X-Received: by 2002:a05:6000:45ca:b0:4ef:bb72:d9ca with SMTP id
 ffacd0b85a97d-4effbcbb84cmr2665816f8f.13.1797942408600; Tue, 22 Dec 2026
 04:26:48 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:26:22 +0000
X-Gm-Features: Aa3M54ryrDzMFH8UxqkU5kEDyOrP4UhoGb4MwLfzS0V37CoRqUsBp0GrljSvV94
Message-ID: <CA+V-a8s0OhU8YJy_bPEc2Opoq_trFNhhBdLms9pWR94nD6thwA@mail.gmail.com>
Subject: Re: [PATCH 4/7] media: rzg2l-cru: csi-2: Reorder struct
 rzg2l_csi2_info to avoid holes
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:42=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Move the bool in struct rzg2l_csi2_info to the end of the struct to
> avoid holes. Move the assignment of the bool in the instances of the
> struct for consistency.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index ffa2f138cbac..59bd0faea8c4 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -129,11 +129,11 @@ struct rzg2l_csi2 {
>  struct rzg2l_csi2_info {
>         int (*dphy_enable)(struct rzg2l_csi2 *csi2);
>         int (*dphy_disable)(struct rzg2l_csi2 *csi2);
> -       bool has_system_clk;
>         unsigned int min_width;
>         unsigned int min_height;
>         unsigned int max_width;
>         unsigned int max_height;
> +       bool has_system_clk;
>  };
>
>  struct rzg2l_csi2_timings {
> @@ -441,11 +441,11 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzg2l_csi2_info =3D {
>         .dphy_enable =3D rzg2l_csi2_dphy_enable,
>         .dphy_disable =3D rzg2l_csi2_dphy_disable,
> -       .has_system_clk =3D true,
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 2800,
>         .max_height =3D 4095,
> +       .has_system_clk =3D true,
>  };
>
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
> @@ -569,11 +569,11 @@ static int rzv2h_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzv2h_csi2_info =3D {
>         .dphy_enable =3D rzv2h_csi2_dphy_enable,
>         .dphy_disable =3D rzv2h_csi2_dphy_disable,
> -       .has_system_clk =3D false,
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 4096,
>         .max_height =3D 4096,
> +       .has_system_clk =3D false,
>  };
>
>  static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)
>
> --
> 2.56.1
>
>
