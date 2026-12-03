Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286198;
	b=Q2ATpwfGi4IieYuhUqBCjtdoMiA+500gwvm2WWD0TazPSUp1MyQ6W7Jv5HpheyY+rrKk
	 kgZj1iyj5tTzHUtjaH8aoHn1ZjLQ1xG7oKtijgvdo1CP5h+9fW1dboYv03onZWKFRkEn2
	 QWxut19sWvWqywjNzQknO4PmslLCK2k5EAJrUacGeoT3/YWSdLSYLlFY4Y4Pz9zW5ttr9
	 XS2OI2gOmR4l0DDWrzgelOap6RdcAAv2+aXSXDK6gTL9XIc0jAXBfE6xHzYInhDi7sDnd
	 xRbE67Ho3TAJkiJBWbJdQiYdYiT/VgxR3HFpZW5ep/uQtEO7I60L65HoiwWUM9ZgHFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
	b=yAUDYywfTQC5oJ4ir5+r1ppKLFplBEd+3j6cqFJw8eYprY5Hr8U9PvrnGeOxh+vNLxFv
	 r2fxUu+ls5E0Qr++Lwnhu3DKwK+YzRLehJdrh5Zj5A3jdmnyRwf/fxcqvJg3jIb8vwG5z
	 +Pvxza7+EgN3tcff9PQwm8Rnle9pIUU3mOuBXJPxwlLJS/Kqx55d0fhn/XZajs+AzakIE
	 d8g2nBr2+yiKTiKZShBRSE0BTlB5yk8Jqs0FCGN2KMGz6YUfLHdjIldCj8LmJ6eDX5nOo
	 7TaPoEpDhpoIrFwwZEKsqim6hEk14Y3hM6KAKE754Br2jP8A/kXZYOVuVW1LqyW080A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQldcZBn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5E1606A32F
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 08:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQldcZBn
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c48582654so152882641cf.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 00:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286197; cv=none;
        d=google.com; s=arc-20260327;
        b=Befx2xV1xdLBksVsVIx55YtRG9NGtgGlLWeUqkFLMEB8QcdGOu7mwW3TIF8dBjCAZi
         1m7HT5Jf5SVmKW8Y+BW7IHakM2v7cemb9D2eh9v0RlKBpnZGWQaKNQW/CUF/q3owlV76
         k/uA642yh/0GbGT2rzZFhnWJMg7zrT2hKgkBMaEWTZgQ7VaRnTGXM6ngdDurIqZsVr3w
         0eujAhRwaPWU4Kz4IyBgLClVL8q3r8U0u/36VIyKhdgzinwHzyUCWM1PKliDCLzLcDdF
         eGKoYuJORRGDJLg+DA4lYG3CDjp9ZROxdEvdJwtQEiwQ3wphsVVz4i71UqSHMiVvvwQK
         JKig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        fh=sRC1Iv/x/uzYOGAnBU3b1Fy7gTxcZLL+KlKmTIt3hzE=;
        b=oahjx05XAVFh70Xi5mr8KVLOKziiJ9dLMnFwDjHkc2uSbv8Lm66w40CQ8u0oBS2v3e
         31SJDmdFlsIDLC1n9TS/eDXEAhFTDnMFaLG0/mXRWw5zuDhSJnn+C+PrUHFm6MXvsdnM
         J+E9s+ibNk0KmDZMDFOFQaYMj9hf1OmwSvVnN2Zs/4jQNsbSXej0yBS8l0lSF1RD4c9e
         0CpFydEDB3wmjIb5mVWOa8xLfTRvNiVI6FEI28J6Mp8Qbvvp7/2H/iSt+dV7c9T2Zdhj
         JUUaZD6m0/jhWBzW41hkNtB+/18wkWqabCdrf81hlVaU11mTXjf319W8sxnpW0PkAftn
         EiVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286197; x=1796890997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        b=JQldcZBnfHl5YLwTf/uFU+Bdbc0s2fP+l06zZg6e3nyLwBG3gkeN55VDxuZ6hdXAcp
         y2F7fn0yRjuWN1ebPoSrPmtPLG1MRd+k4KpGNHVb3i3qS3dvd0cR7MlurmAV8AQnUgjq
         fr2Buu7IfnTj/er1hCN1X6rkugquvHayghj9mUB9YLwZKknol9JeSmKyx+o7j5oW4h5O
         UM9SUmm+fChCunSVDlf/0WRbEKHk8djovAnoSXHJwjqby81JClrKANHnHGc4bQPYCGvz
         1Jn/LBS9Q/OvhfbtC+qWYmNxhgohha6pMay/GHV7w2cx/Vmxd/XDsuakoWO+JISBAnlO
         6Gjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286197; x=1796890997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        b=RnpPljnOptnLjSvV2MJfTAuu3ovKjX7OoerWb3GSGGmy3a9llth9aYxYZMp2qqi8wk
         jfWvorsdzggsd5/ItudpqoVgvvo1Ruzg6cwIQqD0Tk6WXoQM3WknsbzVmZgV2Z7SmalU
         THW1gIaj0zQTq8AEV8u3T6sQVWiZlV60cYQuYxhp0a6V1oECmdcrcXcPyJC2Qi4SfGd1
         KGf+f1EgcoIhaRhvFQqckDyfDidNLIoWFmZ50xkgZWrMKnInmy5rEnW9e1TtjbUY7eyr
         uCy3qngik1ZJV9m97y1Axl8bg2XKyqXf344ZgvQI8SzpvjEye0x0put4Vg991Jx4MO3i
         Y1xA==
