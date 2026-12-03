Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73BAC606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unwy909B
Received: by kanga.kvack.org (Postfix)
	id 75D136B05B2; Thu,  3 Dec 2026 11:54:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 70CB56B05B3; Thu,  3 Dec 2026 11:54:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FBEA6B05B4; Thu,  3 Dec 2026 11:54:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3C4666B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:54:26 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D3747160640
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:54:25 +0000 (UTC)
X-FDA: 85503270090.06.F9D22D5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id E6F17100006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:54:23 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Unwy909B;
	spf=pass (imf05.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316864;
	b=7pmKanhvg7EbZBPLzF5mClXgylQgwR06P2SiIuPs52WV5aArm/NSt5+PojRp7A/Ta1uFej
	CgaWghqfAwVe4U/7kOCEehDViIMZ05FsgwgxOVlVg8OTUr6oXQSqQw/Nma5ajNnnn5LyP3
	T27nf9wV+rx8plRmu1d0AM7oSnYlMHU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316864;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IL+PK59EVJmycy8Cny0/2i0+1myLqhT9vJ3O/cgQIuY=;
	b=iKVX3t/gcJnMhgUE0HVi5mKJ0MiEvoGLtxEJHIpXGOLnpDXjLNMzDixZj0GHwkUfPP8S+J
	IwZGWBxhJ7ocMI0Xgk4v4/3WoSpcltpAUmZvFihlAfIK4nvbvIgjkDTRl//kC1vs3wnLtg
	EeLGxHSFTGNLNZyPnfeayqjoMDzDTgI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Unwy909B;
	spf=pass (imf05.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E15142E1B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:54:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C299E1F00A15
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316862;
	bh=IL+PK59EVJmycy8Cny0/2i0+1myLqhT9vJ3O/cgQIuY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Unwy909B/iDAKTYLxTY+13QBis+LOIFZtpDW1SsXQImS6TLjljKHZfGTACW97MoM/
	 JCHPyUb4CSM/1RvwK/6OENnoRmQ+sLOqfKO08TGU6NeNIVrka8UhZMwXt34Hs0TyMS
	 nASDnAQCNnedPJWWb4TE9V09/qXFuziLLwv7cZNSA5JVl+vTzMW8EdQM8QkN5PjFf9
	 0Mz+F8BO/tjaSEKPpOXcu6b0gxBRcaB8jQxndM/r6+TV6NnHNgBjLFCROYEU5O2mlx
	 WQ5z6AgL5XbLv+YFih1SIZ7WfFYh2tZ/3CBR12WyGFSNyOOw0+69m+/vhQag2Ite2u
	 UO7kZA594OaeA==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a574bffso10611366b.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:54:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEV/K8Lmg4ZttbiS39aCegepxog3h+1Y2KvjAZ7YossMBQi8Sh2xP2PuNNPHas/9tUi8hcvZx/1SA==@kvack.org
X-Gm-Message-State: APuU4Z8hcOS3kmIlyGdulmQ0BQjKF1T0lptQKMmOzWR0xzh6zZKMHEul
	joUtIdfS/fzDHpiUtbbnX8PCNNJpSZD5U+vewNCf/9okq2ZOUbt6pESTiH5fouS2Y1FYQkv3ccc
	kpwt2UXob5n8urq5Odjrd8rltFGIfNZk/NCGVF4nbKg==
X-Received: by 2002:a17:907:e11a:b0:c3f:98d4:dfe2 with SMTP id
 a640c23a62f3a-c513aac21bemr2348559766b.18.1796316861496; Thu, 03 Dec 2026
 08:54:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
 <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com> <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com>
In-Reply-To: <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Thu, 3 Dec 2026 08:54:10 -0800
X-Gmail-Original-Message-ID: <CACePvbUE1FMvTd5Z8=fOqb7REso_GOUfj+wcMkHrdi4fZJQ85A@mail.gmail.com>
X-Gm-Features: Aa3M54oHIvTBl2dF4uVTfV-SMuuolSwWxmVMCJXZy_GDdb-jqCIRiTTA8FygYzQ
Message-ID: <CACePvbUE1FMvTd5Z8=fOqb7REso_GOUfj+wcMkHrdi4fZJQ85A@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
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
X-Rspamd-Queue-Id: E6F17100006
X-Stat-Signature: x6jxizi49hk4uw6o8xcstastikh775e5
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796316863-638165
X-HE-Meta: U2FsdGVkX1/VVzykz4P2eLDefIXftWK0fzZefiQK9v0962eLPTXPzSEgLkngLoqRHwuNdZGUP3MvjpdL3jv7DIcBy4LkLGvJBQSgo2WBXawr/F1BxyuSl7Ig8Oo84CwHFZYL3oHgX5M62exthIub1XvkJgfoq4O7U9YcGTDgWUFvkByv8RmgPfWj+vMmS/TdiHwbSQGM6zLYaIwJDObkQSro3KXscFzzfIZlgVPSLK94K+wqiTLCmCUs8leYRoi8vTtvsQxI32umG3iXXX11ct6O87sz7XAOq+3Y8ThG2zaUXdlRiP6zu0gm4ypLbLxW+9EB3e8pinUZ+pZSXUiD9kWBIoWQkGBCip1dE+Trj9efz/7NqmeKZJTa1NKNsfPmTPw0xxEf6Ugh9xCoe6CBU6TuYdhXEVR4D0zNP+t5jPi0s4BEiMUsqd4NfX8chtI/eXsYuNKi924Sxwm1e8msUeYYS41yIkn/D78Iz/EotD2+JTxjU5vVGTBSjJ/WWOkxbSfs5FMJhNJjoUxSB3fqKHsRfxz34bcshXTY6i9jGDZh0GilJPyL7Twf5mwz3rFXfCXBpGOGCgvqbCbigU/H9VBdr17ERNVdJCwDJBcL3VOeL0KyJlo86u2sQcBFvj5iVrYYwAMhHoW+nn5NQ+FLh8Y0JcnME1bJ2l2uV6C1mA1VWg3nMlqGJf+t96Z3gj6SXdWUW85PGr49GB5zasovZ9xY2/OEoACg19H8irzMco191lIwDo5tizyNzIXl7gOyir3FhCgRc+9KhQPUhSLp47wtxGBF3heJZhXEwYGtREMqWdUblyF+mnPcZjR+Xtw/JMS9SP1oI5nirYKIyuB4PucJzfu0rUaOqLHv4mZfrYcbbb8W86PpUGiTnx5QLCNeOPYfJeQ/w+wsaPflvIF55vju5Nuc8CnwHR3wd0u5VA1zNIyP+hLS8RkfIQSrNdCtoGaH+EarGoHgcQqQOBU
 nN9LvMa7
 yKf3zql74mLlZg8AAlrEf+w9QC/0RqnCDRzTibkWiChKBhWcOI14sirhGiUgHe3s99XnNSUgOPZrbQcearH//arKbVF4fAfqdbPjZpsCCA3FZqJt3B2jnDTuvGtnKwoAmwXTo52UPHYpb+u+6FAQIEkzjqbLmnERISmTPnvbWR6PCQjJ0ppmjnoKu7LgLvEI1xxDTG4JbNo1/6PMoHcqqUo9tEY3AKmcOcep6HXRDVcVvG+yjv4lblovkihWra8c1NCF17ww8kJ/B5DsOSzwz4/pz1N+T3ZjmpqbOH4oiZcVNocSQKhzbkeP5FhG8CJ4vXBudyx6ty7Qn+zVWpaf+Xyv3zx8HvmIVV6ZrUWhsuqbF3b6pCG7wTyByFuBGZYqM9X0xRlJBxMUdH0A4C3tPS4+9R6URnjj9L0G4+xekTvjxTP1XvU0BAMMXUWdNq/MZQ4zmRLA9/96ALlaYWbfDEs6o32NirSVAvI3FVVc546bd3H0dQR8pxE6GI+WjVIh1jU795Ff6m6STvYjobjAZxY5Zqqygmet4vcvOU3q6uupAi+9Wg1vEeh3U6LIIP0N+P89d
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 8:23=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Wed, Dec 2, 2026 at 5:51=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote=
:
> >
> > On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> w=
rote:
> > >
> > > On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org> =
wrote:
> > > I think we still need to go through the swapcache to synchronize
> > > incoming page faults on the writeback page, otherwise we could end up
> > > with 2 copies of the page, right?
> >
> > The incoming page fault is still using the current swap cache part. So
> > two page faults are fine there.  The write back is using a different
> > folio not insert into the swap cache.  However the folio being written
> > back is not visible to the process so that is fine. The page fault
> > data will load from the zswap entry into the swap cache.
>
> What happens if they race?
>
> - Zswap starts writeback, allocates a folio *not* in the swap cache
> and swaps in into it. Assuming writeback won't delete the entry from
> the xarray or free it as it does today.
Ack.

> - A page fault happens on the same page, now the page fault allocates
> a new folio in the swap cache, and decompresses the compressed page
> again into it.
Ack.

>
> Now we have two copies of the page in memory at the same time.

Ack.

> Userspace mappings point at one and zswap writeback is swapping out
> another. You can't have two folios pointing at the same swap slot, at

The folio being written back can be considered a bounce buffer
belonging to the block device side, it has nothing to do with the
upper part of swap, PTE etc.

> least not without a lot of special casing, or having the writeback
> folio just written out directly to the swapfile without getting the
> slot first. The data can also get out of sync if the mapped folio is
> written to before the writeback folio is written out.

That is the one byte refcount in the zswap entry we are discussing in
the other email. We can use some exploration to see exactly how bad
the change is; now, with LLMs doing most of the heavy lifting of
validation.

> Overall, I think it opens a large can of worms if we do not go through
> the swap cache. A lot of things can break.

Think about writing the compressed data to drive case. It is the same
set of complexity you need to deal with any way.

Chris

