Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 580D2606A6A5
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6Sr5Yj8
Received: by kanga.kvack.org (Postfix)
	id 7B4126B05EF; Fri, 11 Dec 2026 11:35:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 765286B05F1; Fri, 11 Dec 2026 11:35:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 655416B05F2; Fri, 11 Dec 2026 11:35:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E9F906B05EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:34:59 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6F1B7A7BC0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:34:59 +0000 (UTC)
X-FDA: 85532251518.21.756C98D
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	by imf25.hostedemail.com (Postfix) with ESMTP id AA1A4A000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:34:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G6Sr5Yj8;
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797006897;
	b=mWrbDzcm2vKbLVTHpmf/PPBi68Kxo8MMzeHU9WWU64mPoApf6Cs54ZGoPaaz6zSNGITVJS
	TzUWjdQEeG7e+lYDbz6cllFrvCOUS0EMML6BxEPLHxz9s4NDPjzaZl43YGWoY2C22S9dfC
	h3+Bz8hHDZyLFxxpQhSfvN+muQXkJEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797006897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=phWgbbw92Iv6SrOgohNkXfsPndjWtCS3AI3uVxZD3/U=;
	b=KZqHxDGjnbphaVtsdVaY74I6OMMVW0n2nltQ4G4vXQTY65fLqUWB+dyJmwiJb39CZo9nrM
	DaMSRO7RXtS3xiu7FyGcssYOltMqMLbfWHLgfuInt7ZoQCSQpEpMIeLYaCGTSITtTH7GdL
	dP3XvpmiU9NKbLrmVShlyL+vgDI527k=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G6Sr5Yj8;
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86430b4ab3aso688082a34.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006897; x=1797611697; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=phWgbbw92Iv6SrOgohNkXfsPndjWtCS3AI3uVxZD3/U=;
        b=G6Sr5Yj84ZLUwWwM9IkfPN0uGaw703LTlGZR6TPJcMNFcoFau5jOyGFAhNkCsECftQ
         8u384a6l5ayq0ZJAjCUjSKNH8+KYKwJ+DxOw7v0y7FVSfcQjJMZB+sM7pTV2e1oJrcya
         MYCpJjBlJl/uA46Htyl58m7JLfps8C67xqkO8wxZ0DkSgkVOnUohnrnu+mOgTU55hOhq
         +V6xxKDVs79UlIB5duZZZ3481yuIzn2qiZxsFGk1lTvIw25zDf4tiuovrMujTBJFFR6O
         ohTvsB1zcXErAvfEoUOqOPIx5nE+I1urpmxqJzz38IYFyqrdi8h65uDsWFuRL9Z/W645
         dcCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006897; x=1797611697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=phWgbbw92Iv6SrOgohNkXfsPndjWtCS3AI3uVxZD3/U=;
        b=Xx8f0hVrv7U/1qgmtTZMMt1ofBIqmn1NuCNrRrATqrRXAbdCX043OVot5/4tVvYNO0
         8WbDbS7Xz1mcUfKacDj3rtzmtOvN4X0sY783YI6IsxEi3grTbImYG/n8QeuR7BIbQlFT
         WY3s0ja+Hsjx1vVPytkPhT8OdAhc8CDqgkcWK//QeWmiWuRHBcAzxG5/KQem6WUZFQ+i
         bM7HA6qYT3z6qKWv85hubojGPcjQuYTuXREETEJU2iEj12kakuDDcPN4p6Pm+I7rG3bH
         Rb5nbtAJhRDoosjhVAnEsAiC7BRfnCtpQp0HMWA2Bq2UyxfvrWpWZll7wCVn7DdwwjhW
         5pNw==
X-Forwarded-Encrypted: i=1; AL+hErGw5NUC+il7sk4o9cxkCL1kD4WWVZ+rUtj2+lmXKZwjoW0Hef1PKEIxnQANbAOZ9Ecuk9jbBQYASQ==@kvack.org
X-Gm-Message-State: APuU4Z8GiG0CkIetUMGUFu2S+QJbnevKmm/15lDgHRiJXijzFsC6zHrA
	FKuynI+6BHWMGiOcFNt9PwfRion3avEsrUUBTRAHuGSZ7k0/qC+mM5/H