X-Gm-Message-State: APuU4Z/LVnaSrcpslH9wE/eb0PfUmqCtr0rWWsMy52P7vyh5oaUCr5EG
	6PNzK4tUYG5NwnrBh10DkAoxWWDPNMmWXEpnfMJ/DBSuh8xmI0pQKrKMbCocEim3C8C3NylrcCG
	pP8I0t/sJ43bmS+sgjyBZCv+glnamRzU=
X-Gm-Gg: AZFdTZdB1vSyd1Tgo68shS7Ugpw7JPjna0dJU2BbzefRXnCv9WfSh6cn0nwarVZOjzT
	4bxRiRCEzQ6YULkqdLt/tTL0ztsSBgSnKkz6WZIwpfRxRf0Aee23iDluyScZ6GY8qBwYJPMdMZv
	oKEc/AtAv0fGjolDGXAwUzFgNtR6/LtByBaukPtLhVJgwzk2ys/TGetMzcB/gO96DznnpqCITNi
	cTWfqCHZKacQxHH9XgdRsO0jlhh1qTxW8+JV5JXvj8FfeAZPl8JpkWiL67WthTWI+3Nm0jYHDFi
	LVsnshJHKDWjnufTrQ8Fg+qn/2UGqCHhhsPtKhH1xv3LKzXI2NB3bmfWm+3p44s8+9mFKdkZHub
	UP0VWKmkxrBRmXgi9h6F2g/6UEcieUFjmDz3biktFq7h2BiHPiRFUXzN8/R5eXiBiKwPyIs4=
X-Received: by 2002:a05:622a:60e:b0:53f:8b6e:5380 with SMTP id
 d75a77b69052e-55d76b25d99mr810480121cf.62.1796286197257; Thu, 03 Dec 2026
 00:23:17 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
In-Reply-To: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 3 Dec 2026 08:23:06 +0000
X-Gm-Features: Aa3M54o2V63SEMnKiMdtXLAldsbk27qIMJik_c7irJ4R_FFqC3ycMlFUvh0fiEY
Message-ID: <CADT+UeCvnDtDdDjv6_PVDGVkgfByhLTgFRDAKa7OOD89M1TyUA@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Enable RZ/G3L SDHI
To: Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
	Geert Uytterhoeven <geert@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi All,

On Tue, Nov 24, 2026 at 4:57=E2=80=AFPM Biju Das <biju.das.au@gmail.com> wr=
ote:
>
> This patch series enable eMMC on SDHI0 and SDHI1 on SDHI2
>
> This patch series is depend upon [1]
> [1] https://lore.kernel.org/all/20261104-usb_rzg3l-v8-0-ab109c4bd108@bp.r=
enesas.com/
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> Changes in v3:
> - Fixed syntax error in sdhi1 #else branch.
> - Added generic node name vqmmc-sd0-pvdd for GPIO regulator.
> - Retained the tag as the change is trivial.
> - Link to v2: https://lore.kernel.org/r/20261123-sdhi_rzg3l-v2-0-bad3a635=
8849@bp.renesas.com
>
> Changes in v2:
> - Disabled sdhi1 when RZ_BOOT_MODE3 is 0, so its pinctrl and regulators
>   are not left enabled.
> - Fixed the typo RZG2L_PORT_PINMUX -> RZG3L_PORT_PINMUX.
> - Added a comment about the SD power signal.
> - Collected tags.
> - Link to v1: https://lore.kernel.org/r/20261112-sdhi_rzg3l-v1-0-ca30b209=
615d@bp.renesas.com
>
> ---
> Biju Das (3):
>       arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L SoC and S=
DHI1 pincontrol on SMARC EVK
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on SDHI0
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2
>
>  arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  73 ++++++-
>  arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 104 ++++++++++
>  arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   | 231 +++++++++++++++=
++++++
>  3 files changed, 407 insertions(+), 1 deletion(-)
> ---
> base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> change-id: 20261112-sdhi_rzg3l-e0c7dbf7cfdd
>
> Best regards,
> --
> Biju Das <biju.das.jz@bp.renesas.com>
>

Gentle ping.

Cheers,
Biju
