Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE5D5606A6A0
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qfl2WWi7
Received: by kanga.kvack.org (Postfix)
	id 09E316B0623; Fri, 11 Dec 2026 02:06:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04EA76B0624; Fri, 11 Dec 2026 02:06:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0B016B0626; Fri, 11 Dec 2026 02:06:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0EE816B0624
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 895034096E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:12 +0000 (UTC)
X-FDA: 85530818184.15.596DE77
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 70E5740009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qfl2WWi7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972770;
	b=3n4yYAWZWPZdiVnu/zoFo2ei/ubf5i3frM1ZIBFCgQZeLM2nuAIrE2coGX5b95dPKNjIR7
	SRoqjaTI27zLtQ1ZuQpQ1/7IhVxDvIs0SpjSp0ygg2c7iNchQ8Szrl9jTuZaPXz2gc+PkC
	1qMvFe1WQmLaUYnv994oFtZhuYure/U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972770;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kge5TWOMiDyOXk9OqbKu7HLueIJkNHMl7GcTttixaBw=;
	b=wAS2npLooRu8tjtj6eBKG2wRzNtO0lxks+5OCfmJ6jeual70VeaIx/FD7/y2ojUW2AWFqH
	cVmzVPow/2q4tPSwzMiS0GrlU43L6rDkJrhPvTyjL+XpllV2sowr5Y9On7JtZyRYRAPFQa
	ns/N5hrnToBS99F+g8Zq55HGE4QrpHA=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qfl2WWi7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BF5E45844;
	Fri, 11 Dec 2026 07:06:04 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972764;
	b=mIm0WuYf62PDaGtTCYXWmQTBKnY70SIob5H9U8APOADwKw/OdbV9bayn41Vt6dEb8XSE
	 zJcer1z5eneFqbFb7hL7fb4KCHztNHZ34vVtyJnd5iTy/Zr4pwqEzsYCsLt8/xHvMOCYu
	 f2zdvncN3Dag+apv6xJ+7vR1HPh4Tdlvxy8w0cGDj7B0B+d7vv4lKLDmEvNiAhjwfRXWy
	 NnA8vN4HiTc5GSrn+qBgOi1e9mmIV3IKVIkITxf7luaKIDQBKlI/Y1bby9tgT6kxJj33L
	 A5rw9Puk3WYFheMZNS2hKkDlVImRPbOeC2hs2o+lXcGLDhYSD0zq/qc5oTyNW+9ys4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972764;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kge5TWOMiDyOXk9OqbKu7HLueIJkNHMl7GcTttixaBw=;
	b=mySfK6HhzEZcX39f8v2rAmEK2doaHDiNBVlWLNqZERD6gsOSnd7U55+1TU5lhKb8xwb5
	 saPCELNF2MRUqbwTsnKgnfG/uOo0K5qqGlEx78/z6HuYAwZETyKT3MpPsd2iPz2pLtPo1
	 y8+AQB6C7fdFov341Ld2KqZ+RawW4kFtPJVFYwdCB9idhhQz76J87JZVuL/LXfy+CuZGD
	 6Gpql60SoQ3ATEPLlw47phOtVsRCTuc3kpxi72UDZFzSBuMXq7M/S3tixepcNnNn1icqQ
	 o8PEmV3O1pymw+5Ap+Oi5nOLIeJJlJ9DbYQi8zheLpSqywoYjTTpv7e7+88lJQkys7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF45B1F0181E;
	Fri, 11 Dec 2026 07:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972764;
	bh=kge5TWOMiDyOXk9OqbKu7HLueIJkNHMl7GcTttixaBw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qfl2WWi7b+f7Ls1WkkqjJwJGDzn+j8ys5UTEp2wEJhFC8xTN7bORoGntw9RrN7GjG
	 VsUyIwEiEyzTdiXSoLVLBN4Y7Oj5ws2ZkyUxLOdPOtZeDfoFRG824LokoijOxkHXe/
	 jtmq5v20n8MVMoaFNn/QyU2ndpvyTcaiJbtqLd5flrZzEXpbM5f46bZpvNyq+uNoC5
	 A2B6X84UF5bYLyclDBNi0PpTbT4svaiTfYo3Bl5Tk8qxTTw1zY+wGo9+Q+5XRTHRCQ
	 Br3NR2ldY5yAkD/umo1Gcusi9r2QxHUjgwpLH46JDeyE2HHuaLk4+F83oXdETMP2uq
	 1WcxDNxSzwmMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABC1B52675;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:27 -0500
