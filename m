Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258127;
	b=W3A3DRvrt5IPmnotyOU6SqxNZ7hoip9W3WV+VDnet972eE7SWhu4BRKxaUNXCScIIMzZ
	 SyhrzLWBkoCZTETxNDdvmgIMcw0v4DgayBnN/tK6lLmPjYCSM6m0Vihf0xpoYk1VT2MJF
	 2CFaO209tpOwQwKnDuGtfpZK3dhkCnd869vaTy6Gym0SpqcGl/ib4Z+pnDPdfOGtaWTfj
	 DsxXzyRZIvpYmwT2gES43jgua/Z306Besp+wIorjy/LI2V74UvQeNgpOXhcL/wP/OOHP4
	 jmXWLBEKTHHU4Uvhd6k66hxUsqdYPNv+ew1qCE/jRJoh1JO8GouzvblysjWzH3n2obA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=;
	b=OvJNPU6PZNb/N56kHLaEf9u5UKyUFj7nVoqNuQ+5yGcNY+8SrzDhnSSE1+1B7XumJKLK
	 ccMhGqyTxuMngfUs1xoh0afk8RSSiDUjOxU0Tadh0PSgygqeUzixe/tsaS86tOt6zJPXs
	 0k+V/AW8DMCAshRLmFLOl/TU0NMU0Em2pZO5zp0IJNGs0DHgHTG26fTxbEPaLc3ejePJf
	 LeFQCe98PBbCk0z9edB1Q7LGR9YS1G9vPMhbX2BHxwjEmStjtbv2Si5YqeBwUPyFsDyhu
	 05I0yUzTBn+HqS3mry2tYanU/z2XVzCE1QMdmS29JUkuih+62BkNrBoiHTa6o3QTkqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEc49ia7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BBEqNn96;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA56606A327
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 14:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA56606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEc49ia7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BBEqNn96
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk44F963794
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 14:22:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=; b=LEc49ia7QzHS5PsI
	6cUMwKKvltQtPIP+PZFyhgLoGBM3akoLuKSCbL9b4AppFhFNEjZQEUrjOUwAZ2NV
	8FOytaWeoa2RcGgFtEkzgndWgTbcaHRH46Aw74E5KEXs5yYyJq2Ay/lQiRQi1gbA
	WsV1228HNtKxr1HMI0ilwxzm4GAKXcmi+ZGTjIHyqTHrMorlFeKgLjL/olQg+CJH
	QD18ypzhTc44G9iVzwGf8V0YNf9eY2Rk/V3mwGV90gVFfGiqn83y/BrGuQDr8MBI
	0+x1a6vShNywNl6jjDecr9Pm/peegyP2KnSGubV8DxHfRmLC7EuSj0aRQCek9Qyi
	tA5Q8g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjjuf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 14:22:05 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so25914965ad.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 06:22:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258125; cv=none;
        d=google.com; s=arc-20260327;
        b=lOzXj6ne64VSdPz9wR5Q+NzkPoA1shnMUB5APcJowyBg7flx4xctA5O+oVMqC9KH3c
         5ug1Uuo5J0r1vc/tjhUnKQiXtK7YV5dpHbDAQirLMaqXbIcbGKgRCNQ11yted4DrUV9W
         3N3WrpxyYFAWulJcDmXfL0yoUb6KvkBJNiJSYjjfAVEMEUNk+5NqOKNQ65TBvoWcCkdu
         6+IDIWQhPZ2WAJKicK2ur1uovAR+28Z7L3G/VfE5bac5nfONQHrqtaKsGp6we2yDTyOT
         QSfxkuBbGBQJfiEs4I2wGJhvMBuAgK0u4YCaZXwJm0knJwSOCcy0MgZWychovqMlkGtS
         yUSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=;
        fh=MpA4A0J9Re1Auqtw15WcRUVJKKBNDxtyIoYis4NnBlk=;
        b=F3T6lXuqq//GwXcYS0wuy+Nn4F7uhssVJt4dkutcHMBOqXevhRRgn1yvIWM49l5vu+
         L0EEWJTzine+r+wx8TX3SYrkFK5jTDdeZcxXkqUFOPRQ11frfm1eJ/NVYYx7MsxiR6+c
         84Mx30j6ojH+GiO8uDo9T/MDenbDxD93TyXlzu3PQ5vHX2PhDMY2T9jx8yuiLyWWtZ7s
         UsOIE5nr8xNnpObDZIJXF3FzIQMhF/Rprf7rUJUA0hb7QuYFs6/RzITyqi6lT1U9IVSz
         5FmjB1C3NufDkoYT5s1riCg2eqjfCwdjxfZB60eri/BzCtB3yyczRUCapNVHKvnCp68K
         Ke0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258125; x=1797862925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=;
        b=BBEqNn96IxJwD6cRuySut2ixfJ5abaPW6BH0EybVaQVgCJzUKShT5VlcS+pBiNlm7w
         j6uAdSw3wMJZfDvMhCHZXnPnmU++laFPUZf6Y8nEyVin5Kb5A8it9/BO1MpfqTnEya7Q
         OF7O+vAOF2gfU2HwntRroRIqt1t/3kTVsm9acyqgx6DpOYUGMb4BbBIsAxY/BzXN/alB
         vKzp7qm1uY0csIjCytL1RgOvs3sGi8Y5YYFMVTiEef3m9C31R/8DMIfmIBSPEwZZPx+U
         9gywR9WCOWLje0pioto+oF+BDX3JBL8LbqmyZn9tyncMbiG8SyqBnfk6suM+MyUhJ+qU
         Ooig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258125; x=1797862925;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=;
        b=jNfGXFAmyb/odqpOkDJtsAEltN6hAlZjR2PWU9JxUeVTdhLAMQE3sBsZcmtwHRUuof
         CR6jVBfGI+dvuYWxWl1Mt3mB/LLd72sAhEpsRnPncttWNe+ZEeIJO8R9CC6dBQBVhAG1
         gWSqikbtO8CJogtJSLNgLlfz+5fHkGHIuBBgnSyB9Vc1PTI6FJGmiCsrqwv7ILuP7E8S
         ErOvpDVxN2AFJHEe2wZkRJcbwjk6SNlfYCgKWEzWlljhJPw8XuCKXfcUcUhvOgYUnUHz
         +5LXEf696ZuyASLwDfwq53CXUd3szWNiBlrQHly2FiCtP/TRnwgHocLSpj7ZIuR5qvKi
         Iiuw==
