Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9708D606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs8zmo93
Received: by kanga.kvack.org (Postfix)
	id 0C9E26B063F; Fri, 11 Dec 2026 02:06:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0507B6B0643; Fri, 11 Dec 2026 02:06:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6E2E6B0641; Fri, 11 Dec 2026 02:06:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5E4F76B063D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:30 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D99734094A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:29 +0000 (UTC)
X-FDA: 85530818898.29.EA9562F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id C802E4000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:27 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gs8zmo93;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972787;
	b=Fx5/+Ro4oZ9kkKQx3d5K4CuqP/BJD5c1cVaxP66JrIslmIqSUisMVMhqTySAWNXnBBrwdl
	sDoj/npeDYlff9C/eqUlxt44L1Vrzv88Dkw/BLqrVPDAN4YqqMH7CRA3MRvP0bj0G0YkpT
	vwKM7GfBaKPIdEQOtjKlqBg4P48Y4bw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972787;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ih4wsG5CiNSaRZMbeHGCcs8JEnHJ2de2SE5xklXyGpc=;
	b=cqMvV/PoCVRCGKTcxNYqubtu43n5jcm4LgOqXX00z1eG5GfSEAPccQ082qgiV+4CxcESVv
	seIu1z5YVF8YCVatfvGOmVhnd4oKCZGwjt17/LND6KszNDnuYBKk5ZJIe7yFMFaOUEp3A5
	MeSj0ZmQwt0rXm+450gCuMVfxr/1Fgo=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gs8zmo93;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 75DE76117B;
	Fri, 11 Dec 2026 07:06:27 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972787;
	b=IzugE0V+PEJmczSTyHfAGKpbaZuYQ0D6+5ldj4ePT5SW81QjYSkGgfecxXV1TZzDXZ1g
	 JP4CY7f5besIwR7/oWGiF2dW527qpsoXX9JxPFleQQgVwLtFvVKHSh+3uw1RyfQLgqofc
	 qObV14D1SgrTK4Dix0U4TR+2PY7a9MMOY/p7T0QnVnA8AGhAENYT3P2ZFVnxqvgr18r5C
	 J9r6nDn0tYoPI/MUcYnSXhfeWuTSPfK+m9mbZcDs9d35wzrp9gNkshahw4sVBdRPjEN/c
	 hEyl/r8TOU4UqK6UwKuMpXBqshczdLKA9982x7mf3KcrF74j1Q06eBZdFdovgU7y3Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972787;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ih4wsG5CiNSaRZMbeHGCcs8JEnHJ2de2SE5xklXyGpc=;
	b=HW7+6P/7N3WUZ/bCvzv+4giOUrS/3pJo7Xv7/ak5JPKOpowfIQVFp34QInImXFYv9KDR
	 vS9Mo+O4G7wXYwD4J8vVqVTK5GLj+5jiG/pIWuKS7qVT77L4uSz3t/cMCMWtxsshEkng1
	 znGnMY2yZJGaei/zJBNOEOMgQEvqMaX5/QhcslRo4SQSHSajxKSUURrBD1DHs5c/+yK3t
	 tvjB7XydkF+yLdS1CK+Pc91aylNERk8DIFIBQUKka0723MIEOHGJVw/AAX0L4ZmZt2F2u
	 mVor888p0qsTSRzR/mkqqHRbSgMccW3hLsVcnEMSc4ljIOgfgxOQYlzc8fgXRbO0IuA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A81B31F01D5B;
	Fri, 11 Dec 2026 07:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972787;
	bh=Ih4wsG5CiNSaRZMbeHGCcs8JEnHJ2de2SE5xklXyGpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gs8zmo93ztoRfbadKq7iQUqgh4W+TkfAZcF26XjvFpJq5i9sYLVxjta133Kt+knGW
	 NUyPHYVL4IOKzDqIdxS4TCCT/sVC1vmLSGWrrzaSeWJa5kHl3SexssrKKMusgUBKRm
	 ekgdofpWO8EZpAaLWMRAShhSxycK4dgWBH2JEdqDRgh7jOCSoqdD3SuadODDeF8ltX
	 mLG7wXoZTtWrkQ6KUyQAf8f/Gem1NjLdPNTwktITu5wH4LWcHlBSN7rF/u33FBO0l5
	 Ln7rItT5YX7V0WPGyzanjd+UsCLLXyFoC9FW3pl+IxfR+YzRIpqfWXDpBK6e/XDDbg
	 gB5GRR0xlkdEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14EEC526B3;
	Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:43 -0500
