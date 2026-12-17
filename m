Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A360606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 03:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+FQlc6y
Received: by kanga.kvack.org (Postfix)
	id E4A5E6B05B2; Wed, 16 Dec 2026 22:39:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD43B6B05B3; Wed, 16 Dec 2026 22:39:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C73A06B05B4; Wed, 16 Dec 2026 22:39:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8F4DB6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:39:46 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DAF601201BD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:39:44 +0000 (UTC)
X-FDA: 85552070688.07.8F372EE
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf02.hostedemail.com (Postfix) with ESMTP id E1ADD8000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:39:42 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x+FQlc6y;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797478783;
	b=AKKbqqV5ruG7xOLqzvWEMoEunUTKwJM8vgczUFEOBy/nijUNYRMdQRzDSXjlDiNe6lXm+H
	i+q65eLstEsaJzP7hpT8WmfRrVurQFj2R2dVVoOysN6cxI6JgKvizNXSvw2VxQlGhxpSnW
	DReTuX785A9sTsof/jaO76HSTIym55U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797478783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bamLuSZSxghSVToAKswyJdNMYdRbhOtGVvOkghHmNpA=;
	b=oHCw9q3+NMs9hdsS33iFCZBLfZTnkp1820UoPTs4bXBNP9ruDiIolPCpIhvHt2HGKAIRjh
	kZqL/V34+Qy8bX8TxUsXPr/Uhd5bdXiDaTlQoh3bvuZiPfQpD7Sq2pxYpN5CH/EGfpywtL
	q3MWdxIqeTsxDtesuZSMhtl5ENpEydA=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x+FQlc6y;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso51157f8f.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:39:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478781; cv=none;
        d=google.com; s=arc-20260327;
        b=Tu2vcfg6N9GkGaqkQMLqUjaTSwGeTYQwd3ENV0Xk4+1xfP1vx4wOVLXjp3yDaTylUC
         62nueh4QSs9nRl+gC8MiO6NJ1mDQtGUfBRPmICGtM3uMJU9XltUPamHJESQbvdsbPHzs
         g0rwEcSRkW+YHCoCeDQAm4+PqHMgMUr68OYlpve+0CB3J3QH4mZp3Hb/mNn/Lsd0q0NM
         GjhktWzGNJdRXyFzIVPLw50U/Seqh5l91T4jGcNgB5I7qM0HXlAXrmhnVI4gPJmYPb8d
         OyxaqMegJDfBrmZ+RUD5QkEgXwRqAE9q0pH0XH3O+5eS7rzClPE48xgGSKC6JjgeHEME
         cj3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bamLuSZSxghSVToAKswyJdNMYdRbhOtGVvOkghHmNpA=;
        fh=UsgtDT5ZWEd8PrxFOKUZsMEuvIgkLmcizC7gEhqXdfo=;
        b=eJi0Sk1K3Nc5xtVAlMCiE1Vq/OJpXp+T5weqfCI0rW7LjaZR0cnEJYgrPlnUhoIfI5
         2Y6yM1ZhOLO++0W/3NtnxChzrQRqwhpgZEYofSAtvJHZqKqkENuy0lIs7J5NvvX9W/eC
         AyY8eoqrFIy9uBy688Llwqb375MOPz1hWPVCK7elzsQPF75r1hofPS//M/G7hdtd0j27
         MCvcaQ0twHXvY/kDObrPKjs4ABqKXwtCSCSxk/pW7EZrcgYBkYQ2KsMvy/HCYj7a4V18
         a1WbgPqOxiaPSRzOL7Kqw6V8adhDdNX/s8x7zyeX5ywdC/gmSW+CpslPpyTeQ5LXc1yt
         V7Vw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478781; x=1798083581; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bamLuSZSxghSVToAKswyJdNMYdRbhOtGVvOkghHmNpA=;
        b=x+FQlc6yiYASC9sJ6sf31ypZ3O/1mFf/ODrpSz71QptgZxeX3Il1axHNWdmSqRdskS
         3Y7zLY0rb1lCaUjEQv3TdFhFrc5NP9SHrttrmdBLXT6SaFnIe6i9hd/Fj2bdK3isC77r
         XLkF3pvnv8yyLpFs8u0W/QZPTi/0pZ9KKVgkuYa6iv7AoMP28SbimYoqORbE/g+zCy/E
         Dlh1Mb1aaRDjNXXaS1m0HKo3TOv27UbW8jtlsunFxfMNDsw/ytKPwYFfGzycsNpBTBci
         r4lkLL7xurON9G/wP1tgXaSHjqHjXWsB2kjk3fpXSomyt6ksN1bLSiBO8Kzwd2FmR7ml
         tgNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478781; x=1798083581;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bamLuSZSxghSVToAKswyJdNMYdRbhOtGVvOkghHmNpA=;
        b=z7HuQLsfFjDaS4SNcwEMVwmwR9eeYCvpX9vx6oJ7jn3QIbEfQ3Xq1JIwpZ9TiZ9mPc
         V+NqumLas2hfD36Hv7zC1V0oVFm8CJmf1qgWw5/cH3iXMgEWtu8cGVjws26HywYQhAln
         RrmXpxQhmovNhvDmVH32jIdfUUW+IKVAKcisCDOEwnrHOmnHDXIo4XivVubZofRC2rkp
         dC6/BicAh4HeqGINWFUdbmCjg91yTkTKcpoRLKkgf5bJLbNSdrc1FWZkOnlOYjb5+efv
         fM9rOL827AzT1wazwT8807/ncLQptaO3p5DuB1K0WQ3t9gznt0p0yYzzEVaOVOxC56gL
         xS0w==