Subject: [PATCH v7 41/65] mm/page_alloc: let MM callers select the local
 private zonelist
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-41-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=4392;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=cSOU5YbGNpFj6Oqdi72GQcnIfLgDRGS5DoJ0UB/Dh5M=;
 b=Pjt5NUFK0SkFuIXkwBAYbYOL0OIqJaHhmpvlfCSn0pPYewOtjqQoIcp35bSABHk+sKkcJ7rAo
 c/OfyfaabFsC+9ErSCFGAcf1q6FwhGb1DVGej/W8KXlsuUgsAIGB3Fr
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: brpcrikf9c1cypocx7196iufu94hjtaz
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 70E5740009
X-HE-Tag: 1796972770-389168
X-HE-Meta: U2FsdGVkX183prEgGcfKUg6EfXEYHQjohuUabYNyNj3MqobvQ+YaQKdwDu/QZdBWk/dgJOsaPwVr8x+iFCv0WOwMpL5XIENcY3xcRVuaisieFazqg4K5OvdTXERRoMCpMMd7fcQyZjN1eTZU5TGzjANjjNBG7a0XGmvdQWCrEnGex3/L8OCrwT5PvzA6yron8vGXhrQFagdarGHg6omQMiNiPoGCKCd6zXIkk5TclRdtwuBqoOe+QfBC2WBXn4nGg7IHts99YD5lsJit+q7PQq7bi75sD1ORen99cyzGy6CPnehWqOF+pnflp8NNFV4Gz2ke4gzZHRhfV9wWyque8ZewUDvofQVAMmwHCwZQsU1BHavrg1xqQIr+QCtWiaCIugZBr/V7jD9wBoDV6AoDXCq01Vt7nPMP2uD45rzKKE+QQq+tlaOftfz8TRAjJBrb/qsNw7aNrlR4CDp7FPsiBbqYA/Svk/LLoS1u1FFal002IFQSk8Vg+/7NGFwlBMXtaEDImRGnIk64h/aRrHy5j2FpIODWpsWg8uHJhMJRu50sI448QsRzAXV+xLTvT4Fckvnfo1ni8sGzg0699ELIPTUsZl59mJeW0fzEMlB0eWSNpFKunAycFqWaCJtdpXps06zbBgCq/ZzsxKc9iszLOy+PPwXIVj5nR0Atho88fZYd9Nii5gj4DaB5KqeVzOQlhlOufYJugpw7wSt7261cL6Qt0tLqzMF49fD7Zco3hGAnv46v00p4p8/hyiZK6AmsKn6lKZ6QygcH21362nrRf6Uf9bV+yE9QVSrmP5ScP4B6F2r6m1rjkwLdWWQidbfcC9e3U+58uzgEWSEaRLfyTUEvjYDDi6JR5RMgtiLhBluvGKpD7pdJ88chQRs/rqOg5AGpsX1QQu9DCnCScyEnTAuBgfcMPbFWTSbErALBaFLUmlHCgSkdGumiIuIV1sKq81fAc8AXQhi7fdI52jJ
 WnlK6hQU
 3ThRtVxlkXSoAWGg5z5g/MSW4EEBZnyreAJ5kT9N/qFIDcyWCSEhTfe+nzDErR+Kw9xGYhpacbWgMxdEeTd0sDyWePIQCBIrR129m4IuDl/gFgXIVJKUBb099HNrebQNfd8HhQaUIWewUVeNpU0D1jcupzRN4PIb1Co8aTeeQpf0bGWCx8YlRTJYCAzr0z7gvXAZNL0/G5RaEpC3jxi1UEJIH4dNbr/1np4fPejxc6/9Xo3uEVn4Ljh0BUaXzHVrUdULR+NvMgAamagepa8YLPuhmS7yeAhoe1W+y8GJTuFiTIp+WO2ryUWb7s/lVs8unCpB/s/DgfZLrNPQuwxFI6KVxiHkrVRnN5gpEaEX1qYAwo7XYubXcPv+fdvMqV05ST+o74EXR2/PCyRdMMeOgn4npiq+Vp1+sNGQto3bI8JDBelJwxsLjgyanqXUkRNH3R2g1+g42Q7GL+7F/yFY23zYghxFChpRlP2bbl5HhJBDFJGbdxDrm/HlvrPMq/4aqxJrboQbfIYKuLgnkS68tcirPC1LL4mJrVVbRE4/PHJSvhnsQq/vvdATs7VjAmQz3N7eOVVNzjrx4HwblsjCfPBx+1xSYLd1DXQciAKaEvsYbdtPsyLkHvIl+M5CIEtSJwQaUQTn86nKWHRU3MtzHmWLaFI/ahF7smZQVKTg22+TDlbJkpJZFsmhtx48mLJKvHIJ68exSYGkWDE1jB8f4bJZN7+xJgrbNDZvG8duVNOCxQFA4D0taa6NO5wKDCJ7CJAAgi8IiGMY6k3gjgkYyIPZdNnf1mK38AKOuQeJgN/q+jwHEG+uzq+worYk03/r3YTDk6yVTa8h6NHFXSjkcGJ9XIXHBQS1hmGGElXYEkjxQNOE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add ALLOC_ZONELIST_PRIVATE, which selects the local private zonelist
