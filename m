Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94274606B582
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWcQqoKG
Received: by kanga.kvack.org (Postfix)
	id DBD5D6B0604; Fri, 11 Dec 2026 02:06:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6D9A6B060D; Fri, 11 Dec 2026 02:06:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0E3B6B060E; Fri, 11 Dec 2026 02:06:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8DE2B6B0604
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 26C37140937
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:02 +0000 (UTC)
X-FDA: 85530817764.18.398BDF2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0F894100010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:59 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BWcQqoKG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972760;
	b=pTrp1yLo0EWVRluZyT8shzLMhWNh36Wo5wTN7GaUaDZXxSu7bBQcH9lRq1zKczfcfPVg7T
	UJekQxWgNWBdUJ56C/TXK4XRKrwWjyFM5KSPNZSZgnBP3ugpGk5JSG2/cQiru6zqcZXGC7
	oQ+wWSktLcEfuKvukiC23pMhRsRuIiE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972760;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FjV4KDxPS+hFRpDigfD2UKHOZuCWix9jOHsTRLvvJms=;
	b=nUKAZuBP47XkbRlwkh+K631zxI98CC87er7X4VPNmoJx69ekqu3fmk3GuVa0Ns+zsNqeh4
	Bb7gPwvP0Px68PuOKTM3y3to2dORJsJLNyXCZPvOfATWUtvKBVDRkbZkJVUF1kUPPBG4SU
	s2U4zWlHhAaGrIOCzxhSUe+m/XZnKIs=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BWcQqoKG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D40E61F63;
	Fri, 11 Dec 2026 07:05:59 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972759;
	b=cUZAYWTxVdIPnWwohamPjA3CU4bryvqmFrL1JX5rxYc4mcQqJGvc06B76+d02s7HBCew
	 bQTY51rYC5u5wOh6A/5Cz+khLT+XuApsYlYodI78mgjFL/veqGKk0roFUgAeoje0ZojvD
	 yjzd16JWvYPkWDlBcGk82g9D2mqFA5zzd71IVH3SvIZhUjCffHad+ojo/ihGYgXHBKkT5
	 Tww0SCBlT1bomtgU8Df8VRCxHjnDc5tjtZoyNLHWvi47LtLwzzaFd7AK1s2woMwUMnsOR
	 L7HsyqU1P/MAtIC5HjGRPQe7Cde2DqABjnNC84874GBcIEKMzavlmR2gA6UV6W8OGnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972759;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FjV4KDxPS+hFRpDigfD2UKHOZuCWix9jOHsTRLvvJms=;
	b=J3n/Qtseqquuudg3Osvmw+WGzx0E8UF2MOzt0LQ3r4y1CvMWDEPgKWLmUijz1jEWSMen
	 6ZvpYNWYMR7ZbG1Ivuj9NXIAGHfxN/hTgBQt5S+1DvnYqJG8ZyqaSxRPrJfQQO0k7nN1d
	 6f6VtV5mjaqkepA4vOl5PRfiI7tec0cM+T/EzJWs66Uq5DGaMb9x1qVmYNeVZZgquzSlz
	 fBpKCk739uV2oEF5cXtMw+JCnGb4P8Uhy2R97sHUWiIDvQrR9v2Cpt+5kd5E1NuJrAvfk
	 pLKZxTR8hAEaPu9xCIV9gqRI+g8/sxUYb1n86qzxacRFx3wYbpOsETEPYeB5mHEmHMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01DC81F00AC7;
	Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972759;
	bh=FjV4KDxPS+hFRpDigfD2UKHOZuCWix9jOHsTRLvvJms=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BWcQqoKGImuhK9osLxXd9A3Z0afliqIeEOfva1Wh0Or7sZ7BmZS9N0zePYUvfDDWI
	 EmnCT/SU0ESaWfV9bNBP4DFXsD3FNVy4MzkTBmt02Tbn+3oEzkYenkdFiHRi0gO1A0
	 WWABEU2AREnuzhbzjJESUahzghL7GkGPi7NR41ho7uov7FJgMNGJ2JiuC2TIAWlK9/
	 KFiHjWMPtM3lDQnWHLeYhPrlDx7wnhJ45yi1A+VciP8BZ+7KUIaSunRZXzCrfTnNIf
	 sPY1A0Apj6mpQXBXs5Dlu8G6XmlVNXNAuj/1ZBrJMJn5Eqq7MgumcUDW75u398NBMJ
	 CQMg/5u9IkFVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED30452644;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:14 -0500
