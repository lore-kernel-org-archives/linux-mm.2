Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A161606A337
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Jo/rjijE
Received: by kanga.kvack.org (Postfix)
	id B5EC56B05C3; Thu, 17 Dec 2026 05:49:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B35E36B05C4; Thu, 17 Dec 2026 05:49:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4B846B05C5; Thu, 17 Dec 2026 05:49:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 757446B05C3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:59 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F0B61140232
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:58 +0000 (UTC)
X-FDA: 85553154876.08.F18C9BE
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	by imf19.hostedemail.com (Postfix) with ESMTP id 734641A000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:56 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b="Jo/rjijE";
	spf=pass (imf19.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504597;
	b=L9Zd2r74QdXJLTDsUQnod1I6JbRW+0GYDlf95LkGSBTsn7gs55OZ//hCzEyw91ANz3S8sN
	wT+x6AFQTIcHv/eyf48+02A9afBNpZLmQ7scojmraZLglqmCnxkNTtZ0v+AA1absxw9bIj
	qM5q/WKyGH4zR6LGPCQ3d//gYbaHpS4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504597;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UUf48TAJJLOc5HH3o1wR/h56ixg4tppdLQZ9mlPhy5c=;
	b=thfAj9/OkG3f7QwRfDacyPSaZ6K1JFYA6fSEzg7Cx4pRPD9dNC0gOMKzvD/dtPJpMjMiGp
	hNI4qtOGz/gmxVbTWdrL9ni8+VJ33i4Y+k0QNGwHXo7zkrPLfevzz/wUn9dpewAwmMe3Rb
	PLYlmt92QWdbOUgQpv58FBT0/zGHu6E=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b="Jo/rjijE";
	spf=pass (imf19.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104954epoutp042a5dd5b925ef57d387ae6887c7181d11~yBOejr1yA1290912909epoutp04H
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:54 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104954epoutp042a5dd5b925ef57d387ae6887c7181d11~yBOejr1yA1290912909epoutp04H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504594;
	bh=UUf48TAJJLOc5HH3o1wR/h56ixg4tppdLQZ9mlPhy5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Jo/rjijE7DIATAPn1ER1Tq8AGrr/QxUMeG8xh2IT3GV8WPBLMCDBT8x4Y7YNbZVOE
	 6k/42gAYSIVEpqB/QsdJxP1sgspZdH9OtCKojqx5j8nH9SVcBV0FA1sQBdcPNcWAXa
	 W+GFTl/HdQmHLr4hxfyl+tsWjRNcYTca+X0/KPfQ=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261217104953epcas5p1ec7096b8c22c6f2da3c4f8867981722c~yBOeK6bKi1609016090epcas5p1a;
	Thu, 17 Dec 2026 10:49:53 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.91]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jqnc0549sz6B9m5; Thu, 17 Dec
	2026 10:49:52 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217100713epcas5p2ce739fa9c881b927e2c9ab2f1dfadb83~yApN066sX1936919369epcas5p2h;
	Thu, 17 Dec 2026 10:07:13 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100711epsmtip1af56eb064dc0533b02ff23c51ac534ed~yApMSS6Fz3009130091epsmtip1X;
	Thu, 17 Dec 2026 10:07:11 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Vikash Kumar <vikash.k5@samsung.com>, Arun George <arun.george@samsung.com>
Subject: [RFC PATCH 14/14] mm: pin watermarks to zero on private nodes with
 controlled capacity
Date: Thu, 17 Dec 2026 23:23:53 +0530
Message-Id: <20261217175353.3734845-15-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100713epcas5p2ce739fa9c881b927e2c9ab2f1dfadb83
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100713epcas5p2ce739fa9c881b927e2c9ab2f1dfadb83
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100713epcas5p2ce739fa9c881b927e2c9ab2f1dfadb83@epcas5p2.samsung.com>
X-Stat-Signature: f4nyoagywunpj1wr41we1bw6yddweebg
X-Rspam-User:
X-Rspamd-Queue-Id: 734641A000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504596-580745
X-HE-Meta: U2FsdGVkX1/Ej8gUJCkxpbDsMyhcd9YuFwRsmhM74M667ah737ysJJD+pYc7GEoD1ulp101vUSX4TTFUVMRJRES+/6shW6PBQNACUR8s7QZ6C69kKAuceXX/2KGfAQZfVR2jfclvUHcrMrzeGbbu+rSw2Z7/WYYOT0djBNxu0CJmuQbInnQ4zc/W+o2ZeXDRQjJ+iiyViFGVEyuzYDDiE0CfCVJEBY+6eV9ejX2LkTLf5S7ZpdGVrNNMZF2ntSU8XTfcMYrHCrjfKpgqch+viFYKp07kOTe8MOt8S6rnZFBKr/7u68MDrpQNEJflfvlorDDBAHzi3rv1av2T92X7ylpkkL6VdhZkyvw+k/w9ovbGZ4VDbSdBvowFGd7JY27Z5am9xmeeWcdCRg3WtaFANza21oI1ekHZj76UuhQcIFZU4F7dO2h8JqQAx/3/FL0XQnfMkGo1OVP3f37ZCzZIjgkMiC3kNzvwzL/wxPiT6HGx2cWxjVfsRAM/t2jVm/p+flV8K93KZ5qFNg6BiFjaUhJQCFkXGc8iHL8uty+/VHf6mJw7tfRhSNy6d1MsJfCSr1WjXWv+//+8TqGRKxHJ+Wmowk+XO0YP5iZL2Gcd7qGHW2at8fM2nutaYqwcqyoy+qvLKemeiA4ycTg9mqBUTaBkcIQ30tvveuK5rotaQVPNBpE42e1uHwMkTo+lcbiwgb11VI9cwsWmtThCbGB03UO7jcQmKE4apR7IdQpdJ/6l4MmAJ9DIhWpDOSjRu4C1NmurlGknf1U94XN3Z1EMnJQ/vtGWE9A/s/edZZtD+ym39s8idjQGeKgiNSn+xtLn5BfikA4WrpU3sBfaWwea1hupl936IuLu4gHsSVDHDtS9bcYYNDDTuRsiS+P6gz+ioQToJhbT4Ok//Bp2xh2SU3rCjerzKCehqt6jEdUYjnmvSMZuljwUjcbPwZF+4opaK9NhulR2up9b9sgJmXp
 FKnbrKQE
 4/KGBAJJ/A9IKldz2taDzGym5CPsBtzFP/WBmUV0vZnuzU3fRZO1foNQVhYFds/b3+FPubl0wTJrGwxBexVw88ZEJqqn0RBcNzCYFnyKwgbmWwjN1Hm9UBXmp848sKSdZ9ZwZsZznE477cOil30+Sqg1ybayX007JFvqaKBVCVPAQv2AHKyPoDYDzXUUbuYssDtINPdCik1BNkN3SAVV3pTkDEZISyAk/btiL1SetUEBCa5nrLg53ISu56f5bD3hyTIcbDuwOHWpFtvEJcTja48rlEbjEyBs6kGJVr3dU6k5e1jk5Cj/Q7bidalSzdfvSO72lXbLLeyICp/ieKmZaUBROdEJJknS/ZWYIAbm/dQB64ynldrGg9qizMxMbDleMZzj3/t9mgpLSgjYcmk83j/OxcUAoEBUawCslr+p/pHsVAh4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vikash Kumar <vikash.k5@samsung.com>

Add a flag for private memory nodes whose owner controls how much memory
they can hold.  When it is set, mm sets the node's watermarks and reserve
level to zero so the owner driver handles reclaim or reconcile.

Nodes that mm cannot use reclaim already use the zero watermarks method.
This adds the same method for nodes that can be reclaimed but whose
capacity is controlled by their owning driver.

CRAM sets this flag for the nodes it enables.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/node.c      |  5 +++--
 include/linux/node_private.h | 22 ++++++++++++++++++++++
 mm/page_alloc.c              |  3 ++-
 3 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 5282d41cacc4..66450c347d74 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -31,8 +31,9 @@
 #define CRAM_DEFAULT_ADISTANCE	(MEMTIER_ADISTANCE_DRAM * 5)
 
 #define CRAM_NP_CAPS							\
-	(NODE_PRIVATE_CAP_RECLAIM | NODE_PRIVATE_CAP_HOTUNPLUG |	\
-	 NODE_PRIVATE_CAP_DEMOTION)
+	(NODE_PRIVATE_CAP_RECLAIM | NODE_PRIVATE_CAP_HOTUNPLUG |		\
+	 NODE_PRIVATE_CAP_DEMOTION |					\
+	 NODE_PRIVATE_POLICY_CREDIT_CAPACITY)
 
 /* How often the pool re-reads device free space. */
 #define CRAM_REPLENISH_INTERVAL_MS	100
diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 2b98c64c60d2..5cdfcc60395b 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -24,6 +24,8 @@ struct pglist_data;
 /* POLICY bits share caps; CAPs grow from the low end, POLICYs from here. */
 /* anon base pages map read-only; a write must COW-promote off-node */
 #define NODE_PRIVATE_POLICY_WRITE_FENCE	(1UL << (BITS_PER_LONG - 1))
+/* the owner gates capacity, not the free list: pin zone watermarks to zero */
+#define NODE_PRIVATE_POLICY_CREDIT_CAPACITY	(1UL << (BITS_PER_LONG - 2))
 
 /**
  * struct node_private - Per-node container for N_MEMORY_PRIVATE nodes
@@ -337,6 +339,21 @@ static inline bool node_write_fenced(int nid)
 	return ret;
 }
 
+/* Check if the driver controls this node's capacity, not its free pages. */
+static inline bool node_pins_watermark(int nid)
+{
+	struct node_private *np;
+	bool ret;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return false;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	ret = np && (np->caps & NODE_PRIVATE_POLICY_CREDIT_CAPACITY);
+	rcu_read_unlock();
+	return ret;
+}
+
 #else /* !CONFIG_NUMA */
 
 static inline bool folio_is_private_node(struct folio *folio)
@@ -414,6 +431,11 @@ static inline bool node_write_fenced(int nid)
 	return false;
 }
 
+static inline bool node_pins_watermark(int nid)
+{
+	return false;
+}
+
 #endif /* CONFIG_NUMA */
 
 #if defined(CONFIG_NUMA) && defined(CONFIG_MEMORY_HOTPLUG)
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 73461cd564f2..f4638fdc7d24 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6659,7 +6659,8 @@ static void __setup_per_zone_wmarks(void)
 		u64 tmp;
 
 		spin_lock_irqsave(&zone->lock, flags);
-		if (!node_allows_reclaim(zone_to_nid(zone))) {
+		if (!node_allows_reclaim(zone_to_nid(zone)) ||
+		    node_pins_watermark(zone_to_nid(zone))) {
 			zone->_watermark[WMARK_MIN] = 0;
 			zone->_watermark[WMARK_LOW] = 0;
 			zone->_watermark[WMARK_HIGH] = 0;

