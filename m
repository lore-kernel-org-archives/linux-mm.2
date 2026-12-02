Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C489606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en979UWO
Received: by kanga.kvack.org (Postfix)
	id A13CC6B05E5; Wed,  2 Dec 2026 13:55:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9EBD26B063B; Wed,  2 Dec 2026 13:55:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DA8E6B063F; Wed,  2 Dec 2026 13:55:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 14CD26B05E5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:55:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 00C9B1A0451
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:55:56 +0000 (UTC)
X-FDA: 85499947554.09.972837D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 0CC8F1C0007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:55:54 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=en979UWO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796237755;
	b=bJ/Jw4S/BsfI27/GzDqo/xJaZyTfmIKBoGhpTR1GzyD5rSs6jYfriST/HhfOEZfbSCGNuZ
	61uovxioWkt5bchoRBHuwh9uc94qW1unSFq62zhIlVXAjAGA3QQ5Y6TsQ8RXKG1buUM7wl
	V7r8UluHVKzdFB4AIenKr2Ospvyfc6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796237755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dDtJBnbwAfxBlzyvTN02DG+jzCXG0IGt9FFdSKCNIsw=;
	b=2Qu+jsuPienvBKdbqB2vjW6fyGaFDzcdUi9gQoiyhx7u5x26ZgE6FlVkUfx0gvbBJhZDpv
	qboyGD4r696UaV0A5hh1d6cG28UqR7Q+E16dxmBVRKV2avRIw1pKIQNAQHSki3jG6V/qsT
	p4uRA6FV3VPjyMiYBaEJToGHQud/X8Q=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=en979UWO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F34FA458EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:55:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26E21F008A0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237753;
	bh=dDtJBnbwAfxBlzyvTN02DG+jzCXG0IGt9FFdSKCNIsw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=en979UWOup9yZ5omV/ZYq1jWrU0dDWzyumz0WhA9AEZnQmUkrtGzWjC6ug1AZtz9O
	 uYhyiJUqhu6OW6qu2cyGGzQuM281OTsPdLiKnBOVxGZEimaZgLRmPoHyDedjjDtmnG
	 gVJEjBZFOiDhT+JZGkoySmIBZaAosYfcrw+q6wHfTyQOLFLCWTSIKopRg6h51qeCGu
	 posa19ARK1IpBYMMqZIS/Nri2IHIItqFf5v7uKSjznqGBKM8BuDdEheG0JptK5IHAx
	 HZL6KOX8TC9Ws27kPMy5STig6jU5MzdQcC1hMq60yPjJMQ2F0UrL6uY/966jeNPMov
	 XqGiDxdhfRqYQ==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5198302d38so1443868866b.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 10:55:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqi3PyTi9rYSKuazIW+OcoGh4u1cXeCYBFVhkY47TzZXIiQTMVaT/7WteidZ4NKw+TUK4qCVECKw==@kvack.org
X-Gm-Message-State: APuU4Z8TpIWVKpz972LUALxvDYDj50CKR0CaCKTD0KMXxk0wTYa7tnh/
	tPziMnqe+PAsxHtKMklFJIRl5lMtCN2umO+JaMsb2OLlucTZeiVkclgKyWD1cMH9ueLyANyRWQ+
	ccjqV1kbsQyYa8noFm5DDUYBWTu8Fc1WsGsQ15MRrOg==
X-Received: by 2002:a17:907:9341:b0:c52:1b7a:5e57 with SMTP id
 a640c23a62f3a-c521b7a6537mr808121166b.4.1796237752509; Wed, 02 Dec 2026
 10:55:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com> <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
