Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD2D1606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=gP5n8GE8
Received: by kanga.kvack.org (Postfix)
	id 7186B6B05B9; Thu, 17 Dec 2026 05:49:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C8E26B05BB; Thu, 17 Dec 2026 05:49:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DE836B05BC; Thu, 17 Dec 2026 05:49:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 216006B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:42 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A3EC216027D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:41 +0000 (UTC)
X-FDA: 85553154162.16.B6BF0A8
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	by imf03.hostedemail.com (Postfix) with ESMTP id DBF472000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:38 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=gP5n8GE8;
	spf=pass (imf03.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504579;
	b=jDxJr0irc/VuZfkiYPoTSq3n3e5sk3uZj+uw3tC2EblSbCFPCIO8LwIE8jKsqZECrromi8
	3ViWgN44jQxBUCAGXItKDpIQ4bNcjNfqjh5pnsNslUjBzUifqhF6kWMuBoiamrk6CCtFYn
	1Ne1Qkcfov51FBlHoBT4QEus+90y8jk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504579;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Se6n+3PqOXvcEHKpTmFwMSpRz3s6r4le7haV0skFWmY=;
	b=OI2Zrq/di0cJ2mCuvFH06G12TvVRMMxrDEDFnMWrQKSuzdO+3ah6u/AAwevSv+66fvtOMc
	Pzbb1cn2dcPlUFFfuzWmMKVPM0G4SeQz28aXSnXrn3JhaoI5/CSbjlCDYbk5/vEOG91LVQ
	uuScStC/rldZqmElB6INtusm4k6N1rc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=gP5n8GE8;
	spf=pass (imf03.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104936epoutp0398b0c4d6fa4b58b45c8e94eca06edb70~yBOOAI8h30565405654epoutp03p
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:36 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104936epoutp0398b0c4d6fa4b58b45c8e94eca06edb70~yBOOAI8h30565405654epoutp03p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504576;
	bh=Se6n+3PqOXvcEHKpTmFwMSpRz3s6r4le7haV0skFWmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gP5n8GE82ZNUCOOhT4R3JdlS71lUTtdLVH8asSeWEtHaFLAh6CoCy/Q7lm59st7JJ
	 mr6yKHzkt6e+c7ZWyPc9OZBqiXVGh6fu56MRVvNS8ZV0AgJQwWg+7DmOClqFXWPkqG
	 FORxrvffflIRIhSnHOINR348vksuiSOB1VmcICVg=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261217104935epcas5p4ea0783ff750414a363dca37d84a62b4c~yBONg7RbH3108531085epcas5p4T;
	Thu, 17 Dec 2026 10:49:35 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.89]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jqnbf6pVnz6B9mB; Thu, 17 Dec
	2026 10:49:34 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217100702epcas5p26d5db06c8395334226a7620ecb31f333~yApDA1riU2668726687epcas5p2P;
	Thu, 17 Dec 2026 10:07:02 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100700epsmtip15a6ec6f0ff238371f42c065faf36680b~yApBb9CS_2987429874epsmtip1b;
	Thu, 17 Dec 2026 10:07:00 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 08/14] mm: enable private-node wralloc placements