independently of __GFP_THISNODE. __GFP_THISNODE still governs OOM
behavior separately.

A private request names its node twice: the preferred node selects
that node's private zonelist, which holds only the node's own zones,
and the nodemask names only that node. Warn if a caller breaks this.
Since the zonelist is local-only, the slowpath dropping the nodemask
of a non-blocking __GFP_HIGH request changes no placement.

Allocations are otherwise still filtered by the task's cpuset.

Emergency reserves let PF_MEMALLOC reclaim make progress, OOM victims
exit and atomic allocations succeed. These consumers should never
allocate from a private zonelist, so deny private request reserves.

Enforce this via ALLOC_ZONELIST_PRIVATE implying __GFP_NOMEMALLOC.
A non-blocking private request therefore also gets neither
ALLOC_NON_BLOCK nor ALLOC_HIGHATOMIC.

A future user wanting atomic private allocations can justify dropping
this constraint. For now there are no users so this helps indicate
that someone is probably using N_MEMORY incorrectly.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 18 ++++++++++++++++--
 mm/page_alloc.h | 15 +++++++++++++++
 2 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index dc9a7e8866b2..bc19caaa0852 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5164,7 +5164,7 @@ static inline bool prepare_alloc_pages(gfp_t gfp_mask, unsigned int order,
 		unsigned int *alloc_flags)
 {
 	ac->highest_zoneidx = gfp_zone(gfp_mask);
-	ac->zonelist = node_zonelist(preferred_nid, gfp_mask);
+	ac->zonelist = select_zonelist(preferred_nid, gfp_mask, *alloc_flags);
 	ac->nodemask = nodemask;
 	ac->migratetype = gfp_migratetype(gfp_mask);
 
@@ -5477,7 +5477,8 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 	unsigned int zonelist_iter_cookie;
 
 	/* Other flags could be supported later if needed. */
-	if (WARN_ON(alloc_flags & ~(ALLOC_NOLOCK | ALLOC_NO_CODETAG)))
+	if (WARN_ON(alloc_flags & ~(ALLOC_NOLOCK | ALLOC_NO_CODETAG |
+				    ALLOC_ZONELIST_PRIVATE)))
 		return NULL;
 
 	if (!alloc_order_allowed(gfp, order, alloc_flags))
@@ -5494,6 +5495,18 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 		fastpath_alloc_flags |= ALLOC_WMARK_LOW;
 	}
 
+	/*
+	 * A private request allocates from the private zonelist of its
+	 * preferred node, and its nodemask names only that node. Emergency
+	 * reserves serve consumers that cannot reach private memory, so it
+	 * gets none.
+	 */
+	if (unlikely(alloc_flags & ALLOC_ZONELIST_PRIVATE)) {
+		VM_WARN_ON_ONCE(!nodemask || nodes_weight(*nodemask) != 1 ||
+				!node_isset(preferred_nid, *nodemask));
+		gfp |= __GFP_NOMEMALLOC;
+	}
+
 	gfp &= gfp_allowed_mask;
 	/*
 	 * Apply scoped allocation constraints. This is mainly about GFP_NOFS
@@ -5503,6 +5516,7 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 	 * movable zones are not used during allocation.
 	 */
 	gfp = current_gfp_context(gfp);
+
 	alloc_gfp = gfp;
 	zonelist_iter_cookie = zonelist_iter_sample();
 	if (!prepare_alloc_pages(gfp, order, preferred_nid, nodemask, &ac,
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 917653ae14a3..c0a0e6abe4cd 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -56,6 +56,11 @@
  * alloc_tag_sub_check().
  */
 #define ALLOC_NO_CODETAG       0x1000
+#ifdef CONFIG_NUMA
+#define ALLOC_ZONELIST_PRIVATE 0x2000	/* use the local private zonelist */
+#else
+#define ALLOC_ZONELIST_PRIVATE 0x0
+#endif
 
 /* Flags that allow allocations below the min watermark. */
 #define ALLOC_RESERVES (ALLOC_MIN_RESERVE|ALLOC_HIGHATOMIC|ALLOC_OOM)
@@ -100,6 +105,16 @@ struct alloc_context {
 	unsigned int reclaim_compact_order;
 };
 
+static inline struct zonelist *
+select_zonelist(int nid, gfp_t gfp, unsigned int alloc_flags)
+{
+#ifdef CONFIG_NUMA
+	if (alloc_flags & ALLOC_ZONELIST_PRIVATE)
+		return &NODE_DATA(nid)->node_zonelists[ZONELIST_PRIVATE];
+#endif
+	return node_zonelist(nid, gfp);
+}
+
 /*
  * This function returns the order of a free page in the buddy system. In
  * general, page_zone(page)->lock must be held by the caller to prevent the

-- 
2.56.1



