Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF60E606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=eDJ3gKEK
Received: by kanga.kvack.org (Postfix)
	id C46CA6B05BF; Thu, 17 Dec 2026 05:49:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BAA9F6B05C0; Thu, 17 Dec 2026 05:49:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC1316B05C1; Thu, 17 Dec 2026 05:49:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 86E0B6B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:51 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1DF531A02A7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:51 +0000 (UTC)
X-FDA: 85553154582.30.B794195
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	by imf17.hostedemail.com (Postfix) with ESMTP id 8EE7C4000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:48 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=eDJ3gKEK;
	spf=pass (imf17.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504589;
	b=gXj//BijoD2+gYbdNtHIcePEmEx4GJOShokx+phUhBQCqvk0eOokxgTsHSiYZqQYN788jG
	Ic3xR9FeFgulBzWrmtSf6j3WPz9lvcZDQ4flHG7RYzgN/2/wXx5AL5AOpnBG81apXQXcwy
	qdrzLEo31LbVPiMBgVWFwrkICEvDi+Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504589;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lB1D8kjE2g/0udjGjc6YRfRwxUzZVitYP2DEtUXp+tA=;
	b=UB2wCE1xFdiOCnMkKvOwc4Aay+AGrJLEm6PN8O42rb4LrOSTEMXW5kJ0p6iiY7EzBbY+nt
	RU4FC9U4nROmYrfSM8AtL5GseY5jKqN0yd6sXfPyhUnk1+UgX24ybViqmhymThVvNSi62s
	dn72P8p1157CtofMdIiCjjaW+wBpQEI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=eDJ3gKEK;
	spf=pass (imf17.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104946epoutp0406e216ccdca6a20089ec98f99b4073b1~yBOXQAaob1128011280epoutp044
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:46 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104946epoutp0406e216ccdca6a20089ec98f99b4073b1~yBOXQAaob1128011280epoutp044
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504586;
	bh=lB1D8kjE2g/0udjGjc6YRfRwxUzZVitYP2DEtUXp+tA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eDJ3gKEKmR55pKBn33OMgxK4JvdEOS9jfMnZlvdRjv9TGAf0xirXbLgi3C/A7ejxc
	 3wrJmxO4ILm2ZNAgDYxA84AZL2uF7i3hF6MRlfPF6dhnInViNslHE3DIcthXvxUdJ/
	 ceGUJRXdRKtn+aJ1xcCM1BfOnMa3iBxQfjvl6a8U=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104945epcas5p3fc6c7cbfa37f87c370d7cd8b9ae1e1c6~yBOW3WXo_1204812048epcas5p3L;
	Thu, 17 Dec 2026 10:49:45 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.90]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jqnbs04G9z6B9mB; Thu, 17 Dec
	2026 10:49:45 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100707epcas5p1208628e3ecc6f001966dfd36abc6ae59~yApIfwIU21947219472epcas5p1b;
	Thu, 17 Dec 2026 10:07:07 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100706epsmtip19e0956a0aa2ffddca8395887924728cc~yApG2pzH63009130091epsmtip1M;
	Thu, 17 Dec 2026 10:07:06 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 11/14] mm: gate demotion target selection on node
 availability
Date: Thu, 17 Dec 2026 23:23:50 +0530
Message-Id: <20261217175353.3734845-12-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100707epcas5p1208628e3ecc6f001966dfd36abc6ae59
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100707epcas5p1208628e3ecc6f001966dfd36abc6ae59
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100707epcas5p1208628e3ecc6f001966dfd36abc6ae59@epcas5p1.samsung.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8EE7C4000E
X-Stat-Signature: sbgs6ayq1e9nuy8woocx9i8os1i1taaj
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504588-239823
X-HE-Meta: U2FsdGVkX1+e692xUgigVA7qr2y3YzznxXU9HKHAAZx79K0+/LHKbLWpQ7MFmaP8fitZ7jrvkblPe0L8IWcGHsfkxb4zmWnvVsockt2jYF2tIQUDJkE37o44NKRveTszXOz8TQmcM8Suic2WHT9m3lZYZpL48Xk8uNe9OSMXW6E2GJI8DjycHfJq7YjPItEfmOgWKlp26co+w3KwwdhtUaGQhimVT6I8WsbVdJHYU1JgCE8C/xWM4GMI1I/qgA5f9QwiaqcrdDsfv6r6Y1lr7xcZi9oPkxEpvgDELsyG3GTNQV/j4LwjLXdcxAXjf1GXsOR4nNu0cwVA42TZr1ORv9dZqJ4xy2nzwRI7F0YfxvetkRo5EujIlV0+ndTovCFVORvLyKXQFKotYf+9HcKxeE/cmuseQALRbxHAqFw0VAGVhj6SymjyP/Mn4m1aj4fT+xeZ8FdtBfXE40SElhzErfGi3gzVse8jVH2micPplx1T9757cqJLemDItJp/DyusVFZShYKY2z0zsMt5exa+7/4KcMo8whhxlm8hVRaW8Ec8kSQZvOubrsvYqPSQHzKmzkCuBtwkmToH0oUm8rfx9Rx3PBuj8OzkzWLyxvwqzRUdnTVrAjD3D5K0SfsVzUuZN3By0VKdHBGNtarhZuBeFAp2QEcyz2MMbctI2ovHjCx5GYh9htets1DhXNcflM9x+JlFrkqeTjZABGUog7zSnLFkDkTOoHVPvLHUVBNdWKtxsENFjH9Dj80uOD1YXn2YG6nJr/y7DiRprCQ8ML8kOC7GU2r11wv2Q2TwrcQyNQrasFhI5tqoJLS867JF6xbPE13G7RAsSkU1agM6aUfjThpoyGcFPASxUckdd4GS3U+5NUgFw+AnrTOdWj4lMzAZsiEWIHgCa4jdbdSZZWO4K5Gnm4SLRc2dRZrxYlkgykDxH7MB6lfu15XfbvDZy+xrgRaHTlmVqMYOCq0CWRU
 DhFLU9m7
 5VOffTIkoe0A0XiYKu/soLb5NFTaM2ty/ih1MRxOV3ihavN+4+tMpwFokMqoKjIorzo47VCh97aRmon3jHFFed+jY/iOL0UXqYRQk1im+zEoXDt8Kc9GFHSreJ88UU100QtND//HdzDtrDTbUpoH595nVmqAm/DjnsfqjzQHfSg7xISN/JcNExecrIqC8dwcpP+Aau3TEMIGLgSLNRb4hISPLrQVhIMk7ixVuMedFmeOdooCgjFKnMjqpCugrRLLTTBPG/N1JQ7ia5F1KicImpJ/j9TIr0AvgcWUTayYLV9DyZMQbblu53PBtzqafRay5lkTCrKMAIoePuo3AakP+3R0zM3223/GM4u84BXz3B4eJzSy1TXYR9Bjsd5DWcNyLlFEr875w9Tk8hpU8HjCB3pd0WwSz72bd0mFkJwZOpQvqYXE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a non-consuming node_private.demotion_open() probe on top of
