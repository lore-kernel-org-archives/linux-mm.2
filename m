Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B48A606A33A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 02:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Epv+JbIQ
Received: by kanga.kvack.org (Postfix)
	id 8E19D6B05B4; Wed, 23 Dec 2026 21:34:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 892A26B05B5; Wed, 23 Dec 2026 21:34:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A94B6B05B6; Wed, 23 Dec 2026 21:34:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EECE56B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 21:34:57 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 44FF680A51
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:34:57 +0000 (UTC)
X-FDA: 85577309034.12.D0F52C4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 9AB5E2000F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:34:55 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Epv+JbIQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798079695;
	b=sIoQB4mN7yetOm2c9jk4rrJrLs8tmZ67JQP5SshZEHzshmBsebCFqZXoTr9xPzRSi0pcXf
	NTdqnK7fhclnrcuEzFf9Fc3zZGBuWdIGbWw/drf7p9lzDwMBdOwSxjn3cOL6jBT4kHbaVe
	YhS5UoCrZfgqZIjy6AecjePXwKjUmkw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798079695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qbeFs09MBokvFQWoN22NbvK5pED2XaCnloclu6o4xGY=;
	b=kMph4F1waawsYaJofyPEjL+UrFtnB5a4iFAiNWbUinVwfsjyFcSpTZYlgjokNKiyG6UjNl
	Epmp6m0G+djQFoU5NoTEywAShRUSM1brvz2V/iUi/zZmzEFDiTCh/2Lg2eF4geY3DgSqBM
	uxnP9HOCtLe502j8XcBInT9GUKUH/Lw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Epv+JbIQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46D79605C5;
	Thu, 24 Dec 2026 02:34:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76AD91F000D9;
	Thu, 24 Dec 2026 02:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079694;
	bh=qbeFs09MBokvFQWoN22NbvK5pED2XaCnloclu6o4xGY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Epv+JbIQ6kt0NFDohle4IYFgHzk8weEdg9kwq3LdS1OnfSgAM5NqBnIqVEDNiwtdj
	 IzcUZSy01LkkWyTtJboH4pY3LbRKaXquzZfQgXe7tn3J8JjVdiQNyfJF7Qdl4HLZzC
	 rirhchxk80jlBlV10NDlo8EHAa4LlnutVQIGyc7LsVLOeXHSFrjba6wPkdpXIkJSt8
	 rk3KB+z1ZqdADPqVTT27i6n9PwmOW1MuHZaeZ8kpT0M1Auu22lxNfub+Llf06Lj6GF
	 qpBBfwOpoNnJWeP50KVECACh/BjE0V9sgBb4mk58TE77+QhTtprBh96uhB8uDU19Mo
	 IYtttnnULi42w==
From: Roman Gushchin <roman@kernel.org>
To: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,  daejun7.park@samsung.com,
  David Hildenbrand <david@kernel.org>,  Matthew Wilcox
 <willy@infradead.org>,  Zi Yan <ziy@nvidia.com>,  Kiryl Shutsemau
 <kas@kernel.org>,  Johannes Weiner <hannes@cmpxchg.org>,  Michal Hocko
 <mhocko@kernel.org>,  Roman Gushchin <roman.gushchin@linux.dev>,  Shakeel
 Butt <shakeel.butt@linux.dev>,  Muchun Song <muchun.song@linux.dev>,
  Harry Yoo <harry@kernel.org>,  "Liam R. Howlett" <liam@infradead.org>,
  Vlastimil Babka <vbabka@kernel.org>,  Mike Rapoport <rppt@kernel.org>,
  Baolin Wang <baolin.wang@linux.alibaba.com>,  Nico Pache
 <nico.pache@linux.dev>,  Ryan Roberts <ryan.roberts@arm.com>,  Dev Jain
 <dev.jain@arm.com>,  Barry Song <baohua@kernel.org>,  Lance Yang
 <lance.yang@linux.dev>,  Usama Arif <usama.arif@linux.dev>,  Suren
 Baghdasaryan <surenb@google.com>,  Brendan Jackman
 <brendan.jackman@linux.dev>,  cgroups@vger.kernel.org,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  pdaejun@gmail.com,
  Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4] mm: fix /proc/kpagecgroup oops during large folio
 allocation