X-Forwarded-Encrypted: i=1; AL+hErEvkzNL+uS16j0vPs9t20BKzO5bs1r2csxu48xQchz/lU7by34hSgYkR/3SOl4QiZJybHKrSsUZww==@kvack.org
X-Gm-Message-State: AB4q+uHjBOTh3TXZfqhTCQ3wp1TpU8bGmMwds1X4UBzw8azm/OnnVx+k
	DZqpKr2pa7zNCgcLlu2r8TB3YGPbtrhRJk0IISj0P+slqPDGXXqXJ08enTKiEy7A/JnhVG3rQBa
	PDOnWbyTo8GLllHFaB5rAAjE49wdZCLI=
X-Gm-Gg: AZFdTZfkaV7iriXLqDPX6Rfvc10TRyLkC6Xs/B7MI8DL9wb9YiTDATcaLp4WkEF4izM
	/LmEvY9Kl0x9YAR3KjmbK/l667rAZiFzqc7jGaNVKRvAifuKtRScwvwWf5Nf9GJbhJouAYljjCz
	X58RsqQ98HlduySzf6fOxhF7j7jOyhbMgm2nmgOvODIIRRHj4tIx6zVXQ918YyL/i8AU4OOL+U+
	BYfSyw+4Iqjo8IjxTIhoMW2audEQ4SknRgcLA9TjCBnGdYMxgAzDutPp9PhAjH7TWBPucao/90q
	pom6AzgYANnEYkowi/0wP4S1UJarIoIbFkKojj2ahRsl7BZBb5w4UfvD1Dcy+DbsRc2dSRaqJw/
	ms7Skd3XddbyCc/HMHTA/ypRydMqYVwIg7xLia/6hF8+72Vap2OKpQinOK+9YGLUon9SlT8YPK/
	kYd4ke7w2sqbZ/Kg4Wzih0rccpTGI/3lofZsnXxiz+TWC4ixPdqR4tOGUTvUmHp93s1fRvJUAxf
	/g=
X-Received: by 2002:adf:e014:0:20b0:4c3:c220:c1a0 with SMTP id
 ffacd0b85a97d-4ec1df51ad8mr576621f8f.56.1797478781458; Wed, 16 Dec 2026
 19:39:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208214248.2212252-1-usama.arif@linux.dev>