Subject: [PATCH v7 28/65] mm: add the private-memory node state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-28-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=5626;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=Reb3pjkl2+m7Bp9CmlEOpq9CKqopnFhSV/j9HEvetaI=;
 b=jCY3eBfWgBeidNn0IgNJ/Mno8vQ1SDcCZdgXRGTs78HOLN6/JpjGfOPJAERaNyCG+yE7YpcyN
 VWL3q+QczvwAo3aCTQSnDhjANkdE+BOHvUm7IsHl1HULFClIh0drM19
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: oripj3b9obwnbpz7cx9jibucw3i6kifn
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0F894100010
X-HE-Tag: 1796972759-502273
X-HE-Meta: U2FsdGVkX182xj8Kur43ZG8j9p+yJzRMR/flk4SHLGInAZ7oRFmt3zEdnbDb6nIdmc/BXruTBF+emvQMGSITiC8TjSY7f1IHBaniFuaIpn+YpH5r51osyQ83J9nTJgggtjVOFXn/1+SASt/6IMnnJkf79FpVqbpPVt68ml39HQxEHiVW/OmD7QAgSSu0jT2sQtG1PU1TII8hZeS24friKU8wF4gH2r+sCi3Zg/81Soob9B19WiUynZA0bwTv+Roy8nWvlgqYp0H7BZ6qQoOQXoLbb/gmmmaWPHZ4JtVLJ3EYr8liZrsmnLwM2FrGH341Tz3yyvIp5+/6FglRRkXFk9uAQBUTj3oyKEkkWJzZ5/ymYKEb3tCtTUpQdUERZGpA4C2SSv/TyAgRTDflcOeIp25z+8sjjSbKHDVVWFMzAQh2fW/IfIP3cZUgSkbfPL2P95kA+NzrRtutFa4y98L62JK2i/XhlFasJCbsskSSAu6RbtbEg5zlIGm+SJZmZNP7Jvn1BvhJbBtR2Srga/v1bvDtbOQzMg/YdjKfu/rnqy6D/aX3Naslh/7gDpFZK7yChN006LUZjVR7Fpp7CPk3eQZQ5YXRSdeWtP2cBf5564pC6Tbuhg2s5b/aE70uVrR4hJEuHuh6xXrEHf2CRuNZOeWzS6DASMOoJRLOo01KBqJwrLMf2OAYZu56JypWgcJ8KrpcFkYmbncTpX0tcW/3KnsuAOqURKkjjLPwezsOLR6rCcRUjrjXwijopJ/jB1j7grpuAOF+S2DuTAeMroYuekjmexQarhUWY5sV2BH6uHucwAt4V1jSTjMs5Pbs1XpRaEjys6id+N3JthuWmSEMAbuL1qVSyy6o6gYl5+0a5hcFN2lr8howRi5ZD6FsJryeyX27Mgq2P//GoLyzLq6Y7YVpF7I0wWBte69aBpzJwbyiT8hebHZFydA62PdY/i1mYuBuJKf7A/9087hCRsr
 hNYQWdzN
 xYJzuvTvqw27xIT6JSlBeLZ8oGR0C61+cSUCnl6uXPYwbhpMPbco1XnmueS91G2mKsG1Ko73odRK5X4gxFM1O3DoBxjQYu8ulw/ckix2BmvCcMfTn973q1Z8vWAPcB3xvWG+NY17mOl4/4qNbbflzun4QiT0Yx9II3PomcmT5rCZwUNKZ2Vshr98qRS0xTrAtwLK0pPCefI/MORHNSFY2/fHj0yifd/rPHO7+STBNbosAIUsZz2//sZ0H7Y6hh7i4ToNx3exKtfM09NezEB5NUdZlsytbcvL6LcQM83dV4Lgq+gc1CNd5jB03RvGg94UjsSeqg7PHMGglQDvOFUizQI7z0heAyAwtrKogd3yqYhUFDrMxTIkdfuvA47cfsAvSy/OVYhYAuQwtc51PSkbEZGX13nMahLNQhkkytfoJBXw+Tv2oelZPK09jTKePMucx/rrUkNTyl7Yiz8kfL0v/8gZAXzMSjkEnapdSgHYzzsOUtYw78irnuzl520yEot5fUusINNDUGYTTZDlq+jRmCWK3lakaouzGvyj8w8yJBlnnn1kpsi2fB3DrNDAlwDkY18oQUq9YhDjgLyUpT1xyNfn3pFfLzxXcyc2fWcgoEBQwcv7c3ltSWpgI/rSN/i4IrVwuWlDA+jiIkw+fgfmQXHFxfRPwdU7wP2QMztfpWR4TqqichYJhtJWH5HQXHN/MCFSUbSrdIyo2AYjsabri+9L7Lsx+MDfVQwVjSeNJsRvRVRoPfJbxgizMzNBvsiXgqlNFHnZDBc5F83PnFpegZjCOYe3R0eb01s7uKLQvLXic6kZOjI9fKBuLbC+9dqRIRKEy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