X-Gm-Gg: AZFdTZeF7UlxO6P0PS0h17iSMLFDYQYk1PEjewSHsFjmWi9ARs12j+EAGVT6vTNILsb
	3VZNTutXjRdlWtML30qwxeZzNYnMTnNtTawPu9MUMGLu6aWLa2Wj2t1K0B7QsDKbxnldYS3yZCG
	xOXrjuKnj2x1oPWXddNCOeu/yHpu4LAmd6oOJnENHBRN3elJJVJIUMygrgybJAqvlcSIj/wpQru
	DEoANO7BayLJ4fx3dxwpqKI3TPOmKawR4GA5bGSoqr7uom1xZ3IeGCruVLqhi7BRHz/PlUXikNg
	trTAS8zkYUfg4AT8pmVxfwvvSVOTSPCAlmIBGwDjYUhgajfykq6Eh3Hc+4bszswgL92hVkUEy7j
	FXfTEu26+0SoQLPFBu8cQWPXqPGNXhCtLD6a3QAg9HlMyThQcBKuN57CsI1leu8J2rhvk+QX+FW
	kFQXsBzdLL7NThOYkiK2b8ySnFL+kLQWjrpUNueRR4MmvT67c6elGlcmETfDnC/4yJ3PkSK1EUm
	l3DnUwCs8rpcs/11gc5p++/hJC9bXUPCQd9aRU9cMhVMU8VkI0sPmXV2h2FafryH2B9pDEVF4hV
	wn/KmupH4C7JVN38Pp+Lhn17lXtBk95IzJK+uqd/8tpi1QkRZICTYdsWA5Nm
X-Received: by 2002:a05:6830:2e01:b0:862:cc8d:abc1 with SMTP id 46e09a7af769-8645bf9aa66mr4137330a34.5.1797006896685;
        Fri, 11 Dec 2026 08:34:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:48::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d48378sm1888196a34.15.2026.12.11.08.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:56 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v10 0/7] mm/page_counter: move stock from mem_cgroup to page_counter
