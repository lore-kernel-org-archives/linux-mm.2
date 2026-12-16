Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6A69606A68B
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO25XG2K
Received: by kanga.kvack.org (Postfix)
	id 17F736B065C; Wed, 16 Dec 2026 15:28:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1583A6B065D; Wed, 16 Dec 2026 15:28:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 046736B065E; Wed, 16 Dec 2026 15:28:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D3FA76B065C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:28:30 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6FD6D1C455B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:28:30 +0000 (UTC)
X-FDA: 85550983980.30.58E13A9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 98F94140010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:28:28 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZO25XG2K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797452908;
	b=hLZryX45S/NXtYe3o9sgfbonO8N37U/LaX18aL5Qoipb1ta06NWZo71ohHrBVYQI4ZvWLO
	CnTe2lvoMcFd9loxG6YymRwCqhqAcULMjPoAjJ93DGLO1QtVf2UZTrOF26UqadLsl0TfXz
	RWkDy+ixPlUTpvfwB0jw9NAqjsy8O6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797452908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E9lccm0xVkpwp+WdOVKvw4kPpwI2yqbCl5WKb570/yc=;
	b=2xd7vdxRv3YZk0OHZ8Nku7E7jJYY9BwMO0PeN/+N05/eJgMZAKD3vvxHS9wAw4BXQZwHJO
	rio4FusiRiqiKj6bhP0QF6wfJjnTtEsAupkRmi9fONmfeSZhbCpBAwfscFQWa0VVUdJw0/
	dDjLXrjK1UySjmANUXL2SkG+a4YGKHE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZO25XG2K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40D5040D3C;
	Wed, 16 Dec 2026 20:28:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C4E1F00936;
	Wed, 16 Dec 2026 20:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452907;
	bh=E9lccm0xVkpwp+WdOVKvw4kPpwI2yqbCl5WKb570/yc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZO25XG2KktdBcFjA8JrhSSjqExxVKVyomnBPZlVZExLSrsLSf2VaESJt3bsGLZOPL
	 wy1xTXluwGQbwg3EodQhyudLuRbiMk6V5G8yJe4uWd8kSNR9U4sIDBOdWImiQDNNef
	 gbBfR0r1Y/E9gD3nk1iSYF+hQewIHTrjQJYyDY+0863ZqgHX0ySlZ7pL2yo6Fyzc3j
	 LLMocJjrIbyyPSMsUQmJ0baHOAUaF9QugTbQqio/RFsvtfdqB9j40/AHc722QYu7Cr
	 GZN5F0u7enRqZxhmSWIix8I5pONyJb+ilxpUTh9z9lCMFbq8ejIGv6z4uDbO0TL7hz
	 WKNyLBT6JuCBw==