N_MEMORY_COMMON describes memory that ordinary allocations and MM
services may use. Some memory is online but is not part of that pool.

Add N_MEMORY_PRIVATE for nodes with such memory.

N_MEMORY_COMMON and N_MEMORY_PRIVATE partition N_MEMORY, so a caller can
drop private nodes from a mask without also dropping memoryless nodes.

Expose the state via `has_private_memory`.

Without CONFIG_NUMA, node 0 holds all memory and none of it is private.
Make the !NUMA state queries and iterators treat N_MEMORY_PRIVATE as
empty, without changing how they handle other states.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/ABI/stable/sysfs-devices-node | 10 ++++++++++
 Documentation/mm/physical_memory.rst        |  3 +++
 drivers/base/node.c                         |  2 ++
 include/linux/nodemask.h                    | 12 ++++++++----
 mm/page_alloc.c                             |  1 +
 5 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-devices-node b/Documentation/ABI/stable/sysfs-devices-node
index 0a2cf3088233..70ab780c6ddf 100644
--- a/Documentation/ABI/stable/sysfs-devices-node
+++ b/Documentation/ABI/stable/sysfs-devices-node
@@ -46,6 +46,16 @@ Description:
 		requesting the node explicitly, and that kernel memory
 		management services manage.
 
+What:		/sys/devices/system/node/has_private_memory
+Date:		November 2026
+Contact:	Linux Memory Management list <linux-mm@kvack.org>
+Description:
+		Nodelist of the memory nodes absent from has_common_memory.
+		Together the two lists partition has_memory.
+
+		Ordinary allocations do not use memory on a node listed here.
+		See Documentation/mm/numa_private_nodes.rst.
+
 What:		/sys/devices/system/node/nodeX
 Date:		October 2002
 Contact:	Linux Memory Management list <linux-mm@kvack.org>
diff --git a/Documentation/mm/physical_memory.rst b/Documentation/mm/physical_memory.rst
index 86a7d6080535..ddba7c890418 100644
--- a/Documentation/mm/physical_memory.rst
+++ b/Documentation/mm/physical_memory.rst
@@ -174,6 +174,9 @@ nodes with particular properties as defined by ``enum node_states``:
 ``N_MEMORY_COMMON``
   Ordinary allocations and memory management services may use the node's
   memory.
