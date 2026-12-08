Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71E20606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkJDGW8B
Received: by kanga.kvack.org (Postfix)
	id 4481F6B00EF; Tue,  8 Dec 2026 17:12:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F9836B05B0; Tue,  8 Dec 2026 17:12:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E7EB6B05B1; Tue,  8 Dec 2026 17:12:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DB0DB6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:12:53 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EA4931C3010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:12:52 +0000 (UTC)
X-FDA: 85522216584.27.095968E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 2F6A4140005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:12:50 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HkJDGW8B;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796767971;
	b=WFSPHX93yESXcNpR3+mpdrwfMwVwPqA+QIhtRZKOn4RPqg246+gdYDSBUFC8a7bY5TqZYS
	nzBcq0txANlhvo5M9CMoPegzmQxfY8CxRfRg4nB3YvSPSN89w4ufdiJEiRfNy5lu9lTN+G
	lgxPxNrVM7wmU4D0iZzPvzKG0vB3liw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796767971;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+RzGXLacwwhLyjv78hsVCcJ7DtbYN+dVm8lyOzats3w=;
	b=19jCXZXSVWCZe1gtpSej4kY7Xtx9tegeG0zzRLQ6jxY6smGs8ZNVtylVImRUsCWvZTzP8y
	NWxt4MouYHBZBs3z84Ub0j6mz8rx2zo++6MAvrO9pbTM9nYkvwhgQrVFTANmTcJ5sSyUzt
	yTrJRkn07d0AHXJVfTGDkco9X6I65FI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HkJDGW8B;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69BE740A09;
	Tue,  8 Dec 2026 22:12:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 541C41F0092B;
	Tue,  8 Dec 2026 22:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767969;
	bh=+RzGXLacwwhLyjv78hsVCcJ7DtbYN+dVm8lyOzats3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HkJDGW8ByJYbEZbJKu5BqcmP1a0rg9om26HlmVlEQVZZaQlDAbme5w6h1UYIPXFRT
	 ryqF688Nr6ktTH7twQvH63l94yAlEeuq8tGj5iYR0/icqD8gNYWKLL+6CN7ag2HBtr
	 O/+JKiy9ZryGDxM0ULvlePI1f8UnBtGqVb9yC1ohCZLlpK8KcS4ZCsdsb2s1IcDDOQ
	 ddF7xauJFH6UMH2BwJZOLWgwhsHNMM7qMBSvw8pvYx8wIV94r4Dgj3M0pRLHQ2rOCa
	 6oV3mOXFAkbeHnkrPPnOzfLp4T6CDP6J2iG2TP2cIHJWyN3FrQYigbgDwwVNk228ep
	 nG5FX6QLLSR5w==