Message-ID: <bea03c74-a133-4993-8d2e-8a4aabb96568@kernel.org>
Date: Wed, 16 Dec 2026 21:27:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
To: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang
 <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xbkkrwwqn1a8wzghr9fr4c17pct48n77
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 98F94140010
X-HE-Tag: 1797452908-755883
X-HE-Meta: U2FsdGVkX18B+UFKpP/OQ28A2wzlVb1ZmNQ9XcQBK1xNgcOVM10UuXd58cwBKD0cQvTE0gQZF4M518UsEJDfT38ko9/rvzJ3QsRwgPzpzNDi61ndko2MwXuuhIn9wPSLiDuCx7dtKDQifg2586MUSKSwkJhTvn+8f6tHgzrhziVa5BfF/FMdxZBW0ZWxXfnxCFtjHpx5jF0fgJrZa+0KyLz04S3VPrtu922C5c089a24EqoJ7jD+BMAas+SJNQaM9+UZqH+FMZ5NFId0pgoOCA0fukpWOESTQtXOeR8JaNlxJ+K7uv5BZwmHeEKTNM9IVnTYOlYCkdcJobBmClqcygGN8IhriknENSabCdmu48wujlceVTNOIUiZ3qkVitIdriIa6Th+4c+lcbfT/qLmULlyXP96YpkuZVBFyTP1GixcxSFcjZJkYqkoU8do9uqG/lmqPPgYIcK8kmBjHn78DCxdLwsBeuNhg2/MgIIv4vDTWAQ7s/lI377XCNc67GvSY/ooYml+YQZnTK7SQx9U7tD6pP/VZ4S2o4wVB8Y7Ts9g7ilLwYYsOHQ/D4vsnLEuyIqzaes5/TikOXHeOMRM8NN1JN8OJAeqojN0WfnG3UudjnM7nhxpFjrS4QlUEJ6ZO9lOApvXSbgtv2I69Hf2sJ3pD+mvlRKMo1sAhvlY0X4qBLqMP9Lm/3M1IuaSG63ra3TxmLF/6cErmXo79OFUv9q8566hocWWdES9GypkKY7upuuBY5/btDorvxn8Ca75LWODdK3XmdGGGSQC9Xv4XGqkl+Kg/PDAjVcFaggeRBd87CDOLFxzH0RS9b116D+eo1qOPnl+rQPv9DMyB1kPkV6UZrHCJHZcBXVh3UfeywzpZSCVIa+atDTtHFICKNez5F/B1b718K6/5N2fUuLTHcKismaCMmbFgryIAuUEsG3QuNywDBQZLZRonNFqIpEbKNIkoJPFADmb4D33l+X
 peqBY/lI
 y+FpDhBnstlpsfdOtQOiIclyAOgrEVKXxxBcIRqSfwK8QeiEiQ0i9jTg3QD0xvhkRJVhlf3R8GH8WxXNqp/fhwlwPmg4+Bkr0VYEYtEBAknijhvTbJ5EJAh42c5OJN8SaSjZiiYZAAHaz1+qk1SQPObdIYMT3dvHx5lI+56U9u8GsIyFOtn0oXQ0azZCLvejBwbDdy6N6Ex71roCo0RmIZByd2+N9iZpmNLjZBE2ZwA4kceOjJw+i51U7w5DP+lkhJNxGj740rP0uz63XNVy6oHoG2vdEmQ4HgNuQ1bmiWfalsxH0tGKdMMAG/FG2G0Bp6HxSuzuoM0Pt8WsKfRhJnWT/Yw8hfTMvY857NGdqcm9Lp/alStQ9ArTk6ZQK68I06GDn8ePNUWb9F4Mw2uno0huxTg8XTBxCQSP9CcC8Vm+ehlRp0dzG0d0cmkcVJ2JuE1dP7gixmFxDAPXoLGGLGohHg0W40LSw+gbRYVsiqsIm/3eX0+mkuMu65sjtSIoKZ1BvT9lAH+AseoHGsi7eR61KzC2Ee7qty3EfCEaEMbfemZn7NhZiQOxC97U4oMBbrN9HUOQdRtmnUZ9Pmje0gnA7/VbBXW6I421EbsEE6wNfRlk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 21:02, Zi Yan wrote:
> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
> 
> It is on top of mm-next-2026-12-16.
> 
> It is almost the end of the year, but I would like to push this out, so
> that people are aware of the fundamental changes in MM.
> 
> Happy New Year! :)
> 
> Background and design
> =====================
> 
> User-mapped driver/kernel pages have no anon_vma or page-cache mapping for
> reverse-mapping walks; calling into rmap only maintains mapcount,
> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
> rmappable-folio invariants in rmap (see the TODO in
> __folio_rmap_sanity_checks() in the base tree).
> 
> For ordinary buddy-allocated folios, PG_folio is set at allocation time in
> page_rmappable_folio() on every page of a non-hugetlb rmappable folio
> before the folio is unfrozen, and cleared in __free_pages_prepare() before
> returning the pages to the buddy allocator. Restored memfd-LUO folios and
> ZONE_DEVICE folios (device-private/coherent, fsdax, devdax) set PG_folio
> in their respective initialization paths. Hugetlb folios keep their own
> rmap paths and do not set PG_folio.
> 
> Setting PG_folio per page aligns with the per-page memdesc direction,
> where each page will carry its own type.
> 
> Overview
> ========
> 
> 1. Preparation (patches 1-12):
>    - Mark folios rmappable before unfreezing them in the folio allocators.
>    - Allocate or initialize folios directly in:
>        a) NOMMU ramfs (via alloc_folio_pages_exact()),
>        b) SquashFS bio reads,
>        c) KHO/memfd-LUO restored folios (standalone fix),
>        d) nouveau and test_hmm migration destinations,
>        e) Btrfs extent buffers, and
>        f) device-private order-0 callers (folding zone_device_page_init()
>           into zone_device_folio_init()).
>    - Allocate the huge zero folio and movable_ops migration destinations
>      without marking them rmappable.

We probably want to get most of the above out of the way, such that we are left
with mostly core-mm changes I can then merge through my tree easily without
causing too many conflicts.

But let's discuss more details in the new year :)

[...]

-- 
Cheers,

David