Subject: [PATCH v7 57/65] mm: restrict explicit migration to
 N_MEMORY_MEMPOLICY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-57-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2835;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=0+Y7fjQkHqv6/in+0kGUgUMDdPIygutNNHDvF2u/zhc=;
 b=SoSYuX65zYjSLs8h82r8foq4P1OV428Pt/OMEo/MFwqGDDRov2ZvNkaQ9OH/lVSMqlPdvYrG4
 st84mL0EjQCBSX/XQMZ5D6SFu689YibEpoFGuvGvqB45ZSSe14b64xw
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: C802E4000A
X-Rspamd-Server: rspam03
X-Stat-Signature: aspxfs6i5dcjkrzjabgwg95uhi18b4tu
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972787-301152
X-HE-Meta: U2FsdGVkX18DY7SRhOcJHFu1TtkkKSU61kEuFYt9rXp/nt0X1IytVZbh15mDvHLNWHkMoUwNir1L+6XxR9Z8jgOTimVppqtSc3aVQhVsydKy3EeFP5ipYYFmf0dUl40fK/sEle2w8tWaMz+CUX4O5IyGWpIVoqm/T3xY7fDHyaLn3FtJhMWRwENvTcLJo8hy9v99Bdng4vNej1JboUalipqwKANLcppckoAub4ckg3Ih8Hw+/DhD1nOqHh2D4SB8sLXZEis6UqgOIKn4BfkZt91WELos7yn2gls/2Lqdn2KmSCsXZMzMB01FPh+7eV8HVorvBPbkl6uTfVEH7UWOFYw6PwZefh2tcIg322IrLY4HrNSCtigiJibh94PiGvlfNqcYxe2ay4oCd/4gpMeS/q1wwBc5wqHhoyg8ddQKVKf1/ecqHra0TvYXqhtam5716ZuKZxLWXrLXgCurR3G9HxlDIjahNXtCFbkYWbl5RKUrxghSEBEzHXFvRpCJOPgyccuQjmCAMsL64pC45DTnEDBuH+wdjklaDXDg3x5XwzFyeYOu2kcZTjxOLfjHVGid2zHyqBhR+OkQZ2FOJEpUNI5vQ+IGqusGCkmaBdgRG/Y3SuhQvvwhmnc/2Oxj2Dv5477xw5ybQEjcgdSMiTV9EORO9ccxBL2zgY/iPZR2ie8gIvzSZlxnRP9riR767em1uYvO6pUnica9H4arbgc1xYB5rAP2K4FO3EqzrGUliA4segtq/TnG53IpygXzJqyvLVHGRusM3sP4b89dzd3pzOVvpXd8gbpsE5yX9q6y1t6FqG0oWCw3+hU9tabJtXT9PbdHRTF0W/Qp7JG6stK7zEoykD/+k3Ml9NaDCoHwtgYlePHkn/Z3kwhmIsUTxp0WpuECo0v6jMxsV1ejhwdLHVfGwWuPjvFHKKu5zYlN+szcIuokwrWPhob+D/brVWT42JcpCSRCo59uuv4j6Wh
 tDjJjSLm
 z1eU4XzRdj/7Xzkbig9x9IHBIxcqXK7/esKIe6CyJAZhOz98172uttU2iOJgYTw82WUzmIwixXSX+JEBS5KiCRIq7/dSBWEe03cVNVh5jBcLAyPgzq0z2Kp16VH2/CE7ZIckXvApz8nWxZKRlYyyQ2oOmaeYqLtfPj4666L7WQuioHb7a9BIOTEvJztOUcJFLR2CvMRFj9+utQLY8R/sdlsE19U1Dc0wf74mzzIB+0tmw1Dqz1TSbFn8K8b3Frm2KJyOhmBMfQJNdQK4no2oP2VT6+SXcdHT9SlnFtP+JEo1YaG9305bz6kKFbh+jZ4FqiQAcZ25JxxkQYoGUrbzM+5ozZ47U8j5328J8fp8sKbTzPFpEVE2sTLyfmyv/nSYlnttX+G6rRPMX/JX+oKmIn7Q7jEsdsvcChgkAd0JmURFkDXrNnEtRn0iIi/jOK5OyJbY0qCqkS3tIAQUeOkaOrnCEi2TWopxgmfXlPvniN15C3WM1XUAjkeUxnZYyfSJSHYJ+OJtY7xxDJPPFGWATWO03P2tgesIVDfziaOY+eVyyXrcd+zak6DTUUKxuuW/AWfSXMSpehX4wJSVVmxBCKinzaTmHf2Ee47gH0kZazWZJ0MPEotlt2x11vlI2WQ6Y9DyiyW+YT1nb9BE5ZMsWOfKbUBz4ZTbOBihcbks7pWnD4g37RzF92wZbJyEtDsOXNEL3e1Iz2v1BLMyT7btdpDrjesEoVk/rge2B1eWUiR6pRsmoVjkOYVygyhS441DE+kZHtUTQ1jC3vyHLi6IP8VtEje0djjbxKgzeqc4f5aIl1m8esmROtgi1JsTytBoDMtV8bTOleohZ/KQpkHYzvvZEUx1NpZ3GcgF8VwNt7Z6pyes=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

