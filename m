Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BEAF606A339
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iszaaf7V
Received: by kanga.kvack.org (Postfix)
	id B9AAE6B062B; Fri, 11 Dec 2026 02:06:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD6326B062D; Fri, 11 Dec 2026 02:06:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 928BB6B062E; Fri, 11 Dec 2026 02:06:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 555E96B062B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:17 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C1815804DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:16 +0000 (UTC)
X-FDA: 85530818352.11.F4E94C6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id ADF9A180016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:14 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iszaaf7V;
	spf=pass (imf16.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972774;
	b=T4JCXwBAQmab+C810O0mH+mAYCOG+GvH2ZoecTs39qXppoJk8g8/8yurjc9UnyfMSvdoNm
	DR1+2ZAmAK+kl5YKCojR37tBoNRxNMYgKxTxxzelcpc9d0i7MUTjO6IkiqACRvxz1lIfBn
	WX+ELRY5NWuWtg/wh/rcujmAzZIx8Q4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972774;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T7ubgBEVggdReNDkQmL8kyW+ykhbqzfRElxNb0RTVLo=;
	b=HzAPRI7R76NAB30xkXarB8Jf3XXPpulUxHNPHrZ+mm8zy4l8GPAcGSCTiaMOOjduSDN3pb
	dvem0W6bBlmowKkYOPawWaNd5+CO+fJhDB5YKWNnPGjtGpMWk7Zlub9AX3ahbcj+HjZc6d
	9Ybxmqf9lUODOzQ1uVHGdNkwQ2MZJL4=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iszaaf7V;
	spf=pass (imf16.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF00345CAC;
	Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972766;
	b=PZxbKEd6sr9b19qQ46RB9FJxPdTsBaTRUXdEvPpMdrLvvsoOoOTMI3uVwfUJae/jLfS9
	 WMGjDsoP3RlPgldstBpUOQPHGC9J15wrIiYDgzQUl3aoxRFM2SbEK4kdyx092rijgycnM
	 Jc9DTfSOVUkvGQmsLlsEwLcsPW77oTOYgUmKiovUiqWorHU/q8dLeeCEZcq70IjgQbaig
	 z/zE/TbgW2aws3BXsa4Axxn/BQIuLyhr5S3Fyw082XS2Y1Dz7jE1t7l54FHwmfa3nKDqA
	 0KlQE6ImOev322TOEIsV3nKAEzqfk3UVt0pZEIwB8+NxnNP/fN114KhGyjbQds3+bOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972766;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T7ubgBEVggdReNDkQmL8kyW+ykhbqzfRElxNb0RTVLo=;
	b=V8QIHMsj4j1by9iG5ISam6QH04EGrJQr+/V07JLUxs+zhgd4qVB5U6hdLTg2m6Yy9xCa
	 EW1KB7qr9VZ6Qy56Tv3Kv5yj2gp0xLqwj9HOxb/50T0oDLQ2dbu48i1NbHJJudBIiGre3
	 H5AHAeu+lAgdO7XmGrxgZajkQmLNv/Ic60z6otgTj63A2mMlpmCnulAc6gaoV8Yeb42aQ
	 W2IyIEYhohLzbOiSvfXsm+lbKFFjs1ofjWOhzr4v9962CPIsqW9hmVK7Bmp4LLOJFrcZw
	 5E5Eb0zBK/QasaS/SxdqDeZJO5BkNM+nzw0TQTBs+su4ZomvTiPQ6XSTC9mgfSptyFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BE041F0093B;
	Fri, 11 Dec 2026 07:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972766;
	bh=T7ubgBEVggdReNDkQmL8kyW+ykhbqzfRElxNb0RTVLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iszaaf7V3p3EpHYBiOuDtVCilodXzMi8LCdVzxFIMgTPy5FuZ3YqbR5q/QvLfSoJK
	 HLqK7aVnqxXgLbwG8mZRfcY24e+elUClbpfZfNbIzcLNB7sgVxyNmrfYz0RosJuxID
	 dlGdDJkyM3dMpmAKOVDpt9aTrJArDF8gf7NJN26TD0ZpWLpOUFYcZbTbST22fYrURd
	 UzcrwCDMWoS//saV+DeJ+/72WNel/T6BU47za/rVaTByQ12HWTj6mDYd74rCZ02Ru3
	 6CD6PBERRkrCgWB+NGfEE3dWO7mu9axuAS+MKL9eB42U1cQwsX5TbX0aZb4OLw2LdW
	 c/0rLOqOJUM0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 471CC5266E;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:25 -0500
Subject: [PATCH v7 39/65] mm/page_alloc: refuse contiguous allocation from
 private memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-39-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1528;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=BXMoa5frRXE+1laBJAmKhA+OCZ46ObGBADfm5IePftQ=;
 b=MqVHDhNRS9FsAzpkxCb+ziWEjwWfFErzOIQ2hc6u+a4mJwd47HLUAFDFSGJV/CTCu6lWrnAw/
 zTJ++ixbcnwA2X0d1j8e8mlEazpJTVgZmuPKiFcdbI1ONPoph2uzxXI
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: ADF9A180016
X-Stat-Signature: r65oa7rh8brjb1a7teu5wokzkshh5ha5
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972774-271038
X-HE-Meta: U2FsdGVkX18zlbecU9dHMxPzTCqCU46NAPWZ/N9yIJPx/j0IHAsaXereFTeRK6K+xL142jK7hr2SAnRRvLNdP5dMi9nL4J+l42CC2z+Tc6ruwtiwB8Usiu9QtRlwqyfLLoI5rpHjEETGMKUQxf4t2o8bfdohjt+Yn4SmHtDjvvHW+mccR6hApROiquZT9s0TEoiwS1B1+9zIEHIyl2mKSMrE4ZftdKE+B6XWwKc/PzErZ2zFxi2CwYhuHtMMr7bM3d8DAdxSe2xuQ3qGjRQnpOtTG5mAHKDQlYGNn7pjavtXXvZpwG4q88wj4t5QoF7LSW47/KbZbGOG/M7Pkl5Ct2e7n4rsUxeWA7rwt45D02l9poSxTchSC+lCJ+K4ZHCGt5h7V8P4fGFhcjNrWsO7IsFd+eU8ltPa9Kae+kyYK/rEWFKVJYTxT5T3x7aiCllRm2PkRI+2hEvLZfF7obsn9XGoO4vn7opE0slOQdxfTPHx140GRvxr9HrbG/x690k80zd4Ft0cnINkXRZhmXuCt6cRDJCRSw9XbPq0SEQv83JbVCaHu/0gebfYnyTd0l0X4orzmAG4hTyLkxSyy+aFqU5P942xHVOkBBPCxiMAW5i7lSJMcELz7vcXZQkOqWybnXVDQgMkxnhFZJRvaY8mj0zyneN/MHUzAY17yOevvTXb/tIZhi0hIl4hMVnJFOSiUw92U6YBXWinn0AIGKM2V3SS9NXVXsBCe2gYUc5hb1dOjwAW9tI3fPzRGMpT/tDtcfcypZ4qztxpX7Bf50akUhdVcMjf6+dG7KhFhOFWkVuCnjhmRVaufb2gf3QHo+zc8oCPGQsZiFxcAm53XNtKyPwtTbaNF/g/GwK41O3gcIMLoHk7lyIkGfHpZ8P6bfV1WGswY5/3A6h2CQdzgzIIPD5Bn69gGxrZZqrxikBvxh/D5LF+xp3bomqOBqtoQLDyp3ZiIUUAwWiB8pffaZb
 SVpTONxH
 zQMdIXF/b4DU89lIUp7P8wsXwLa9ZRzsmCzeFdiYmEghe4fkG1fUsxvzHlkaEykcPaSFJsa96gQSHWFe4XNvA30vCVmnG9V8ZipM+Gld4PbCuVI59l8kiGdiD88gj03Rel3BM2Kzks/agKHRG8Bi838s8gLy/dIEoTb7hTKFz73OoQ9d4auz/gvRx/zQVMFEjW/fgQtGTsswmOKpTWIfgF3dNfEkbPeseo7vclyM7WEOufpmhDOvfl57CQ7AC5lPo0o56up6X7/boyaQfYvkOLJ8fpG92Mam2EerR32Sw1JyLoUvdtTAIaKb15RfKykbN3T5XLhu1cskquJjjT6wcAQO8Ow/VNLTr6F000bk0xG+zDZeI4NbAc+y1aS4+uXWScsph9H7I+qoZdXKbK61P+67DFNPh4yxelRfM5MQP8rOn76UAfKBabvL2/8yO66HwL/t+WHSjZoaMHeFIIPOzkoiHJSX5DvWSLvrh+vSV7Bpe+xf/dyLGhFmk6QCMc+NOq9zKnKKYgPufYzgX8nWG9Fb2SSwEO6rkM+FkWAEXcLJw37iyz5PfLe/oco/MyKxijQlkwXJXXxijskvSMyDFE2nPN822WM03tfm9na5dVwKJhZB/rj/zNjq7CIcPJ8iHY5+yNJluxSN8z+O2pc7J+DW6BlP/6XP8CCWHkMp+JzmH5rRKwsHM1w8wwbRBVsXGc1jVX/PCkYMGwacjNVvVvOiJmBriFfJ4cEUwgN50N447XiGE5y+0R0K0TUhtd+ICYiRh6zKgSnVC6qkOPZgNXd9oStk8AvRs1K1AdYDeceIkMLT81L5xmUKbv7guhpLshIt8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Exact-PFN contiguous allocation bypasses the zonelists and can invoke
compaction and reclaim.

Reject a range on a private node with -EPERM before isolating any pages,
and document the error.

If a user of private ranges shows up, alloc_contig_range() can grow an
ACR flag or an exported api for private allocations.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index b7ab5bb7591d..c6dea4756ac6 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7379,7 +7379,8 @@ static void __free_contig_frozen_range(unsigned long pfn, unsigned long nr_pages
  * free_frozen_pages() also could be used to free compound frozen pages
  * directly.
  *
- * Return: zero on success or negative error code.
+ * Return: zero on success or negative error code
+ *         -EPERM if the range is on a private memory node.
  */
 int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
 		acr_flags_t alloc_flags, gfp_t gfp_mask)
@@ -7410,6 +7411,9 @@ int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
 	if (WARN_ON_ONCE((gfp_mask & __GFP_COMP) && order > MAX_FOLIO_ORDER))
 		return -EINVAL;
 
+	if (node_state(zone_to_nid(cc.zone), N_MEMORY_PRIVATE))
+		return -EPERM;
+
 	gfp_mask = current_gfp_context(gfp_mask);
 	if (__alloc_contig_verify_gfp_mask(gfp_mask, (gfp_t *)&cc.gfp_mask))
 		return -EINVAL;

-- 
2.56.1