In-Reply-To: <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Wed, 2 Dec 2026 10:55:41 -0800
X-Gmail-Original-Message-ID: <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
X-Gm-Features: Aa3M54pa_k0URciIH5aQHVODT8cHxzNRel05wWhUXQVapfKjil5PAYCoHUG1Lmg
Message-ID: <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Yosry Ahmed <yosry@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, 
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
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 0CC8F1C0007
X-Rspam-User:
X-Stat-Signature: 3mysmbso5qmkdj9x9o1cae8a3ra1qp9h
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796237754-96834
X-HE-Meta: U2FsdGVkX1+rTFYTWuQ0meCMyPwRnvLIdx1v3pln/abwV1+xqscdnQ1YQh0yQbZ+UV++dBA3nTO0i8Mxpmv2zUYsEQ6RHebXF6cFpAmkK7drt0YLoqMauswZA5v/vKRbvcWCpEyHt6MbgL+GEm9Sp4FrzlS8RCa17pS/eNf907b6dNBSHFgsZz2oisWs53XNULxR+wDBYreiTAAGfQsdZSTQPa0wtJfBVdAjfsTml1+nnU+a4KsQHlywQr4XoU2zHkBOu8VZGd06TWNN83rE//4ACMhdSw6jtOjhVKbFjcWjuYsR4x3H+2qMDfKJChElBMHYllrW1efjcop9L+SmYNwD9P5xrsSDWzyPbgpGDt9td3GACQzpMD6CpwUbspZqX1EQnBfuzIDq2JrSK7uK1LBgVxue2kz7bgvwEfpukKNJqG/mzkoRrX+Er5Qc2oHcLCDf4VY90TOXD8cgY3o13/Nn6J45M2Y//4bVq6rBleN/+xmeV42DkJKWcLMcNSCbzj+RPhY3khE0rVobo7HxC48EHb+rSfQgDo2OGWIa8M5lrwafOY8LB/AmYW+icoIcQ7QbVrl+m5LMi0GbGl1rnrxjHroIJpfis1M/Z324OZlfDt3z1lRbsmbAhBxJ/P+kyrSzZNSpbPWdHujcYD009W/g4oHsESW590MXTMCp8t+8cPgD6JJb4Mbpadrk7+ySAYGCHaVzOuVp0Loo27QNrMRcumm/Awwsov3ui6C2lvgCkiZk73ntRnlqvYxO1TNvUTcrh9l8VR0PkExw0a2h5CH3dwVYcP0cjqC80iYoMpbmpO66ynFaHua3E405mufUQvg8NJPhnsPf4E0xrHBIwhupzBRZ4+K8HbWMRBYPGWXysmYxbv6SzfUvKyE+YW9iYuSw3Z5lzjnL6OPFppxNuAwZpiMyrJN0PFLDzebv5casGNSzqRkL5wqbKTkMljvQB8RKLpjGJIIBCXxi+YS
 2U65TXDD
 LcjP2TsFxc0LNHyDPO+o+ts2fPeoXZX/W3aZTag/qzUUuvoTOv32qT0p4G3QQRmtjL6lGiDFRku/gQdE/CtHReA6NypW7Q0dWuzBQ7NCwZHr4dCKPMMutAWsGWp7OOwST1cQpEllQmLmFgUiYQEaj4PaIOOyHBeIWTp/r5FvqRIugkQNLXvVCxjC4j7XIYJzQ62dqKcTwBLdaaDRbzK6yN72zm+3VJknBuJPsb1jU6XFhMoWkzRAVVQUt1RvX6S6hgHeScraq1tP/3leuIUr3qwCIIGXW+EtctJ7ctTGMDs5f8qhi8vrYnJkbbc+pLofhkpR5n2q/sTaRnGBTOrtBfHwp7BExJN6lqKPZxqLOWlT4/BqxfNI1Sr5Lwx0nyf7PNY+3QUftNwIPt2YBJKmoDk+U8hcwLy3tYW1X6MRDnVX3pMmLf+gQUJYd0RrlKZNwnV48x8995/ta0rwsigix6Zxt1faSruDGXdjyTunInxxWDOIAh/DEF7LLbcMBpj6VnAcMuKjk/+wV8sIeqN80MqQStPSB0lPCp1jwL3E95F43OD1JT5kKmRcCV1Ds3UR7RPAMJGATpzxW7zLEWG2wjK5XYQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:57=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.com>=
 wrote:
>
> Hi Chris,
>
> On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote=
:
> > > I admittedly did not look at the individual patches yet, but this
> > > seems to be too invasive. I also wonder how this would interact with
> > > incoming vswap and swap tiering work. Seems like it would become a
> > > generic problem whenever we need to move a page between swap tiers, w=
e
> > > have to allocate a folio in the swap cache, but we want to keep the
> > > shadow intact and avoid reactivation.
> >
> > I feel it is too invasive as well.
> >
> > >
> > > Seems like both problems can be fixed if we can teach the swap cache
> > > about a folio being added for paths other than swapin? Patch 1 reads
> >
> > I am actually thinking the opposite. How about we avoid loading into
> > the swap cache if it is not a page fault? The swap cache's folio
> > loading assumes it is for a page fault; there are other counter side
> > effects as well as shadows. If we keep it that way. During writeback,
> > let zswap load into a folio, mark the zswap entry as writing back, and
> > submit it to the block layer. Then when the io completes. There are
> > two case. If there is no page fault for this entry, free the zswap
> > entry and you are done. If a page fault occurs, the page fault handler
> > can notice this zswap entry is writing back. Serve the swap cache
> > normally by installing a new folio into the swap cache, but don't
> > delete the zswap entry until the writeback completion callback. The
> > data on the block device is outdated (useless).
> > Do I miss any race condition with this approach?
> >
> > This fits into my original design where the swap cache is the top
> > half, tightly coupled to the user page fault. Moving data between
> > backends is at the bottom half of the swap entry.
>
> Nothing seems to prevent your approach: the races we (my llm and I,
> mostly my llm tbh) found (the slot freed and reused while the write is
> still in flight, a second write to the same slot after a fault,
> load/invalidate freeing an entry under writeback,  swapoff waiting for
> in-flight writes) can all be fixed.

Thanks for checking and raising the swapoff case, that is a good
point. I am thinking zswap writeback can just add a reference count to
the swap entry for the writeback and release it when done. That
ensures the swap entry will not be freed during writeback. Then most
of the races you mention for swap entry shouldn't need special
handling.  Swap off is different, draining the page table is not going
to free those swap count own by the write back. Because swapoff is
very slow and writeback is very fast in comparison. Mark the swap
device as not in use then wait for outstanding writes to complete
before trying to unmap the swap entry, we should be good? Can you
check on that?

>
> But wouldn't that defeat the purpose of the swap cache as the
> synchronization layer? We would have to reimplement that
> synchronization inside zswap.

Swap cache as a synchronization layer is designed for page fault
synchronization, which is the tricky case to get right. That is why I
don't want unnecessary complexity in the swap cache. It still
synchronizes page faults for the write back case, independently of the
writeback itself. Zswap, or the swap tier layer needs to manage the
writeback lifecycle anyway. In your original approach, when writeback
finishes, it needs to install the previous shadow back.

Another point is to consider more advanced writeback, such as writing
back compressed data. In that case it shouldn't need to touch the swap
cache at all. That is a very useful feature because it reduces SSD
wear.
I argue that keeping the swap cache off the writeback path might be
simpler and more optimal overall.

Chris