In-Reply-To: <20261208214248.2212252-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:39:29 +0700
X-Gm-Features: Aa3M54rLHVj6drX_ujQhkBiIXkGyJDDeR6QwFPuTa9vFOs5TlTtU223iSNTHNWU
Message-ID: <CAKEwX=OpVxS_G-xSK5g3dWsu6U3d1D1iaNihKdywNoYbH=DT+Q@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E1ADD8000F
X-Stat-Signature: 65bs383ckn17ojmizty7zea8kc16dme7
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797478782-531570
X-HE-Meta: U2FsdGVkX18EzucPJE9aNGorm2FepnHOWFLxXw3GBWSytT1XKqhdVbZhieMhpJqK5sKzKxr12MPNQC0ZlQVVbef27ivV0Fe0iZZ2hS41REgp6ys1A8cikO1sI4emhppskug/K1nzeK+bHPw9JN4P7GaYPogw22xSrwuTYy+weRJrlkK8lZ9465A3B95TpGsp8WGH0ZjSvCeaZ5aGwp0OKVayH4Tkm7p/EILmjaMTYbTot5+aQg5urYzZaiQ92Co3bfkYvBo3qqvcO/9xYdvaQJFVhGKlZXBORwjFttScy8X01QdG6SDz7fbeFtWREiI5BWSDUKZznFPq4DVHY4LhzjRNsO+iVyumnZg8YfFZOYlAkBkFyXYTx+K9FlwERPPGXxNtJ7prQWYyTVbTeFClIjNqDVLl9gB6eE8EJJFbMmpCeEyy8A7YxqKdUWcYiqlggI+L3lKXbfE8RFiQFlxCJvOSKmokFKIys7Yml0VnKm980E+A88WO5eCi1s84NrxVZrDbeIJaHlbrKAVMI5UcQYc0mOEC6SnPVHrPEMRU1HiSq83kMscxQI7LeImLx6Myifay89ToTXTZoS/4+Z7IFBJuJD8bDRppKp5a63nr5csvJrZ75BVLSs594/VpMrAaDQXstGQ8UkszplQ9LlQiGm0JU07Q9bqVbZBSdSk+AfgrvbBsXQTRkbdloN5R9wF66V+ZUDO+pzEAvTDWkHMVTpO4OBtPtKYTZcJ11gCcKzgC0ETnhFOWmD26fbfJ/Z4t6AOdK04HuVoOwMwuYQeAIIa7fDxtbNV2jlZto70V9qpp/cIyN7a5/Qm3DcBd+Moe/uo4WSE674XuhjrJ06azMzYID5/ZSET/RiWNz2C4maoxOk/YR95CROM9C1dhkMNOvHEMZf6Ufv3hbslkHEKzuma0JG4Lj2naycwatYZ54Fpefz9UWA4E/g18byPe26rhp0JGyZIu9LZXWhwPUcU
 Z7WJwD4b
 fyIfTDL58dD8HP1N5CMbFRDnMqBJRzQuutEgkFbPXkwfx0lvqdyPCf9Yez7DZL3/YgibC025l3/kEe7+93m6sUtOciLfAZWVDfW8p0EBWBQpB9N/a9g2da5C8oQQ/nOIGVwxHE8yUzNuPiSXXGjbcJQSGDk6j9G7Ox7UkGgo+lea9uU9f5DBbM6Ox4sVwUcnubQtML7VmEzRPELp6Xvz65E89dAjA1Rpomp4ltfK8HUSXM1nGKt5ltxVs0JKf/w95pSMtQqRCpPDsc/1Uv7gYB9tkntMxr7c1tOL69phbGfhQ5caeIdAnvQPcq3RgGhlT5xb+mFvanb4rYJ/Ti0uv4EsM4KCLmFjdrQH4DBdvXsaA0GjJGxsZWDiWzShnQHwYGQNHdpbp/EpzEB33N2udMzv8pTFwH/MCa8f1604wWv/nUEcfg0mVaNWUz5UY1OnBTq+dhMb6x/Om9SMRcLZz5URL6LD5GM94S6TPu4K3SCXV5vNt8btye6nQn5T7MKakEM71EuecbNm45CYD1oQgAuiG4CLS8DwLJKZD0miI8V4wdjRa6y6THj7Vk/DGND1KKF0JoPjioYqn0E2UH4G7j8aElZpbwAFhaarz/+98wg5hMbsHhtik0mgfvoOITlCye/00J1adIAaUCrQ53cZ+ilv03ZoclyVcV4LAHoNma6tdUxg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 4:42=E2=80=AFAM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all of its slots are free, and the zswap
