Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA051606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YThbrZzy
Received: by kanga.kvack.org (Postfix)
	id 03FC36B05B7; Thu,  3 Dec 2026 11:26:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0B026B05B8; Thu,  3 Dec 2026 11:25:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD3956B05B9; Thu,  3 Dec 2026 11:25:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BD0B66B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:25:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C5D35A8430
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:25:58 +0000 (UTC)
X-FDA: 85503198396.01.3D7CCB0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id E1E46180003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:25:56 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YThbrZzy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796315157;
	b=zbEVqI/FW/NHS5V3fn685CtVuMfjNpLWF4C0iAr1q/rSMKJvnaOGntuzgH93WXdnRvGvvP
	wQRl8vkmclAP1gvJuIPkx/ifFvWKHA8/OX8iio0s99VDrFeBJbR+ZjMSJx9Eys+hTGHb1i
	OfTG7uLZFnMbJSnRu6B6FnsoVKm9VOQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796315157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eKbwwHY3FZxnSrp6cxDXpVBy8jDsomZMYquJ5ZK8PaQ=;
	b=2WyqpQKJLucUdR9Po4H5vInkbd9R64t41LQDh49ip2nloEiJXFwZ9/U62HnsZE1UD6WwT6
	aLXibI2S1gPUOEq2xk3Fl2WN4UzI83Hu3LIdNRFW9lWYyQDD1OBC9SdTcSki9TyrPMJr67
	tGjzGkQqd05VBQu5nV0o+LSekze9ezg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YThbrZzy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20AE045A08
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:25:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8464A1F00931
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315155;
	bh=eKbwwHY3FZxnSrp6cxDXpVBy8jDsomZMYquJ5ZK8PaQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YThbrZzyJrf2wxemihUeJp/sh/iOpKDaD8D8GlDaNDJJyokV1Sm8geLr5uZrcbskD
	 mjKZTIg50M4pap2lzHKp/2zx4zJSM87r9cxdj9lr8u0T+l7DYK67G1/VrajMtq54Jl
	 UwXPjjIFsz3OmZCgxS5gNq+zXQ7AwTtat/dDqKf8xSiwK/oetiwsGtyvHxVwPmy8hf
	 znOsgdni5A3vKDPCkZeXaKiP8NDPqV1X8/oGdNYzHEHHuR2euiMg2SJ8DDaz3wbGfk
	 QIdYbU3f+EH3zcwNoZqn/fPQFT1R1KO6a5396O9brBOHl2inmmiqdeZZStrUcDOu+h
	 kLUeTHZ6FR/MA==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5198302d38so8724066b.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:25:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6ObC5rRxEjVXEIuB2goN8ogD33LxLs7O05aLDduwrR0ihwnPnGuPof+XxFtvEhl3MUvzcbrlYLg==@kvack.org
X-Gm-Message-State: APuU4Z+Yj7Ys3UvX99GBpaA4HxNrwTzWhvoqgRXfCNJoN98DSdLY+cg+
	bZ1U+hsOR+LYphoYej0kgB4OrVhGrwIqlpNp8tc13fUNky3P1eHjkzIZm/43iSQbAZ9TjTpvdRE
	5ag3VcRZd059RCVgXkyjeG8go2Z7MwKg=
X-Received: by 2002:a17:906:383:b0:c46:8b51:c17c with SMTP id
 a640c23a62f3a-c513a5ea73dmr2511066966b.17.1796315154440; Thu, 03 Dec 2026
 08:25:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com> <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