Date: Thu, 17 Dec 2026 23:23:47 +0530
Message-Id: <20261217175353.3734845-9-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100702epcas5p26d5db06c8395334226a7620ecb31f333
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100702epcas5p26d5db06c8395334226a7620ecb31f333
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100702epcas5p26d5db06c8395334226a7620ecb31f333@epcas5p2.samsung.com>
X-Stat-Signature: bmr3duh81ghxbrrz1xcg7sutg6h53u6z
X-Rspam-User:
X-Rspamd-Queue-Id: DBF472000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504578-238202
X-HE-Meta: U2FsdGVkX1+Vr1NdnA5aOyaHI4WHHRnGexyC1w2aIat3Q/Hwq/AhCqoM3E/rcD8Wt+4bRWWYNBMpmNI3WVvMcoesOQPxVEaY1czGDIHGzr2gyO0cVE2d4gT2QSl0Tw5QIopOHJQCCKXQw8tGQ7L6qS3rC/CTQsdolySeaF9pSVAxrWsKBpieX1OS4eq8LnJzUmXauzFhJoqJah7bYDcF8kaaY+dAxoH+yfcCgrLpZYKuxCmNMGe4DQg8Nw94jp6RIlA24SqhrtyZBuWg/r9TGbXlkysPWPKw10CeX5fXhFcWwSIJY6OnVt0D/s5L0l9Qaoh1iyGwkLUcpjh8Z5/D3T5uMxjALbMzTf7YEuNve6ywPW2fKwfPc/0n2Nw3uP+EegIclMDQSHYRV+GfWmVvk2hbifGL9ORKksayTaygczkVwkTfCQ2MJEW/I5iGorluldrYxNvS0no+IIdYtP9qMqtYFXkpIwsmbOWnvvrZuIwLdljN7rZQ0PlydsOomuTUxxxS8gMjanw+LKa/nHNvieWnlNn5miA5sn06BsEq1igEFC56B10/tMH4xLdEwXabBCpy6NQH7tW0XYC3O/EI52FqllPCyXMXEvzJTvaW6455FXu0ium6Ff+Wsrw23dpd0UyAFO7aoSxBLGQJC8yrDHtJMSVBZ0mD83esr60HzEFetstupWsGPaB2NlQLNor43mqe8NVWJhztJyKbUJFHLXIMbpWOYFsid4JWpITASIpoy0spugHUMnGcSuzOn0MPx008hukZthkofxDqhTxp0Pt/ZSfrAk+kG08GTa2OXNa+bPTLYCnGKYbWxnFw0t9SQZM0OmZEASfolAlQ9sNQPM47BgpGI7AuV3yEkxFWR0DsnGxC9WT7Sye9F0ehgcN8wwMzRohJIPK400pj3KSpAgNLFgEeV0dkQvw0HfA49qA1b9nKFzjBmemwhNVIAkRanE0nvmKVCSWZm7jlpvW
 TfAudLSE
 avhhYFfBbKewhw7NUG1dyeYQ86DIzB2hipto3d9ijx++bb9M/61fDy7NZ537Tjaddj4v1OJQ2DztP6XmHNzuR7UMSL0hVC+f3pzJPOMpKti3rlXvGszw2gV6ETlQTqt5YSqYYyDP9TdbLZ28pxmAvq82xO9FV7R/U/RBChoSy66TcDjnndCbf9fqOxE+aicBrBRH3TcfFKS8tbeJbqmHlG0IyT3Mb66i3wdtKFJanbmcf27TryJ9MaMVHjH2a2uYeoG5YZpBVSVzWG70DmF+rW1pFHaMiMf4IZr4QM4nSl3BZBTc0kmElSOj/Ch61p8uA/AjIGMcaEUBE+jnq7DtW5w5mCpnKQ9AcPYmHd8jOW3HsjQft2CAGFLWHw5c7tGGIUjRpypJ8FVZO2B+d92mgJRGw06ub+aQEmCtYS7PbT2QwgUw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add private-node wralloc callbacks so the memory-policy allocation path can
admit CPU-writable placements on a private node and account whether the
reservation landed.

Three entry points drive the interface:

- wralloc_reserve() asks the node owner to reserve the requested order
  before allocation.  A refusal strips private nodes from the candidate
  mask and retries on DRAM, or fails a forced private-only request.
- wralloc_commit() reports the page that landed on the private node so the
  owner can account the placement.
- wralloc_abort() releases the reservation when allocation fails or lands
  on another node.

alloc_pages_mpol() is just one entry point used here to show how this
interfacing works.  Other allocation entry points are not controlled or
showcased yet.

Signed-off-by: Arun George <arun.george@samsung.com>
Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
---
 include/linux/node_private.h | 67 ++++++++++++++++++++++++++++++++++++
 mm/mempolicy.c               | 47 ++++++++++++++++++++++++-
 2 files changed, 113 insertions(+), 1 deletion(-)

diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 3b7b127fb27f..30a0ebe03ee4 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -33,6 +33,9 @@ struct pglist_data;
  *	  individual capabilities are defined and consumed by later changes)
  * @allow_placement: optional batch admission for demotion
  * @placement_done: optional completion hook for @allow_placement
