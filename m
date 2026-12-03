Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC4B2606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=muI+YNJG
Received: by kanga.kvack.org (Postfix)
	id CF1156B05DF; Thu,  3 Dec 2026 13:16:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9FDA6B05E1; Thu,  3 Dec 2026 13:16:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9A886B05DF; Thu,  3 Dec 2026 13:16:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8F26E6B05DF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:16:28 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1B5A2A0880
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:28 +0000 (UTC)
X-FDA: 85503476856.17.120D177
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	by imf13.hostedemail.com (Postfix) with ESMTP id 175A520018
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:25 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=muI+YNJG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.117 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321786;
	b=jhoSZEMTKlkAAyVxxOkrolL2yq/PoEQlkjAITt7bUHhAWzqcu1/rw5oSuwn9NMLm+MAwgY
	mh4TyCX6grGJyqp4zaZUnjZpCzQDgW2zQfrOLckx6ms9v6EPqc7CKjqMlPZvQ8tT0Ik2gt
	jlRJnPwPp+WSt2mdHrZXsIHJNcrRp6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/lGU6gnBK8j+4tydJ0cMGhkgCDHVQs/skJmUDVhrBGA=;
	b=M4SgHRKDdIC8LOHLZXau7KvaDsODwUymf/dJFsWV77b2QUp6+JrDZuKq5J/zJoCRL32qnm
	4dgFHtpJ9ughsKh16xTvkRnFQrJ1oYCZ2SaXb6fAvMYeoqu/ajELor+BI77b+eoNrAOhw8
	2QA8mixBmSbpbw5mdhQDaTAYcSbrR/4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=muI+YNJG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.117 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0r4YLHSLEA6yPAHaUOH1F4/nO3dCTS72q9FmM9RO5d8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321780; v=1; x=1796926580;
 b=muI+YNJGCUjJaC0Qp85sRHqmWSkQ/ZFpPwpMViXm4NohaUC5N+MAuaY7ujzR6SQDgKx00tTb
 GPsDYRD/4n/VRD1aA5kjaTQ4MuRUrBXC/x7CXWeXIkry69vW60M7wFqa0LwdfGgyPyfvunHhJxJ
 qimOI0JNzbxqT2LKC2XkQpuQ=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 33573f0b631d5d64;
	Thu, 03 Dec 2026 18:16:20 +0000
