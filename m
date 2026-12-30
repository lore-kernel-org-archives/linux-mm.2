Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC4E7606A68E
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3mLbtsQ
Received: by kanga.kvack.org (Postfix)
	id 11F296B05D9; Wed, 30 Dec 2026 14:46:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CF076B05DA; Wed, 30 Dec 2026 14:46:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F00076B05DB; Wed, 30 Dec 2026 14:46:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 827356B05D9
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:46:58 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 11B901C463E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:58 +0000 (UTC)
X-FDA: 85601682516.01.BB147C1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 77B7B20015
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:56 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q3mLbtsQ;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660016;
	b=FMESrGMLwQFd7yRXBRK42IlgN7873qiEW5uYxvvp9loXxFQ1Arom/KQ2hbuHEF1uHplLeB
	eAOkXzmkIEupynWIpvhG5+uQVFkrKZeiy/RY59GAoGN3zU2hPaaPs04XXW+z4CjGz/XPFF
	h+td2s8QBRmryWmAG/VywjL/fsfKTPk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vuICvpPxd0yXSyqU89w0AzdxdpviR5Zri+Ph586dSRc=;
	b=1qo7OmIUgtOsVn8/alhxDgzSmrpPLgLbnkNYzvoAlem4jugU82Hb1iGGKyT621m+R8NeLq
	UB7Z0QfoG/gEZwzm13fESCPdvYaa1rsWvRubHGKt6I3ymTC9CUFqqLrKLgVSmXON3n4ITd
	fcyckomWspw3qGzxq5M+3e+Yx0CCvZw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q3mLbtsQ;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 11F5860D21;
	Wed, 30 Dec 2026 19:46:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099F01F000DA;
	Wed, 30 Dec 2026 19:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660015;
	bh=vuICvpPxd0yXSyqU89w0AzdxdpviR5Zri+Ph586dSRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Q3mLbtsQFI69FMhg8LUE5+X0YxrtvW90gV8BSSrr49n8aTS/O90tLkGNJBGqTqw7/
	 IA2ILtQV+Q+YEshj6dKeQrgbujV9W3o+nYvLlRAjt3WrkwsfDLLecjw1JxgbgUve/i
	 TFqJDHPmyQ/xYaOA9+phov98i2ObUWdiH6zJRKKFbQLlf/PsgwgqcCSk8z0Ds0z2KV
	 HkLqXUvDrW4QgCUXaOYoM/bFxQ2mLKxZvh4WakEVRsjvYMjUcgW9ffM319xBuohvs1
	 Pql815M3E0YuHBUa2LxQL0Oy+lj8pD3hwtQbJoqaUwMk4c6+qnAjONDU05SFeGPEDD
	 9Hzay3IbXwT2Q==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:39 +0200