+ * @wralloc_reserve: optional admission for CPU-writable placements
+ * @wralloc_commit: optional commit hook for @wralloc_reserve
+ * @wralloc_abort: optional abort hook for @wralloc_reserve
  */
 struct node_private {
 	void *owner;
@@ -42,6 +45,11 @@ struct node_private {
 	void (*placement_done)(struct node_private *np,
 			       unsigned long nr_granted,
 			       unsigned long nr_succeeded);
+	unsigned long (*wralloc_reserve)(struct node_private *np,
+					 unsigned int order);
+	void (*wralloc_commit)(struct node_private *np, unsigned int order,
+			       struct page *page);
+	void (*wralloc_abort)(struct node_private *np, unsigned int order);
 };
 
 #ifdef CONFIG_NUMA
@@ -202,6 +210,51 @@ static inline bool node_private_admit_demotion(int nid, unsigned long nr_pages,
 	return *granted > 0;
 }
 
+/* Take a write-allocation reservation. */
+static inline unsigned long node_wralloc_reserve(int nid, unsigned int order)
+{
+	struct node_private *np;
+	unsigned long ret;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return ULONG_MAX;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	ret = np && np->wralloc_reserve ? np->wralloc_reserve(np, order)
+				       : ULONG_MAX;
+	rcu_read_unlock();
+	return ret;
+}
+
+/* Report the pages a wralloc reservation landed on. */
+static inline void node_wralloc_commit(int nid, unsigned int order,
+				       struct page *page)
+{
+	struct node_private *np;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	if (np && np->wralloc_commit)
+		np->wralloc_commit(np, order, page);
+	rcu_read_unlock();
+}
+
+/* Return a wralloc reservation that did not land. */
+static inline void node_wralloc_abort(int nid, unsigned int order)
+{
+	struct node_private *np;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	if (np && np->wralloc_abort)
+		np->wralloc_abort(np, order);
+	rcu_read_unlock();
+}
+
 /**
  * node_allows_numa_balancing - may NUMA balancing scan/migrate this node?
  * @nid: the node to test
@@ -291,6 +344,20 @@ static inline void node_private_placement_done(int nid,
 {
 }
 
+static inline unsigned long node_wralloc_reserve(int nid, unsigned int order)
+{
+	return ULONG_MAX;
+}
+
+static inline void node_wralloc_commit(int nid, unsigned int order,
+				       struct page *page)
+{
+}
+
+static inline void node_wralloc_abort(int nid, unsigned int order)
+{
+}
+
 static inline bool node_allows_numa_balancing(int nid)
 {
 	return true;
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 23c4c2509745..772e33dd983f 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -2603,6 +2603,23 @@ static inline unsigned int mpol_alloc_flags(struct mempolicy *pol)
 					       ALLOC_DEFAULT;
 }
 
+/*
+ * Report the fate of an admitted wralloc reservation to the node owner:
+ * commit the pages that actually landed on @nid, abort a reservation
+ * whose allocation failed or came back on another node.  No-op when this
+ * allocation did not take a reservation.
+ */
+static inline void wralloc_settle(int nid, unsigned int order,
+				  struct page *page, bool admitted)
+{
+	if (!admitted)
+		return;
+	if (page && page_to_nid(page) == nid)
+		node_wralloc_commit(nid, order, page);
+	else
+		node_wralloc_abort(nid, order);
+}
+
 /**
  * alloc_pages_mpol - Allocate pages according to NUMA mempolicy.
  * @gfp: GFP flags.
@@ -2617,8 +2634,10 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		struct mempolicy *pol, pgoff_t ilx, int nid)
 {
 	nodemask_t *nodemask;
+	nodemask_t mask;
 	struct page *page;
 	unsigned int aflags = mpol_alloc_flags(pol);
+	bool admitted = false;
 
 	nodemask = policy_nodemask(gfp, pol, ilx, &nid);
 
@@ -2626,6 +2645,29 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		return alloc_pages_preferred_many(gfp, order, nid, nodemask,
 						  aflags);
 
+	/*
+	 * A private node is a CPU-writable candidate only if its wralloc
+	 * gate admits this order.  On refusal, strip all private nodes and
+	 * retry on DRAM; fail if that leaves no candidate.
+	 */
+	if (unlikely(node_is_private(nid))) {
+		nodemask_t *work = nodemask;
+
+		if (node_wralloc_reserve(nid, order) == 0) {
+			if (work)
+				mask = *work;
+			else
+				mask = node_online_map;
+			nodes_andnot(mask, mask, node_states[N_MEMORY_PRIVATE]);
+			if (nodes_empty(mask))
+				return NULL;
+			nodemask = &mask;
+			nid = NUMA_NO_NODE;
+		} else {
+			admitted = true;
+		}
+	}
+
 	if (IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE) &&
 	    /* filter "hugepage" allocation, unless from alloc_pages() */
 	    is_pmd_order(order) && ilx != NO_INTERLEAVE_INDEX) {
@@ -2649,8 +2691,10 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 			page = __alloc_frozen_pages_noprof(
 				gfp | __GFP_THISNODE | __GFP_NORETRY, order,
 				nid, NULL, aflags);
-			if (page || !(gfp & __GFP_DIRECT_RECLAIM))
+			if (page || !(gfp & __GFP_DIRECT_RECLAIM)) {
+				wralloc_settle(nid, order, page, admitted);
 				return page;
+			}
 			/*
 			 * If hugepage allocations are configured to always
 			 * synchronous compact or the vma has been madvised
@@ -2673,6 +2717,7 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		}
 	}
 
+	wralloc_settle(nid, order, page, admitted);
 	return page;
 }
 

