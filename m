Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 747A9606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtwGyAX+
Received: by kanga.kvack.org (Postfix)
	id 7DFE46B05B6; Thu,  3 Dec 2026 12:01:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B72F6B05B8; Thu,  3 Dec 2026 12:01:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A6306B05BB; Thu,  3 Dec 2026 12:01:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E4EBF6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:01:03 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 33FB8807AF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:01:03 +0000 (UTC)
X-FDA: 85503286806.03.7271E97
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 28F3C4000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:01:01 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MtwGyAX+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796317261;
	b=SzYFA83VcsaxnVDgfLOVjYjeRNDhfR2Wx5Zg+MvL12ZzbUR29cg4uRf74+hBA1rGwREW3a
	BksDiDbKpZB/383nVV4D9lUZOxEHHRKj6hUZvv76D7bwO6Wbta5hMLq1o250TchTibuy2s
	Ko9II3dAlJQFMnBsIQg8zTRc7BC+UJ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LEtJ1k7gmUmxriVkZZeac+M7gnFcCYiTtf+VoMEkuuI=;
	b=Zu6uWrMglgpUrErPUbSoe1MYdmMR1cUkmrggRdJeJa6lxykGuFNtS/oQ4wnhgf+bqIlZSU
	/FyQIvjUeQGgNbTncubSKKpOVwHyP6/TSNNzKurACFve7JQNZOXMST3sqx3KOjKnf9IrTc
	kTMbb/JDjAkMkQxWSmT0WjStFQn31GQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MtwGyAX+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7828744201
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:01:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598751F000C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317260;
	bh=LEtJ1k7gmUmxriVkZZeac+M7gnFcCYiTtf+VoMEkuuI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MtwGyAX+0iKIO8hlclv4ddFSzdG1CP7mVo9Xldmqt0P7/Sx9OIY3Xg+9V9kGQJZfx
	 360sol6uEAgImqkdlYifPDIGNk6oNyjdCbpjgFyiNyD5UO7Aaoyn2nDilHccllySQX
	 WhYRXTMDMehvxwPJE8/OqOscmmesE7GsgvIq+NRob6g6yBEqZEACCva+68gJAaGZEk
	 b2G3+jEGyo+SjkLAOGtIfZnHh11UWyfsbHvZ1a1zuOmNTHeV1i3VeBgLyvj43i64EL
	 WjHI7BdhhxfT8qaFJWmjafZLRJMVa2ntZNDIRSQcKFJk/Jg230AjjHJf6U1RGmF4k2
	 6dn+1v6lssHkQ==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so212834166b.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 09:01:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFn7tqy6Q5K+rum3zAHAEYjFT4DVuGVevivqyBPYG33TBmA4zyvGP7l2NCoGmJQZdmeRt4eToIIcw==@kvack.org
X-Gm-Message-State: APuU4Z9Bl94FpJ3YgAUJFS+wJjtbJdSSVSGP1B7ueznJQCq2oxw1QMmH
	47IHc6PaAzs0PoPgShYxzVoIzDNSDbIyUq/hKm8x9d3B0534jnF+KgHBajsyjy3FOIIUYwlvAuN
	EmOyHIxSQmiJsl/p31FOiRDbleI7j374=
X-Received: by 2002:a17:907:3e28:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c5248ff366bmr202949066b.18.1796317258616; Thu, 03 Dec 2026
 09:00:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
 <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com> <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com>
