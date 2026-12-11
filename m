Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 112EA606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkcYnRVm
Received: by kanga.kvack.org (Postfix)
	id BD7B26B06CD; Fri, 11 Dec 2026 06:24:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B37996B06CE; Fri, 11 Dec 2026 06:24:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 965876B06CF; Fri, 11 Dec 2026 06:24:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6FE126B06CD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:24:17 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C2F9F1C3E88
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:24:16 +0000 (UTC)
X-FDA: 85531468512.06.8BD74A2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2C002100004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:24:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UkcYnRVm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796988255;
	b=OGUApE9iVTOmuPchBCE0b2t35g2wsX0baQm0fCFqEYQ9FI2ekA3Jpg6oaE8tjNRgfuNOyo
	A6knTsJ20vyUXRD5aTOwidXhuiPUWVdyCmogXP3VV28BS5cFz3F2mqbwh4NLdeM0f6EEhu
	2ec6jorIvcebUk71jXSJPagv6yapdCM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796988255;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rZocj71hfTKsgzSCwUHDUWwuBZ4ogK7Bkc51LkVGNxc=;
	b=pG8MhPJC6UYSQXjQKAWvdjn0QiWvIGqjejttbjZwrr10+n9OaSzb3YmtFj98B1NUTh8eUc
	hed/+RCMcx/MPBTwB677wZ9XZtisPVXPRfilC1Hs5E7owka7k8r9JflhSClyUx8F+x7/9c
	bF3ztIzBSTxxCMdY6qEQn6eAJIPb48o=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UkcYnRVm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AEBEC60CA0;
	Fri, 11 Dec 2026 11:24:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E601F0092B;
	Fri, 11 Dec 2026 11:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988254;
	bh=rZocj71hfTKsgzSCwUHDUWwuBZ4ogK7Bkc51LkVGNxc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UkcYnRVmMl2uk2TbGAL5aWovVLsRsom2UPKmdheUJKifdI9S8aS0ji8rzldyvTEHo
	 K1VOIOh3ZrSo1C3aZzLHxFb4+lHN6vnBueiueDKnyeRYGZtd48uokr6ZK7ydAejIXk
	 Kddv0QfG+dKw67FJ48QftNDFuyFWwQrnNRv+y9vZ2YgIiLqQSXOe1Ftq9VD7i9WCdb
	 mqcWwTRjAxFEnyzI8/NeTVVKzC22ciNQhkx5buTilPEtsMYiKX5c6bLrKL5ka/npsa
	 e3wyw02ldzRhE1oy7ZM0cFNX/G7jypMTtsYnlKke5R82MTNq5Vfaz8q06eKA8+YAl2
	 F3wVk6K0wIuIg==
Date: Fri, 11 Dec 2026 11:24:12 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
	David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
Message-ID: <axvcXeRfd-nc5L5U@minisforum>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
 <sashiko-outbox-259224@kernel.org>
 <CABFDxMEYr7P9-X719qrSr00yd==SwhsX3Sp90q1NhJEV4RKRWQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABFDxMEYr7P9-X719qrSr00yd==SwhsX3Sp90q1NhJEV4RKRWQ@mail.gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2C002100004