In-Reply-To: <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 08:25:42 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
X-Gm-Features: Aa3M54oS64hRiIQUeon5R74DfJONNRAVxfN5Wm02OqdcoD4nsS28cNbJTLh9np0
Message-ID: <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Chris Li <chrisl@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, 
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: x8o3cytdhtfpr3sa3kd15iuw8hjch8wd
X-Rspam-User:
X-Rspamd-Queue-Id: E1E46180003
X-HE-Tag: 1796315156-51803
X-HE-Meta: U2FsdGVkX19qOnEhJaVt1Wm227Q0NecjG2CPob4RILqNSqWl8t29goiUEnln+2l4VmQMOEnz3IAAPed2h5z133cslIMeysYfhjuPH/kk7qrBd/AtWd2yJDBToqInG9yDgTEbhbJeIplYARaZ4aLy9CcXZVpuagJRw16BvsTSTj1p3bRRKd4ZwpUl7iAlL2PhiukQNzJcv4CA65RWRUKhK+wcsMFYfeJgVf5fXdK1JwyYzQdfMFNeCl1rMMfr8kxqA7S8cnXHt5MAGuujfWSPuRVVv87thIyep2HTHk4qrcNfom4g2XDboD04Y7O209P8zQK9HHGhqhW0R9DV74yY83GqVITQCjbl07fJfeJCm5GBKn6Gv+3KB6RPavlIzlEU/XRVUFamYCPpqmzJEkVC/S1UqE9J4qaqHnnsEj9Lyrdfjk/XlfX6dYCYGVJPOhspCcDmzTgeVQ+GYWp1ZUK0LiQjZyq3/Amk8gZ2CZoNUaeZUIKrZwTAT1Yk/P/4cGhEH9Hcq109V/IWKLKB1cmhp3bQkLI44i5qj+xEUAOpKzrOSgOO+F2exCehq4d7PrNWv/jUvGejPpN5JNtn5idL0VlyPYGCwsFJp/0TDYIG28+sqtZrjjZIsZT4G/ISUPmULnVa2kmSAQki0wb56ZcyzvohxZ3Zofhdl/HOapVgz3xZgj8U9kYM8aNIYbHK6+9f8paGHkisSKgku/xcoxsmcQsVNprK5Jw4yGVuPBX0XjPgRC7/wpnR8+G4cELyTdMhP1nmA+6XvP8CvvyDxWTG21UXPf51bTrbdvp5Yq4PHAJR2FCBG4kzr1cmwUuwOeF0pfQ8R37HmodQkjrQ10qUC7N2jz5DBL6lci8i+Y7CB5fEYuylo3qi3YLxvIBF6mAavljaJRHUBz+8iY1hmp3p+vgq3QPeOccspMpwKin1+Rr+bkiPXiA3lR8jEUgy5qOuN3qenW2spJuQNRjCFKR
 2wd36/wh
 P9sPiiuSnOsWw+sa012IDEcQuULk4+n0HgE+Wfgd4rcM4e9K3AVKjFedE1vWQ5tzd6j0PbDcEqDep0H1KcopNQLP6ZPFJmxcKGtL50CSjNaXHl/aev0K6qDGYizhzVLmTMXEZqZRZFLoqEgr6gqlcbmpznXpzPqjQdoDBWPGyly4TAMND4FamjYVfyishQJVG/teOkGruH0SVPCvajT2DRi+5YLhm859MeG/q6T6MjM2PWFrNiIUVB5xObnGPBPhRBaSRbkON/ZXrjtbqWp1JnK1RU8NMogFpZJm72i0xuN2CwC27bYNTZLfdjgqn8UNPy4+rnGtTNaSYL+wHJH7eYiCQ5XUBH6Wg9Nn5mvjFm/zuWMJlg7oGlXf7pQodFsOHZvbZxZdZwMX4vlRO9lV+QIn0w7CarmoRvJR8DxvOgRro5lneQr8txxlEB33Ec63KBNjsyCiL+feQ9w5YLd3Ih9MIekhvvev4IeIFZIMb4UpRwbpyTKujbUTRsAs9unW/5BY80qWtudcLjhM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > Thanks for checking and raising the swapoff case, that is a good
> > point. I am thinking zswap writeback can just add a reference count to
> > the swap entry for the writeback and release it when done. That
> > ensures the swap entry will not be freed during writeback. Then most
> > of the races you mention for swap entry shouldn't need special
> > handling.  Swap off is different, draining the page table is not going
> > to free those swap count own by the write back. Because swapoff is
> > very slow and writeback is very fast in comparison. Mark the swap
> > device as not in use then wait for outstanding writes to complete
> > before trying to unmap the swap entry, we should be good? Can you
> > check on that?
>
> I prototyped your approach with my favourite llm to see what it takes,
> and three things stand out:
>
> - the zswap entry has to stay until the write completes, so every
> writeback now holds both the compressed and the decompressed data at
> the same time. Since writeback is called under memory pressure, this
> is to me the major negative point.
> - struct zswap_entry needs a refcount (a racing swapin must not
> decompress from an entry the completion frees) which makes the struct
> grows from 48 to 56 bytes

Increasing the size of zswap_entry has to have a *very* strong reason
behind it. 8 extra bytes is 0.2% of the uncompressed size of pages in
zswap. If pages compress 3x, that's an extra 0.6% memory overhead on
the compressed pool, which could be gigabytes of memory on a large
host.

