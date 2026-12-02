Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7B32606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egCaZk+u
Received: by kanga.kvack.org (Postfix)
	id C71946B05DD; Wed,  2 Dec 2026 02:30:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C48E76B05DF; Wed,  2 Dec 2026 02:30:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B37F76B05E0; Wed,  2 Dec 2026 02:30:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3EF896B05DD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:30:00 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CB055A01F8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:29:59 +0000 (UTC)
X-FDA: 85498218918.19.34D0543
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id C9433140009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:29:57 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=egCaZk+u;
	spf=pass (imf26.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796196598;
	b=M0R8PD46BowwiogYv8CnCWPwQeuvcFEH4MyTtCCHDH1j6GDrv6dfHzf0kdI55R2pJVdZtw
	kqFh9l6cvAUKcxEHGaC9q0HQe673fx/LF19APl2nArM8aUUfR/+dlwxMSkvlCjJVxpyWHy
	VIYsr8MXFQ1Aj1YKzyE0ADqia75Nw00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796196598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TE2wKPeRz529zxDPg8HPb38I9fSQc+k3yhcHIWppU0s=;
	b=19dEI8W7NKWRUVoqyAeM9UVH56BsD2FxU9gYJoaU96zcGqaMByIMTU4+B2Zsbo0Xi6rbG0
	WnqWBQY3M7Yogtp0jp0Ju4OAlButGYBT27LsAdpDLxyS/dcnEgpQimPCVHvE+dArtXQh+v
	nDE2CgivIjxr5rAtdtnJS8j2RnQUi7I=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=egCaZk+u;
	spf=pass (imf26.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1AE7453EA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:29:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90661F00896
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196596;
	bh=TE2wKPeRz529zxDPg8HPb38I9fSQc+k3yhcHIWppU0s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=egCaZk+uZYFTirN0lr2cI+GRQnLLc2+4QYhK3NMEN8aBBsUwaBS7YnmMhKPDOTnn2
	 sFLT0l1jDcfbmlXaa52mcy5DYjju5UAkblXzJmPu42DrQ1DFKgqkp7Xjbkb7N9IeCT
	 6iTkmKgCx4QZQJlDhbuZjBNu07oxdlkkM8tuxNbGB0460yNDN2vwhV5gFJMyDUcx+q
	 1+KmXuHqkgEuCiERVimUbBxi2IXMv0yDQRb9SvZNcrWduK/RVY7QzrD/AgGRynxOOl
	 nG0xIP2BNWN2399OMQFMfmE3P+85bmFFLyO/sz/dE5dmOSPxYmMiVdMOtg+FCosSrp
	 7YEvBtIQ/Qhcw==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso16811542a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 23:29:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFaktlIpm3D00fmYuNm272r1hTJurpQQPrmLoFcI5NnDshbVAhhcg04r1CJq/UWu1q2PmsyRunJFg==@kvack.org
X-Gm-Message-State: APuU4Z+M7JP67Bp+VM/147qocjIw8xO6dpgm6s3gSMl6QV2YXhp6jPim
	zKexRLWKEfHcesilyYzJzpVioxZBlLWxaHMD92VVqphOvOaxXZFUEB63TP67hd2IV2hd0xiwjWi
	6t26vkP79Id7CTKD72xYFy8Y4Ln3QqwmSyf+XINBTMg==
X-Received: by 2002:a05:6402:3717:b0:6b5:5ee4:c9d8 with SMTP id
 4fb4d7f45d1cf-6ba37ea91ccmr32893113a12.32.1796196595223; Tue, 01 Dec 2026
 23:29:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
In-Reply-To: <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Tue, 1 Dec 2026 23:29:43 -0800
X-Gmail-Original-Message-ID: <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
X-Gm-Features: Aa3M54oMpi5iZU5LgDkvRXQ7YIgoK68uvLmHozuqpiehpPCcEOkgwE0eSOlgEK8
Message-ID: <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: C9433140009
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: denmxxeuq4ypwtz9axfhzr877ans4p1o
X-HE-Tag: 1796196597-146170
X-HE-Meta: U2FsdGVkX18sxA5A88wm57/iOvN2Uk9lnL04UcaJwYSNDLqR5IFCa7a63qzx0n6yTZJNqPDTMCkwKShWqT12SH9qgg6vbW6l9DV6f57Cm4e87PkWQfAsX/BcwxB+S0R3VwvzkCu0bm5H/KIsQ/eQx3w1c9kUiOVNIxNIi1wSzoYamNYXL+bamLqsYt3IUj8PtD05JSuFAc+TtSaz0VmeYA/3F2Je1e2uBFWKGVrjhHZwWruvIz0oEMSOvAhix2dWwj0hALJg9JkmqUL6xtUKvVvkE7dPbcHStmqKhxNrrcHodY74HaxJV8oiwfWqFHehIw78Z5lrI+j3QHPOVVAZ2IIQWQut7LrYIPWbMveXnBGEiluPZQKbzBR2fcdEFm7Z27C8HhxDvUJhZndCajhlQwDWY92c4Ao59z31E8wCwfsvpKQk0rF9Ivf5otHHl9pyzx3R8gTaQ9HV66J2kfQKObW3FXnv6Fmsn3v/UOfsQM7T0RZZmaS1L5bEjqCjw6/4Hzxd6lZCuC5XpCRB5qHBsCQweynkqXz9idpfiqoNEzjbu17mLFYrb7ftAJsHNAJPOTCUo1U7Qnk4Pd3zdj66ksS2N7Ywl6wvN7UVqbhBH8ptSuGdpkvGaTGWw4NOLF31nn3yreqYltMt9AtT5QUWLioQ7vLWzXCPED9xQMNevkWcfm68mCDtZNFvpxje1y2jFioU1NKqTpwQdtjyOVMONgkSexS/3w+vdqjeDc55R4PYyOyMeeHM7Ndvr6LlzC7c8jYXBmw4qY8OJMm0z2kga6BYqvZMRrf996kLa17nPfJTpwn9PIzEuKgYGVC1P/TTIyax9Dyiq/JymA56H+/ZpR4oYJAijRyRZAokiqX2cwfr5kvS+GVKT/V0hLQiUsx1ryu5dQqJQ0Ew7jw9acESVB2LFFibK8DxCMFTNQOXBZ0e2kQPRD+kAQhckebaGcZTclaO3rLuX+Aa8pJiVBs
 6FSzKZ6j
 He9dgXNvvMWzoZNdBtwuU/6I+cBruBeaY1wIkViE0vBi22WiPBnXvOZUFU5+S0d/MthHuVQnCqltqsE90+3cBoX/BuSJs+vw7/WyuM40fxvpwYgkfJfrE1D2OpGyPayEn6KbgFzBX9iyPP/iaheXleZjF8RNj4qEiP5N8Td3GtZTT1b3Y9+fASsVYMjeuKqwYIZ1ijRivVglPZRSvkmb0I33ikvn31W7SByTvHThrvkILrf4U5HI9dcsPn6tdLihnZFa9i63U/tc/Lb/ahBaY09UwZJj2tRb1yv1M2RzPDQarwJqCzMO37wqREizDasrugHKNTcyAlkXxkye0qHucHyHBfuVEhRYw0X95c8qzc0+onj1cVVVG2Kyek44FxjZwNP5i4dOJzjnJoitJy58pMIVDCVxT870FCs1f0/Id3Pjkn3LJtmXyjZIdcu9pWsQoQhoY7RbdJ/AgauvVtOyeledND5GN0c9Vn1cmCurpjGA1oTgovA120EfzQkVnLXIfAXMO1hwwvg9Z0sQAhO6ZAlg5Uk5VVhDZQyBQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 10:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wr=
ote:
> >
> > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> > can be recognised as a refault and, if the refault distance is short
> > enough, the page can be re-activated. This is how anon workingset/refau=
lt
> > detection has worked since commit aae466b0052e ("mm/swap: implement
> > workingset detection for anonymous LRU").
> >
> > zswap writeback breaks this in two independent ways:
> >
> >   - Over-count at writeback: the shrinker allocates a buffer folio in t=
he
> >     swap cache, and the allocation path counts that folio as a refault.
> >
> >   - Lost eviction cookie at reclaim: adding the buffer to the swap cach=
e
> >     overwrites the slot's shadow, so the original cookie is lost; when =
the
> >     buffer folio is finally reclaimed a fresh, inaccurate cookie is min=
ted
> >     in its place.
> >
> > This series preserves the shadow within zswap itself, without any new
> > swap-table or swap-slot state. At writeback, instead of erasing the fre=
ed
> > zswap entry, the captured shadow is parked in the zswap tree in its pla=
ce,
> > so it outlives the writeback buffer folio.
> >
> > Finally, the refault evaluation is moved out of the swap-cache allocato=
r
> > into the swap-in callers, so allocating the writeback buffer is no long=
er
> > miscounted as a refault.
>
> I admittedly did not look at the individual patches yet, but this
> seems to be too invasive. I also wonder how this would interact with
> incoming vswap and swap tiering work. Seems like it would become a
> generic problem whenever we need to move a page between swap tiers, we
> have to allocate a folio in the swap cache, but we want to keep the
> shadow intact and avoid reactivation.

I feel it is too invasive as well.

>
> Seems like both problems can be fixed if we can teach the swap cache
> about a folio being added for paths other than swapin? Patch 1 reads

I am actually thinking the opposite. How about we avoid loading into
the swap cache if it is not a page fault? The swap cache's folio
loading assumes it is for a page fault; there are other counter side
effects as well as shadows. If we keep it that way. During writeback,
let zswap load into a folio, mark the zswap entry as writing back, and
submit it to the block layer. Then when the io completes. There are
two case. If there is no page fault for this entry, free the zswap
entry and you are done. If a page fault occurs, the page fault handler
can notice this zswap entry is writing back. Serve the swap cache
normally by installing a new folio into the swap cache, but don't
delete the zswap entry until the writeback completion callback. The
data on the block device is outdated (useless).
Do I miss any race condition with this approach?

This fits into my original design where the swap cache is the top
half, tightly coupled to the user page fault. Moving data between
backends is at the bottom half of the swap entry.

Chris

> like it does this, but seems like we still need patch 3 to keep the
> shadow alive inside zswap on writeback. I think patch 1 only moved the
> refault out of the swap cache but kept allocating a new shadow?
>
> I wonder if both problems can be tackled at once if we handle this
> within the swap cache, and if the implementation would be simpler.

