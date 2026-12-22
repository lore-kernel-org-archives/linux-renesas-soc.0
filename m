Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942532;
	b=CXxJU9rI14N9UIwiH94ZsPTdCmopTywBcXQb8ZQ/NokaWbj/BQUlozRZZqPWwvBbSfs4
	 byVUQfWfWLdWmfBLLXr5t6vxSPq4t3FseRuU40JuToVyXa5BfWAt4Sp6EhUz4IF6p9c/T
	 UYNfVtmikjLxOu17TmpJzVEnvCj0nsgJeScEcOHyBplirbQpAzeZAZ7H1nQfQ3MRbIjbe
	 ta4msHv10oQ1Z0vhCzwg0rRgFgLKEZ5eLrwHkTXgc2e4V/0ZTeq1GnnGMHoe0nenoq8Zo
	 9N9wkP8QsECX/1mAoWHML0lm+xcBbEonmAoVhBR3o6dye3Wo8KYweIyEzpuCg4ZbPyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
	b=kK/EQ3WWH0irjE2Jzep4267WvTNkCjtC8VfB0FVXsAxlmYynGwmNkRM81U4IP6UgUBw+
	 5un/SmwWiDQbqkgxznLPdXwuDfrGe8/HErCvh25JZ78mXnhRxYyWIJfK/zUn1FyNCidhY
	 RhzIXKQv/D6ZWtwrTNikDrHfl0O4PoYgCTSyTEmojUIu123waJCcV6VCBqFiaCpk9PfFO
	 xHQ/mFGpMvBMiziod9Uf2e1Et+Fx+v+YmemHbB3Jq93w+ENEQe+kd9xtLCTK9f76OhBcB
	 BJrKV+xgxK1mkFibUqwlACrJSkLtnCKSjS6d3ZHpgcYefABHxO293AS2/rTj17fGklA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY1AXhqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8257B606A333
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8257B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY1AXhqE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so138079f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 04:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942530; cv=none;
        d=google.com; s=arc-20260327;
        b=q/pnJtf9WJj29tyIpcCXeU0i3cO774Zt3J4LEc8vl02u4Ovq/6o5lyAhedWmHe2I8q
         z+RJVp48gVQ7061K3pKSDRBApKPp77RV5HQEJDkS5zx0kmxpEHQtacwIE3lKYZeIUN+G
         gTYw8mAbr56JsWG2z6jkuqCwz3h/tIA50cJqCHz06VCmP/XUt/ceJnX3GpLoEdIm7q+B
         iywxHoNuUDQ3uMcAUY0GLOw336W3NE6w6RoK7lK8WpjeJL5SOTzGGkSwfn3ZWKheJ/Np
         9QcsZdE9fWGQOnRef+IRkLPV7hNvD9xN+yd7SVvJ6fMhx8lpL3Q2OTSWSmvmuNzbcNTj
         LZ7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        fh=GxNllI+mI9DcC3x2dWTTd+RCYR0RsIh0LOnTHSBACm8=;
        b=ey4ek1uhdSAfOGUjOMv3ELsn66kfcFquohE8QI0vvEdDGOQE9vIVHl0cSb8vofbTfX
         Rm2pxBa29r7VYdRfEYxRI9asjIJKr2NQVnIwn2UUCslRxh28cVsPnTwv2xcGkbdT4mBR
         uRwJFNJ1ybIlMnKobkoVwSy+1xlX3wspqgGmtNDeXFMIXhurX8r3UPEv5ommeChSAmb2
         UTliR/bI7t/WdzYN8Jo4Km9FMMFtUwgNXcrD/e7IKJZ1OXwAf5ZKBnEadexZdpDS3wK4
         ZykNjQj33Opw/87c21jO1cXItTlsSaDjL77++H7cGX4nFu6g79yVu//yuX51Yxl4++Ny
         DrOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942530; x=1798547330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        b=lY1AXhqEqDypOXqpieB9CIEu+s/tAWQWBSqfU6mxtntlm4TYnahmj9FegA6STa7oIl
         9/NfHnEfP30kJgE0hnWm4O6EbbLd1TTZybObc5Zp1SS9pEjvFguh/DwZJLOpc5ezSgYk
         7hBleKYusDVVopJDAkkycyB3cVReUuRdSR1r3E6Tpb2sqcfe5wJW3Fta/nDVBcw3egxM
         9OKClTO8Xbnf+RYUjX3QxFL9lZzxyc6FhkuOgXndpdFalVB+BmZNTPp9Q2e2POVxfLf/
         xsHUP7gAE5j5Oqw9UAYZMSDhnHpiDGvJ50jrG34LnJ6dsUSjjZn1KPRmJm2vsOiI6v5G
         M2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942530; x=1798547330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        b=xr8pCNJA2gGn1WT5vCDS04pGYKUfT9UPYAcVEIQYV/h8UxC9ognaHPtkeD6icr1DWp
         T5KbBHhrv99AHTsNg/3BMRcJ0EO4VeoSC5bvkx+37QGLKCq1aVoA2wVNwIcHTaq/FWt7
         jfSofrqjydCRHPr4RUwwm7C4q5XqtAAWJVzf2pGJWJaB+dojIgiwGU6drqpltZbq0wdO
         Y5yMXvyFe1UtFQVI6dwG5EnOBtUeGJ0Jkjf/C0fmYrmbx82qh6JhUrLIgNoGSQ3GTrWH
         Wje232n9YZ3F1UaUctdjiuCcMLDSo5tRZTVVHVJO3Kp7YI9rervlewbpGN6l6eL0fqCG
         ggrQ==
