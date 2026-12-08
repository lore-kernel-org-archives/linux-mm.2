Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08A06606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dhg9COdN
Received: by kanga.kvack.org (Postfix)
	id 1DF7F6B00EF; Tue,  8 Dec 2026 05:05:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 191736B05B7; Tue,  8 Dec 2026 05:05:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07F436B05B8; Tue,  8 Dec 2026 05:05:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D1BF46B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:04:59 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 65D8A1A05F7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:04:59 +0000 (UTC)
X-FDA: 85520382318.19.90333B9
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	by imf10.hostedemail.com (Postfix) with ESMTP id 703E1C001D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:04:57 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Dhg9COdN;
	spf=pass (imf10.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796724297;
	b=vkTUSmDdTIZiENGWRPnV6j9g8sff7tCyLW+pvQdZLT471H7k3BNny/1QrN384sKeJgFS2t
	EF12WjFk+VaPo2tVb8CfZZNy45/8prF7bWJxvcwWOMC8K7ucKFLOI0dG84xwQl2jQlDTA0
	XuGIxUeGuecVYye3zs+Y0RN6dFh83fc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796724297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eqdrAvppcjRAYOByfzdWROrKDA36oidk46VgqLobbc4=;
	b=Zg9LraMAexzhX5j+E1a3wKqcdw71H+0TqRqF3KjJ1nWoUe/YWVBMCXxKcqUTMj2S/1BsOu
	eKju3eYihDia26bhYLeIsereOoglJg5VvQoJha2FAxKIrDj2QaOTdetLSdPaJjNrxujsiq
	9zeETTC4FE7+cgjWW4VzElyalGKQoLs=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Dhg9COdN;
	spf=pass (imf10.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so34650091fa.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 02:04:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724296; cv=none;
        d=google.com; s=arc-20260327;
        b=b2LBlB+9Ha6auNXYmLGV6aOSulL/vuLL5/Yxry5vQBn0pbtyFLKipSrWCv+TSYXLmf
         2dIARy/4lsf5Cx6E4G066mXIq6x4QNY9WhXAu4EyFFO0wXyg6qov55MKStFvp/jtNgrW
         sVCGPRuIhV9/SvRRNo8glNbZBd1BwZG9ePDOluip3MDXI7gh5DjRzkUEJnEqxmvDiSqv
         pDDTK2mTf15FTx63pZGsbc5c8IaPAcVWUkyA1cpmJEtOfzYIcJ+mhECsn0wu4UWyiXb/
         hEedofpzYEXPvcOk21Vu4fHAydiEXNmt6CQOwC7FKdgtF+U4o6ZbZVlRyNeXhhYcHxVy
         gyeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eqdrAvppcjRAYOByfzdWROrKDA36oidk46VgqLobbc4=;
        fh=+LXFy4Yj7o3AM+4sxUUgnFrqyLuK3iGP/43elzzXkbo=;
        b=cSjbCypgs+WrW3pkWzp+rEmD8jyViFMOkyXaZWBdHlCfXDWJZi+Eyii/eYwDu2sqN8
         TPV0v4ng4WZz+kb15ITStARUJa02ZBpoD9DTsQp6VCqO+IZ4ZoMGKVVc65D1sKxKqh1R
         MlPjFtpUHLrPV1+bIZW7A7MKFWoKMij5v+wY37z5dKicIgUH819RAc7nFYawGy7ADFVC
         z+Bcha/Ho9SB7qC7A6yepMFH7ru376t7UMWSdDZizYLFfD+c6g+v0siezSk3GxArKcw3
         sneUG1o0K9ndMZfSvOILSwO9RVhSyxMdhsi6MRCyGC7TjqjVP6n2r7z9xj1NA1VOKA4E
         0yCA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724296; x=1797329096; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eqdrAvppcjRAYOByfzdWROrKDA36oidk46VgqLobbc4=;
        b=Dhg9COdNTuzixfemWgOzz/lsOgG6y/KD0d/GjNfgva9oAptv42ByOOw87UVP9IrYJq
         SZrh5pRfxMjkdD2W0Qw6Ep+s3ohArvk3ORKyBaotFaMoqBONOc6dtyactpu83r60fd9s
         HByRjgBPfk6378S6HN3F7dFKqymsJOUSpppLdu4t6iC6PYGJp7mhjTjwbSql2NVDAZac
         4sfs2GkzuGpaCNzXq52DI3V9wtNmeBeOhFLg2xcPeuUAQ3DR6BXCoYs4u3Dbnwh9QpiF
         hio+drC8v0GGUUQ2lyH185ITaJeUZ34XWaFYx+Y2OJIogE/9zTjFby4EDHJoG4xtPV2D
         C9YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724296; x=1797329096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqdrAvppcjRAYOByfzdWROrKDA36oidk46VgqLobbc4=;
        b=WOdwr31sbGv3pJhLmN0KHG+anlRSpMxWiOFvw4CYEQPp29wYkGzI6r6vDxN4jYSdrO
         sHQVmAv74mawI8j2MQADquE3Lq5MlVWuSXxFs4Vzw1WFIkmknE7qVBZpV3ll9gFv1gdu
         EiNgMpgZzsTmHeX1/4i7PBrj3mr94SEqAjIooR4viGtlW2gpsAaukCb1e1+fewj6LoBY
         UFO1nbMGveXZVZE0PcpIV+uA7lyn+/y5Beihbs4pzEJKeDRGURT7a1qDEepKOJx9HbQv
         /XX8L/EYZ8U7JxTYvZC2+9DDtlVPP4V7bFBYlQlZu3A4XImBkVwwq33vXfllfMe227mU
         VD+A==
X-Forwarded-Encrypted: i=1; AL+hErFiActqfGYNEoNbayqIbzbcao8T1B0xByDygaanEa0HBkXnpboJX6EKNjLj33Btwb/piI4YAgmklw==@kvack.org
X-Gm-Message-State: AB4q+uGALReamiLmKgSRz/K/anUngfdlqg1j3uBuDiQYnIrTtu4+nY7a
	G7RDYHL1176DL9KNweZdUSBOzbwb7Se52RFJEGdM/qiBWGOwmGQa+xKooLRdW2yYVHzxusqwDrI
	lbeh53QNgdow63DwYLdvCKBm0ohirw2w=
X-Gm-Gg: AZFdTZf1TZu7K7MzR3y49wMLmBn7ZtEHmm4CfR2j26RViOBML2AYhq06JXKjlLaLwsj
	3uloFE7MBpiHSGNX6s9Bqzl9ygiALg7l/tluzzR7MJWnZ196DMncWS6Bqkvo98+NiGLsHlTPjn4
	rTlj0iAzgRB1fVQeuC8UEvILtf0vRtl+APwWcJzsKv7FsVWihFyfyFRrbitK1LD/LdcLTrEPewJ
	ci5LEiGoI0DhwhSnFKK89kk/9CLx2feAg2UtVjfeNtbAvJTkmuCeJcU3UfvB+UyRfDY8NfRwxUO
	3/9bszQE8o63sIX92gKzQd6eRKPYKDyDO/fGrYfYnt5VsE6VEvbnAfymBkIfIjao4PfiwMLOYPi
	GcmTJJ98Pt0Cd9lfEQ+7IMYhP7JA3p/yOeyfuYIOcytcNL+QLMwvb/e/arZ1UbaR1XzxPzSYN7w
	voshnTbRXPiFhjkpYqqMU11YvWftNp9sMV91568JW28o/RlS/6XR9RfIA=
X-Received: by 2002:a05:6512:a96:b0:5c3:a60f:3632 with SMTP id
 2adb3069b0e04-5c3a60f383amr878731e87.51.1796724295335; Tue, 08 Dec 2026
 02:04:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev>
In-Reply-To: <20261207210723.703678-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:04:43 +0700
X-Gm-Features: Aa3M54qKTQdPsBveqxLzmlY-cBT0Jl_Ve7H1bPhLINDH1AwLUn4fZOqrBCoY9BY
Message-ID: <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 703E1C001D
X-Rspam-User:
X-Stat-Signature: e1hq5e33gut37ccaqo3mkaopc6eczjjp
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796724297-421814
X-HE-Meta: U2FsdGVkX1/JE1h2NZyvst+J2AmLRGBn+V5JCuBfcnXQIc+CIVsnktOn1v6XWhxo55xHThQUZZW64kmCBzSavDUIlwOdVXXr6hE7ab1nbtPJ23Ds6CMo0LfcDwYaGGCEg1Afdoe9ZvT1VuxYTCx1GbYPIdLV8AqfoC7BQVlg31B/5isTk+qAaCgmhhUs9FomGSc5dRj7pu7LdrP4wuHt7RFMMH6uuLsqJ8pDDOn+e2hPd9UCI59geQhcq/Jci0q/F7xEeiMMc4VB9DgftXHedY5tsM0C0m0++6vjNxOYJP7YKkKFIeJ4Sy9LZhcSKhpbrwGxsZQMEndkR4DzdYR5lrXfDnFLwfpkjGoH1T8VOIhHPOhc44VXeL0O2G78pYcu8/P7uUQYdrh4aHcLQEqqQ/VpD6RcSybn5hpfyZcPBKnngDzirTPg7FBk/TNc6a4FjSyh32tfyxb0mjO4ZvOwjK0k8rnsuv00xi8nXN1DWIDhgxdqjLbcYO1egzJeH6J+Eqad+c1Xn++0fF18jwmfgV+hGwXfl+O0ulz0V/IbLvTHCZDVdBpY7bcSRiyDtmo5nboIxoHs8FU0flt0Mql3OJQE7pRGJIlx71SgXlfaMGqQCSsON4iNq8gHuD//75tWSwFaSE60s6Ym+3wsBZtnjN2zvH4SMqPOKfu6Qwgd00bUnf+fYs21M0ATgE7ZKYyLSbAiXidDn2hhUDen+H9syG7vX7BzGlmUg+ALK87tgmSERVBgrnFzW0fDDN7iAzVasKvyv/8AqAl7WTU3tIIczFrCBBVrjqeNMAlAXbMy0jtF6XZVPl1Edr84qydIF1DAueBK35kXI7g2r43FFhzdYAMkOaLQSDi9yBWT2iNxoukINRW+qdwAX9z0uBeanQB4iG5dj2HUS3JpEhv3wR77Hp2yTSncw/gCNDEiLKgcmjlkndM9NcC+bxrWa9NJnvxKKjXx2u6y90wLbl/AJWI
 7lL+io/8
 e7u0L6MfG/07UThe5Qs+X1pbuiiqXDKO5PuR5KxRCxWIgTW3b3mEvcDpISd5OmikK3jIJeNSd824IcvA1NWDNmZXf3V9KDpcRbgbughpGRUOJluIu4ACQT6vALFknUDmKdhA0XpIrPGiK8F+bs0372OFrKIbDcbtoZ/gSSeOrDtA6PS2mjB5KKc472i0kv5VSBSVTGI1Br6ipzAqnWOnzGjWMvzXaSGeWOguUhmCsPU0Tc0K4TCQbu3nNMJYiP68bZRgFGL5PnnRXOCBk4o4XrnYixBbmjZJbcaXhRE0J2RcTwmNA4o9426Hl3grPozz0NGKVT2ByHxKmrQ4H0xpmN0H9SC8vC8fiCtAx04vMewvs/uzYCFsgQeBw+gXLBWfGkay5WUQyTqZ5thyzTQlHUe/MeGMJ6mRRyQhGEmR6E+fcjxmx05e6XYQpzzGZ3ew6uBMxvFjRNaGKMH1+aM+tTS30acSlxVozGnSuxyFSE7uk6vjsX6vbuWe5Bbm/fwxMLuKfkT9f5tM0+JKigzM99v5CF1rqHgPTeMfMVPgku8ld/UAIqnfBsejiBevxI9vgNow0jgFQmbQbFnP3I5uQ1LhWYFJJ/9oTTljLFGHPw2dfOXJF/CyZlGQzZOyY982+I32LSDZYmvGKjH2UbryUoAoCkIwbRImSA7Ox/rlL4T38LmM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 4:07=E2=80=AFAM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all 512 of its slots are free, and the
> zswap xarray needs a node for every 64-slot range with an entry.
> Preferring free clusters spreads long-lived entries across the device,
> so the metadata grows with the device size rather than with the amount
> of swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap tables
> alone.
>
> Let's treat zswap like a synchronous device and fill nonfull clusters
> first when it is enabled. Discard devices keep spreading their writes.
> The cost is that pages zswap still sends to the device, on a rejected
> store or on writeback, may merge less well.

Guess who predicted we would need this? ;)

https://lore.kernel.org/all/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAwmEdXusG_EtkDNY8=
cbLbGtAw@mail.gmail.com/

>
> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> entries, free-first ends up with all 384 clusters populated; with this
> patch, 129 are, against the 122 needed.
>
> zswap_is_enabled() can change at runtime, so evaluate the policy once
> per allocation attempt. Otherwise, a toggle between the two checks in
> cluster_alloc_swap_entry() could skip the free list entirely.
> ---
>  mm/swapfile.c | 21 +++++++++++++++------
>  1 file changed, 15 insertions(+), 6 deletions(-)

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

