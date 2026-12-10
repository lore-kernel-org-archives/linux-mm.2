Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20C8E606A6B8
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk5cyj5L
Received: by kanga.kvack.org (Postfix)
	id B592A6B0947; Thu, 10 Dec 2026 14:59:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE2D36B0949; Thu, 10 Dec 2026 14:59:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AA806B094A; Thu, 10 Dec 2026 14:59:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 710F56B0947
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:59:55 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C1713C0866
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:59:54 +0000 (UTC)
X-FDA: 85529139108.10.C2EFC6C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id DF5164000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:59:52 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hk5cyj5L;
	spf=pass (imf17.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796932793;
	b=rr+c7g+ikP0wl5IexySg8Duzw3h5sShmr1QQG89BbEE8NlGdKYcZGFZRW7wb2b05PmJ2/W
	CrJlP9tmzk57dbQLc7mRhIexHz2SQJvRScbSLzheDy1aicKFlSEfUGfDIyb8Y/3Xd+ez/W
	T6pFDlAPdhelq2BCLt67A5rj3zRJ+4k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796932793;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8FW3zMeXnsYZOZvW0sriwuEMQBXskXpwF/6uLDKj7pI=;
	b=cGzSyMyIkbMTO6NPwiMYEo+KEu0j3A7OCp7Z2bLEsnqOkKNFaSbHLdcMTjfF0JTkrC05ec
	+DYvIVLPiBgr0aOq+yP3jQ1capaUpla7FHzbUrnUO5iiRfdw1fYnIdWvTpcuGV/1T22FS7
	Uhb+FbW+3tZweqSmblPqn4cSFGsF6JE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hk5cyj5L;
	spf=pass (imf17.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60F936277A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:59:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A441F00A07
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932791;
	bh=8FW3zMeXnsYZOZvW0sriwuEMQBXskXpwF/6uLDKj7pI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hk5cyj5LMpqaU3ldLHfhMZDQFuHFQSydksp/muardf3jKMm9aZhkhWuUO4b57gR1Z
	 9wXtVKc0CtapfFJChKDdfVa7DbNUEw0CbvWFGy8JmYaqHg+Afj2TOAbGAjJdjTXKr4
	 xsm9xiO9FX4OcXAIvJE2lm8mZaqt9lg8Tu34uWqoodCFCs954z2ZyJ5bA+9Yezof55
	 WG1I2HpAFTybMcuGbtWB2sPIPMLKCrqTdmvabBFJ37QmpDsJM0NIXaUrX/ubUtzktg
	 vzv4wFaFhLNuGLBFPIHA0uUkqeVym1I6I3Qci+TE0OTkCqXpTd/Q8PN8ZVSzZ61M1G
	 IpasdTp4Gw5zw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ae474103so33504866b.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:59:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbgvEZ/LyYnxCsAi4ulXo5ibXdyfl5m6rEwWWHnRAbk24YQakHmG504oNAy1jkLtP3v6Ym801Rdg==@kvack.org
X-Gm-Message-State: AB4q+uFGhWePSzhaXQvWmh7GEq4T8q42Scno79NjdtSOCqhM1nBWfCU0
	iFOn8/UPJZjvZHQFVYxkPWqcSPCOFR4fy7cuEClh8LccSCvgPgJN4neEKE8dvGS/3n+ciEPUyRh
	Skp0unu7R2c3CkLeOJHcI5vMBJnM8Mxk=
X-Received: by 2002:a17:907:9490:b0:c49:c76f:dad4 with SMTP id
 a640c23a62f3a-c55d11a6cbdmr22187766b.31.1796932790013; Thu, 10 Dec 2026
 11:59:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <sashiko-outbox-261954@kernel.org>
In-Reply-To: <sashiko-outbox-261954@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 11:59:37 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOMRbeeAkjNZrg5P2fPTwSBvmRm9Am-rvWcijjY_wWasw@mail.gmail.com>
X-Gm-Features: Aa3M54ourn1A03N1amiL7haWQJuD7tr3mDdcq7OnYr3jJHvcG-GKMRVZNczGeJA
Message-ID: <CAO9r8zOMRbeeAkjNZrg5P2fPTwSBvmRm9Am-rvWcijjY_wWasw@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, 
	Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: DF5164000B
X-Rspamd-Server: rspam03
X-Stat-Signature: ntx37s8e3j8ogq4gorpba7rof6h9f53g
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796932792-757387
X-HE-Meta: U2FsdGVkX19/kL1dvdkizH6kf/caAnJuwYEc59hqMT6SG4Levd+28Le/2Hiv5OcOzlkYuEEXggEPDvNJcBEF8Rinv7PYx6AhSv/NSLz7/DvC8soZlgU4u/RRQVtm8CGZDfx7JNCZDk7Svt7Zq7HMyxWj/6Xb0Sdz5lEh3tZ4ST2GGmBnXZEcsBjJ8yKP4BiIIdRkaJBlZwyQf7xN6FX1t84nBl8t989u0Ig6ABkTa0AxKIizspOgteBMkPG8Pbj78K9Yc0x/QJK0j6uc2mkhwihVxfjTToFqK2O78ENoTqEEFDJZm2m7F913Bnv1Zwu92uSsQuma2Xyq+Omdgse9lBxmZPRzOsK3jdXbEPUvdU3bplogUioeHpBDmCpBRNi62yxi6ErglhNrXfPXk3MD0JUD+6+o2BG4Krw1pSrH6Ga9+kUJqdTDi5beYC3EaZVMUB+L7RpCvJV0honAKtwy8uzlDQRiNyno9ZYv9UgWrLa/GYquXGJ/hb5QHbron9fxvtkqSz/zEqLM3Ui4kQ5pdRyhWt6c4sxbK1rbcGtJPAeMd3hDmD2dJJjNs3jXahFjbig5D1WE/vE9BrA/acssFMwGR4Nj7vSVxkVuGClZfE1Sjh6rzgCsfZftelyLhMGq37QrX8FXtralrW9x29ew7u96zYqbufStQTrqXXupL2qk5n7ZnCzGO+AtsWkj1gse+ssGweAA0CK73omRGna6Tdf74Sxt3+OknJg5BKc6NF3oJCKZ7Y9zWUe3gJibdduP6VQhLMBpyKvQ0Jj2EG/Wmcdhjm6+c4wwHD1j52HRXgNINy8vIn/xDPdLxRqCKrHpRsJnd5WJWz4G2ZRCBunrGk+zOLEg4fcX8gCnf/fBXxtWD0rPkHZCf7ZMc555+mD7WMEo23jQo351fzI/VVyTkHbu24ieSPGtVkzoeWTREbiHqrvHeLmikVg6/zJQsJBofykdhWAZunZUnevNrIL
 Om+cPZv+
 IFnmUX9NddU8aR2UZaGf7OqIEDR0y2NN4ZbFzrRIvaEHL4ktcKyFU6m/dImFzoaZqLS7kB6VPfiwCvk03dU61pzjSzt2JnQo3CKzF1Ow/xpAFSoCaiBvuPBZt19OVKHK+QlzXUmxK8SEzDzFfysTFrjIAmTehOxc3Q7CRn8PKwPYfzAeoDNKNGqIha7aCb5ZJXPikKO7i1+ke3BJl9mpGaGoSijL1viyPg511ylMtjyQR1TyAiC8AVA3lvFllINgIF41D5QoJ7e424QLtfck9otg/pSfFKbY8bU8D/1fbbGNtVlwN5mCkUpnTZ/rJGjddULarJgvjpRZULM5kYHuG5iRVIEOJvIeqfkzu2sssfJnmX7mlNHY4iDTM13NvCJQ9h/P+PZg1FgduAAvXNCekhiqk3eYdWWKBMyD2k7bPiUW7FQYYbSE92Ar4joXBG04hdfAtntJmrQbDdGc3Kdcc1hycVJraeYw3lhuVE9jcNYkp9sGkhXfHmHHqLFfgGFIXNhYO0PSOsqH8KiMZo+ReJ6sjiQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:47=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: zswap: shrink_memcg_cb() does not propagate -ENOMEM stop
>   to callers
> --
>
> commit 142d2aca96a5ae0208a82d278bf53fadeec49d8d
> Author: Yosry Ahmed <yosry@kernel.org>
>
> mm: zswap: avoid OOM kills during zswap writeback
>
> This commit adds __GFP_NORETRY | __GFP_NOWARN to swap cache folio
> allocations during zswap writeback and returns LRU_STOP from
> shrink_memcg_cb() on -ENOMEM to avoid OOM kills and hammering memory
> cgroups at their limits.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 7e580cd9c812d..cbaf928f869af 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> [ ... ]
> > @@ -1259,10 +1265,15 @@ static enum lru_status shrink_memcg_cb(struct l=
ist_head *item, struct list_lru_o
> >                * Encountering a page already in swap cache is a sign th=
at we are shrinking
> >                * into the warmer region. We should terminate shrinking =
(if we're in the dynamic
> >                * shrinker context).
> > +              *
> > +              * Also stop hammering if the allocation is failing (e.g.=
 hit
> > +              * memcg limit).
> >                */
> >               if (writeback_result =3D=3D -EEXIST && ctl->encountered_p=
age_in_swapcache) {
> >                       ret =3D LRU_STOP;
> >                       *ctl->encountered_page_in_swapcache =3D true;
> > +             } else if (writeback_result =3D=3D -ENOMEM) {
> > +                     ret =3D LRU_STOP;
> >               }
> >       } else {
> >               zswap_written_back_pages++;
>
> [Severity: Medium]
> Does returning LRU_STOP here stop shrink_memcg() and zswap_shrinker_scan(=
)
> from continuing to hammer an at-limit memcg?
>
> LRU_STOP only ends the current single-node list_lru walk, and unlike
> -EEXIST nothing is recorded in struct zswap_shrink_ctl.  In shrink_memcg(=
),
> the for_each_node_state(nid, N_NORMAL_MEMORY) loop keeps walking every
> remaining NUMA node of the same memcg before swap_write_submit() runs.
>
> Because memory.max is cgroup-wide, each subsequent node with unreferenced
> entries immediately hits the same -ENOMEM in try_charge_memcg(), repeatin=
g
> two direct-reclaim passes and a drain_all_stock() scan per node.
>
> In zswap_shrinker_scan(), if -ENOMEM occurs mid-batch after at least one
> entry succeeded, shrink_ret is returned instead of SHRINK_STOP, so
> do_shrink_slab() immediately invokes another batch on the same full memcg=
.
>
> Recording an enomem flag in struct zswap_shrink_ctl would let
> shrink_memcg() break out of its node loop and zswap_shrinker_scan() retur=
n
> SHRINK_STOP consistently with encountered_page_in_swapcache.

I think that's fine, this is not intended to be a hard stop. If it
causes problems in practice we can revisit, but I don't think the
complexity is warranted at this point.