X-Mizu-Trace-ID: 33573f0b631d5d64
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 26/32] mm, swap: route xswap by the zswap eligibility without flushing
Date: Fri,  4 Dec 2026 02:13:13 +0800
Message-ID: <20261203181319.901844-27-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: wmuceb8j1xcrsdw83jct9153rz1yfk5o
X-Rspam-User:
X-Rspamd-Queue-Id: 175A520018
X-HE-Tag: 1796321785-602729
X-HE-Meta: U2FsdGVkX18v1eW11QgnfLeHFKA6kjw/ZAle/dYpIuAhMkXSJ7q3WMpVe6DHIq5wC+kZuOm9e0oyLoXiyo4nCVGSuE0NFIlE9zyLQKi3QskKVqkmJEmKKqLWfiK7a253YM1rJIwR4Y7UyVPMBVHWeNPopgu9331+B6QCnm4CipiXrOh2OOnKEom4H6QdgPl7fggkUrr2fsNIBBGUbeD6OxTGT1bzjgU9NkcZiQc1BNKZLnBmJrZ7x01iFheRGBQ99znbBUgiAUcyF1K3ubHR5sdieMc+anFR4BR+XiggjwD+DI9JhFAVotxo956A1NaX5PdhhqgehO4I66K2bh2JUzSzVenYM8ijGgciTNZLKmwSlnpa0YTv26L453IyG/xnljBF1481WR+kLMCj9cjaQZQm8aCdoqCA4Jri72fD0aDCkiFxM9y4zyEwdjcPLGFu0KGvtXilOKS0QZtJ6GFNJMs1LxDUidXFDhRTLnbyge7FZbBf9et0LXI6+ugKRnG++wwe8nnx45dMjYmeLZtQojLpbL3C6tQ+WVPnPB/MockOtEwUURb17co9zee4olOWjN3nu5yiHQoHSXrLLS8EFKAAzevAu4RwA8qiXWnOXCtbQDwh2N9q8fEKgM5yvmg3/Lc69vHwGtfoZXMA587Ov7o2GBd2ssyG9I7Nugjyo31iOhTIQhIAUO2uU0vHm4HF/qj+vs+rdnc8dMjbyjj12lZbqxdcova1BQe8d3Ac8r6NMJkk4P1aEmRlFEaYTyEJZp4UtWrDPxij0dJ6BwcFMB7qHHKrPQz7zKKT7d+GPQBFhHQMTkLIQ0U91fGAeef3p0HBID2w6jHGFD006yG9uttEeksnSJcw+E23IAYjZtAsBusUCMt+nB6YP//VyDdZ+kCG2haMlcocJ/MubAmipwNgcHdOz/kTIF/Qhlj3s47YddeYrAUnUN2+SsXF3EJSP/FYaK7Jp5uWnCsxqsG
 Mx1EN4o8
 KUxlbVtg0myyGXg3LVSmR5anyWTgLnHqPyCyQfasR39ObYVRNQhxTQNRPhYJQvYoVaWaZvgGjVFQ2ws9gPuxayISDxiB801XQuLuxttlD0oJeaEngYrrG0m+QjIzit2kad8R81L54sckjzLNWP5sQOojzXP9J0jIJ8YMBnQeyW4DZOR+srtxubVYOMHXtKmTjn3LziTILFcgkPYBTNP4hTE610U38jH16wtTqXtGi2cQ1RFGVUEkhyHKxPWFUBTL04lg82NifIrej9WeNAkwir/TWTZouyFkQeRqCJCRR+9YNGfEVYGr9/DrtzWK1/TOe4K5KDZa08tiCujNosefqTJSrlfPGiam1wRmSwiMfr+WaY4aSG5+aUlsUi5JnJbvifD08l+Q4xTlGccGvrxH9JC9d+gqhw3CUTiRXKHFggxLTagpNdl9O4npBG3yRPkLG6dtx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

The xswap routing check calls obj_cgroup_may_zswap(), which walks the
memcg hierarchy and flushes the stats of every ancestor with a zswap
limit, to read how full it is. The check only picks the device: a page
zswap refuses falls back to a physical backend.

Use mem_cgroup_may_zswap() with may_flush set to false, which the charge
helper split added, and keep the rstat lock out of the swapout path.  A
stale "full" cannot be ignored, though: without a physical backend, the
folio would be routed away from the only xswap device and the allocation
would fail.  Flush and check again when the lockless check says there is
no room.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index c6df87019df0..2bd573b159ee 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2126,10 +2126,22 @@ static int swap_dup_entries_cluster(struct swap_info_struct *si,
 static bool folio_may_zswap(struct folio *folio)
 {
 	struct obj_cgroup *objcg = get_obj_cgroup_from_folio(folio);
-	bool may_zswap = !objcg || obj_cgroup_may_zswap(objcg);
+	struct mem_cgroup *memcg;
+	bool may_zswap = true;
 
-	if (objcg)
+	if (objcg) {
+		memcg = get_mem_cgroup_from_objcg(objcg);
+		/*
+		 * The lockless check reads a stale snapshot. If it says
+		 * full, flush and look again: a false negative would route
+		 * the folio away from the only xswap device and fail the
+		 * allocation.
+		 */
+		may_zswap = mem_cgroup_may_zswap(memcg, false) ||
+			    mem_cgroup_may_zswap(memcg, true);
+		mem_cgroup_put(memcg);
 		obj_cgroup_put(objcg);
+	}
 	return may_zswap;
 }
 
-- 
2.54.0


