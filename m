Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65CCE606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8pfPps5
Received: by kanga.kvack.org (Postfix)
	id E8F446B05BC; Tue,  8 Dec 2026 01:07:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E401E6B05BD; Tue,  8 Dec 2026 01:07:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2EBD6B05BE; Tue,  8 Dec 2026 01:07:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AF5BF6B05BC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:07:00 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3DDBEC0B97
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:07:00 +0000 (UTC)
X-FDA: 85519782600.20.8E2BEDB
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	by imf02.hostedemail.com (Postfix) with ESMTP id 48DBC80007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:06:58 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C8pfPps5;
	spf=pass (imf02.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.48 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796710018;
	b=jH1KH7iSkPMzBhyAizZnw3zuNJuZ2wACwlQzvoDpLy79CKL3Ay82eW+VAKWGWj48lpTtvJ
	b9FWS5/7YUn7dwhdcDrkyqFQVnbQ2fhYdtWxTROwmuiT2lT+2bYgwYV7QREVUGIlvLSwIy
	M2zVBzEwsZtcKzq/YlwehU0XhbDcA9w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
	b=s/w3MM/6xs6zAh6tguSa3dPtdMH3vo3N38/mOgIpk0LikB7iKA6DRv9PmYKMVKHX/Hk9OK
	wdO/3E/DC7voZVLXgO6WPCzfBZ8r0/d5Ss2zvYkXpeq7VPgeDqvep6CiaAikIUvIUWLlrp
	WdSBttNEICsyTTPJw1ysNTSymTgLnF4=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C8pfPps5;
	spf=pass (imf02.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.48 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso379096e87.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710016; cv=none;
        d=google.com; s=arc-20260327;
        b=kL07Sbbo7Ubp4nQVZxexxyj4pxw+jQbPfkzT8cRRzEMO9gL5r4lt4LesEpEMrPLpl8
         qMolQqzZTSw/VFgqkA3gyyyNFyLsFIuh+wp8v6AqM4u5Krkn6KaATLMNWFO8VkmU2RuL
         /YJR69/ANLXQdPrahQomF9gV4lBMfmv4heJzBx+ye2NiyGXeb0kUkq+/t9usI05gk2to
         zFkXUdW6z+YDeMoQJZjHE9MQK4xuolM7muLvnwKwe4hNAftT4KHOVc//lkymCqOoZCSq
         bEPKkAcOQUMOH9kdau6r87vsnGQFv+M+3yh8lkSxi4eIDv0bt2pgD/G9MmKDtOexXq0J
         PeHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        fh=H0T5j4vRyfQoG5fRW/c/kTzkqXWskjGTPIdGaWYWwcI=;
        b=AAIA3X4Epjog6q6ZJXZS1kWpRJKiyR34LPjU7uUdagBQMbdrd4timw7iJrPW5X0sAQ
         jsig6mkImsbTqFe+wffBnPvkXYwlwfXNy/IrefU2qOgkzj8/GvK77hJ+AMGkKt+5xkjw
         i+Jak6qbofYcYwEAwS4SErf8kDquoqT8i51IoaFn2kFh51mYlgUR2jJB4+RnyQFL2dqJ
         sZ41mXI5Bgg5UPCUjns31iTrWoOGH/tY9LpKcIeNrx6ssvJDlPPdmWcYjIBLEvqjsTGw
         CVsB5o5r46gvt4/33u76Wm9vTaDT+z5mzfgPivYp6Jm/wLvb0RhARmalAVW32v0NUiWU
         kWIw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710016; x=1797314816; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        b=C8pfPps5P+q8waM/9TrZrzfo3MHDAM8qegKwEJWNskX7j+/9PIrVnu7Jo5rhqCMbn+
         vzUq77ESQ2FT85jFHdSW16qFvAkaxHxbM5BZyL1yefLiMmM6BbtQF8TSP5uhhwtQkBfZ
         BZvCOfNYC/17oKNyEkUlFK+hmDyCUD5zfAk62OFPkwYBcovH6sxP6q/jk8L3kWHv+ybl
         ECW/nV8ABOahJiCMsK9IVPienZ/0BXB1ElimswVCAj4gvBtyjPJqf5FddhYZtTk5Cs06
         wgu8Zz278f9VlitliJOv8fnQBw+SEFgAKmfr8CVCVE/acpeOOM6Z96thm30CndY2fJlK
         7Ysg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710016; x=1797314816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        b=u/aFdv94eNM+FgYu7H/kIckD3z+SE4+xvy/SvEcUvMG8536MTDlskm+8G1m1HPVmAf
         I/Y1aCfxHxm+pTnjTCw7KRiY5gyy+iGtxR4A7wP8PGwoYjt3XOtRwm7dCzegIxq/rKn4
         qJBBY1bkuDhEfOpgUoXzm8g7Y/xumaBXUrkl0VCQRovmgeBc6CxiH6/NQ+D/PCdBekEL
         g4IltjB61jqeL45s3K718nordmQKfGhujVC00E6AozqLb1YCzctL2RNIy4jKDWlmrr2B
         RQCiC1ccEA5VduzSkkkaD97Z1bdFjH+/ne8HOm/lEsdzByhXNUfp7Z3czColZ5xu1gfR
         XhiA==
X-Forwarded-Encrypted: i=1; AL+hErFtIeMW5qB2bm4aA6Pj0qK0WDNP9yyH/+90Xd5b3lQQryoq/YbADz8gFy/VI0Cj4UO4is8dbp0z3Q==@kvack.org
X-Gm-Message-State: AB4q+uF0HNRgBtSamEVmhu4VihtqIAZeRS29rypJxm0lMst1eJogdgjZ
	xsexJOeP3yMuuJUJA5k5nKnCCfesifWdNp1IwR7Tgw3cwB6/oh+cwwPZZBH2cTVQUm0SOnrjhuX
	SQT6bL3LYVokZKoa2/iPEnCNijFvmlJ4=
X-Gm-Gg: AZFdTZfBPX5yDhxEgjBxufeCcNjWpeE/r7/3V5kvl7PqGaCSgBhQK2bM4v7rr5D8Fav
	vjKPkc25WT0QDB4zF9Bk0V9w/UlM6UfpNMa4qaXHiIZZmEwgjGfY25m7l3SDsv0F+Ka9409J4AB
	0AYbF/1VlVgJGVmdCtDjPxJW04kc+HN27zA/e57qbGrH61rCD6T83+czbgSEkXtNmBoht/SpOXM
	L5tAdNxUzcPjbVtnlSXJxZeLvwZqqWD3aIQk9+CtjGhpQNmPFW7wQ2w73Auxq12/PX4LgEXESWB
	oqyWqNq30Vp17XomDEbQJZ0lzmZ+3Eo+MQeLvh11Wnw9h8QI26Y+XyKoFtY2x+5Zy4VfY/kaSbI
	h/aNCm6DJR0O87Q6VSdRZqszr2/hKzLw7cu3c
X-Received: by 2002:a05:6512:33d6:b0:5c3:3b2f:dc6c with SMTP id
 2adb3069b0e04-5c38616c239mr3288047e87.16.1796710016394; Mon, 07 Dec 2026
 22:06:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com> <axb6gMP7W6ZCgrXS@google.com>
In-Reply-To: <axb6gMP7W6ZCgrXS@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:06:43 -0800
X-Gm-Features: Aa3M54rLc4NggX74rDi7F4eRLHEOLZoNPxlLHdNWxQV_YT2mbVphxA58KEUAG3A
Message-ID: <CACpmpoeP1kHDPEr01hPBSsHXxgMeuRPcpEBV85-U4dyd9h8fVA@mail.gmail.com>
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the zswap_entry.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: cdcwn3fi3xktm795gnmb8mikmajmtgz1
X-Rspam-User:
X-Rspamd-Queue-Id: 48DBC80007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796710018-426439
X-HE-Meta: U2FsdGVkX19Xp7zJ4iw6naRYmmqYU4lPk9cfyDIVHT8QSUNgcM3GPugG/+skCXa6edMx7XIX+YaOJagAf6yWt4dUwW6ABAIth987+2LHxGHiWbMI1fRZ/gGBGTXZWGsQgLU44Knr9xBqpUf6+bByrCHGMuCbUR155bYl+cPW3ziNrto6Nb5PDdD5uKxrwpwpdC2KoIIoLVTtamjcUB6XDq+8e9KqpILlOUu7X+L9GD1JF+2MCz0WvMKDr0IKftLy0Jfnr85FcEnwxBIKmGsmTS4ZTM21yhRN8JKE6ubxmTlZE6tVBjErMe8nyPefRZt7EssOAq7vHHEZQKfMzsVfwz5Nwvah7fTvdpELTf34A22u0NyW8avRb/9uK6NJ0lMZJDHQ/q828ZwlSuvtyvF7iKpaZtsJx7koLacGSGTqbJ7195x6Sld1hDVjSU8zfBMupTYbbTq4CLYDrIKADiPJ64EDvtbDkQOsr7yqa2XJUl+aN+7o3HcbtVQOEjjw0oAxi7v0awqH0suteTPrQjX0s7Hw0yuX9AhZrXwU0XjV/yB3QSV0+fGc7yZLJl9MweiDlnP0OssxWCnA5Sr2nBK/iALl6nFrN54jVVL5ABBzMQzkQthD29d6ri6ULRTxKhE37e21iB9n5DHEoD8W2oJtkW36n2ssM8Tn9lcwniEJoDaUV8FcBSj595C4Aabr+ZrU+RstY5K1GUU4+7/RLFD0cNbGKDGqP2VYlpOLOWjRFK/AOm1jS1+AsDozaAN1hWiwkNVCvr/dYZa7I83rsDRe2f8PfAZtdoFmIjWN4ELch8T+Ly4ZWg5lCdyAxREpdIe4qj2e1FUdGCGRFZyrQvvdFecClgIIyprZASOQRxtnyGf6EFSRrB2g8bMdRinVKpABwiK77PaCas40e7GxJRLQ8yW3tSQnzRILYTWyiCGu7yMuLiAab1c0Z7ALZFei2hKsDGRqN6Gdq6+8Vn1APAZ
 V1aT/ys6
 mzVDxNZ47cJOYkN+QyO2tyXaYtDtxZFLs/v9NdLW3B6VouUEeLgabIAMsGLEjR2vNByr+O6L2OQpPKzkkztvpsYR0PHWuYcqXCFrWwFMHUlZTzCCWDisPxkwnXmGu0qvaJc5n0R40UrCbRKp5Lxb3yWgovSIqqEdeLA0v3tfzY7HqdBloD/vt6VGwO5ckwgN+EPhnTc/KmcglWhG3rbwrT9niCzmFfK4DMeSRANAdwmUAHZ8moAorUKjAcwyCa/ClVpu6TX1/4UCDjgIU3CEmZOQdRckUvgsWBdJvSiQE7FEeqUTq6XYb6u0TQjZrf8qpPuWto6Ho+GBqrAY5hyBJgq3I6w1e7wDLd5LcA/DGHwyEFKQJ351tW24irU7q1hk6HZ0EKelBFw0T27CGRFJ4jcIdWCdSeW2DZPCpMg2jzFpHVoKiXbG/lBKUQINUPQX5gPT2BVzL0XLzM4OUYNJVHpRHu30VHdhN5zLDCMwZPZsda4x5V8CfNEmNQFGUZh6bvGQwiBlBmHhOlOiBruT0PXeKp9ZIrhDLqIem1pCnqldBMa0iXeVmZAR6YMg/FG0jbtEVuyyfgjrKvu7GeKbFFz9q0RCFEjuOKlCysXcnDPGsHngMfkIzIZUUyqlAtLbl2Pef9JMlop4wUPCsmxOFQbNT3GmlZZmEx3v0C+ZkfErxfFhuN0K5vYIUqepsteNzphcHrZnPEmaUCXadWbXbI5XXn99bOB7tUAu/On5RwQsbHrg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:29=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:07PM -0800, Kanchana P. Sridhar wrote:
>
> Please drop the '.' at the end of the subject.

Done.

>
> > When storing a folio in zswap, save the folio's node id in the zswap
> > entry instead of relying on the zswap_entry being allocated on the same
> > node. This enables optimizations such as batch allocation of zswap
> > entries for large folios using kmem_cache_alloc_bulk() that does not
> > support specifying a node id.
> >
> > Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() t=
o
> > be node-agnostic.
> >
> > The size of the zswap_entry remains unchanged as 'referenced' is lumped
> > in with the 'length' (as it doesn't need a full unsigned int anyway).
> > A build time assertion checks for the zswap_entry's 'length' bitfield
> > being large enough to represent PAGE_SIZE, which can be 256KB on some
> > architectures.
> >
> > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
> > Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> > ---
> >  mm/zswap.c | 33 ++++++++++++++++++---------------
> >  1 file changed, 18 insertions(+), 15 deletions(-)
> >
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 9ee20b576eff..cdca497ef8db 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -181,6 +181,7 @@ struct zswap_pool {
> >   */
> >  #define ZSWAP_FIRST_POOL_ID 1
> >  #define ZSWAP_MAX_POOL_ID U8_MAX
> > +#define ZSWAP_MAX_COMPR_LENGTH_SHIFT 19U
>
> Why SHIFT? I think BITS is clearer? ZSWAP_COMPRESSED_LENGTH_BITS?

Changed this in v6, as follows:

#define ZSWAP_COMPRESSED_LENGTH_BITS (PAGE_SHIFT + 1)

along with a static_assert to ensure the bitfield length effectively
does the packing.

>
> >  static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOC=
K_BH);
> >  static struct zswap_pool __rcu *zswap_current_pool;
> >
> > @@ -207,15 +208,19 @@ static struct shrinker *zswap_shrinker;
> >   *              logic if referenced is unset. See comments in the shri=
nker
> >   *              section for context.
> >   * pool_idx - id of the zswap_pool that the entry's data is in.
> > + * nid - NUMA node id of the original page of this zswap entry.
> >   * handle - zsmalloc allocation handle that stores the compressed page=
 data
> >   * objcg - the obj_cgroup that the compressed memory is charged to
> >   * lru - handle to the pool's lru used to evict pages.
> >   */
> >  struct zswap_entry {
> >       swp_entry_t swpentry;
> > -     unsigned int length;
> > -     bool referenced;
> > -     u8 pool_idx;
> > +     struct {
> > +             unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
> > +             bool referenced:1U;
> > +             u8 pool_idx;
> > +     };
>
> Why do we need an anonymous struct here?

It was as per a prior code review comment (I think). Anyway, I have deleted=
 it.

>
> > +     int nid;
> >       struct zs_handle handle;
> >       struct obj_cgroup *objcg;
> >       struct list_head lru;
> > @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val=
,
> >  * lru functions
> >  **********************************/
> >
> > -static inline int entry_to_nid(struct zswap_entry *entry)
> > -{
> > -     return page_to_nid(virt_to_page(entry));
> > -}
> > -
> >  static void zswap_lru_add(struct zswap_entry *entry)
> >  {
> > -     int nid =3D entry_to_nid(entry);
> >       struct mem_cgroup *memcg;
> >
> >       /*
> > @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *ent=
ry)
> >       rcu_read_lock();
> >       memcg =3D obj_cgroup_memcg(entry->objcg);
> >       /* will always succeed */
> > -     list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> > +     list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> >       rcu_read_unlock();
> >  }
> >
> >  static void zswap_lru_del(struct zswap_entry *entry)
> >  {
> > -     int nid =3D entry_to_nid(entry);
> >       struct mem_cgroup *memcg;
> >
> >       rcu_read_lock();
> >       memcg =3D obj_cgroup_memcg(entry->objcg);
> >       /* will always succeed */
> > -     list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
> > +     list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> >       rcu_read_unlock();
> >  }
> >
> > @@ -764,10 +762,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgrou=
p *memcg)
> >  **********************************/
> >  static struct kmem_cache *zswap_entry_cache;
> >
> > -static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
> > +static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
> >  {
> >       struct zswap_entry *entry;
> > -     entry =3D kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
> > +
> > +     entry =3D kmem_cache_alloc(zswap_entry_cache, gfp);
> >       if (!entry)
> >               return NULL;
> >       zs_handle_init(&entry->handle);
> > @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio=
, long index,
> >  {
> >       swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> >       struct zswap_entry *entry, *old;
> > +     int nid =3D folio_nid(folio);
> >
> >       /* allocate entry */
> > -     entry =3D zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> > +     entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
> >       if (!entry) {
> >               zswap_reject_kmemcache_fail++;
> >               return false;
> > @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio,=
 long index,
> >        * to an unrelated live pool.
> >        */
> >       entry->pool_idx =3D pool->idx;
> > +     entry->nid =3D nid;
>
> nid is only used here AFAICT, so just call folio_nid() here.

I would like to avoid calling folio_nid() for every batch, to minimize comp=
utes.

>
> >
> >       old =3D xa_store(swap_zswap_tree(page_swpentry),
> >                      swp_offset(page_swpentry),
> > @@ -1928,6 +1929,8 @@ static int zswap_setup(void)
> >       struct zswap_pool *pool;
> >       int ret;
> >
> > +     BUILD_BUG_ON(ZSWAP_MAX_COMPR_LENGTH_SHIFT <=3D PAGE_SHIFT);
>
> It's probably clearer if we put this where the entry length is assigned?
> Or use a static assert right after the zswap_entry definition?

Resolved.

>
> > +
> >       zswap_entry_cache =3D KMEM_CACHE(zswap_entry, 0);
> >       if (!zswap_entry_cache) {
> >               pr_err("entry cache creation failed\n");
> > --
> > 2.39.5
> >