> xarray needs a node for every 64-slot range with an entry. Preferring
> free clusters spreads long-lived entries across the device, so the
> metadata grows with the device size rather than with the amount of
> swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap and
> memcg tables alone.
>
> Let's fill nonfull clusters first for folios that swapout is unlikely
> to write to the device: zswap is enabled and either writeback is
> disabled for the folio's cgroup, or the zswap pool isn't full and
> memory.zswap.max isn't 0 for the cgroup or an ancestor. Checking
> writeback alone would miss the host above, whose workload has writeback
> enabled but writes nothing to the device. Everything else keeps
> free-first, including cgroups that swap to the device with
> memory.zswap.max=3D0, and hibernation, which has no folio. Discard
> devices keep spreading their writes. Pages that zswap rejects for other
> reasons, or writes back later, may merge less well.
>
> This is best effort: the current cluster is shared by all folios
> swapped out on that CPU, or on the device for rotational disks, so the
> check only decides where the next cluster comes from.
>
> zswap's state and the cgroup settings can change at runtime, so
> evaluate the policy once per allocation attempt. Otherwise, a change
> between the two checks in cluster_alloc_swap_entry() could skip the
> free list entirely.
>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

FWIW, naming-aside, code LGTM.

> ---
> v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@=
linux.dev/
> - Keep free-first for folios that will likely be written to the device:
>   cgroups with memory.zswap.max=3D0 and swapout while the zswap pool is
>   full, unless the cgroup has writeback disabled (Nhat)
> - Restore free-first for hibernation, which has no folio
> - Drop Nhat's Reviewed-by, since the patch changed enough (hope
>   thats ok Nhat and you are ok to put Reviewed-by again if it
>   looks good to you).
> ---
>  include/linux/memcontrol.h |  5 +++++
>  include/linux/zswap.h      |  6 ++++++
>  mm/memcontrol.c            | 19 +++++++++++++++++++
>  mm/swapfile.c              | 22 ++++++++++++++++------
>  mm/zswap.c                 | 28 ++++++++++++++++++++++++++++
>  5 files changed, 74 insertions(+), 6 deletions(-)
>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index c683b1a15ae5a2..aaed2c5232e182 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)=
;
>  void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
>  void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
>  bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg);
>  #else
>  static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  {
> @@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enab=
led(const struct mem_cgroup *m
>         /* if zswap is disabled, do not block pages going to the swapping=
 device */
>         return true;
>  }
> +static inline bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup =
*memcg)
> +{
> +       return false;
> +}
>  #endif
>
>
> diff --git a/include/linux/zswap.h b/include/linux/zswap.h
> index 94746fb71bb65c..2b2962f42334ac 100644
> --- a/include/linux/zswap.h
> +++ b/include/linux/zswap.h
> @@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *mem=
cg);
>  void zswap_lruvec_state_init(struct lruvec *lruvec);
>  void zswap_folio_swapin(struct folio *folio);
>  bool zswap_is_enabled(void);
> +bool zswap_folio_skips_device(const struct folio *folio);
>  bool zswap_never_enabled(void);
>  bool zswap_is_present(swp_entry_t entry, unsigned int nr);
>  #else
> @@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
>         return false;
>  }
>
> +static inline bool zswap_folio_skips_device(const struct folio *folio)
> +{
> +       return false;
> +}
> +
>  static inline bool zswap_never_enabled(void)
>  {
>         return true;
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index b75a61ddeded58..5891ec6d242b9e 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6462,6 +6462,25 @@ bool mem_cgroup_zswap_writeback_enabled(const stru=
ct mem_cgroup *memcg)
>         return true;
>  }
>
> +/**
> + * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disable=
s zswap
> + * @memcg: memcg to check, or NULL
> + *
> + * Unlike obj_cgroup_may_zswap(), this ignores current usage.
> + *
> + * Context: RCU or a reference must keep @memcg alive.
> + * Return: true if memory.zswap.max is 0 for @memcg or one of its ancest=
ors.
> + */
> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)