mbind(MPOL_MF_MOVE), migrate_pages() and move_pages() act only on folios
on common memory.

N_MEMORY_MEMPOLICY nodes are the nodes memory policy and explicit
migration may target - so let them act on those private node folios.

Add folio_allows_mempolicy(), which requires the folio's node to permit
memory policy, and use it instead.

Memory on other private nodes is still left alone:
 - move_pages() refuses to migrate it.
 - mbind(MPOL_MF_MOVE) and migrate_pages() skip its folios.

Cpuset migration still never acts on private nodes. It is not explicit
migration but a side effect of a cgroup write, and it passes only
common source and destination nodes, so it never queues private folios.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/internal.h  | 7 +++++++
 mm/mempolicy.c | 4 ++--
 mm/migrate.c   | 2 +-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 4904aa1e4f98..1d346dac7853 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -110,6 +110,13 @@ static inline bool folio_allows_reclaim(struct folio *folio)
 	       node_state(folio_nid(folio), N_MEMORY_RECLAIM);
 }
 
+/* May userspace NUMA operations act on this folio's memory? */
+static inline bool folio_allows_mempolicy(struct folio *folio)
+{
+	return !folio_is_zone_device(folio) &&
+	       node_state(folio_nid(folio), N_MEMORY_MEMPOLICY);
+}
+
 /* mm/vmscan.c */
 unsigned long zone_reclaimable_pages(struct zone *zone);
 unsigned long try_to_free_pages(struct zonelist *zonelist, int order,
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 1e3a39e2cced..42afffa0e740 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -709,7 +709,7 @@ static void queue_folios_pmd(pmd_t *pmd, unsigned long addr,
 		return;
 	}
 	folio = vm_normal_folio_pmd(walk->vma, addr, pmdval);
-	if (!folio || !folio_is_common_memory(folio))
+	if (!folio || !folio_allows_mempolicy(folio))
 		return;
 	if (!queue_folio_required(folio, qp))
 		return;
@@ -767,7 +767,7 @@ static int queue_folios_pte_range(pmd_t *pmd, unsigned long addr,
 			continue;
 		}
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || !folio_is_common_memory(folio))
+		if (!folio || !folio_allows_mempolicy(folio))
 			continue;
 		if (folio_test_large(folio) && max_nr != 1)
 			nr = folio_pte_batch(folio, pte, ptent, max_nr);
diff --git a/mm/migrate.c b/mm/migrate.c
index f7177cf024de..64c8245dbb3d 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2347,7 +2347,7 @@ static int __add_folio_for_migration(struct folio *folio,
 	if (is_zero_folio(folio) || is_huge_zero_folio(folio))
 		return -EFAULT;
 
-	if (!folio_is_common_memory(folio))
+	if (!folio_allows_mempolicy(folio))
 		return -ENOENT;
 
 	if (folio_nid(folio) == node)

-- 
2.56.1



