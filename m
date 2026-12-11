Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7513607EB1A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZU2QH4J
Received: by kanga.kvack.org (Postfix)
	id B4B176B05D2; Fri, 11 Dec 2026 02:05:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFBF06B05DB; Fri, 11 Dec 2026 02:05:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99C876B05D3; Fri, 11 Dec 2026 02:05:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 50A9A6B05D0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:42 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 71E9A1A0907
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:41 +0000 (UTC)
X-FDA: 85530816882.21.6374357
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 4635340010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZZU2QH4J;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf07.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972739;
	b=35h07atBLoFEZ0wPvqSTGkqb73Fova+4Y/3X08wDKNAAKXhwy5NWTMJjSgqBdsjr7x89vA
	dk+FqGj1hCkNH9btwBKb8AyFgmqCNaw9i0+nh/qaUr21ouqkQsWyBpnRIqBqw1h1SgQ5Bl
	dadcp6JslTNp/WYz3GYS3niSfnPpIgQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972739;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OhxYQ1t87aw22m4bEo1h8zcjPgEbzQ/GjLT18/2u4TQ=;
	b=T2PrSN9KNIpJ5oDEkmDuMzRhgWUne576M92fpb4W+b3Y+zmwfj/2UarpY2cOg6tOGkjOhM
	2J1YDIplsP36ARfWlbMQk2sxgPdydj1xqspL9lPnrWwfIV4Qj6mCaEKu4YMV68oRy5O5gv
	RFzzDb5ST2fQh0TcUjJz4c3uJVC2/Xg=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZZU2QH4J;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf07.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 95AB145A7D;
	Fri, 11 Dec 2026 07:05:38 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972738;
	b=g8i7BpiMx5lUQgWW9SvOA3v7mBW+s6IFGEbOa128WeUB0+khRXldAyZfCkKOxnzHQXK3
	 6Qmd9GBxa3Di8MCgSG7yxPW2D9EVBVLdbNASsUArYnH+HjAGvVImJbJvxsF9Jpmg72ibD
	 0AsBlOlkutw1EHdD2epYHM2KmVJ1oaJ/JzfeI9Ig7j4BLbSn0BINeEvVvyey6BIDbtyCQ
	 vRSeHgoByXP+GkmKZpuZta9i0JWF5nyLwFdDn1BsnjcF4N7kr1OnNvygGLZjw9Pwsj/fG
	 xLThG7jSE3XBH1E0CbYH2kpaeAjGUy7D5ESRcNfph9kEueqHNnt+qVTw0cKIWOhpR2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972738;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OhxYQ1t87aw22m4bEo1h8zcjPgEbzQ/GjLT18/2u4TQ=;
	b=Y7lNGPjhYt7u9F0bJHfEggsp//RiYyNxE6BxeCWA0BWa+B4j1ZLpl/PlCJJeQ0Cmpp88
	 ubrGSVq0xTJLXZLVqC2qfz2u7mAM+4JS4yYRuVZqFyw+oRniqpRnvUDB/BE4HzuD3+Gg3
	 PNbCjKBy5IPO0ZFf/Gx2QzhkEN8hFrfr/zRiHFqUn1ZTkoglsM+KBG6TXc3+j8r3yiIBO
	 B/IGao7sp2q3gXsYeU9TNA/mMz/BaZ3RsSJNd1uHecZz1/Kd9WmSYWOu6LLU0rbOlp+dq
	 HqfWTltFdItHV1ikYxIOpxvjBNYhTnkpU368kCokNSdC1OUrlNytm+3p3V0ex9+gRIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC1971F01559;
	Fri, 11 Dec 2026 07:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972738;
	bh=OhxYQ1t87aw22m4bEo1h8zcjPgEbzQ/GjLT18/2u4TQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZZU2QH4JxWxVEq5kwIcjrPnruAUf7S17pC39uSnopzCJugkZaYXT3S4c0/wbbZ0jl
	 4QY7wLtGlDmFolu/jIVfZjKWrMygdTuwOSuSHVFWoed0/CQSCQZViXnDp8FxbDLYOV
	 TDqiTU/96pCE5t1JLlVIP0rbu4loUhHybkAnADcm5X740CPcxXFA8UAbU4k1bj/Qmi
	 3eR+xAU1IrMhpZgnAFjZhEgPgOtxLkvrgSD2UZwrHQcSg3M/Pa8ArPt5WniaOmiXXB
	 VJjX8LpUeVbru6AL2BA2dbLubTBhNoKT+SqiOFj5NkVdOWVgqtSrpunk+9BtCV8U4G
	 1atDfkj5BkByw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E55D52622;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:05 -0500
