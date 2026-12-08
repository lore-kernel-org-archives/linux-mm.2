Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53C97606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljouuVEP
Received: by kanga.kvack.org (Postfix)
	id 0FF0C6B00EF; Tue,  8 Dec 2026 03:26:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 089F56B05B0; Tue,  8 Dec 2026 03:26:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBA076B05B1; Tue,  8 Dec 2026 03:26:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C6AE26B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:26:05 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 50BC8140AC1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:26:05 +0000 (UTC)
X-FDA: 85520133090.05.267E02A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 5203214000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:26:03 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ljouuVEP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796718363;
	b=OB6vDxxeoYBZcbo3mPTT3ucSn+LfCfHeCV2ur1Jar3aM1MEsBFTuBZ2ZOHJ3U1Q6gb6tbm
	NqinsfliD71XmAHS6igUs1ce+ym5OfmoPWaxq0Lp6O1ow2TqkarBklwrkail07S7DTvR9S
	OeHwgkFAx6nlhQvyZqpzZk7qBObCaEs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796718363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GkB1nVMN3RCYfXUobRG7ZaXDVgYd7Qs9SeN5jrYo6V8=;
	b=RjLnQRYd3GmHjLQ8uLEhmuP8Vw/wuzDFsU0kpmvQSTiAaPBKrNjxYPppCB26YVrwYy7CSt
	u8ALYdG47bCreFi04WOtnOWCNrGA0NdnUB/epUB+iwXYxzIRZUC5IySSF/JK0vIMvl+2LN
	/mFP19VcTD7O5Thgm3l2TL+Xtm3hgUw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ljouuVEP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D11945057
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:26:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526231F00A15
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718362;
	bh=GkB1nVMN3RCYfXUobRG7ZaXDVgYd7Qs9SeN5jrYo6V8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ljouuVEPl4G+1Bj0yx/n6YNfU7DT6X0UdcnurXcTeVNMDzaYbc2UzhatZsvorjA9F
	 1Zcodp0FRcuY62iUklstg0dLAEpF7oKMF0W/m8B9I3RvVWZmw2tBaQPPk1qefOQrqX
	 5YuIkg1FqWFXtxEqmTN+iEvY1owO69tLpiXG6WfWnpuEC5PMKHQ6M0yUaGuV49eGLJ
	 4POiRwitmCACCEQpnlWIfwRrGyUbHAPKK/irAyBYfh5ToWLEqcykaGWOaos95hGj6U
	 wkwd26RYMPLWE0Ed7zKTas7aBdEDCosTX62m7zOcC57YnOnPv21IMVYH44dqK9uFQQ
	 5RN45S13TS4MQ==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9495d543b91so271765885a.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 00:26:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQpqryxHacI36CV5+md7tvJMJu2TXWeutfXdMXlCACSm68abx5wlJit4urIiPDZbdGIWY+3Nj+XQ==@kvack.org
X-Gm-Message-State: APuU4Z+TUV/S0E/O5cxqnLZAJLS003Rbjdu8/Q0lHuklb/Mvh8UKlGbb
	ZsQV6jTS0P+KLI8VH+UdkyLsimVn9ayUGYRN4NlIxIY/URhg3dk2MydTpad6zsGcHh7FjLQzSqN
	vYwOudnMsJjWE3xo3dMAU1EGMdj/OMr8=
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id
 af79cd13be357-94a82ddc571mr2024114785a.61.1796718361597; Tue, 08 Dec 2026
 00:26:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202084826.2131931-1-youngjun.park@lge.com> <20261202084826.2131931-2-youngjun.park@lge.com>
