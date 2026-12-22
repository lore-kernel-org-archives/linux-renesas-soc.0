Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942996;
	b=4wvVseUTxfxPflKWKea4wn75sevERcQXiuYaL2Vgn2+AuRH+OUSOIn5Y81zLlebBz2dQ
	 zLCPeNIUU5QiNrml4dNOEsg6HLpvzJYoNIgCxu06V5xZGSyoNWZh5naYeb857Tb3RKNJK
	 dNiEG7nS2Di7PxzsJuKVP1I0zCLGp4II4c5KTO3uJ5qk4dpcOUhSFmG4mzNbamQOil3+d
	 CMlNZzq6A+GQWytoHeAh7/F3MOcwpcaWgEbIYpz9xQHtHu7UnSdEsCBg7DO654JEjeLRk
	 Ud0FYMLqlAG9cgM8gJ3iCp3fWACqJCcpTp8BUXCjOXHIOWQhRwIRNgnLv4DCdBpjMzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
	b=5GP1Gqkd1j83YBiqLL4MqMIt97JCDpYdIo92MPlP1PCId0pVkSYfD/2/6oTwHiKuuqZv
	 iPm4yU2b0tYwrSQ0Xc7C43N9Xs/YYkhIMqhHdrg2ZyFeXPLk5CpRM/GGtuqjzXUETaj1i
	 oIAtSyl0vzqWajNc9pObcbFUkkCPGmIGI1IKouS/ZOwu1oX16Wt0aojP0BIzhQXGUq2mv
	 ELujXwKDV/JXO0+QB8wVoOA4eVY42Bf+cjO6sgCASQYfysESaN+kAjY5wm/OoOVh9Mq5u
	 z/4ZvOOZwbJcaY/aBIC+m+t29DOz/6Tdfs2GmLrHj/BF0Urvi4d9Ly7VihGotHYIedg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBHTaCb9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DB8606A336
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36DB8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBHTaCb9
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso352362f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 04:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942994; cv=none;
        d=google.com; s=arc-20260327;
        b=LaIaGSmLyoyJNVSXLxJitKpQwBX851FBEyG5DxQkOTdJ6SA9mMvc0Z1gEcAuVmRhdP
         V66fCWEPoQ0vU2vh1hFAcSGXvQzMQ68RSXKTARRmZ2NhBUTWuIhv/PWul0QFE1LZTda/
         FafYFdcLAA20jYFP/qR7Fk7KkUqVf4RGC3zPdPvPNvf3GzzFVYpf8SWM3BRjqYkMyCAH
         0TsLszvWRo34XhG1g5lvLCf4MlIxon19HPZvt5KiqDpD6YFhx9htUfj6l7xUJwOxqObV
         iBtaDn0GwcwRJ52+tGfH0ts5oV5BbwL36L2Y9mOX4X9JAWUn3WErKwLsqQtjYaE7s6ua
         LQ6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        fh=3vIXQg1+swkkzQvEV3LYC3Sts4o3BKWdtuoWZ73WWO4=;
        b=AuK4nn6Iyxp94anZg9rQE98agowddLyC640fUZs7UFQxLYsuNHKflyxH1xP7UMSQ6y
         ONhHtyFH4mQEMRVGwa8K1ABtrRsXzVYyahd0VrPycptgrmMdCa4Yo7uKYqT6JnHKRebU
         Q6iP3PvEYSHKCaubFtkfDglyx4wuHz7z5Uhc4gZhEXLR6uqm6wREE/EpamthyZBbYHfe
         6VU6WStFhj6+fnK3y+BPA02Q/ut+vkfyfsar0oss4I/7srjDMXFFeygIYK2jiBpiKbdm
         0kvclpyv1Jp/MGRODMgKWfjEtQ8JIVr19G8f/jKFkvFjCMY6lYYlY9nm2BbcWLyO+ftY
         aDvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942994; x=1798547794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        b=GBHTaCb99COT/VkR37L2Fl3WPB2NY5tZRIX6WFF1wlhL0OTGZnCuF7GwWjmifZWuZa
         OKWqtUyF1EU23Ce9JeWGg7PJDbpF/DWlAkss/ybkaxxRRrm4qK3PYKN48qdRvanhLo8Y
         saweclkNrAeLYa4e82cZRe5xwwusYqwSFy7OuMunsT2wZmvrNgQ8wu6uLEYnhShNiOQU
         RgP379hWFjIOZVVXB2v73/Mc6l0AwPG0ozXF+yQMz3b7iFwPPZQIfndPfGicC3YMEuzG
         +Owi3D/4CzD87rDDhNVDLJ8JdDOPL+fptERFFrlMYGLBx7wPBcvdZava4scNCeAk8veZ
         EUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942994; x=1798547794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        b=QA3sDKB2c5jPEwyECPuzuAx/bTBYFf52RJKMWOHyAQAJR8nvkbyzqjz/HSlUu04p+R
         inSjk2HbelLKIDNaakaCdkgMbEiaODpe8yQ1WRQwUqd4lJyxbYeWg+eJe0TIjS5mgQQW
         8Xt1IU0t7TGmvUxo4bidqI2X3DcXk/vz8oydgrHAWK8m9pZyjIHh8GXhjFyazIzaX5Rd
         ee1Aclryyrxl9akwvnd33h0hB3hO6jcwexGLM0pFuAyrad+nztOB7DmNRbLHTZE5PCAs
         gK1PuADjzE4Nnh65hVRXt+ux23mEJw57W64hzQNtYI5HKIvWf0dJWM4eXodW8jLWMEJD
         mIlw==