X-Forwarded-Encrypted: i=1; AL+hErHjuWz2vT+rgRGZ8yNX5gEAi3wd3DXZYN4Ui7vnpOO9aelacewiSDJRmD7+pka4d5VIRJra1Od/6acqS2EjMmBWDg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHz+k+LFSWby1CCFSy4fDYMerstq/jkjiiPtTayUB3ZVkcXEGhg
	gAiU5w5SF60EtcKGaV6Nl2NfddwwEWc4qpwDj0yNRkIszdH4ehztZm1z7DzCqjck8lK8Lewx0xa
	AzjO9Nj3slcWMq0RwQDB7lDYud/+B43k=
X-Gm-Gg: AZFdTZfrv5spmb3309yoSxjf/9ISXVpTxTOlW9duh4kVjPDXQLKXbDjoL0viJ9yqWjX
	O3znRult5PpTWfNCU1VZXKy1RLy5PTA5bvMsVWEC4aHHAZ8yczV/H5et7wTzhdVu0qVzDBBbEJ8
	PU18O5NHm+7EDYAE1+zaFfADmP726XgTosYeuv7cWJB6FefqrsWkwWSzulARczQWnhPubeSwrWU
	ScS8WIwbSCK4X+gojq5vE/Ww/wkTKGQVlv5lf1b0nAwCkhJ/jKzLpuvmoyRpGSN4+3KJGZA7dl3
	1M7O6rvAr/uxE3Cexeg+qyccz0ZJFtQ9LVU2vCk247qYnv+hwCs0u6DiS7Ilv/KmppmA9btfu3M
	O6H3TKnHdf8ZCz25Sp5BWHIaB07ehsRVUijCPfTNllz3FfJUK0Yen0beKL9Wzn6bfFCV9n8gDH8
	PXdNNoS1YRgbqKYkSr5OgXr5GIIXDs1f2LFV10wD6jMDx45rZO0IR/BiuEBCPGIl/MT/QzfMnW4
	NAtdg4fbA==
X-Received: by 2002:a05:6000:3109:b0:4ee:88d2:a572 with SMTP id
 ffacd0b85a97d-4effbcca68emr3262392f8f.44.1797942529656; Tue, 22 Dec 2026
 04:28:49 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:28:23 +0000