In-Reply-To: <20261202084826.2131931-2-youngjun.park@lge.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 16:25:48 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
X-Gm-Features: Aa3M54r7ZQr92rVLZNhCk7QwGhEeGPEIE_P1U1W2K4n6wJzDCAasLpXcMdliUm8
Message-ID: <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap priority
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5203214000C
X-Stat-Signature: x1awwfxw5q65hw79m47ta4g5kuq3we37
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796718363-422660
X-HE-Meta: U2FsdGVkX19A97sCCi3v4FGFztXhXOLKvp1kEqbofZDu973Hg68kWTv0ewmxqP7UypDUh96a/7tucwdJaDw43ppeDZJABfcP+MMk0srbi+WtZi4AE/XTMqUK6Fc+k9i7xi/aUF3o/KdpUr4CEowbdNfmQ7VyUMSIO/gACgFRSigd62OR0Sb3MuuDbH6fN+ETsBaIBL8lzcMiREBR9h34lXtGFH1isGuftQ54oC328GAHawU9UauXrQzbxTzkW7asVS5zqsk9V1ADIeQ18id2jRUMDbUV6VNu81rWb4jwzcCquQvXJmaK5npeJDkl9zCg2YwoSls5I1TqhjhMalXJ5RDMt5NcjCMl4vaSaruBe0oCJb5GgShIIezU5HRUtK36Wy2H0/Lg6wZGl4l6kyoABxT8fcL5O4DDAV5wDaK0W2WOPsUgW94VIC+B0kf0YuZZPBGemCsDarcFLKekmVUB4opIqGbz5bgGrDnLW46LEek84n/KvApMd/6vqGFfzlZHTM4Ypv9E6CqoX0quB0nm0ABRcjRh+9QT85kAOSzLe8U+66/TftoTAVZBENLAEgls90cXv/2Lz4Sy7quvzaptKZZ1DBE1WAujYTqY2SdOid8PPguvG8Jn7J5+4qO2vmnY5AOHfKrzzNwPds1xKG1XZvTgmJQCj7dPIzg9S9U2/s1N6rmtxDHZR2LGBT/voBi88kslM1bsHRoAfLfsIublR74KShHlCOvfvCYX3wV/e642FDU6bxcF4qdsZKHETpC2UII+ZBCXZ42csZrOmSxEVE8s3PEamZSSj8uabBW685MUbH20/v/Acdmkp5tg7zY8rrrMOd4tXq53dLxV/boc0T4cE2slORMhkII49iVRLu10VjWYDfNbc8ZrXWsNm3a9vqbFKsdlGUXkY0QrB1ePj0mPd/wI4ej9yV3tAhOoYUauCpBCrwapzuqOk6jRLE0AJvqEKPHDB/92oVwPcZP
 yEn+vTgd
 +6Igm/PX4k9Q8wxPs95U+s/shgqanIFetQm1f8Jup8mOwMdJu9OwJRxxm+miu66FCP1dyyoLzwfh+OJ2+0t6PyKr6LeSla0GXzqoTRx13l9j2unmAbuS5KNvbHh9p6LiAnFo+nDB7aBJJSB3R3JLx/MnjDzoeXuHiAYOzx5NH4pX1Ho3OOs5y77JAD20qtr47XcuQboUGlX0D8GqqLCQj0Ni+rvi/OjEIWaSG2ff1ZSVW1VznSN51vSFUlQSpGJanBRqfRGX1slGGj/y2i9Lc4gx6rvYVtaJTUdvcG1dx3gmdQL/RdZPBTdR0qTSFBGotj5629hnAm723kofw8QJcEAWArr5W0B9W9La853wuoLYMzsGpaYYCwfnJZMD3ObJ81y90A6pQpaaECJyY94dZVYdnPF/JH5XarLmNjmVb2swf/u7OeONJvPeaAAfhW620Z7Uc9HDfa2QE0k/n57poalsEDMfMIkoanH8cYMFd++vn69pY17DbwQ2Qyd6Iwn7xYUhpFXeeb8zZ9edcJPexvm4Z+EMljUPuzU8EgKY4s3WF4hE9SicVDNiz+gB7FAmjUXzuPkvP/OwbdpCgNBJImgLtraur+/5WikRbp0nnBCb4i9vVhsrWGQ4cSZjtzOBiwCo0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:48=E2=80=AFPM Youngjun Park <youngjun.park@lge.com=
> wrote:
>
> Per-cgroup swap device selection needs a notion of swap tier. Devices of
> one priority are used round-robin and different priorities are strictly
> ordered, so a priority already works as a tier. Add swap_tier() and
> SWAP_TIER_MAX (no limit) to say so in code, instead of adding a separate
> tier structure.
>
> No functional change.
>
> Suggested-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Youngjun Park <youngjun.park@lge.com>
> ---
>  mm/swapfile.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa8220862..95928d9f85da 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1427,6 +1427,18 @@ static bool get_swap_device_info(struct swap_info_=
struct *si)
>         return true;
>  }
>
> +/*
> + * A swap tier is a swap priority: devices of the same priority are used
> + * round-robin and different priorities are strictly ordered.
> + * SWAP_TIER_MAX means no tier limit.
> + */
> +#define SWAP_TIER_MAX  SHRT_MAX
> +
> +static inline short swap_tier(struct swap_info_struct *si)
> +{
> +       return si->prio;
> +}

Hi Youngjun,

I'm having a hard time understanding why a priority is a tier and
a tier is a priority. Treating the two as interchangeable seems
rather counterintuitive to me.

Would it be possible to drop the tier abstraction entirely from
the code for now? We could simply have something like:

static inline short memcg_max_swap_prio(struct mem_cgroup *memcg)
{
...
}

static inline short folio_max_swap_prio(struct folio *folio)
{
struct mem_cgroup *memcg =3D folio_memcg(folio);

return memcg_max_swap_prio(memcg);
}

This would make the code more intuitive. We can always introduce
a proper tier abstraction later when there is a concrete need for
one.

Thanks,
Barry

