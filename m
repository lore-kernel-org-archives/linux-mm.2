Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7C8C606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJiKZ9+W
Received: by kanga.kvack.org (Postfix)
	id 028D76B05B2; Mon, 21 Dec 2026 04:01:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1C066B05B3; Mon, 21 Dec 2026 04:00:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0A9A6B05B4; Mon, 21 Dec 2026 04:00:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B6CD86B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:00:59 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3E4ADA968E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:00:59 +0000 (UTC)
X-FDA: 85567395438.18.2FB0EDB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 367058001D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:00:57 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SJiKZ9+W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797843657;
	b=56JjAsPjivKcrjKN+y+MwkOyQaKZ64jTqjm4MOTFBQ5wpX5b1weQCaCl3sIKAmovPhwPbw
	I1etOic+1HdC9R2Z4pmv3qOjC8vgQbodq/bqDVntCpopiyIZNHdjpDF0K3gBx5EAvwM2YX
	9Jk5CoWOvoVCxx6NEd2PgtDMV3FjKqA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797843657;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=erwh2gFHNwGn8KaVpnEFUEcWYEPpSAOzaX8kQ5eUPc0=;
	b=LzGK2DGyikVjXjXqbMIJZfGcFKsFQWqmr74o7u+uI8tp9Ob2/ZrUpwgl39BocmbEU3CHIR
	+w6adU8GDUa1WsY//eLC4YmWHFVTuOpT/DGiQqF/viVl7BxVo3M7lTSLzkHOEjC+6DRCvr
	ra9wzc+Z5KBJsjFOw93TEo1lLym990c=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SJiKZ9+W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 401F344587
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:00:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270FD1F000DC
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843656;
	bh=erwh2gFHNwGn8KaVpnEFUEcWYEPpSAOzaX8kQ5eUPc0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SJiKZ9+WN5GFDPUw7GwiFK1Luqjesb7eems6B4lXlFWkrvFPl9e5Jt/qBm3F8oA0D
	 acHxtIoEbXlBCMYP3ZzdMZy7qWC88PzifBYYf6NZaVu7lCRu1Z58db8U7f4b9bO/Z4
	 MrGQFOPTE3u/ImYamgeeW1aW3Qf7xisR5F5Rkvx1KRU0AecjV6QooWG5T5NRYkt3ZS
	 +d9PWXncTn8oIi+SnJC99Co5+1xrsQ7JC/5aA2+d8xt8T0DoTLZLBpW1uYcMzTmE0P
	 lT8Jr7H01wp1AeUrjn1zFGHHdxXGMTZ/nl/2yA8S1jVd1yYqQsbqR9XVqhZwiwe7/J
	 arwnanqhQeQMA==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0803169eso459717185a.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:00:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0mGSW6pBL3YjESz5GRteZ3Y6rIwA/pZiCtRR1DGZ9NCUKWVORQRNjNzT2sJ3ytgSrJoFXd/9xog==@kvack.org
X-Gm-Message-State: AB4q+uEwiBCdwAXc2r5QxwMeyKJq//T2yCkgGqAnURJakHEe80ynMwaU
	9Fk1aCEdenn3JhRKudwRiVJCeRYZwsYNydk1iwMDRuiBsNhzsdOyeMbAEvdhSTTW6B+qeoEm3H5
	KlGKr4WqGHbGlBZkhWSzLJgVF0gHwm4U=
X-Received: by 2002:a05:620a:440c:b0:949:6e5f:7395 with SMTP id
 af79cd13be357-9520c51df8dmr1120427385a.79.1797843655169; Mon, 21 Dec 2026
 01:00:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 17:00:44 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