Message-ID: <sashiko-outbox-257598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harry Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>
Cc: kernel-team@meta.com, linux-mm@kvack.org, "Chris Down" <chris@chrisdown.name>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <axctWWujs0DKWQF4@thinkstation>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 22:12:47 +0000
X-Stat-Signature: 4tzgo3d1r4huieee8yz1ks94pyharjts
X-Rspam-User:
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2F6A4140005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796767970-552359
X-HE-Meta: U2FsdGVkX1+HFhC4KcXfUZnUgYJm8Cp40sxepUU5MxYsHu2mbjQU9sybO9ZD4mQrVSm0FXvt5Pj6m+xbZJ3kzxAVjx6A2Oi/iZmkYdW0eSlmN1300bDlzijmgTCTIXEPaQFlthTjDnGrA5+0UqKVmXoWztzXYpBtcRLfinfoYrtDPsPqXBMFut8mGYv6EEaYTYip2bc/6uzDFzsLRre7uyjz7NKu/pbkvPGj5QinQyNEFdeafMAhCyAsLV/j7N03trlf8/G2P1vvRSO8NoA+VH7c2vyq6x0/b/843jyqgwqa05othvmztGBZMBVTAISu6q8hClpnbyyJ6+Z986meidSD21EoEfJCBE3m8uc+yJtzEh11qP3RqWMZmrtgqOMj2lW+9zorKnEZbWwzsg+uwPqZFl+980Sq0952KnFOk2dBo69DfwuMJsy8mxCzgih7oMNJiubAFUmYuzUcOKn2PIlLF0c9RL0i6eTinObUnUusc8IC2/HsANR0i9j8+EBwqF90XDT3JSxEzzk5jlE9V2vXS6W9Ve7VyGHq+9IYKbsN7c25aFAIW7d/Ya6WrXRPNImfCjBVVFUPJsJ1wvuAhK1skMxInr3mUEAyFrEwby9Zf/6Hq8rvvi8A8qGIu6+SBT0quIP8fZN3sJVS1t0Mk5lJX5R6hbhPPfH5twviAnGhnFlE2x44LJOagBnmx0QxykgPi7jr80TYbUMjyJiX/m370HbQ55/FdH8jhaml1+s/qu6v8PuPiP4ReEk3JH2lb0wTN1yCIL/P5XAFpaJrNw4yFjsdbroa+yBAnzQRrQJURqn+4S3+8D7/lF9QAyReLH2b7ZliLg5v+p3tLFGsFRPhCIWVKcYvOCpn1rmTgjE6FXxmGwMZoKR7AVdE2rIdGfMP5f9SA8NENEIEccVtAERRXiLZhxcdHrsdJ7DJMUk6sFfdBC4aawP7Nz2rwOBngJerBQsc0p7LfC1uz72
 5sFwHTbm
 9IPxLJO28SbUrmRaqxp4v0CsDnXXKKp9m1sCieNmfAqteg4ItUnqcK+F0jqz6KOsOx9BVbLTQ0VLbz/Kdkde739svbr52e2Sg3amOl3wxF+Y5CRQ0wyDOPyc8ABDJOqGv/yDEsv0O5LEkPQ/SKruzxW/rCMRCBRZWPaRNFhfgVqHUhV4ELviKpjSxbcl9bLsC747PJLTRLD8BVvd+JgHGMWKMStX/K4ZiheFZofb9jV23+AGpc+xZ761RQX6LOA9NpneN0gR9dsQor6labuBJvhGrykrBMf6F1kfdj22zVrG+v3+TKll/HrrypOfFiO9Mq/ZHvzHcXM0Dpw2yK8JvF0rErh1iGIN9GpBs/cC9qdDbHImchJQWXPqwlvB4jOnQd+igLM2e7dtlOX3Mt5G0rY49CYyLTpHUTFSlRgl37OiLOOQKR3n7rTikSDy7iAYH+ENvwtMne9Acs2P/oLRu1ix6u21CLkGgWnvvZkXnufWDJumoCJVpmVsdKpuofaAR3DBfUbYoUstwEULBICQQ2+IWpqvKWU92p2/MZE6kwyouemo0/E+eM1dj4THu+74+kkyrZWylDHQoiRW9s4+mFNGCyWqEQgWMqd8RP48c1S7Ev3ga0w08RYUg0/5KeoYtEhv0nvog3vXTorw+a2AnE2cyeCpU4RjlLZtjTL4sHZ4vb34XluzaqKQDns5c0KUMunFB20MvS1Nvqp/FLJCDkoFz1dVBmGcJWin7KzI53HvYGtl089IAqaahHiyec0oxsAFBmNmAzrgandzbvz+O4Lew7Kw8Sf7yTcqaelXCAjynYEOuBULMMRVrJfCvABZ4VgUtDfUUmEbCjE96wwOkEy7A4gyfngzZOIEYtBwzkjbdPXkvLSlbMyBSL82sleRdvJ+4fO6hNu0CiyJDSGoVD2PBXSuxKHBuEHv47Wu9WpvG4jE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm: missing top-level Signed-off-by trailer in commit message
- [Medium] mm: commit message quotes outdated v2 changelog contradicting
  diff
- [Low] mm: missing top-level Fixes trailer citing commit de4660898b7a
- [Low] mm: outdated MAX_NR_GENS comment above
  __lru_gen_reparent_memcg()
--

commit a2d61317adf7eaedeec1b3c1459c817ce9062ea7
Author: Harry Yoo <harry@kernel.org>