Subject: [PATCH 25/39] mm/memory-tiers: make put_memory_type() static
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-25-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 77B7B20015
X-Rspamd-Server: rspam03
X-Stat-Signature: ezuzfm7dutyg9ejt6ihicafknbowa7qb
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660016-820514
X-HE-Meta: U2FsdGVkX19chG+K8OXiNwnqMbpSv45Co+2Idb2cjyOzliU4f6Go5M9ivUetilcu6BOvCDMfjLLPpGiIQCNzIQt+C4fHzGDsWce2xQ07yIId88jGa1EVeFjfg3vzcbbNKTgUmwVZfNB+y2folc0e3e5aa7+WF0V7FIzm+1a1JaxRcxAtBXy44VhUvIKEquBf/uHge4Xte2oyDU8u+OjWvOTzA14/FGPM3stpdnJUrb663OBwhlhfvZ4TnV2+jjrtjtzZMwt+kovn2Ua9wf3w/I99D+ARw/59rwsnC7t49lM5xzqz9kjTtm0OYeipUHAdVp3Vd2meE/OVhm4RBemmmcGGwXtOzN/iox4RwOycATAg+SBfsltBJrZ57ZvFEuk7J54KVo0uNZDay/eU53p6xAbsMDdqryu5weNQYhmrZIYCQtHXO+3iTCURRIixs5UP14D1PIMEron2+YUI9Rm2JEmQmPj2rNJbK/Heugwpm44ZNec5k3rCw9NdV/nIMp0sMR/pSqBaEp6fcII1aYgsSjB6aoojuaUBVcpmXiYa59dzZXo0an6nX2DHlxkltj407c5cWmI3itO/M8cnz6lFrBGv7qgLbMKtQJG1vB+zHDlAFqhmBGdMakUcM4y67mnxGgAh0WzPUdG+WRsO5tohbmb/08ZO7ZUrK9CBz73/COBpICkI5myXhf8HRU6nUMHdDy+lTo5zNgPIQ4Mey4T6PjDtElJ5Eua0l+jd6Whte9AtmKxUjYZZLPo1PHdHUVnDEXA4XI/t99sgUmIlt7zhtCxigKmSJ/z54dgYzSW1U3/h1/VJYzpFsxzsYfncIDG8eKK63OQg23EV5W0TN7Ilxz5C+k1mI1JCoYjdUZ6RnsfL5Joq9SBKZvSSa9Bb5V/CLcjJvtmXWiHVPo05zggKUNgAg7v33F7DE90YHIuoOATHlIyOlL2BxGf1nnlxLHDoxu5a9Q+f05joYs/Yp7I
 Q6Emn6O6
 d5/qn44M1mYnTky/twxvHll8iuXitF5SNrlFkLxqF2v9mILNrEHRC7niyZBQmFklNP0gq8lBtASquux/hquj/x2zN2irLxkQzkBSnasrtVwg632rgU/5EYpAmHJJPYk07vFTyzFCserRwEBeSqLoqzbvaKCzHQWXUEKn46uF1lNCOa6OK22va+ZTAJqU7amhv767oq9nIEitOo0tHrTlPfRas0Nogg5SZpqHtNCeWXx2BoT2lQl62xlvVy2oc8xZh0qTlGSQLnsjzMyRB2GoAgOqmGZeHKpUvvzmrmEaWDAAmBbvH6n6b841ya0gOkXds33EyGRaouptS0rKYxrJtwdpKbMrFM+wYO6jH3g4xYhyftvIJ8CtGHODACUoBgwu+Dl18GoZBs6Q27WIpkRSAHNjkdsqJYYxlUkQpLXFgPkXIs+U3jUjesl/3vumsXl4Ehgd/Exxi795xyI2sug4GF9+ggyxvx2YVctYmnGsr9b8B82lyhTfh2jZpnla1biq1MsP0AERxszua1zkk25VLB91Fw9b1LYyM82ywxS+2w8tTQxkN7lBePK+jtIw73uD8LaGCkfTZhd+yQFGwSIQFo0HQXQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit a72a30af550c0 ("memory tier: dax/kmem: introduce an abstract layer
for finding, allocating, and putting memory types") switched the DAX
kmem driver, the last modular user, to mt_put_memory_types().

Both remaining callers are in mm/memory-tiers.c. Make put_memory_type()
static and remove its export, public declaration and !NUMA stub.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memory-tiers.h | 6 ------
 mm/memory-tiers.c            | 3 +--
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/include/linux/memory-tiers.h b/include/linux/memory-tiers.h
index a9c3507ff0ad6..a5db4a095382a 100644
--- a/include/linux/memory-tiers.h
+++ b/include/linux/memory-tiers.h
@@ -39,7 +39,6 @@ struct access_coordinate;
 extern bool numa_demotion_enabled;
 extern struct memory_dev_type *default_dram_type;
 extern nodemask_t default_dram_nodes;
-void put_memory_type(struct memory_dev_type *memtype);
 void init_node_memory_type(int node, struct memory_dev_type *default_type);
 void clear_node_memory_type(int node, struct memory_dev_type *memtype);
 int register_mt_adistance_algorithm(struct notifier_block *nb);
@@ -78,11 +77,6 @@ static inline bool node_is_toptier(int node)
 #define default_dram_type	NULL
 #define default_dram_nodes	NODE_MASK_NONE
 
-static inline void put_memory_type(struct memory_dev_type *memtype)
-{
-
-}
-
 static inline void init_node_memory_type(int node, struct memory_dev_type *default_type)
 {
 
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 409fa4505cfbe..1a22484e05df1 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -630,11 +630,10 @@ static struct memory_dev_type *alloc_memory_type(int adistance)
 	return memtype;
 }
 
-void put_memory_type(struct memory_dev_type *memtype)
+static void put_memory_type(struct memory_dev_type *memtype)
 {
 	kref_put(&memtype->kref, release_memtype);
 }
-EXPORT_SYMBOL_GPL(put_memory_type);
 
 void init_node_memory_type(int node, struct memory_dev_type *memtype)
 {

-- 
2.53.0