+1 to mem_cgroup_zswap_enabled()

> +{
> +       for (; memcg && !mem_cgroup_is_root(memcg);
> +            memcg =3D parent_mem_cgroup(memcg))
> +               if (!READ_ONCE(memcg->zswap_max))
> +                       return true;
> +
> +       return false;
> +}
> +
>  static u64 zswap_current_read(struct cgroup_subsys_state *css,
>                               struct cftype *cft)
>  {
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa82208620a..dc0a60c7894686 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1025,12 +1025,20 @@ static bool __swap_cluster_alloc_entries(struct s=
wap_info_struct *si,
>  /*
>   * Prefer a new cluster over a nonfull one if the device needs discard, =
to
>   * spread out the writes, or if it is not synchronous, to keep the slots
> - * of a swapout batch contiguous so that its writes can be merged.
> + * of a swapout batch contiguous so that its writes can be merged. Folio=
s
> + * that zswap keeps off the device don't need that, so fill nonfull
> + * clusters first for them to keep the swap metadata compact.
>   */
> -static bool swap_prefer_free_cluster(struct swap_info_struct *si)
> +static bool swap_prefer_free_cluster(struct swap_info_struct *si,
> +                                    struct folio *folio)
>  {
> -       return (si->flags & SWP_PAGE_DISCARD) ||
> -              !(si->flags & SWP_SYNCHRONOUS_IO);
> +       if (si->flags & SWP_PAGE_DISCARD)
> +               return true;
> +       if (si->flags & SWP_SYNCHRONOUS_IO)
> +               return false;
> +       if (folio && zswap_folio_skips_device(folio))
> +               return false;
> +       return true;
>  }
>
>  /* Try use a new cluster for current CPU and allocate from it. */
> @@ -1174,6 +1182,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         struct swap_cluster_info *ci;
>         unsigned int order =3D likely(folio) ? folio_order(folio) : 0;
>         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_ENTRY_=
INVALID;
> +       bool prefer_free;
>
>         /*
>          * Swapfile is not block device so unable
> @@ -1203,7 +1212,8 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         }
>
>  new_cluster:
> -       if (swap_prefer_free_cluster(si)) {
> +       prefer_free =3D swap_prefer_free_cluster(si, folio);
> +       if (prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> @@ -1215,7 +1225,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>                         goto done;
>         }
>
> -       if (!swap_prefer_free_cluster(si)) {
> +       if (!prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 6a66b898ab4706..70a0504203f439 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -129,6 +129,34 @@ bool zswap_is_enabled(void)
>         return zswap_enabled;
>  }
>
> +/**
> + * zswap_folio_skips_device - check whether a folio will stay off the de=
vice
> + * @folio: folio about to be swapped out
> + *
> + * This is a hint: zswap_store() can still reject the folio for other re=
asons.
> + *
> + * Context: @folio must be locked. Does not sleep.
> + * Return: true if zswap is enabled and either writeback is disabled for=
 the
> + * folio's cgroup, or the zswap pool isn't full and memory.zswap.max isn=
't 0
> + * for the cgroup or an ancestor.
> + */
> +bool zswap_folio_skips_device(const struct folio *folio)

+1 to folio_swap_to_device_likely() or folio_swap_writeback_likely()

