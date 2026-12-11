Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D3AE606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUQJYJtK
Received: by kanga.kvack.org (Postfix)
	id 6DF716B0629; Fri, 11 Dec 2026 02:06:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 669BA6B062B; Fri, 11 Dec 2026 02:06:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 509896B062C; Fri, 11 Dec 2026 02:06:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 236CD6B0629
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:16 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9C0C2804DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:15 +0000 (UTC)
X-FDA: 85530818310.08.CDED16B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 781A940010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:13 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OUQJYJtK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972773;
	b=V1Dg95k4Y8kOb5eFN6pz0V09TGVRoI8kE9wnUW4y1J6/VYViwSwndgrkzFZpv3cDuzzyKu
	LBBOpIc08dKde9nk46wUwF5fZCuZYi2YQ2h926Gq5gR9CyJa4GT2UDjna9OvsTFT8ewl8h
	rcDfaPl0SWnILZ81/ev3p4TtXXETgJI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972773;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CElV7XVzI/7zDQy/N3DzSdsY7rmrOuWIvEFfEPhNgLg=;
	b=cDiaxKGnjGMPYWQAoo9vBbrjLZTshXLXSGTEB/488aTXITkd+wJXLQLuBYhgb/i6rsq+ox
	SddhMjMjtZzsDc6MHkmjhvPW99Wbj8p8o54fMv/JYwWeLZbRlkG3yWOitsMaFDjc5WI9oC
	cV8hfoghm02tA5jcI9fTXy9cEo7wZgg=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OUQJYJtK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 400384572D;
	Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972766;
	b=kdjWkaeMsFqOZq+myhWcenaah6cxMoeoxKYswqE6WwWHK9rtsnk1xvrzdXvPFeCG8YYg
	 S3IxAQ3CfFX4WJunagJeBn5x/SkPuF8vLFK4bpVcDjFQPRhmkfs9n0E97LfRFwbz3+f4Y
	 WhMBeSNKBTuWfc2fLiL4yX30koShjIfUWleaPadE5NPmB7HVVhJ3QPr2B90GmY8l/7qbX
	 4bS/jgt8BFVT1vxefR4EdnaFsS2YB7N0CGZCqlqI2LtXVUOXUSKNSAI3ERpaO+Fty3VS/
	 obsEm2q6+zX1DNqgCmhw4WwaFWJyc9HdOsOhGw16fpiThFU5mmZfvqJXiZtTUNRA/Cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972766;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CElV7XVzI/7zDQy/N3DzSdsY7rmrOuWIvEFfEPhNgLg=;
	b=2KWoWnFgUp7+21lpgnYbpZEYskhUkbd5r8wVwfFnRzfxahXvH70VfcYFOJL/RicQdz4P
	 a2dCmba+TuModVCu+A6nSYobn10LRS3XSVlv43HODuDzGm9q49NAqQhwe7q2h1FoNScie
	 LuYTIdJYN/DqdO5qwPItE+gCBLUQK6hoNgXRDBvT2yTfsGpWDUYqE2V0PYnZ55fML+s6E
	 QkRdRO7PCGmaMDgomE+vbvzsyDyvxw/UqAC8giaXWZQgXK3FDegKbZR29arrkoW7x3oZS
	 zfjhAcXzNuWtlNJU9RYbOmConK4l2w4DcC+8ZvY64Fz+AbRyz7dNkPAB+30TmPew5Rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 537E41F00A10;
	Fri, 11 Dec 2026 07:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972766;
	bh=CElV7XVzI/7zDQy/N3DzSdsY7rmrOuWIvEFfEPhNgLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OUQJYJtKHZhWiuPZojGK5e+b5aNhWt0Bye1vXjD4a3wR3Y7RfCYe1diNLmj8/r7KW
	 cdCPXwAfrdRrWWK/jiZFrqLX+njxx4/4pmsfnBZqfqiLytFazPdaZcd+SOnKSvU96B
	 4IIbWKC0eBQEKRHtQvMj1kGHgdvSkJIWOqz7EFPmQJsKleyKnrSlcJ0KBtpAOzuJ03
	 /LZF8Qp+NWFR2U5skOx4WsTSvbtRvwo33mD9YgrxYDg3U8AgX/EuPOlpJidhYE/Mge
	 JxJH7S5xVooUF1SQHwCaIUx4Gp+0Bzz/xPGJR5Yca1Bc5hvvtXDt+HFy3deO60lgjf
	 P6DyY5GiKcQzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D299A52666;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:23 -0500