X-Forwarded-Encrypted: i=1; AL+hErF94A6bbUZySzzUEf1FD9jXWCWwr8YlG0UlFokgMYuimFetxtMgJNLTpXc9sV4eYt+vWx5XcNhSowI4cgQnQIaabg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8BZpWXkWgPANOTMzY6f3QrzZJcTehT1VIRKsaGH5krlR3PvIW
	7Sx5aL2w1hH3qHdxxCIA5WMmLNwrXuaGKant5hjsJgiYpnH08E1QVEKxw3bnjr6YuQgvGADXcSo
	CrkuJik+WUmpsK/jJneu81a1axUE96sjbURx2DrvrXlF6Sj5+mU4r4c3VeUSwGEZyjo8rMiVwPq
	ZIJRrQQcXTNfld1HjIaZkePaI44Bxk1vx+GvshMjT+GiF+264L2B7rmKKw2CQ=
X-Gm-Gg: AZFdTZeoK5hOSyp9taTj/LJGJVpxoQPyuxk1W2PMwj+vnjAdiIMOeUxtIuw9byylLMb
	8bNmw6naxBJ5HC7Q624bb8l8iHcW+edlFbCB860mWVuCFM5OKbIyIrBtxRBfg3uwoTL+0RwrFCn
	Nc8cIUCsKxSEif1ie39KcyDUez3ONbGw+8dpOvTzaPwdJ//K8YBVh1a17u5nfTKA1jYmex
X-Received: by 2002:a17:903:1a67:b0:2f4:308c:65d3 with SMTP id d9443c01a7336-2f4a92d8bfdmr53154615ad.44.1797258124923;
        Mon, 14 Dec 2026 06:22:04 -0800 (PST)
X-Received: by 2002:a17:903:1a67:b0:2f4:308c:65d3 with SMTP id
 d9443c01a7336-2f4a92d8bfdmr53154325ad.44.1797258124457; Mon, 14 Dec 2026
 06:22:04 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125110049.3640-1-ovidiu.panait.rb@renesas.com>
In-Reply-To: <20261125110049.3640-1-ovidiu.panait.rb@renesas.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:21:53 +0100
X-Gm-Features: Aa3M54p3QaTQW03c0b1ovPoLk_yHvejaZsLTK5FXxo8d9G1YlWeaxBCSw1YwDUs
Message-ID: <CAPx+jO8PRHZpkhg=4WNcoQXi8MYX6AnCQTBep-7b4tWPJ_a4zQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: tmio: Scale the request timeout with size
To: Ovidiu Panait <ovidiu.panait.rb@renesas.com>
Cc: wsa+renesas@sang-engineering.com, ulfh@kernel.org, ai.kyuse.uw@renesas.com,
        horms+renesas@verge.net.au, yoshihiro.shimoda.uh@renesas.com,
        linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfXy4uZiJihH8zE
 4DO+tVFkh1C1Vkn1UWx7XUzsUAEgDMcp9klP1/kVUixWhrE3HpJ3FjBjQA/0Ssb+Ew9f0i5hTfU
 94OY/3s4mqiKPY60tdQVcYCYqmFk9bg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX7WIozWx18ja2
 PN63+QzF3A7krvilSyewTTkMFFba5uNFpNaH9VF4rlDhrh54M55QDwAwqQ35bXvbTTIB3E/ja8y
 wTG7PNmH+Z0PWPoS/k+Jabxj6llTTF7zUwDOMJlQClKEZ3tQtRbXyTCVOf4x2aLG0cQdjMjQkvr
 lunslRvwjIDN3oQljrhZFdngfdw4klOEWQOdHxM7eGqr+T5ugeBM/BZi2G0ybzxaghtMbQRkGsu
 J/SuRCVYeB1jD6xV3dQdXQsjE1D5tINsfPQFtMA7nOY2gwfBqqVWu0yjNVaIIHz8Vx1/i23QhvM
 C3gYSsWZiNvDdq0JSQN0/1wiCVNqQvi/lAGVJdbEtbQX+C1+qRuFRLwWl6lxZ0oZh5c2ZeKSW31
 geHpC1YgsSCdydA4NqXdCCtpiDC/WipD0Vm/8Lzg1WVEvq57h2q9ynvxU0L35lXV9Nwi4Ycxh3Y
 iVD1Uzj00CLwIFPKEHg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1ffb8e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=yC-0_ovQAAAA:8 a=GNnOgb9pS4SYy7RIRl8A:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: D2-uYy3QcTYnxcW1WwuMw47epUBN21cf