X-Gm-Features: Aa3M54qvASiSZomeF-WzTxhF_FoIEyQ-C47ZtCTwyaoYX5PQNgacccf-QGEoetE
Message-ID: <CA+V-a8vPgoFaVt2++iap7EqeV-PixTNwbTGLxEJKXpz9d716Lw@mail.gmail.com>
Subject: Re: [PATCH 5/7] media: rzg2l-cru: csi-2: Prepare driver for more
 generic G2L-like support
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

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Currently, for RZ/G2L-like CSI-2 IP blocks the driver only supports ones
> that are fully compatible with the one found on the RZ/G2L: it hardcodes
> the D-PHY timing table lookup and writes to the CSIDPHYSKW0 register
> unconditionally, which does not exist in the RZ/G3L SoC for example.
>
> Address both of these limitations in preparation for adding RZ/G3L
> support. While at it fix an erroneous comment around the skew register.
>
> No functional changes intended.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 18 +++++++++++++=
-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 59bd0faea8c4..8f6f5cad0764 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -129,11 +129,14 @@ struct rzg2l_csi2 {
>  struct rzg2l_csi2_info {
>         int (*dphy_enable)(struct rzg2l_csi2 *csi2);
>         int (*dphy_disable)(struct rzg2l_csi2 *csi2);
> +       const struct rzg2l_csi2_timings *timings;
> +       unsigned int num_timings;
>         unsigned int min_width;
>         unsigned int min_height;
>         unsigned int max_width;
>         unsigned int max_height;
>         bool has_system_clk;
> +       bool has_skew_reg;
>  };
>
>  struct rzg2l_csi2_timings {
> @@ -393,14 +396,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>         csi2->hsfreq =3D mbps;
>
>         /* Set DPHY timing parameters */
> -       for (i =3D 0; i < ARRAY_SIZE(rzg2l_csi2_global_timings); ++i) {
> -               dphy_timing =3D &rzg2l_csi2_global_timings[i];
> +       for (i =3D 0; i < csi2->info->num_timings; ++i) {
> +               dphy_timing =3D &csi2->info->timings[i];
>
>                 if (csi2->hsfreq <=3D dphy_timing->max_hsfreq)
>                         break;
>         }
>
> -       if (i >=3D ARRAY_SIZE(rzg2l_csi2_global_timings))
> +       if (i >=3D csi2->info->num_timings)
>                 return -EINVAL;
>
>         /* Set D-PHY timing parameters */
> @@ -413,8 +416,9 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2 *=
csi2)
>         rzg2l_csi2_write(csi2, CSIDPHYTIM0, dphytim0);
>         rzg2l_csi2_write(csi2, CSIDPHYTIM1, dphytim1);
>
> -       /* Enable D-PHY power control 0 */
> -       rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_SKW);
> +       /* Set the default D-PHY skew adjustment. */
> +       if (csi2->info->has_skew_reg)
> +               rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_S=
KW);
>
>         /* Set the EN_BGR bit */
>         rzg2l_csi2_set(csi2, CSIDPHYCTRL0, CSIDPHYCTRL0_EN_BGR);
> @@ -441,11 +445,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzg2l_csi2_info =3D {
>         .dphy_enable =3D rzg2l_csi2_dphy_enable,
>         .dphy_disable =3D rzg2l_csi2_dphy_disable,
> +       .timings =3D rzg2l_csi2_global_timings,
> +       .num_timings =3D ARRAY_SIZE(rzg2l_csi2_global_timings),
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 2800,
>         .max_height =3D 4095,
>         .has_system_clk =3D true,
> +       .has_skew_reg =3D true,
>  };
>
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
> @@ -574,6 +581,7 @@ static const struct rzg2l_csi2_info rzv2h_csi2_info =
=3D {
>         .max_width =3D 4096,
>         .max_height =3D 4096,
>         .has_system_clk =3D false,
> +       .has_skew_reg =3D false,
>  };
>
>  static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)
>
> --
> 2.56.1
>
>