Date: Fri, 11 Dec 2026 08:34:47 -0800
Message-ID: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AA1A4A000B
X-Rspam-User:
X-Stat-Signature: 7fpqw7yu6mom5a17g6gzoyirysd4nohw
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797006897-254409
X-HE-Meta: U2FsdGVkX18Tsmt/ZcLiD0JBCAZzLEC16bgZ5sGQinFyeIrYPlECZ3orSbRw39ExDtUPQ0J0dM1JpD37a9eBhj67TUoTCFeTIILCfmW85/pYhWQntCQZD9gWnDQ+jlDKUDohjRs9hgGDlaM/lD/pAe3oYEiekScrhCMUSBAcvIqy8jLfZuPPmIsm95yAUmBozB4410iKZbLlsLO0ZoETWup+HHUc464lriaUPWZvIIsjtNqRlNcMWMxzxGyegKXeZNnx1u5aOSDoavFiIJVjFBT3MBf1qmcuMHwlSOWoBqkleFiqO1APddvQ5nqGSuckzgwHjSgBdTy+A9OsvqFSnTI16ivTFv6plsxlxstjf/SQ11qUG6E2sJ+pQtqIP7rSU18lCgzVefEUwI3oYorJygbx9l0j85UMFMTBqOV4pYE8qDi4jMihI/wfEZMZ+F/CyEpqh28vdfnSEIre7ZbuFpQyeAuJHSDWDnDkHVwXdqL0nkJFX38n8Kb72M3pxkeaQoIkhRH+jXuwKgyR5ZhW6/bGzJxb4LrPZ71X70smM7uOLkJnMIB+YYNm0vX/X4GmTSUNo7qN3NemElAr0LJ2wyBKsYNJwFLZyO1WnT2dzl1o5a/N1XVXTYL1Bnu3Zel2Xe4i1dPDjdvizJdO+9gz1Sp0BmyE//NiPdzgmJ6IWWB6eow3MpWr+U2Wf6HGxhKgJHvHY8v/M79VRx8gL/9GXnYGL6LhWPTjw9k8E/OH/CLSIv13xPr+1KQEcS8mVuoRHj2w6js4kcRwpdAdM0HmUWVNs6l6ePbkvYkFDPDRxbyzvugeuQgfdozfUruq2cv9vz+l2nP8myE4ZKThxb4MTFIB9N8+tQXj8rMYWvuUAc9vuEBxXYZ8AS/jBXxSueLE+sgJQefURNENoNY34+Wv1/qkoVYrAvE8L4q5Xa4AKD6CDldsWqNoCj9xSK/biM0Sc8Zn+d2+fQqp8WXGENQ
 UqAOKSDO
 ssyY+oVQB+9V7nFix4epUKfG3vNdoEFADiKW48vFMxYwF/K7skqaYFfDxjEtW3OLs47mT8mNc/RgeixZOq0XMQJOGwzU5ucFc0xGk3pa2RCHLJ5JzV5vX2iQ+rS2CtCc1/iHgr7C0oQOHm2mulheIZ9H3FHjYba6VY7mgs9ZReySR+xXQadHN3BK2LaEVdrxsPd2fbt+DzwI3a36g1LsxU6LWATmwljG9zYmvjYbWngEMxZj5vAj5oOMlzBH+kMk5dRy5nUDOvIybz1ok0cP/TQhaqYPp4TRl9K71fdk40AAvf/0zZXX/KmmD1mNijTOmVwwUcdbVxWJSbRwvxfh4addiP07q93z67QFo2kgsVcCe4m1nxd5e/9/rO2PG3bgj/PDG44obJ40RtVag/Ggo0P+mdl6y0Sq7U5QwbcWTlBKepCrvsWnEsEbF1f4uWOWAqLV+7EOOMMnUUY6G91rWthIOPnxDL5n4VO5/hHlJ22umMUKdNCCGSn2N9vd97IAMqcu6qzTOGJlM38A01O/ofmqSfd5EZ9RxSG9bN2BK7BcVuYyA2kWNcTe8BNnbP7zbxo6Q56/2zyUjJ49JTeBrsIBE/qPxZmsGTruKL71D3b+rSg5pP7znKmLdHkuuWeG4u1Dqwi7uet39ip18NIT5d7eM4HHvYgfDq8E7UJ3aK5PeXZ8xKBLtIp2hJUN4WoKnGdc1kEWOSt3xZ9mYKKHJxFwseDTqLSb3piJTpyCW6c9dmLz6Z/n6F07oYWbzSAgHDpIUpxVdHCCK6k3qrwvXaJVRemDuvujsaByc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v9 --> v10
==========
- Collected review tags from Chris Down
- 2/7: Document the per-CPU stock locking and lifetime rules (Sashiko)
- 5/7: Clamp memory.max_usage_in_bytes to the memsw watermark (Sashiko)
- 5/7: Don't swap if memsw limit of the memcg or any ancestor is not
       higher than its memory limit (Sashiko)
- 5/7: Describe the user-visible v1 effects in changelog (Chris Down)
- 7/7: Better way to decide whether the parent is a leaf (Sashiko)

INTRODUCTION
============
Memcg keeps a per-CPU stock of precharged pages so that small and
frequent allocations do not walk the page_counter hierarchy every time.
Today, the stock implementation lives in memcontrol code, even though
the operation it caches is a page_counter charge. This makes it
difficult to add new page_counters to a memcg and preserve the fast path
behavior.

This series moves the stock into the page_counter layer.
page_counter_try_charge() consumes the stock, charges a batch to the
hierarchy on a miss, and refills the stock with the surplus. Memcg no
longer manages the stock in try_charge_memcg.