X-Proofpoint-GUID: D2-uYy3QcTYnxcW1WwuMw47epUBN21cf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140057

On Wed, Nov 25, 2026 at 12:01=E2=80=AFPM Ovidiu Panait
<ovidiu.panait.rb@renesas.com> wrote:
>
> Currently, the driver aborts every request that has not completed within
> 5 seconds. However, the host accepts requests of almost 4 GiB, so big
> requests can take longer than that.
>
> For example, on RZ/V2N, a 512 MiB write to an SD card, issued with io_uri=
ng
> (and no swiotlb bouncing) takes more than 5 seconds and is aborted:
>
>   renesas_sdhi_internal_dmac 15c10000.mmc: timeout waiting for hardware i=
nterrupt (CMD25)
>
> Also, on RZ/G2L family and RZ/G3S boards, 16 MiB writes to the on-board
> eMMC (Micron G1M15M) may sometimes take up to 6 seconds and are aborted
> too. According to the eMMC CSD values in the datasheet, writing one block
> might take up to 6.4 seconds, so the transfer is within the spec.
>
> This timeout was added in commit 6ff56e0d8e02 ("mmc: tmio_mmc: handle
> missing HW interrupts") to catch lost interrupts and it was raised once
> already, from 2 s to 5 s, in commit 0df9d2eae5e1 ("mmc: tmio: Fix timeout
> value for command request"), but no fixed value can fit all request sizes=
.
>
> To fix this, grow the timeout with the amount of data instead, by 1 ms
> per KiB. That corresponds to a minimum rate of about 1 MiB/s.

The mmc core tries to set data->timeout_ns and data->timeout_clk, can
that be used instead?

What about other commands, like an erase, that doesn't carry data but
still can take a very long time to complete? For those we have
cmd->busy_timeout.

Kind regards
Uffe

>
> Fixes: 2a68ea7896e3 ("mmc: renesas-sdhi: add support for R-Car Gen3 SDHI =
DMAC")
> Signed-off-by: Ovidiu Panait <ovidiu.panait.rb@renesas.com>
> ---
>  drivers/mmc/host/tmio_mmc_core.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/host/tmio_mmc_core.c b/drivers/mmc/host/tmio_mmc=
_core.c
> index d016306956f9..7b373a9d63d9 100644
> --- a/drivers/mmc/host/tmio_mmc_core.c
> +++ b/drivers/mmc/host/tmio_mmc_core.c
> @@ -134,6 +134,16 @@ static int tmio_mmc_next_sg(struct tmio_mmc_host *ho=
st)
>
>  #define CMDREQ_TIMEOUT 5000
>
> +static unsigned long tmio_mmc_req_timeout(struct mmc_request *mrq)
> +{
> +       unsigned int ms =3D CMDREQ_TIMEOUT;
> +
> +       if (mrq->data)
> +               ms +=3D mrq->data->blocks * mrq->data->blksz / SZ_1K;
> +
> +       return msecs_to_jiffies(ms);
> +}
> +
>  static void tmio_mmc_enable_sdio_irq(struct mmc_host *mmc, int enable)
>  {
>         struct tmio_mmc_host *host =3D mmc_priv(mmc);
> @@ -252,7 +262,7 @@ static void tmio_mmc_reset_work(struct work_struct *w=
ork)
>          */
>         if (IS_ERR_OR_NULL(mrq) ||
>             time_is_after_jiffies(host->last_req_ts +
> -                                 msecs_to_jiffies(CMDREQ_TIMEOUT))) {
> +                                 tmio_mmc_req_timeout(mrq))) {
>                 spin_unlock_irqrestore(&host->lock, flags);
>                 return;
>         }
> @@ -827,7 +837,7 @@ static void tmio_process_mrq(struct tmio_mmc_host *ho=
st,
>                 goto fail;
>
>         schedule_delayed_work(&host->delayed_reset_work,
> -                             msecs_to_jiffies(CMDREQ_TIMEOUT));
> +                             tmio_mmc_req_timeout(mrq));
>         return;
>
>  fail:
> --
> 2.34.1
>