X-Gm-Features: Aa3M54oLxpk2gLXDRa_F0Dqf0GALiFFHt9jA2wD7D9mLStZQGGXeB1ARp7aIHIE
Message-ID: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Brian Geffon <bgeffon@google.com>, damon@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Kairui Song <kasong@tencent.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Ridong Chen <ridong.chen@linux.dev>, Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
	Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: uw5csrzgxj4k3z1ixkat3ekfrimp17yo
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 367058001D
X-Rspamd-Server: rspam07
X-HE-Tag: 1797843657-195433
X-HE-Meta: U2FsdGVkX19ZH06bhMl8AVEJYohbfvf6PoHYfubTSbKHzohTN4AsKKcPgUAflQLXDg7Innzhtv34omMFlhMsjlSl9+IC9mSmk8IjqSVfkJbJhWErzEQ7iUKo4oEAbEIXdo28/SyZxcWUnm49u9yz5IFbMKKe68UkUqH9zibJIU0epNoRghmwuOtNCVGF866gCK2cQFhqRrtlx2tfnQF6x7YNCmdik1YAAJUEuvjJn4IICaKiY1/B4YZ1dJ5p8hCW/cW4SUlG2H039EAM71hUMRdVRrIZgblQn0+gquL/1lSMKNHd7x294HIUj2X7G9C8bqnpanNotPHMtKnZT0aNwtiweN8xc8wG9O7v/gBvtIfabd1Cpe8lbyrxHZuV/h7QckSrg+f2uaT4qZjO1X6VHz9r/q5o2kyqoQcPo0od0DvXyM98nc4IQ078Z939ObxAn8tsZxvXELSdBXDe0LRNggk3et1VkCosY3/qfFGMlB5rzRoNeHww6iCM09djWfq3TSczMDHPXFvLhhsuY1JBFKHjU1rg2+GvOAGsdCyO9PvM8nHLpve7isMRdCEg5atEkgIow+UvcM4JKqKIhDSfHvD8gbMgPHKdvEYJ+P6xyV5cOZ28qE8I2ACr76wkMYigNCcTAwiU1B7CF64jfL0bgRDVnza+o+2q3b/VjN1oJ8XNh2p6vJ59I2WUm3NjQUmK20+ZvHNLaLNAzRafZWeTwEqz7moi+fb8gyZi32fODIzA53dvMlxgOTceuWU5l11k5Zd+mnn0e4eJI4bquoBOfmPDRhP+KSJRxTaoL1TSWfqW0c+IVxwxHNGifcJrIUQZwhGpLJTthef2BpBZr2dv9VpkL8EQ+sf7VnPqAJw0K3XfMR/+XZCwbzl/oobB2jx33kXgaa1zda1evVgxejX2+9ujPJCpO1glJFuykaeqr2JxRbzYglPvxMStlr5hIBGt0JQn73EmRC0QKCiG9iZ
 7hsyPS2H
 sU2mp7Zlkxwco1HfOLKGfoNUU0gq6D50gbK4rJRxOdJtun77LoZ3PG8CNMGhXhRg+YdcApsos+8YWa8aXlSkqfgQ30eG1CBAYvivUyB6aieq/IR7UnS023704MQuKYmOki1LvINJagmCsXUSDs/utfpEA2ChGOhc6oiccQr85VW9xsirnh43N82ocxgYwcpyYmTR5h7RD/PONMADJJMvAyHPdKHMSN2xXI7IjjTp7NLpKEbHPsd17g4eXYkNlhH8VfhYr1HCIi/fQgdxoyfQ3sFe1QLMESHSgBOzvXCN3wFYa+iOkWDcZybMokJ+Xjc7AyqR6ToitiuqVUYJiDn6xnQ64bLbN2UCP1EvUGlrVNFP88Qu06AZx4wgDvU1Ptu+3TXVMzenFHQKmgkCkFi5toOBSiPtu3gUP0eD8S+0ehOYhL2hf7UZuJ9mL8I7qHvz94fF+JsB54vOJEozalXn+rdK8BHZ4Ee9XRSkHIInuVm89A3eOyI7/N4SPVie7ZNIxKp25t20/bQzZRrs/8EW16M3F0p6dPRjlyANYM4udLDeuXY98NoX+sz9iit/9gTjNL0ILKtri/lax9T5KaIDDUW8AqH6L6J61yYLBrmtAwrIoWUV+aaSJj6lQYCpEyD8ATTav
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 8:47=E2=80=AFAM Aveline Noir <jm5905938@gmail.com> =
wrote:
>
> With MGLRU, folio_mark_accessed() returns right after updating the LRU
> refs and never clears the idle flag. A buffered read of an unmapped
> file folio leaves no young PTE either, so page idle tracking and DAMON
> paddr monitoring miss the access.
>
> The page table walker and look-around also clear the young bit in PTEs
> without clearing the idle flag. Clear it in folio_inc_lru_refs() and
> folio_inc_lru_refs_walk() to cover them all, and in
> folio_mark_accessed() for unevictable folios, which skip the refs update.
>
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> Fixes: 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap")
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")

I'm not sure we need all three Fixes tags, given that they were all
part of the original MGLRU series. Would the first one alone be
sufficient?

> Suggested-by: Kairui Song <ryncsn@gmail.com>
> Suggested-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Based on mm-stable, which has MGLRU-FG now.

This looks like the right direction for the fix. However, there is
still a difference between classic LRU and MGLRU.

Aging and look-around only consider folios belonging to the lruvec
being scanned, while a single folio, e.g. one backing libc.so, may
be mapped by many processes across different memcgs.

With classic LRU, we rely on rmap walks to detect mapped accesses,
so we have a single place to clear the idle flag in
folio_referenced_one():

if (referenced)
        folio_clear_idle(folio);

With MGLRU, we may clear the idle flag during aging or look-around
in the folio's own memcg, and then clear it again during a subsequent
rmap walk.

But I guess that's fine, as it still reflects the folio's hotness.

Reviewed-by: Barry Song <baohua@kernel.org>