Subject: [PATCH v7 19/65] mm: add folio_is_common_memory() and
 page_is_common_memory()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-19-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1535;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=UqYFeE2ENFpzhWCfb9a161yFvjMVYDDfXFr/JL0sZAE=;
 b=wcR3UukrfXQxGrZZE+vdkx7PRdC0hmkFlT8W84UzUp57fl18NdMGjwrPBkGaGNLTgyhPktGJw
 zo/xjsB6jBsCK2TrnXlq5mk4G2CEjSdzE3FGGR392KclY+X8F3NbI5e
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ng31ao9488fps7691ma4m3tocjx8dms5
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4635340010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972739-434694
X-HE-Meta: U2FsdGVkX1+GI9cBLEPwzhvKFvaBFpIXHoSuB3M5ysyVgdsdSJ5dv9mLgaamzHnxXdSNe3VfLYRinpdxHXuM2nOKbQNCGHbXu2Fx0+oyDglgmy0TNNOUSrrksqC+uwQR9A55P4NFgmU9tSfhdX5mR1L8Ff9hUiMHnMfhAHwl93x+9z39+lsQm5m5iDxskRUyOxSmYmLeFPMQLqOVQzb9rasQulGg/gsn6qjPHiRYPnt2N0YmURYOgPoXkcd6qsPtnRPquCPUYq2atA070659SzneMVIY0JYvD97NzEy6EEkgL1fRfrHYqnFh3FCZwFJlQWg/b+Av8RDOHO8EjbZJIyOxujvN3Mf86fNjrPSI/FUJPulYTLvR/1u5f8XtDCaFG9UNxKCvnyloMVmd0+bB0xb43Lv9xGefkUlOMOZqzrKGhSC4mxSJejCj3QwdjrwWmcL5k+1ehrKQs8WkOoA4QKNMhFbcVtVQ/8p6xpupmkRBhDxWwS9JNgn5CyRC1G9ekc2L1Om0bpx1wN3xInMlubsrJxwmX3TfmWembj/TOpXYAtt6LFBiRy9QX79QjfMJYo5SuAqSxm57mG9cjkEGbjzkHvRqtZDlREaE2FC/m6YT5OtKo9xy8Q19q+L1IwMphXkosRgZ24Of81e5GPUX8oJHAcOxJQ3qmDlku5SAc57dTE31CELKCvO7jHnWkH5EImqEIcX2Qj4DmEeUMAEOnYaAIodljJoZ5r+pQAufVenz0b3cVa/gObFHvUgHIiU41oWEPCnQpmeFs87CnV1urAeaksU/xRSVfV8Z1fKLk97orI1HjlZ9ULy7QYPH+G7FvD9ZHU9G5mHSkq0N+zM+FjaPiTskdClU7Hzb9rU66qYEr5qFgE4xf3oQOwra3vmXEt4ux2oVw1lbi3c4dALx+XL+Zdz0DkBUH4E1qJkDrg6qHjdDGTgGNtvVBVW1DSzfcQwphn3RMKFbGYWQR+4
 dP/ZmEwi
 o6Pr4iHkGwHrJn7n8DAV0P5Glb/rmANHOTgEDMLdKSDTBtG1TmbeRCyHt2Hq/dOR1L/7cVb2qknUovCftaYNE8HJKZr2djNtbzzUtpR5+3hB3sT4TrvJFc/jSBZsz6FoYEZXJChQ4g8dL2yxY0YtF2fLI+5bCuZHQr6zQkv5rcBbS8dzCo2fbcBXkn1kZ5D3iYCAgavmCHAJXU4Mly3kLckkot9eTWvvpHHcraoVrH+RpdA5jnlvgY3a41bHbSIxH8TmuyIcs/gddcvO9dy9+wTQRNzYMh47lZVQgrnb5SKP5N5sBH8IppbKoq51xU+i+JZrH9msX1QZlIc8z2pLMCOXsa3rXySXstyRtpOO0mcuXS7DmfN6le4QJj2eCipJv3akXkLMGHQCYRQwj1sdGeJOJfE4hK+cz729C0jHE5EkKd828SHf80x2u+7BR0mkBWzUHQoQ44tTRDjYa44gevbPgWb2TtW0ibWbmiP0q2jViphUxEk7E0wH5ao1u2ekiXWZ8fjQgkL1pwbJcUZwdclVWfhE2ptZdYRsFfCo8uWM5mI8zUOOnQ6DFaw9EJ2pnf7kjlumRgxZzpmYhsmN/k+z5JLuOh+UnOlInzGiwdaw0ouv56SLVXeRrv24h/mgh0TvYFHS1mLkiEkWYEmQ7TIQUMEqHwbmXttaG0OtxWDH1ykf02v6OIekuyUaRaA/1X9wnlmhe/qyt9TzuEDpeYm+6Q+WQManKDU5Ist8NmA18vQTmKJrLUurtpeVrKbMSuIlpQUiv48BtvjRiUz2XY3xVfEgRBeO4GDa2z1MTJm04FXeN1Tq3nsNS47f8hTPx2rSC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

N_MEMORY_COMMON decides where ordinary allocations and node-scoped
services go, but MM services that walk folios reach them through page
tables, physical addresses or LRU lists, whatever node they are on.

Add folio_is_common_memory() and page_is_common_memory() for those
services. ZONE_DEVICE folios are never common memory, so the helpers
can replace the folio_is_zone_device() and page_is_zone_device() checks
those services already make. Following commits convert them.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/internal.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/mm/internal.h b/mm/internal.h
index 1503ae305f75..c584651a1115 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -66,6 +66,21 @@ bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
 void node_set_memory_state(int nid);
 void node_clear_memory_state(int nid);
 
+/*
+ * Common memory is available to generic MM services. ZONE_DEVICE folios do
+ * not qualify even when their NUMA node is common.
+ */
+static inline bool folio_is_common_memory(struct folio *folio)
+{
+	return !folio_is_zone_device(folio) &&
+	       node_state(folio_nid(folio), N_MEMORY_COMMON);
+}
+
+static inline bool page_is_common_memory(struct page *page)
+{
+	return folio_is_common_memory(page_folio(page));
+}
+
 /* mm/vmscan.c */
 unsigned long zone_reclaimable_pages(struct zone *zone);
 unsigned long try_to_free_pages(struct zonelist *zonelist, int order,

-- 
2.56.1