Subject: [PATCH v7 37/65] mm: refuse explicit reclaim and compaction of
 private nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-37-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1212;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=X2fun+krscd47dxfcMC/zPK8hNowxiLyCSK/YIN+w2I=;
 b=RN4FUZvhHM3QAo5iNB6APCjhB6rSu5mqkk+wF04CTrsUVyXrENbnP81wJeb+9/LkEPpMhb226
 xAp8Hqy//I2DBwfg2zVaRhg2EczI/b5qdHJcBRjjpUnx5loyv2YgrpF
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: nswpet1m95ywb7ieb81zj3przxa6eo5j
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 781A940010
X-HE-Tag: 1796972773-150025
X-HE-Meta: U2FsdGVkX1+T9sISPC/2BJquCX24q5ih8WxYP6Av+3QuBJL4Q8l25BUUI4Vpctn7pas5aDty6WYmS6ghbofarSYYaLdoJ8i6ATXqGgVMVHxIuZG8a97Y11vA5vZLODO2GtSz9vxylMbXluUFzSTD+azmgtjScuTz7Hnz/+cfI8sbdOnxBxrCYoBaImG31Bg+Lt+5CfI7v7eMkW9VeKoqHH9CQiibB1WB9QoYXrERa8Z9J81iK5Y+yQc5C6m7pYLyj4lJTriK78F5h7mX2jaOSIiOT3vsbM8fvFdkmLoyJ1FtlDJ2BGseek/bfwobX2TyN4lLd1TuaTbJkBOQiLss2NNu1skEj0KjWyC70OpPKFsrpuySP1jIe2UCYf1aFh1ZPa0tAJKPdBK6uo7tqOqYySbzsqe7zjGXJPmFDnXWq+vlEhAURtdgtG/+/4c8CcbvBSHyP4lVAk/C38JkYa4KOpjtrZyvfl72DftBzqs0aYIWARie3IgOiyJaZTAr8AUQzrg7V8XTp0JJL+ASKxHn/nCIQ+ITokPjpK0iB8BTil34AEV4VsynqdIdrowRxPc9Zu81QDg55GH1k0tKUC1HL/YFerB1QiPf4EI+tBzEKtwRmiD2/ZqNCw/sDAu0cB28bfZqyLtTDRtnFv3MznKVT6+AIZKkp66mGAf3rnSZeuipe4Eyxxtw1F/ZnU5XRoh3mMeW9EVGs1nDUa6zuEsIadSygNoCyDCELziQZWHfYGGlnV/OnvzRsn3eiw8sBubHkSn5bq5+mUzsJfX8MnVbN41zHlTsJro+LjhhH6tB46R08sAKUY8AIPxKRf9g6VJ5gMcyKSebZGa44zwL766ycmsEc1nBCqPv7aXYUu8E6Vkl7xyLNjfmBjhtQw0tQmK90XmvvWP23fyKBQtl57b5KaKzk6NUXSM+ToGL98LIY5b3NtvJpfkJ2Yn+R+rjnBZRY77Dr8GBHHKzC0/d0L3
 iOcbzHOv
 Sj3Bb94gRibubBgCKMxY7t4wIv7VTOlw6VTqBTk4QTh20SNEp28ZS0iZWoe9tg8awsr0qwGap5sr9c9CwdTlz8oDAD3rZrjudK/ebnKGBjNIVC6IgSvCmOOPqNfN3B9JAh8sivkh2OUh3Bn88MIZlc6Ek43aFwyU/xBSOSMTPhljBq++O+vXS0mjiRQTI1TzS3QHropuiUzQxQbCbZYnK62hd2w/kkRTk7nWVhv+RXPr1MFM9u/FGcvxXYpLlkjb1gZghGnOOo3/8W1YrLGmzdNc9QmGcerkn2jKPYYxYkWXJy/Ur0eiYBf0X2g9DVkDyW2+r0sJlczmqYBeYE3q3hKen8PgU9XufUvF8ZFKSlC+9KCDSs8+2yj07wApP1aSBSMsoLHrNR0fdCm8xD1uaosd8g0Hg2QWZCe5WMIue5el+x898JAl1j9IoXRznQd2Eqz/6SXuRYNjYteRKLC4hyL5j4qP41I0zTmqtTgjasNVith/4B/3/hR/micuwd+RB9GdYeASH9HcxnAQEwtOz+Bd1+S0RtR7dfbZSolzxuc5Pb5E453XnazKRK+TA2NidomqkW9jJ1zEozRt583NUraLP/DbqEYGco0JBb4CHqbIPabDQ4hWfWfVKCYj0z7arOnxmsEbo7zUsP8Ap6WGa3pRh6S1mPpJGOJaiUjORlG7XtU1K1sXDiznmWO33vG4b8kiZFI/35iOzux1eqP+ZC9X66zt6niwayX72iTq0Q8u05ztJs5H4tvW8GaUEJyyhidEjqJpUvcHX/MY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

kswapd and kcompactd do not run on private nodes, but nodeN/reclaim and
nodeN/compact name a node directly. Reject them for a private node with
-EOPNOTSUPP.

Memoryless nodes keep accepting the requests.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/compaction.c | 3 +++
 mm/vmscan.c     | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/mm/compaction.c b/mm/compaction.c
index 99c58dc9e307..d59e9aa831ee 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -3028,6 +3028,9 @@ static ssize_t compact_store(struct device *dev,
 	int nid = dev->id;
 
 	if (nid >= 0 && nid < nr_node_ids && node_online(nid)) {
+		if (node_state(nid, N_MEMORY_PRIVATE))
+			return -EOPNOTSUPP;
+
 		/* Flush pending updates to the LRU lists */
 		lru_add_drain_all();
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index f39a465b4cca..16e09b04e34f 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -8638,6 +8638,9 @@ static ssize_t reclaim_store(struct device *dev,
 {
 	int ret, nid = dev->id;
 
+	if (node_state(nid, N_MEMORY_PRIVATE))
+		return -EOPNOTSUPP;
+
 	ret = user_proactive_reclaim((char *)buf, NULL, NODE_DATA(nid));
 	return ret ? ret : count;
 }

-- 
2.56.1



