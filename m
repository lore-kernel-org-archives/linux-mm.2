Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D88C606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=js9081UP
Received: by kanga.kvack.org (Postfix)
	id 2303E6B05DB; Wed, 30 Dec 2026 14:47:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E1366B05DC; Wed, 30 Dec 2026 14:47:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A9AD6B05DD; Wed, 30 Dec 2026 14:47:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DA5D16B05DB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:06 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5C444C0CC8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:06 +0000 (UTC)
X-FDA: 85601682852.07.4B6238E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id ABDD840006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:04 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=js9081UP;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660024;
	b=c8RJEA07z52O+FAdB9WbUhxthds0z8rVVW/WQdiV3wrMAzwZSbhBiWv6WIVUToTUkG1XOp
	D19KFOJ+t1w2vmgs8Bwa78uK9GEX58/O0h3jS2wQRK6CDpLODFvulQBvBTU6xmyiIvj81t
	mZELEmA0p2lMyIl4UZlIOtZ6Pue5fCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660024;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/tmxK2b0IlXCXIa8AoxMiQ68IHx1cAAmGnTtbmTbZHY=;
	b=obP/xzn+MA5iGD3HMjz58/p4tnnEoPW76vGf4SQ3qVgPi6623XSsPmnxo/NQpmdCLwctek
	WB1+3Zqo7+iHVU8Al8sHvG4rKcgy32bCxh3Nh/o/Lssnnee4rU+03nr/6BEabqwERIFBNF
	v2lrHN/5iue7XdelhuD+PPXCbkRFcDQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=js9081UP;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4B16660546;
	Wed, 30 Dec 2026 19:47:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418E71F000DA;
	Wed, 30 Dec 2026 19:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660024;
	bh=/tmxK2b0IlXCXIa8AoxMiQ68IHx1cAAmGnTtbmTbZHY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=js9081UPmCNSNEbf44osn2cWVUCXXQi17VuhQzDb5PNH41fpqhAU9FQI4A2Xt8V3g
	 M20CIu/Q79/Z4egkcloowqHZpDX1gVm9rgu1odxjn7HIiUEJ8d15wfdlVFs9aJKN1S
	 c1WBYvrwBvo3Ul1+FFw3t+ktHkKFlZuYpAGXdlt9ALt16mGjtB4Il0dvdNmciBroul
	 /FCvzMUFQYa3tn7b028eBowxJMNkLoztV8SLx5UePVt0yp4/MP7MC/Nd4bZYxE2oIr
	 MPPMFLW71QwzZP4P4AskgyEH/+KnbI75RH+rNfRxQ99sNt12itJ6QTNLFBGYs3D8ly
	 QEHnG0lrqfKvQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:40 +0200
Subject: [PATCH 26/39] mm/memory_hotplug: don't export try_offline_node()
 to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-26-2b0dde337b57@kernel.org>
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ABDD840006
X-Rspam-User:
X-Stat-Signature: qcmgsr54n7jaad13w784x1j7tn9fq41i
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660024-697387
X-HE-Meta: U2FsdGVkX19zcLiPyIeNHOoocEKn/Hxp4umDw4qThq6jY4lzhGvFJCiZEk9rB/NJ/FbrANMFgWCq90Wo+31Ljj+80HfWlG6nwofvzNkBuXgymAiASYA7gD85TRZg1YgHqwuLBoPStnQreHWq+CSGULxC3/bvit2Xk9WaDjkEBLt8gqWYy2d6drFg8ImmTMmHnA28r7vxWKV3ZrR1AY1Y160NImyyH+0gqYN/t4Js/eQKp/pmpL2Bjus9Qlwd67z0TjlcGIfF8kFVLP8TOymM0c0hwFqGBsTqzd+pE9ohQnt748BbJASxRXjBVGdjn6TKeah2pRJaek3xFHZH973IYykY2a5zTiV+0zLfdGZ2IOeWQnVCKarassF4S5MYuipRo/1LTSNTa14NUguptaNo4bCHSF+OSsis6LFmUFPLyyQOMg6zFR6uOPaKQ5E/o29os14ySMSN53PrwuTGuikdqivN+1a1mvAlDgJU3mLhGY8wPIIf7Ccuo2M/9KPuMuyjifDZJjSzMDlKFir7ePWWWHQ7tbHsMZ+k22TUcRxLvcUpeepM4W9WXiJs21aQfGVLfBVZZmQeQDv2HaIatvPBofwjOwVmTfC9ltRR3mbsNprJ5GoPFSJmCeyGAvkNczqj8+BEgcavMjoll9rtnNWXxPO8p51w6NUbKW4wJ+o+rzWaa8df4hBB/HonTLG2KjAdYBjpIIKNv7Cv0SBnvNrVSeE8kCkXbGaBzxcq5z0CQZH82PhKGSz0pwCJW8CUED1iTOcO9khCT0aXFtQBlUMNZikCsvfkprQXgP7+xEJOfrsJ2N+TSulFCLqKSGAaLtSV/3X9CugL3BDVR3yYnLIUyOcRmdZBThyUAfYMgrbKEC61duGIrhf8e+XS/NbvYNcH+decrSqLjtLVG20z+uFV7zOczXuXc2vULU1Qbz6H2sLRfyadLY3IpP8F63906AXxDl76s4BtGwA84YvuO5Z
 3Bk34lok
 Y2bLtlxD/QsJVcx1W28WFQuQID3YQWXdmWZ4xYd8wXla6X81yNMQiIuefUImykjVny5iLgXT7THg5Cx5FwPO0clLL1Au3fDIsZQ2tpUXiq/DRygSB231MkGQ+wwaKuD4yl0WpzSAG71Pff89egDbP9Fh8ukCQTMwNpre1qq5sMpXcfPb+ENcA5U8b7no0VGmXep60Lm48JY3mbmOBLo25nNpWZpcqR6v+k2YIPeN3fTWRbmyU76NGoicsWKj3s8DBNlXiMnbo8zRExg5WmYxUIsdvk2snvRWX+9sGaa6cyOFOcnjw5oLsXL5mDZk5bavTT7Oz1Z3c8SChwqvBsZn+orL76WzeNvWKRWezQlmrmfyhGtbxr1mgWXaGTmN+ri1USqPN9con37nbeHbTkChT0OmVUrsSrQ5ZpN0V7owhTcyiELWfO2gJhd/NpFe8tqF64WeQHgUTC0aUu1uGvCpSMtfzSsF3LbEO4DgAXvoAALQzd9ds+cWU/gk/0PsHKbPZBCzY0gPdBPMk+kA1rAhv2uwpAYk0pX0ZYKWA7vUtPhVqpakbizTLTr1NocnQbC13QId6h/1jQg1JvghLYl25CnpckQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ACPI processor driver was the last modular user of try_offline_node().
The call moved to the built-in ACPI core in commit ac212b6980d8d ("ACPI /
processor: Use common hotplug infrastructure").

Remove EXPORT_SYMBOL(try_offline_node).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/memory_hotplug.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index eee55e6ef52ef..08c527be66697 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2256,7 +2256,6 @@ void try_offline_node(int nid)
 	node_set_offline(nid);
 	unregister_node(nid);
 }
-EXPORT_SYMBOL(try_offline_node);
 
 static int memory_blocks_have_altmaps(u64 start, u64 size)
 {

-- 
2.53.0