X-Stat-Signature: nu4uoj9no5xdngk7tbqscu9tgktdd9sw
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796988254-154828
X-HE-Meta: U2FsdGVkX19scGe5TAZctiqVhjFvyF92v/lU9WN7gTkg6qtEirHe+AKVrcUbIqg8G31iAyWkjC+88RMyc9riybiTv5BvhgaqTQ5cc7tPeodJzKB4iZsD/vwQiRAiATqXeTRUKKvmPe8RsLLZU2cuoYKdUHmym/NB9QAjVEkTiwR8HZWg8D9xIB2l7wCcHt/3bH134MqIdSYaq0g7nkJ+vA/0Yrqio8wCA5WA5eyLXHfDNWNqRgQfSkFJVTtI/SFfJx5g0DY3FSyMrPjv3Ejsv3A8AGTX53b5MH/e1+wEER30Bp+Ql7+lxnyeFMJZKBK9MKVG39BPgwj2XIk4ThcrZe9UfiHb10/U2fFyDjSj2VdYs89540hX+rA8pYVVYDElYNcsTJzKhVRw1LCmzQFpKN6RylD2AFgkvWv8lhPdzZyZepE7Y76/Ni/8srn3DqlQ6weuxh2A1Zr7Insn3fMOcqHJ3jwE4gCOUQyBoMRxchFOK9AFjof1WBghIN9AhzCpeXVGFsUiHl1j23t0PvmmRDsKqKawlJhwh/rsxVrpRC4sGWEIO9Ppt5a4ky1co17+SUIi+ezhxZl+XBGV0XtddQTdDKY5pssww1tkvmjua/7rksI9GVZlJG5tOCZYFZFG11g6sxzj6Z0yNvtMJVUAom56P4+Xfne2pAZO0fftaUOv17fGAPgcA5Ifkl+Duh08z7vBj5IIRMSaWR+zpjjJjKcfagxnVYwR3CWYZEZA8L07ZKHmRGkWj60IW9nNKkzvunM0GEnRIUCQTdK6S7yxYatamQxju47vT9XvLpuIyAGCL4zNpM7zH3qAAGOGJINVy7+YhckP3T/DyuOibEV6ZnWYOMzF+Yz+cEtggkZSno1TJQMWuy8OAdWT3StOsyLUH9O4HD9AmJpx7dIcdvcPtF2Yzv6m2NIv27zvVqezGkyx6WaIlQqgazssgc0mP2M8Jn/GL7u9VSXzWSitMuN
 l3w1OmXK
 3Pk9BfvvCD4/uRbhFKy/DdAbTR25KyvSv/xma7btbUv+d72D6tIWchAq8y2CTzcMy2zjvgUtMlzN08r4SIUeUL8M1ocm5K9Lvhp+daTurLaOh/c/URpYK/wGfiCDDNb+tGYg9KGkC4BS/bGgJOk8J4zjd9p8qLq4uLqgkTdpurLbFW87jMaZbiVojOPd1ZbSI5yatZD7gf6+VuSx5KOoWNmDu3/JIcust0zy+PuwGjC1uouR6FoiWDnAjnyOlsueQqW3MMIgrhbDHG6zfZWUIJd2VlJ0AMce/5xHkNSCTPbBYLlNVJZopgsv22PYJ21a2edMtRx0h9+RE+rNxiaSCgVOqyTLX44AymvZfgVxWv78LCatC7K5nmLH5uycLLPlbzrjafcE9yPErYG7BRCktmc0gjabbsozuSXDHRSx+yOVh4u+ZRo9Hqij1aKv+YRTbW3xVVMfOrbJGn/CNAWExA90ShnznQo5To5mQ42J8rbL/kshg5hRwfqwPYft8WPgJ0rH5CyR3By+pn/9BO3GLzPUPmWrMLk5+dyfhQ7fH2GO0zYY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 03:20:12AM +0900, Sang-Heon Jeon wrote:
> 2026년 12월 10일 (목) 오전 2:02, <sashiko-bot@kernel.org>님이 작성:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm/slub: kvrealloc_node_align_noprof() drops
> >   kasan_check_byte() guard
> > --
> >
> > commit 5f50febd27e53311ec4acf4542f11bb33db7b899
> > Author: Sang-Heon Jeon <ekffu200098@gmail.com>
> >
> > mm/slub: copy only the requested size in kvrealloc()
> >
> > This commit factors out realloc_orig_size() from __do_krealloc() and
> > uses it in kvrealloc_node_align_noprof() so the fallback path copies
> > only the requested size rather than ksize(p).
> >
> > > diff --git a/mm/slub.c b/mm/slub.c
> > > index 8e6e900fc39ba..187d43372d0c8 100644
> > > --- a/mm/slub.c
> > > +++ b/mm/slub.c
> >
> > [ ... ]
> >
> > > @@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
> > >               if (!n)
> > >                       return NULL;
> > >
> > > -             if (p) {
> > > +             if (!ZERO_OR_NULL_PTR(p)) {
> > >                       /* We already know that `p` is not a vmalloc address. */
> > >                       kasan_disable_current();
> > > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> > > +                     memcpy(n, kasan_reset_tag(p), min(size, realloc_orig_size(p, NULL)));
> > >                       kasan_enable_current();
> > >
> > >                       kfree(p);
> >
> > [Severity: Medium]
> > Does replacing ksize(p) with realloc_orig_size(p, NULL) drop the
> > kasan_check_byte(p) guard on this fallback path?
> >
> > When a caller passes a freed or invalid non-vmalloc pointer,
> > __do_krealloc() rejects it via !kasan_check_byte(p) and returns NULL.
> > kvrealloc_node_align_noprof() treats that as an allocation failure and
> > falls back to __kvmalloc_node_noprof(), which can reach this memcpy().
> 
> Right. I'd prefer kvrealloc() to return NULL in that case.
> 26a5ca7a73be ("kasan, mm: fail krealloc on freed objects") explains
> why krealloc() returns NULL, and I don't see why kvrealloc() behaves
> differently. If so, should I make that change into a separate patch?

Yes as a separate patch please.
The change itself makes sense, but not as part of the fix.

As I replied elsewhere I'll take v1 of this.

Let's separate 'factoring out duplicated code' part into a follow-up
as well.

-- 
Cheers,
Harry / Hyeonggon