In-Reply-To: <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 09:00:46 -0800
X-Gmail-Original-Message-ID: <CAO9r8zO4TgsuJZw65PWTTAz2PvRwiJ_0YGFO6Z-dgGK3_Lct8A@mail.gmail.com>
X-Gm-Features: Aa3M54o79_yc4s_2oDyZe5ZCgZ6WSlQQhh0HDsLZc0LtzX6B8L8Mmi0E9RGVv1M
Message-ID: <CAO9r8zO4TgsuJZw65PWTTAz2PvRwiJ_0YGFO6Z-dgGK3_Lct8A@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Chris Li <chrisl@kernel.org>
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
X-Stat-Signature: ywmh4r7oqgertn7pexngxwfxzi5a5u9y
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 28F3C4000F
X-HE-Tag: 1796317261-862407
X-HE-Meta: U2FsdGVkX19kQzmXmIhtDws9IBw4sTTuHDSRBb0VgRPxvqL+4Aa8q+/a7E3bYIhAvv2vsvVBWwv0OEXbUT4Wmt11FiT1pGqEHwQmpxrNgIavJ7pzrB1R4HJyFaVhY0EZA7UsspASl6y7epd6m75OyzyZsgw6A9JekZH2Ita5TIPPSZYOtXfCbmPG+lMkf5wsA1u1DsEE0Zee8zAUdNO1OJXCksit7YlX9kdzG/nnZhXU1R2KOgsEZRU7AjKcfNjv2TraPMj2mc4n2U9CRr0MMhpDkrKESnobO3bCzMqGNA7XJzsvD4gGKnULETKzte1ZzwrLsLztx9f98LjXSX5HS+itx7H6JqRJUO9nFv8j9p2MNTBXytdaQyVBkKpnoMRuUAz/7pahPAvhKMlRpCpj0d/wfHnie5gqb6C5ZfArHZC1gVCycvAFZceOtI4tF0rHWUL8B0/we3BW0s5rPJ57S1kgt4WOcV77RrL7FJYsu6Zic1Tz6r6/mUK6QfYMca69BYaym1XK705jnq+isF8qGXdNcKlh7jCXH/4Y9bAFjup++rVdk2zXT1HH3hjq0qoe2FJ6iGYWx3ta8Dquz29gRJV4FNNJYvMo/j7dPc9YjU2802FyRgxJZRluQqLqCeH5RsWNXzlGoQqwsIjcOrjx2L7Hb+uB8bgBzxzzFf8lVEWXivtaR+MViBn+aQowdr6ERhPc232yczC66UBWT+n8nJZYSJB3OuVKmHjscSqWZliaxAqahFGvovxo4FI+NTUNM0EuIZ5RSbSKTPzd3xfiQtLMy0DRfCi4kA6ihFZ53nLiBTTpgl60xLBG91ZuVix+QOLsAD/AyA9fP877NkQCm0KLZ7PQgtQ4aJ9cUogL0XXvyTlLRHFltIraT5xKLk/C9Nt8lGtNT0lrvGcg1PBJU4o6dnaSxaaU90YLZ9dc8s+yw7F4IePSkTLQRkEIxkJTi6vGMkBTEs5Hkb/7n6t
 EXmH2ScP
 1d5Jj2hM1lBMwdqrOs5IBfVSxzlsX+gOApQuiyF8SazSyTWAfvWGYeP7qDiggmJ6PH+IChAq6qih/OTRqIoqxXRP452XSWPgMYHP4O1hQK0rCgw4XjXCKNvmXPjP7Ta47if/V4f9pGZyNcIejDB+LJFJzRmRHvQmfNLJpvvM7hjJMDN5n2d2pU3zltCFSzSOyijgQYTc7zIOrK/j90CngyQBtrVyzwT/xZ0coAxyAL2qlbhBt3BxyGqC7hWQxaTepRVGaynIo5J419VfgTykT1rUjxSgitnb8qTCPeHINJ2XLoQ+j55gPHjInWVRcY3sN5KIDjIE0IQyj4KArpa64ZymIxclNsWSXytT/2Lz1zjZT9ead1xsCeST7Fe0lgvEJhuxzhzrA6ypHFd+HSo7O+yCMvZK8hWXuTn/Lgw/dFBs851Z3uI9JgVPIdiX6ZKrgzfhaKAIMaagphcGKv0cGnuz8METe5UGoLgLKj29YEbRtBq48NoK7c19airLnNyvNgsFvGxx76VIlYCHjj5UuGIWKADQ/o4Ul6cvO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 8:58=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote:
>
> On Thu, Dec 3, 2026 at 8:25=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > > > Thanks for checking and raising the swapoff case, that is a good
> > > > point. I am thinking zswap writeback can just add a reference count=
 to
> > > > the swap entry for the writeback and release it when done. That
> > > > ensures the swap entry will not be freed during writeback. Then mos=
t
> > > > of the races you mention for swap entry shouldn't need special
> > > > handling.  Swap off is different, draining the page table is not go=
ing
> > > > to free those swap count own by the write back. Because swapoff is
> > > > very slow and writeback is very fast in comparison. Mark the swap
> > > > device as not in use then wait for outstanding writes to complete
> > > > before trying to unmap the swap entry, we should be good? Can you
> > > > check on that?
> > >
> > > I prototyped your approach with my favourite llm to see what it takes=
,
> > > and three things stand out:
> > >
> > > - the zswap entry has to stay until the write completes, so every
> > > writeback now holds both the compressed and the decompressed data at
> > > the same time. Since writeback is called under memory pressure, this
> > > is to me the major negative point.
> > > - struct zswap_entry needs a refcount (a racing swapin must not
> > > decompress from an entry the completion frees) which makes the struct
> > > grows from 48 to 56 bytes
> >
> > Increasing the size of zswap_entry has to have a *very* strong reason
> > behind it. 8 extra bytes is 0.2% of the uncompressed size of pages in
> > zswap. If pages compress 3x, that's an extra 0.6% memory overhead on
> > the compressed pool, which could be gigabytes of memory on a large
> > host.
>
> First of all, it is likely we don't need to bump the zswap entry size.
>
> Previously, I suggested reducing the zswap entry size -8 by indexing
> the pool handle or something similar. The idea is being pursued by
> someone else but the review got stalled. So if you want to save space
> there are other low-hanging fruit opportunities.

That was not stalled, it is already merged :)

