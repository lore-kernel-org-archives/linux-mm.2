Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2569606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9rUoezx
Received: by kanga.kvack.org (Postfix)
	id 903B36B0600; Tue,  1 Dec 2026 13:17:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D9A36B062E; Tue,  1 Dec 2026 13:17:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F1D66B061C; Tue,  1 Dec 2026 13:17:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D9FC66B067A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:17:31 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4777140E22
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:17:31 +0000 (UTC)
X-FDA: 85496221902.09.D8DB2F9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 40FD614000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:17:29 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M9rUoezx;
	spf=pass (imf09.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796149049;
	b=LcUcZcHsENoEGS4X2ZFCAj2VpEW4NH9yIjt/4+z4BJ8HSkUbNIiz3PgnKSvF9E4uwNOQ+E
	1Qqya2n1i+lRrbzdXfkcK/RkrKbDkFGTLleiX0b2M35Qq1ooFzrxymT3ovsJSBMwpicCiw
	unZgauaIItcP0FKgqRwHdUyKYKRzlRc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796149049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ke3nkJZYtBZqEPYDXS9juqtUYklri5mLqZUD9NLFddQ=;
	b=bdezyv2B15/7loa/FA1d+PbVXzIfFREk1yeNo/nkdxHRjWIrSXIAzgipEjwP4UDt0MAwqH
	p53jMnyeai0q7xWHdDU1/drQ/q4GYssZr7jT4A074T64qMsu5WFNsoicJ0Y23Vpmf9o7bH
	ckMnV1JVhJPhHE8Y5qujEQrSIZSNlnI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M9rUoezx;
	spf=pass (imf09.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67FED44F1D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:17:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1634A1F00927
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149048;
	bh=Ke3nkJZYtBZqEPYDXS9juqtUYklri5mLqZUD9NLFddQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=M9rUoezxYjsQ7164/d+yj6f2IZPmzk6rYZYDUjiO5EO6yHogqYAqIoV92u4TayAgp
	 shLbRgCKosl6fv0x2hx7fHyqlZw7D6BJuZgwh2EWwZpAYPRtoR8r8honSRAru1nlwN
	 uhCSSDuJgkj7GEdsykhB8hs2ni49iCBHfMCcz5I4XUOWwZlP+HfTsEDOAsUSYVibTR
	 LCf7d7es44v/m+Qtd2nurdquo7xCaZXPijMHaGvbVQj+/K68rnwHP9x80MT/GJl5Sf
	 h/ilhLec2KMnOqwxm4rsNa8eDZauHVwy6Ezc9AMuTSxj+IMRZtQdbeKOQ6qmEQYdhz
	 hkb1aWxvbXuUw==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so6619566b.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 10:17:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5sDg8we/mMFjEGJbyJIP1mFRLt/19MGTFYOozDReRPAXC2ZTwJiV8mzprcnHz9zdN6Tu6HHVJog==@kvack.org
X-Gm-Message-State: APuU4Z/QLdZKnO+OUYnpm0fi11LNRVdfwaKUyIVEfB7Pf+OWfD4t2Mcm
	lPoQ62AXofRgpF34VOqbnbV3SFVpL3UKFIj3OhH7KucN9803+3GPK98dYsPNW52JeRNVyB+2Pks
	qN7YwFlMoqkla+xjfM93gIQAdahZVwXc=
X-Received: by 2002:a17:907:d649:b0:c52:1b7a:5e59 with SMTP id
 a640c23a62f3a-c521b7a65ccmr508328466b.1.1796149046870; Tue, 01 Dec 2026
 10:17:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr>
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 10:17:15 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
X-Gm-Features: Aa3M54pekhkEAMKz25MUzZQzguBvXZXHtkp2ix0xJ7R-Vm_m8wD_D5mD1_euWm8
Message-ID: <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 40FD614000B
X-Stat-Signature: iwbwiu8nojammqe8y5honb3kfrxpj5j8
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796149049-296816
X-HE-Meta: U2FsdGVkX1+F5QeZMmZERc6irpf8out6l6XxAo+Gs4JAc9e69dqvisyIxH9AMKH6r3wBxBIRa8OCaI6a/h+pGdhyKmDy3aY6z8alFWwaZnyScPbkaByLZXqr70C5hSpFBJbyuBFns6Fb/eRWXF083H1RVuWRbl0Few8QSTS+o1wcN+XgHPW848zP40IklPcFropQjSqJJs2tR4E9Ar21yk3El8OqcYTZp2yaIWB2mMNFbSayOffBqSMgA7OS+fDMqRC/Ba2PThu2ID26MGxwvj0DSFsOGzUMhGDM2b8poFks2o99iD0/wRr/hroXGf+7n6QqDtgAxTrlAlAFdM9Sg/cP3yZg/Q2sFnt71Q9GMuYZHZszTv7RPbCM2PbiMkRoqkxEsxOg2NWKRDVyQ3h4QCMt0C0UXCSkPrK13e14Nx7puEn9mBlaEidcQl88kABGelqPBw6caeVMhbBKJ0YqJCIu0Fc0DKiDD8b+OT3WMiJuUbO9Mv/7MjxzsaGgFaUXNTSTVFAJkhZsEeZdmqfNBxQp1L58Qhb0DqKE9zm9xNSprCQY019pQ+NoCP7AHMiK2HZ8dhfPt3RgQWCxXZIdmBPXRzNmCveEMwxKCW/ebbTtIWVwp8WVN2FdQcO0t+bQBzJ6GpWb+b/w0sieEStp/TaGkpGtznBxPC4senvVvIenknMWZswhU1dPeDqYzcK8o4d7gewALIFfnpfAAytMWdgB7RwaTZ9O7IgMhxaAekN1YU7m8YMcGUqNe7SJG6Xev6pudhisSBrvbgPLkzQzL4cDLQMazDwiYnyIS4NGYngVmHHBWFYI0M3yGRzY/EpOjmMW219yS10X1kHcAUHLdf87GEz9upxau9clRShtFq0ye+0tlLav/2fuv5w8pfFKswk6m/mNrVw61loI0CD8aY3UDuTa0osinFMTz+oAZtc/+QKVWeQGqNql6OU+Vh65BeyUxLsanI2XupvSP5U
 GV3edY9J
 u2D76qlmIj1+NVHfwvG8ztJ2pzEBDBd58kCucIeR3EDh4dPnkOAt/+N2rzQBrlDNDoY+o3zcXFtpps6uIFwa7ofRpjjxQ4PjHmgGJzerATFTA45qKFSpt9R7kXCAXbXwr6MQWSPwaLZYHGtP5i1jZ03EIxkRLMa5WrhS+eUtNTRnfJXLMVeFOOtaXKz/aAnT9JCW0C2slHEWA88SpaquaoO+vEgWMcxNrlZ9a6P3MbFWNyTtEGxRyPDb/f3j46DkEgAxyI4ZQgiIe1iYAGRB9gzQ9vetTuJVy4PvyBoZXwoML9o0XqVRdWV2HR2pdACgIzgFUr6ml1G5IZF1W9/6PwsC78jpx1bC0tQ60Lyyu5xWQ4xqB8ye99Bpnap9w0hrvL7LTq40Kv/l4uMLTYZ2vsbg7i/deTnye0fJIzlSTPzU4IfUe0AjEZz5gMjDzopvCneR5JZI5ZeQ2l48emD1kK9bjSoWlvcV4JHd9HVfdq2796awc8LxgqFTv67URHIKS1kGV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wrot=
e:
>
> When an anonymous folio is reclaimed, workingset_eviction() stores a
> "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> can be recognised as a refault and, if the refault distance is short
> enough, the page can be re-activated. This is how anon workingset/refault
> detection has worked since commit aae466b0052e ("mm/swap: implement
> workingset detection for anonymous LRU").
>
> zswap writeback breaks this in two independent ways:
>
>   - Over-count at writeback: the shrinker allocates a buffer folio in the
>     swap cache, and the allocation path counts that folio as a refault.
>
>   - Lost eviction cookie at reclaim: adding the buffer to the swap cache
>     overwrites the slot's shadow, so the original cookie is lost; when th=
e
>     buffer folio is finally reclaimed a fresh, inaccurate cookie is minte=
d
>     in its place.
>
> This series preserves the shadow within zswap itself, without any new
> swap-table or swap-slot state. At writeback, instead of erasing the freed
> zswap entry, the captured shadow is parked in the zswap tree in its place=
,
> so it outlives the writeback buffer folio.
>
> Finally, the refault evaluation is moved out of the swap-cache allocator
> into the swap-in callers, so allocating the writeback buffer is no longer
> miscounted as a refault.

I admittedly did not look at the individual patches yet, but this
seems to be too invasive. I also wonder how this would interact with
incoming vswap and swap tiering work. Seems like it would become a
generic problem whenever we need to move a page between swap tiers, we
have to allocate a folio in the swap cache, but we want to keep the
shadow intact and avoid reactivation.

Seems like both problems can be fixed if we can teach the swap cache
about a folio being added for paths other than swapin? Patch 1 reads
like it does this, but seems like we still need patch 3 to keep the
shadow alive inside zswap on writeback. I think patch 1 only moved the
refault out of the swap cache but kept allocating a new shadow?

I wonder if both problems can be tackled at once if we handle this
within the swap cache, and if the implementation would be simpler.