CAP_DEMOTION, so target selection can skip private nodes whose owner has
no budget.  Actual admission remains allow_placement().

CRAM reports its budget with mem_credit_has_budget().

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/node.c      | 13 +++++++++++++
 include/linux/node_private.h | 22 ++++++++++++++++++++++
 mm/vmscan.c                  |  7 +++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 1a6dfbb2d787..1383a1fcef82 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -61,6 +61,18 @@ static unsigned long cram_np_allow_placement(struct node_private *np,
 				nr_pages);
 }
 
+/*
+ * node_private.demotion_open: non-consuming target-selection probe.  Actual
+ * admission is still cram_np_allow_placement(), which books the batch.
+ */
+static bool cram_np_demotion_open(struct node_private *np)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+
+	return mem_credit_has_budget(&ctx->credits);
+}
+
 static void cram_np_placement_done(struct node_private *np,
 				   unsigned long nr_granted,
 				   unsigned long nr_succeeded)
@@ -594,6 +606,7 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
 	 */
 	if (provision == CRAM_PROV_WRITE_CONTROLLED)
 		ctx->np.caps |= NODE_PRIVATE_POLICY_WRITE_FENCE;
+	ctx->np.demotion_open = cram_np_demotion_open;
 	ctx->np.allow_placement = cram_np_allow_placement;
 	ctx->np.placement_done = cram_np_placement_done;
 	ctx->np.wralloc_reserve = cram_np_wralloc_reserve;
diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 260558ec487e..2b98c64c60d2 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -35,6 +35,7 @@ struct pglist_data;
  * @owner: Opaque driver identifier
  * @caps: NODE_PRIVATE_CAP_* service opt-ins for the node (zero by default;
  *	  individual capabilities are defined and consumed by later changes)
+ * @demotion_open: optional non-consuming demotion probe
  * @allow_placement: optional batch admission for demotion
  * @placement_done: optional completion hook for @allow_placement
  * @wralloc_reserve: optional admission for CPU-writable placements
@@ -44,6 +45,7 @@ struct pglist_data;
 struct node_private {
 	void *owner;
 	unsigned long caps;
+	bool (*demotion_open)(struct node_private *np);
 	unsigned long (*allow_placement)(struct node_private *np,
 					 unsigned long nr_pages);
 	void (*placement_done)(struct node_private *np,
@@ -166,6 +168,21 @@ static inline bool node_allows_demotion(int nid)
 	return ret;
 }
 
+/* Is a private node currently open to demotion? */
+static inline bool node_demotion_open(int nid)
+{
+	struct node_private *np;
+	bool ret;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return true;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	ret = np && np->demotion_open && np->demotion_open(np);
+	rcu_read_unlock();
+	return ret;
+}
+
 /* Finish an admitted demotion batch. */
 static inline void node_private_placement_done(int nid,
 					       unsigned long nr_granted,
@@ -357,6 +374,11 @@ static inline bool node_allows_demotion(int nid)
 	return true;
 }
 
+static inline bool node_demotion_open(int nid)
+{
+	return true;
+}
+
 static inline void node_private_placement_done(int nid,
 					       unsigned long nr_granted,
 					       unsigned long nr_succeeded)
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a3109f82fc17..366c0206fe27 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -331,6 +331,7 @@ static bool can_demote(int nid, struct scan_control *sc,
 		       struct mem_cgroup *memcg)
 {
 	struct pglist_data *pgdat = NODE_DATA(nid);
+	int target;
 	nodemask_t allowed_mask;
 
 	if (!pgdat || !numa_demotion_enabled)
@@ -344,6 +345,12 @@ static bool can_demote(int nid, struct scan_control *sc,
 
 	/* Filter out nodes that are not in cgroup's mems_allowed. */
 	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
+
+	/* Filter out private nodes whose owner has no demotion budget. */
+	for_each_node_mask(target, allowed_mask)
+		if (!node_demotion_open(target))
+			node_clear(target, allowed_mask);
+
 	return !nodes_empty(allowed_mask);
 }
 