So the stock keeps the existing layout, which is still a per-CPU bank
of 7 slots, each holding a count of precharged pages that it hands out.
It maintains exclusion using local locks on each CPU, and for remote
drains we schedule on the memcg workqueue.

This change gives us the following benefits:
- Separate charge caching (page_counter) from charge policy (memcg).
- Makes it simple to keep stock out of interior cgroups on cgroup v2.
- Prepares for future work for stock improvement, which can now be
  isolated from memcg changes.

With this change, make sure to preserve:
- All locking behavior is unchanged from before.
- Non-leaf cgroups do not hold stock. Specifically, their stock is
  drained when they become a parent, and remaining stock (isolated CPUs,
  concurrent refills, etc.) gets drained just like any stale stock.
- Exact charging for non-spinning callers.
- Stocks only exist for the memory and memsw page_counters as before.
  Other page_counters (swap, v1 kmem, v1 tcpmem, hugetlb_cgroup, dmem)
  don't stock as before.

EFFECT ON CGROUP V2 USERS
=========================
Currently when a cgroup becomes a parent, it doesn't drain the stock.
Rather, it just prevents new charges from accumulating by nature of
parent cgroups not usually having processes. We can do a little better.
When a cgroup becomes a parent, schedule drains right away, in addition
to making sure parents don't accumulate new charges.

Note that it was possible for interior cgroups to use stock before
(reparented objcgs, swapins, etc). We remove those to not strand stock
charge in interior cgroups.

Everything else is preserved. We preserve all draining, refilling,
and (un)charging behavior, including the uncharge path's refills
and direct uncharges.

EFFECT ON CGROUP V1 USERS
=========================
The memory and memsw counters now have separate stocks, which can hit,
evict, and drain independently. Their raw values can therefore drift
apart by the stocked amounts, even though every charge is applied to
both.

To preserve the user-visible property that
memory.usage_in_bytes <= memory.memsw.usage_in_bytes, the memory
value reports the smaller of the two values. Both raw values are already
upper bounds on real usage, so this stays within the fuzz that
usage_in_bytes always had (and this is also already documented, see
section 5.5 usage_in_bytes in Documentation/admin-guide/cgroup-v1/
memory.rst).

Two smaller changes are that the peak usage (max_usage_in_bytes) is
clamped the same way, and when memory hits its limit first, the failure
shows up in memory.failcnt while reclaim still doesn't swap.

TESTING
=======
This series should not have big changes to performance, so I ran some
benchmarks to verify that. I did testing on a 16-CPU, 32G machine VM.
I ran repeated anonymous memory faults and MADV_DONTNEED to measure the
CPU time spent per page. So + number is worse. I ran each experiment
5 times, with 4 workers.

+-----------+-----------+--------------+-------+
|           | base (ns) | patched (ns) | delta |
+-----------+-----------+--------------+-------+
| cgroup v1 |     890.6 |        901.8 | +1.2% |
| cgroup v2 |     893.5 |        902.2 | +1.0% |
+-----------+-----------+--------------+-------+

Joshua Hahn (7):
  mm/memcontrol: flatten try_charge_memcg control flow
  mm/page_counter: introduce per-CPU stock
  mm/page_counter: make page_counter_try_charge() stock-aware
  mm/memcontrol: check PF_MEMALLOC after trying the limits
  mm/memcontrol: move memory stock to page counters
  mm/memcontrol: add stock to the memsw page counter
  mm/memcontrol: restrict memory stock to leaf cgroups on v2

 include/linux/page_counter.h |  42 +++-
 kernel/cgroup/dmem.c         |   2 +-
 mm/hugetlb_cgroup.c          |   2 +-
 mm/memcontrol-v1.c           |  21 +-
 mm/memcontrol.c              | 445 ++++++++++++++---------------------
 mm/page_counter.c            | 243 ++++++++++++++++++-
 6 files changed, 470 insertions(+), 285 deletions(-)


base-commit: bc42ae8d280c910250cca7ce7b55101adaf6ef27
-- 
2.53.1-Meta


