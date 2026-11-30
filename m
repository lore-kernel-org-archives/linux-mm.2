Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D597606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 08:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pisnp.net header.i=@pisnp.net header.a=rsa-sha256 header.s=rs20260908 header.b=PyqJPP0z
Received: by kanga.kvack.org (Postfix)
	id A71DD6B05B3; Mon, 30 Nov 2026 03:35:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FBC16B05B4; Mon, 30 Nov 2026 03:35:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9397A6B05B5; Mon, 30 Nov 2026 03:35:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2A3DE6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:35:51 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 934668093A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:35:50 +0000 (UTC)
X-FDA: 85491127260.05.E76E305
Received: from www3605.sakura.ne.jp (www3605.sakura.ne.jp [49.212.243.145])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7A69C100006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:35:48 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=pisnp.net header.s=rs20260908 header.b=PyqJPP0z;
	spf=pass (imf14.hostedemail.com: domain of hiro@pisnp.net designates 49.212.243.145 as permitted sender) smtp.mailfrom=hiro@pisnp.net;
	dmarc=pass (policy=none) header.from=pisnp.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796027749;
	b=2EwZn3UErM0v45wjwYNkkp6FZGbe2p6n9L0CG3jF0Nxxm2Ignq4NiO2lKJjU2qowUn8Sfv
	Vgh6SuwG3Eb82V/8p3LFoMl7Zji7acv1P+TcqBJgziGpYHxn/fQIVcPl4bP79inD6N+Nzc
	3yN1pgK+kduWWCpiWNPycdEObk0qmLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796027749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Q9+bjDiuHNX3IcNYIt7ZESkiPTh36T3+ySKdplcSBLE=;
	b=cEyVcH/zZmrd7VwHH3XZ6VhwiV/RiT8fMjl1o5AbbD1LkVLC/2vX03bn7VRWNraGBuji+E
	aDYwJCDNo0qu+ijEXR/KUFZdafuqEH0a6wke53UEiiRXtb8W1KFLLpfEucCjErswMloFRA
	9TkztjXhFQkPJEEPtcg+HY7I4AX+v7A=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=pisnp.net header.s=rs20260908 header.b=PyqJPP0z;
	spf=pass (imf14.hostedemail.com: domain of hiro@pisnp.net designates 49.212.243.145 as permitted sender) smtp.mailfrom=hiro@pisnp.net;
	dmarc=pass (policy=none) header.from=pisnp.net
Received: from www3605.sakura.ne.jp (localhost [127.0.0.1])
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTP id 6AU8YoM6026340;
	Mon, 30 Nov 2026 17:34:50 +0900 (JST)
	(envelope-from hiro@pisnp.net)
Received: from hirotakay.c.googlers.com.com (57.134.185.35.bc.googleusercontent.com [35.185.134.57])
	(authenticated bits=0)
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6AU8YbfN026202
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 30 Nov 2026 17:34:49 +0900 (JST)
	(envelope-from hiro@pisnp.net)
DKIM-Signature: a=rsa-sha256; bh=Q9+bjDiuHNX3IcNYIt7ZESkiPTh36T3+ySKdplcSBLE=;
        c=relaxed/relaxed; d=pisnp.net;
        h=From:Message-ID:To:Subject:Date;
        s=rs20260908; t=1796027690; v=1;
        b=PyqJPP0zqwsOergsVkqEzlC8vae6iWPzHogSRQF/rARdehVuVS2PdWqJn3pzBC8n
         LN6EKo17JxUPi6nqp4G4k+w3ax7so1cmQXsUYC/4JrABLLJQscGhPPBX2SdytS35
         /73yplUChq0dEhcXVoN/nXb5v2vREhYNDy7ZUMYBuDS2cKEs738/DskNI2mmquH/
         gbI5Slvq0U+GVRxZvxZ33ILh6SeNHaKKHPWDZiQnStMvHq/5tjNjF48/BVaKpAwH
         G3Cub3d0FljpcLxQWY+A4g0IfC6jF38FNnSQDysax0g0dxGwcDmWvNOMSWxVPaee
         JQz8ACCqzCYkEwI1ujQ6JA==
From: Hirotaka Yamagata <hiro@pisnp.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-api@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>, David Hildenbrand <david@kernel.org>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
        Roman Gushchin <roman.gushchin@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>, linux-kernel@vger.kernel.org,
        linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
        cgroups@vger.kernel.org, John Stultz <jstultz@google.com>,
        Minchan Kim <minchan@kernel.org>,
        Alexandre Marciano Gimenez <raging@google.com>,
        Tatsuyuki Ishi <ishitatsuyuki@google.com>