> mm: memcg: always move nr_pages on reparenting for all zones
>
> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
> > When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> > updates after memcg reparenting") made the MGLRU page table walker apply
> > its deltas to the first non-dying memcg to make sure they are not lost
> > on a child memcg whose memory might have been reparented already.
> >
> > This implies that the parent of a dying memcg may have inconsistent
> > lrugen->nr_pages[] until the child is reparented. The deltas are applied
> > to the parent first, and then the child's folios and nr_pages[] are
> > moved to the parent at memcg offlining, so the stats become consistent
> > again.
> >
> > However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> > offlined while the child memcg waits for offlining with its deltas
> > already applied to the parent, nr_pages[] stay inconsistent and will
> > never recover. This also leads to inconsistent Active/Inactive LRU stat=
s.
> >
> > This shows up as a warning in lru_gen_exit_memcg() when freeing the
> > child (it triggers even when MGLRU is off) due to a non-zero value
> > in lrugen->nr_pages[]:
> >
> >   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: k=
worker/2:0/32
> >   Workqueue: cgroup_free css_free_rwork_fn
> >   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
> >   Call Trace:
> >    <TASK>
> >    mem_cgroup_css_free+0xc0/0x190
> >    css_free_rwork_fn+0x121/0xfa0
> >    process_one_work+0x98b/0x18b0
> >    worker_thread+0x4e6/0xdb0
> >    kthread+0x314/0x3f0
> >    ret_from_fork+0x5dc/0x770
> >
> > Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> > __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> > the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
> > off at runtime.
> >
> > As pointed out by Sashiko [1], walk all zones (not just managed ones)
> > during reparenting. This means __lru_gen_reparent_folios() will now go
> > through all zones, but the reparenting path should not be frequent
> > enough for that to matter in practice.
> >
> > Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg re=
parenting")
> > Cc: stable@vger.kernel.org
> > Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org=
 [1]
> > Reviewed-by: Chris Down <chris@chrisdown.name>
> > Tested-by: Chris Down <chris@chrisdown.name>
> > Acked-by: Kairui Song <kasong@tencent.com>
> > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > ---
> > This was found while testing Kairui's MGLRU-FG v8 series. The series did
> > not introduce the problem but patch 7 made it much easier to reproduce
> > the problem as it exposes a new path (folio_mark_accessed()) to the rac=
e.
> > ---
> >
> > Changes in v2:
> > - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
> > - Walk all zones instead of managed ones only when moving nr_pages[] (S=
ashiko)
> >   - I was able to reproduce the issue (quite artificially by inserting
> >     delays) without disabling MGLRU and confirmed it's fixed by this pa=
tch.
> > - Collect tags (Chris Down, Kairui Song)
> > - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1=
-b089a00a960b@kernel.org
>
> Now Sashiko looks happy, good.
>
> I'm bit less happy because I feel like I'm overcomplicating the fix to
> optimize things prematurely.
>
> This should do the job.
> Or did I finally lose my mind?

[Severity: Medium]
The commit message is an unedited mailing-list reply quoting the v2
changelog, which no longer matches the diff.  The quoted text describes
splitting __lru_gen_reparent_memcg() and adding lru_gen_reparent_size(),
none of which exist here, and carries quoted tags from that v2 patch.

The message should be rewritten without the email quoting or reply
chatter to describe the actual changes and why calling
lru_gen_reparent_memcg() when !lru_gen_enabled() is safe.

[Severity: High]
There is no unquoted top-level Signed-off-by trailer; the only
Signed-off-by line is inside the quoted v2 email text.  An unquoted
top-level Signed-off-by trailer from the author is required before
merging.

[Severity: Low]
The Fixes trailer only appears inside the quoted v2 email text rather
than as a top-level commit trailer.  Should this include:

  Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg repa=
renting")

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index afbb638e7e1cb..8d0513831b0b6 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *=
memcg)
>  			lru_gen_reparent_memcg(memcg, parent, nid);
>  		} else {
>  			lru_reparent_memcg(memcg, parent, nid);
> +			/* MGLRU may have left nr_pages[] behind */
> +			lru_gen_reparent_memcg(memcg, parent, nid);
>  		}
> =20
>  		objcg =3D __memcg_reparent_objcgs(memcg, parent, nid);

[Severity: Low]
Should the comment above __lru_gen_reparent_memcg() in mm/vmscan.c be
updated?  It states that "The parent has MAX_NR_GENS gens here, so every
index is valid in it.", which no longer holds unconditionally when
called from this !lru_gen_enabled() branch without max_lru_gen_memcg().

While this is safe because child folio lists are drained when MGLRU is
disabled and only nr_pages[] deltas are moved, clarifying that the
MAX_NR_GENS guarantee only applies when MGLRU is enabled would keep the
comment accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/axctWWujs0DKWQF4@th=
inkstation?part=3D1