X-Forwarded-Encrypted: i=1; AL+hErF1Lc6EavE7jd9RxWgrmmcPMKhV6z+dYLX4rTqegrzbQJj8bxDoASTBpRpE9aHokuQ1xCuVsXjNhpQDgdvze6plHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfdTYDn2niyy/WrM/TsYWO/8cPVcqBm0rs0EWTAPxNrIirfWKZ
	Srkw7B42TpD+DHrAfCeQyHJ6qymwi6f9aPGUo49A7ovOyP9VaIkqtcQDF2usH5ua9gWn+KchyYJ
	Qj14hdPeByLdjmsDyNPBr5GiZB5z3YkM=
X-Gm-Gg: AZFdTZdbbc1M8DG5nVxGBK+qoIKGLzSzJRgfqyCMjrGt8xkXkzWUrf44NFXsYXHBdhf
	gnThqohmKp6NRv9nlfMokJxKqNNuixMkKMibWQ0V9MMEJoqbYH9HMVKi4v1lh5YtOq0okLHT/mF
	xGdu0EZInsGr2Z0dqI9CK7SaVPQSfUAU9kK2nleZVYXbhz+CW+s52juRCEkTA/tSlcVYx1QXti/
	bnLEIn7kzIQ5F8h3aiiWdlqvnV4bN3qdAeyM0aang1DLtyLonXFsQwuy+Q9+9+3F29G2sTM9pnt
	xKcrEuJNwFk8a04dA45JKq/rR8A99hi/eTDPrPY/nm1pYofy4pHAKTA/o5MvwIvTMMeTApfZvqj
	zX2rcJfoeSZF/VavngUTmoqSKL7OwbKRU2gHWmhS5iSkYDxpEeUSvUpVeKURucDglozo9c7ktc/
	JqnMkbNPHNYCD5qvp+sWxOcER79DMgblGQkWkEe9UWNu0rdFVhyLKqUYIJrZBi2NX33xGEWxRX0
	5rdz+ZOjA==
X-Received: by 2002:adf:ef8a:0:b0:4ef:3c12:8837 with SMTP id
 ffacd0b85a97d-4f00e1d8e68mr2628134f8f.49.1797942994555; Tue, 22 Dec 2026
 04:36:34 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:36:08 +0000
X-Gm-Features: Aa3M54onF_y_EIO2RBRHjuAhJdcp4EhE7ALKl8Sn2My2GR15yEHtSzsOdtARc3o
Message-ID: <CA+V-a8tNF+Ezem_KTh6W2OxD3EJCWvm09Xmry1ZANuBksm-vWA@mail.gmail.com>
Subject: Re: [PATCH 6/7] media: rzg2l-cru: csi-2: Add RZ/G3L support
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
> Add support for the RZ/G3L SoC to the CSI-2 driver. The CSI-2 IP block
> on the RZ/G3L is similar to the one found in RZ/G2L platforms but
> differs in the CSI-2 D-PHY timing values, maximum picture width and
> height supported and does not have the CSIDPHYSKW0 register.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 92 ++++++++++++++++=
++++++
>  1 file changed, 92 insertions(+)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 8f6f5cad0764..5fee793607bc 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -248,6 +248,81 @@ static const struct rzg2l_csi2_timings rzg2l_csi2_gl=
obal_timings[] =3D {
>         },
>  };
>
> +static const struct rzg2l_csi2_timings rzg3l_csi2_global_timings[] =3D {
> +       {
> +               .max_hsfreq =3D 100,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 20,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 19,
> +       },
> +       {
> +               .max_hsfreq =3D 130,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 17,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 17,
> +       },
> +       {
> +               .max_hsfreq =3D 200,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 16,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 15,
> +       },
> +       {
> +               .max_hsfreq =3D 300,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 15,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 13,
> +       },
> +       {
> +               .max_hsfreq =3D 400,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 14,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 12,
> +       },
> +       {
> +               .max_hsfreq =3D 700,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 12,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 11,
> +       },
> +       {
> +               .max_hsfreq =3D 1000,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 11,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 10,
> +       },
> +       {
> +               .max_hsfreq =3D 1500,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 9,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 9,
> +       },
> +};
> +
>  struct rzg2l_csi2_format {
>         u32 code;
>         unsigned int bpp;
> @@ -455,6 +530,19 @@ static const struct rzg2l_csi2_info rzg2l_csi2_info =
=3D {
>         .has_skew_reg =3D true,
>  };
>
> +static const struct rzg2l_csi2_info rzg3l_csi2_info =3D {
> +       .dphy_enable =3D rzg2l_csi2_dphy_enable,
> +       .dphy_disable =3D rzg2l_csi2_dphy_disable,
> +       .timings =3D rzg3l_csi2_global_timings,
> +       .num_timings =3D ARRAY_SIZE(rzg3l_csi2_global_timings),
> +       .min_width =3D 320,
> +       .min_height =3D 240,
> +       .max_width =3D 4096,
> +       .max_height =3D 4096,
> +       .has_system_clk =3D true,
> +       .has_skew_reg =3D false,
> +};
> +
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
>  {
>         struct rzg2l_csi2 *csi2 =3D sd_to_csi2(sd);
> @@ -1067,6 +1155,10 @@ static const struct dev_pm_ops rzg2l_csi2_pm_ops =
=3D {
>  };
>
>  static const struct of_device_id rzg2l_csi2_of_table[] =3D {
> +       {
> +               .compatible =3D "renesas,r9a08g046-csi2",
> +               .data =3D &rzg3l_csi2_info,
> +       },
>         {
>                 .compatible =3D "renesas,r9a09g057-csi2",
>                 .data =3D &rzv2h_csi2_info,
>
> --
> 2.56.1
>
>