Subject: [RFC PATCH v1 0/4] mm: port MADV_VOLATILE and MADV_NONVOLATILE to v7.3-rc1
Date: Mon, 30 Nov 2026 17:34:03 +0900
Message-ID: <20261130083407.2669584-1-hiro@pisnp.net>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav415.rs.sakura.ne.jp
X-Rspam-User:
X-Rspamd-Queue-Id: 7A69C100006
X-Stat-Signature: m3nj1k9kjq8xr47qny33zkfaj31fyg95
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796027748-961679
X-HE-Meta: U2FsdGVkX1+7XeaXzWg5wW/iqQOKAq5c6sXVCR97FYDMMlKCams+BZdEnPhZs/KjTij1XFmJZdmTvoH1nipZws/DazwiI8sgNpv0EvHmxj2XaLKvll+bL8wiVT/6/33n7N99a5laV8cYHU0/dReZeTdArsL0LO01VvMPYChxuT4CVYYmP7gmIbLWFQ7Tqq7ePaAtcccayc/Zu3vgcTTM9a8kCB1mtbUcWEzHU1/J64RoGMNc66aihoqwXUYrKzk0xwlYKQJnN7wV9NnP6EjteSOXhwo+JtaIM2VeRyE+lpqb5FwF7F6ncecFpPg83DBlDoArTwca9GjKtARrG8AFsVIExClhqVf7LU8lG3O2Cn0G/mwHE/Km0NPt8wzd8sPPzH6kjNeFVWLIaX0n+P7zNmDtnqqlBYXzfXJHG/6TRZfRgjdxvVdeXYtwqQ2TCRuRhVhIoVDopn3oO+dbuJ7+sSQwrGhca5A0iwnBLZn8cJmsXlKXkSP+tpMIZsjtA1PcUBP9tEQdikju8FyeYkeFg350KsqTqeeImXMn5n9kZ+qBw1Xh/zdzc8CJ2X8b7dm2onSpSe3TGTf8L7uXS3WYyIRlZDgemUZ6fa2K+nasrkZgLRGQSmbOf12Nei7WLIm2pcQJY4z/aw0DwreXUeBXnkWDOmZALlfgRvrG0Q0FO3k+5Kojts7uRlkwuo6I70JQYN27r4pinNFXc8DRkvs6o7T6APnGOAmlIB/vzyKtoHVVqVwzWmHgCGoVwToIfJ+13bG7TKIyzlso8uHvCoM2Ej4uk+w/rSlG1idTxrrS4TmapWaBxA9uhB6cYQk9BqqInkXSW5cj4A/r4fRHKN+qgeelasJ9PXU4Dy8EVsoqFCUgwHQpqBh5kUT3q2X6M5/5FqM/+Lb/RIsziejox+AHhRXmrbz+I8l2r2raCgpMcHnsiJ9ManURF5OogwJXW6hEad2umWR0fSNi57LAayr
 0WImOx2J
 WPBdbBovrL1R4dpVMypNTK1MADqrj50m2GGwtcNMCqnKwkYyrAE+CM3qRP9uN7okvdDThAnVaaoU6TieZWxqFkZkXHRv3hxpqVWQylhvbNB9r8yR3KhfJ5BCEy1PGDjzqesH8fwzt3/ro8uUSblgbDdcAodIRwkz44SPrWvj+tdaMlppcbefQUvxx+F/o49fIQsuA0L9c1AzKoue/WHllO0IGAl/bLsOR5QbT5VYz388PPN7HPvlKNB4behW3koKhIOOm13doSHN8cVzy0NQWtxeVoSCUvvpuqgrfb10eWnwMgMwINVd/f3GgDthbfvfF+Vz1b9PSfbMWdwvzKbsP5YQC1Dn5b7QJH7OkdAy4B31V3BdBMShDKQw05VlsFGgva+puEUZQUG70U9fyZUF97p7O49nDvp9STZfFfb66d9ZESXqP4LTBD5qoRMJoMbF35KNI2DVO39BWMg8Z/Fyc84nvmuvjqbRa0bDG5WX151N8TEFD33tygyhUkUzLMqouxkukfAVr1gVYDNoeTgEPlZfYkoBa+YY+XS//9vw+7QOFQ73zR8xsaw5nP4L2hGxzC+NcO+P50Qx+2nuK2P4+3BD0ukUPVHRVjPUzXzphC3EUkCE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC series revives and modernizes the volatile ranges patchset
originally proposed by John Stultz and Minchan Kim [1].

Volatile ranges allow userspace caches holding regenerable data (such as
decoded image bitmaps or other private caches) to mark private anonymous
memory as safe for the kernel to discard under memory pressure,
bypassing swap. Such ranges are marked via madvise(MADV_VOLATILE).
Before reusing the buffer, userspace calls madvise(MADV_NONVOLATILE),
which unmarks the range and returns 1 if any pages in the range were
purged while volatile (or 0 if all pages remained intact).