+``N_MEMORY_PRIVATE``
+  The node has memory but is not on the fallback zonelists. Together with
+  ``N_MEMORY_COMMON`` it partitions ``N_MEMORY``.
 ``N_CPU``
   The node has one or more CPUs
 ``N_GENERIC_INITIATOR``
diff --git a/drivers/base/node.c b/drivers/base/node.c
index cc6696d1390f..56a1741a6a45 100644
--- a/drivers/base/node.c
+++ b/drivers/base/node.c
@@ -966,6 +966,7 @@ static struct node_attr node_state_attr[] = {
 #endif
 	[N_MEMORY] = _NODE_ATTR(has_memory, N_MEMORY),
 	[N_MEMORY_COMMON] = _NODE_ATTR(has_common_memory, N_MEMORY_COMMON),
+	[N_MEMORY_PRIVATE] = _NODE_ATTR(has_private_memory, N_MEMORY_PRIVATE),
 	[N_CPU] = _NODE_ATTR(has_cpu, N_CPU),
 	[N_GENERIC_INITIATOR] = _NODE_ATTR(has_generic_initiator,
 					   N_GENERIC_INITIATOR),
@@ -980,6 +981,7 @@ static struct attribute *node_state_attrs[] = {
 #endif
 	&node_state_attr[N_MEMORY].attr.attr,
 	&node_state_attr[N_MEMORY_COMMON].attr.attr,
+	&node_state_attr[N_MEMORY_PRIVATE].attr.attr,
 	&node_state_attr[N_CPU].attr.attr,
 	&node_state_attr[N_GENERIC_INITIATOR].attr.attr,
 	NULL
diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
index c3b984105bd1..5a9722d57701 100644
--- a/include/linux/nodemask.h
+++ b/include/linux/nodemask.h
@@ -403,9 +403,12 @@ enum node_states {
 	 * to manage per-node meta-data and topology decisions.
 	 * N_MEMORY_COMMON indicates whether the node can satisfy arbitrary
 	 * allocations and whether a service should manage that node's folios.
+	 * N_MEMORY_PRIVATE holds the other memory nodes: together the two
+	 * partition N_MEMORY.
 	 */
 	N_MEMORY,		/* the node has memory */
 	N_MEMORY_COMMON,	/* common pool (fallback zonelist) */
+	N_MEMORY_PRIVATE,	/* memory outside the common pool */
 	N_CPU,		/* The node has one or more cpus */
 	N_GENERIC_INITIATOR,	/* The node has one or more Generic Initiators */
 	NR_NODE_STATES
@@ -478,9 +481,10 @@ static __always_inline void node_set_offline(int nid)
 
 #else
 
+/* Node 0 holds all memory, and none of it is private. */
 static __always_inline int node_state(int node, enum node_states state)
 {
-	return node == 0;
+	return node == 0 && state != N_MEMORY_PRIVATE;
 }
 
 static __always_inline void node_set_state(int node, enum node_states state)
@@ -493,13 +497,13 @@ static __always_inline void node_clear_state(int node, enum node_states state)
 
 static __always_inline int num_node_state(enum node_states state)
 {
-	return 1;
+	return state != N_MEMORY_PRIVATE;
 }
 
 #define for_each_node_state(node, __state) \
-	for ( (node) = 0; (node) == 0; (node) = 1)
+	for ((node) = 0; (node) == 0 && (__state) != N_MEMORY_PRIVATE; (node) = 1)
 
-#define first_node_state(state)	0
+#define first_node_state(state)	((state) == N_MEMORY_PRIVATE ? MAX_NUMNODES : 0)
 static __always_inline unsigned int next_node_state(int nid, enum node_states state)
 {
 	return MAX_NUMNODES;
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 1ec7d8000792..50336eb58edf 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -217,6 +217,7 @@ void __meminit node_set_memory_state(int nid)
 
 void __meminit node_clear_memory_state(int nid)
 {
+	node_clear_state(nid, N_MEMORY_PRIVATE);
 	node_clear_state(nid, N_MEMORY_COMMON);
 	node_clear_state(nid, N_MEMORY);
 }

-- 
2.56.1