In-Reply-To: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
	(Daejun Park via's message of "Fri, 18 Dec 2026 18:47:21 +0900")
References: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Thu, 24 Dec 2026 02:34:53 +0000
Message-ID: <7ia4cxqrxv76.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: p58zxbh58sg9jo9eszqmbnf9eqt47j7i
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9AB5E2000F
X-HE-Tag: 1798079695-177092
X-HE-Meta: U2FsdGVkX18jk0AB5oYScHxWumNr4W5XO7ajdZ9SLZXCoin3fVa0inQKVlhkpbeu56OD5N7BlYMBidcSYGOnJxq66wqSRDjXBbBsaCgg94neY4Cc2a0+G+1RfxuDPTYvDYtYIjAYdwS+ty/cZflpUpB8mAOMjFJptbu0FvqXBFp0FDErIaijEsYdpqBJcgFKzRlq1DJk2RRuSHfodv7X98uU0utpeQQrrFF8rWeMj9MQgILnbdZk3fnXmMmco+dV6XuX53xWTFspYQTlRgmHu3pkzxSX1ZRc9w7QwviCZ5+gZRM6hQxVUUjOrKK66+yPKlsnLeL0Lq9YhcMqTjMm88+u3L+P7TOwwLlTWXBrgZ0MFJhE7U1QMZjyT9w54GHswwt+Er3z22nJX6IcBJRTbIayrFAurcJ6CCzZF8xGlYvDaVaBoK92lGRe6KaJvcet52y0UOg0JUi57wdC/+psBNmcjInwJGRLTMP1zeeOHmh3xaVV1HbS/Cb75Tny0WVBPtotgkp7cuDfBiwuGyaxaclNv/K7dS//YmqvYUYBSapbOFpz3vLSp2xBETRQY60OjL3KLWt2tUXvO1S3cFd9GBrCDHGBvFuO3vAGaIk8mMQajKCMQ8S8lPJRaMvCwaxmgSEZqCvgh/uVYDwk4uImq6JagObuuuJuKtvIsQ3GdqH9V2JUtRDP04b+8fSVLF2cY5jpO4P/DMLACONtcGKUFMyxcQL6toFy8+qgi88PNSwgrLaRRRMa1PLxFl6TopY9JQ1vr+wZ3SoQTuuKlXL9D2UI9mGCWee96hPEogLBCGjwJsaEa7zHOLn+Ox5n211L8psl8jQVOsO3iW3v0n7BhKPaVDIS00uM1oaNrn/Y/sTl12amf/IhGrssHqw9UkXsyg69fI+RBqt3NQKTH879su1LlME/7gvMhhHSjQu2SyYW5S1X/WVJWAhnF9P94cic9b62Fl2H+d2q556xayE
 YUkg61D3
 C2CUq/u7nD7a+KtbU7gcEkW6hOLHBa/4q3OUbZxRUVSEcj0xtVBesGiesa79a08l04CiWURbbyO7rmhIaHj/Y3/Fmr0Zdpz9do9h4zgJmb/eeAF3aO6lpVKsZMp/jrp/sfxHIlzPKqb0rhksbl6nxn03N3shBUq6dTRIJq2+ZjFOPGLfWtohLUd/LndikqHi9GVTJwlY1MbVBckTIRMdAYJIx/z9mCPFqF6Wsu4x16U8HrvI+0urfs6sPvMqpmILuHmPPsOUW9rT52VxrPiBksohfiXUSyoB4GRcJJ4d9baEhGM/AC/GAFeOTnbXEmbIAOrvgMKFGxrAM8JlqCtbNmKZSaBuAa8WMuVi+LExgmQ70qiBHfOe77sh4LPJR+z02EYAnIsOh7C4jH4LWNs4p7uOCG6BNiixgbH6wqeRKnUjeyg/k5HKQN+mdXBABI0jmQIrYg0u9CBuLOy/FS+h7yYAtrALFm8VuF1Ykbhk9jknF744lOJGCGb8Dudjwts7tVqXplEZ13sQaWnGnO82hk2u2ekE7jODVt9UKlt/4IL1vc5Otp5IUWg0JZvVHiikyw/xllcpUrf4RDFm9EnTSTfpaYqC9FycwuTdR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org> writes:

> From: Daejun Park <daejun7.park@samsung.com>
>
> Reading /proc/kpagecgroup can oops when a large folio is allocated at
> the same time. Reading the page_owner debugfs file can oops in the
> same way. Both need root.
>
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer.
>
> A PageTail() recheck after the load misses a page that becomes a tail
> and stops being one in between. Instead, decode the loaded value in both
> readers with memcg_data_lockless_objcg(). It returns NULL for every
> value _nr_pages can take. On 64-bit big endian it also returns NULL for
> an objcg at a power of two from 2 << 32 to MAX_FOLIO_NR_PAGES << 32.
> For example, s390 maps memory at address 0 by default, so with more
> than 8 GiB an objcg can sit there. Non-kmem folios charged to that
> objcg then read as uncharged, and the hwpoison memcg filter skips them.
>
> Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Suggested-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Tested on x86_64 with KASAN (mm-new): six threads read
> /proc/kpagecgroup at head + 1 of THPs that are faulted in and
> unmapped. Base oopsed in 4 of 4 runs of 300 s, this patch in none
> of 4. With a test-only udelay(200) before the load, base oopsed
> after 0.23 s and this patch ran 300 s, rejecting _nr_pages at least
> 120,480 times (0x200 in all 600 logged). Compile-tested on s390 and
> i386, not run on big endian. The allocation race was run only
> through /proc/kpagecgroup.
>
> The decode is from Zi's reply. He wrote it with an LLM and tested
> it on arm64. A folio reference would miss charged large kmalloc
> pages: they are frozen, so folio_try_get() fails on them (David and
> Lance on v3).
>
> "mm/huge_memory: set memcg_data before a split page leaves the
> folio" and "mm/page_owner: also check PageTail before reading
> memcg_data" are still needed so that a split reports the memcg.
> This patch updates a comment the first one added.
>
> Before v7.1, memcg_data of an LRU folio holds a mem_cgroup pointer,
> so a backport to 6.15 through 7.0 needs a different decode. 7.1
> through 7.3 also need commit 877c1d0059ca ("mm: memcontrol: make
> obj_cgroup_memcg() handle NULL objcg").
>
> Changes in v4:
> - Start the _nr_pages range in memcg_data_lockless_objcg() at 2, as
>   Lance suggested. This changes the result only on 64-bit big
>   endian, where an objcg at a power of two below 2 << 32 no longer
>   reads as uncharged. Update the comments and the commit message to
>   match.
> - Keep Zi's Reviewed-by from v3. The lower bound is the only
>   functional change since then.
> - Rebase onto mm-new and test again.
>
> Changes in v3:
> - Decode memcg_data in the two readers instead of setting bit 0 of
>   _nr_pages, as Zi suggested.
>
> Changes in v2:
> - Subject and opening paragraph as Andrew suggested; drop Cc: stable.
> ---
>  include/linux/memcontrol.h | 45 +++++++++++++++++++++++++++++++++++++++++++++
>  include/linux/mm_types.h   | 10 ++++++++++
>  mm/huge_memory.c           |  3 ++-
>  mm/memcontrol.c            |  4 +++-
>  mm/page_owner.c            |  2 +-
>  5 files changed, 61 insertions(+), 3 deletions(-)

Acked-by: Roman Gushchin <roman@kernel.org>

Thanks