Unlike MADV_FREE, which silently zero-fills dropped pages on re-access,
calling MADV_NONVOLATILE before reuse gives userspace deterministic
notification of whether cached data was lost without having to touch
every page.

If userspace instead accesses a purged page while the range is still
volatile, the fault raises SIGBUS; after MADV_NONVOLATILE, the next
access to it maps a zero page. Zero-filling on fault was considered,
but this series chooses SIGBUS to catch missing MADV_NONVOLATILE calls
and partially purged reads instead of silently seeing zeros, and to
keep the optimistic read model from earlier series possible so readers
can skip per-access MADV_NONVOLATILE/MADV_VOLATILE calls.

Volatile pages share the regular anon LRU, so currently they are not
purged when swap is disabled or full. Two alternatives were considered,
but neither was satisfactory:
- Keeping volatile pages on a separate LRU: changes eviction order and
  creates balancing issues against page cache and swap.
- Keeping a linked list of volatile pages only, in addition to the anon
  LRU: allows scanning for volatile pages cheaply when swap is full, but
  making pages volatile then requires scanning, which is expensive.

As a future extension, finer-grained purge reporting could avoid
regenerating an entire large buffer when only part of it was purged.
Within madvise(2), up to 31 bits of a positive int return value could
encode a coarse mask over N equal sub-ranges; configurable granularity
or an arbitrary-length bitmap would instead call for a dedicated syscall
taking an output bitmap pointer (similar to mincore(2)).

Key changes from the earlier v14 series [1]:
- Use PTE markers (PTE_MARKER_PURGED) instead of consuming a swap type.
- Defer purging in shrink_folio_list() until after checking references
  (immediately before folio_alloc_swap()), allowing frequently accessed
  volatile pages to age normally via LRU/MGLRU.
- Port VMA handling to Maple Tree and modern folio APIs.
- Add a PGPURGE vmstat/memcg counter and a tracepoint.

This series was evaluated with Chromium patched to back discardable
memory with MADV_VOLATILE/MADV_NONVOLATILE, running the
multiwindow-memory-stress benchmark from chromium/web-tests (30 tabs
across 5 windows alongside 4 background Chromium instances in an 8 GiB
VM with 8 GiB swap). Backing decoded image caches with volatile ranges
reduced the software image decode count per run by 18.0% and total
software image decode time per run by 24.9%
(Renderer4.ImageDecodeTaskDurationUs.Software). Under slab_nomerge,
VMA-related slab overhead (vm_area_struct, anon_vma_chain, anon_vma,
maple_node) was +228 KiB mean (+1.55%, ~0.003% of ~7.2 GiB total
Chromium PSS) and +76 KiB peak (+0.42%).

[1] https://lore.kernel.org/lkml/1398806483-19122-1-git-send-email-john.stultz@linaro.org/
    ("[PATCH 0/4] Volatile Ranges (v14 - madvise reborn edition!)")

Hirotaka Yamagata (4):
  mm: introduce VM_VOLATILE and MADV_VOLATILE/MADV_NONVOLATILE VMA
    handling
  mm: add PTE_MARKER_PURGED and TTU_PURGE for purged volatile pages
  mm/volatile: purge volatile anonymous folios during reclaim
  mm/volatile: add PGPURGE vmstat counter and purge tracepoint

 MAINTAINERS                            |   2 +
 fs/proc/task_mmu.c                     |   1 +
 include/linux/leafops.h                |  14 ++
 include/linux/mm.h                     |  12 +
 include/linux/mm_inline.h              |   5 +-
 include/linux/mvolatile.h              |  48 ++++
 include/linux/rmap.h                   |   1 +
 include/linux/swapops.h                |  18 +-
 include/linux/vm_event_item.h          |   1 +
 include/trace/events/mmflags.h         |   7 +
 include/trace/events/vmscan.h          |  24 ++
 include/uapi/asm-generic/mman-common.h |   3 +
 mm/Makefile                            |   2 +-
 mm/khugepaged.c                        |  17 ++
 mm/madvise.c                           |  29 +++
 mm/memcontrol.c                        |   1 +
 mm/memory.c                            |   5 +
 mm/mprotect.c                          |   6 +-
 mm/mseal.c                             |  20 ++
 mm/mvolatile.c                         | 311 +++++++++++++++++++++++++
 mm/rmap.c                              |  14 ++
 mm/vmscan.c                            |  14 ++
 mm/vmstat.c                            |   1 +
 23 files changed, 550 insertions(+), 6 deletions(-)
 create mode 100644 include/linux/mvolatile.h
 create mode 100644 mm/mvolatile.c


base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
-- 
2.56.0.611.g1030f0b940-goog


