Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72BA0606A339
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWcBDRTa
Received: by kanga.kvack.org (Postfix)
	id 299BC6B062F; Fri, 11 Dec 2026 02:06:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26F2A6B062D; Fri, 11 Dec 2026 02:06:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C17E6B062D; Fri, 11 Dec 2026 02:06:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D046F6B062D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:17 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5BDC64094A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:17 +0000 (UTC)
X-FDA: 85530818394.01.59D5826
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 32D14100010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:15 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PWcBDRTa;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972775;
	b=39rxFXFhU5Czj9O0BG1sQhjr7kBmJ8VsvYJ2cOlkhN8imLXTb6QzVs72tln+0GZYxEZhNr
	sqYBGxu/fUx2ynHtb59CP9b9/xrlqVlMw6N+Pb6t+kY7c/C1cHo/Si6O2i9K+L9esXXhFb
	Jp8+zGQEYFCMDstBrcYmOki1EEZe82o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972775;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=veXK37Zsd/XtzZzKICzgTN8BNB7CXw5Lms5e1uMm9Hk=;
	b=A9qRcvLriKr5RDXfd2MVV88xmE8HOaYB9RuKbViaDLeLBz+HiFD2vJpzjynY05JVgMw10K
	EZBahIVJixKPAJNo1pX3zEajXL2tbXVEIzx0uinkT+mdZdcLfw+l2031cvn5EK1oTHMHHg
	lSUfSCG7rZAc4EvBbjbS3IYbOpwCIQs=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PWcBDRTa;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65A784582E;
	Fri, 11 Dec 2026 07:06:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972767;
	b=x4NYRmf+albaEn2rUOLlePPhv/SPyh7BZM4U8mOtD1lWDlTQivqvwt5psri1XStuplZT
	 iwgg27LCkUkTImGWhqZSp5C9ujhOL1YgWMsDC8Uua2+Oi3/OE6kJC8j85+mGikSBdg7cg
	 5OcxUuos0UC9EEcctNk53rBOaSHULwBsr2Fbuou4oJXBKnF4UPRRIq906P+5ZDA9jGjj0
	 Q998k7nHcVS7PwN9RT66HfrywCuOKzd2Dq92T3/icAHaCM43Tuy2whWvi3AIK4kuM7m1L
	 TdxfxOn9z6VQv+BJX0IK6OadUQjyvyNjuR0db0XbYmrz3czHv9eI9mVsHBSlRPvh4FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972767;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=veXK37Zsd/XtzZzKICzgTN8BNB7CXw5Lms5e1uMm9Hk=;
	b=diFW3WFChEKIPmajvk0hFX2ATAV+PcpD/Dyi5zN1P/6x4fJSGHFvwnnEaQAdzVc0is0+
	 NUlriWdWLP0+C+yuyR0DYtRp8YZIDFLXCOnc+HDNSiwwn0CeITMdOCRXGfBk2Hqllf1sv
	 1AmMnb7UA2D8Fc3JZEp5l3mqiR+qRbAeMDgVBIuv46TyvxeE9dIFMk/KLExQAjF4hNVf3
	 x4WTUFBM1mESd9pROCcY3Ys+kUc/F+aWOkbNlqWBzBrK0eqmnxkvVk63NiHli7jNv7cIp
	 2tocKyNIfwhXiwf4clr337F7GaGbuGv7KLqGlNTUNgMFAvC6Q8odwIt95OBYNAu7tLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 647EE1F00A17;
	Fri, 11 Dec 2026 07:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972767;
	bh=veXK37Zsd/XtzZzKICzgTN8BNB7CXw5Lms5e1uMm9Hk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PWcBDRTaH7/lrRNplvdNZ6EXckg+zpZYCRcQOaT5z++7cKrarUGhL+xrCT5Qzmk1y
	 xsmTS015JoGmL76kmjJfZ76sERFA+OLhr2J4sMGtYQXx3zQ9ovYaDwe5NsfFQumf5m
	 sE4jJwVtoNLcZOg82JD3mUS3xTpKU47tG3MbSMqhTSZEL8foBaF/SaB/5bNYXbCfNc
	 pyqe9fYd31h5CmwRft6XCcjlye1OOZesysmUhuvbUVKJdxUMA3wC30jzKCjM+lN4Fa
	 r6PaBd0eY6K8exzN/iqstMBMsGzXpb/h0YGRryXu7Bdo+scz+Xv326L8Oox0mXvhsB
	 W795U+rQyn6Zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5111A52681;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:30 -0500
Subject: [PATCH v7 44/65] mm/page_alloc: add an alloc_flags-aware folio
 allocator
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-private-numa-nodes-v7-44-1be29f58c80f@gourry.net>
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
 linux-kselftest@vger.kernel.org, 
 Brendan Jackman <brendan.jackman@google.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2353;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=BaCTAMqzNZpBActCglRN9bRwKA+E6RTKET2NkMMYyYE=;
 b=0VaHmVaQDZfIsF0A8ikGQA2eAo2t4+1QwUeGrmHvPxqEAryiJB28JEa0pW4yWWJWVQELDgmPg
 F4ZBCOh5YecAtzYo3ebQrXOlCEhFpireKf2p0364zh73704lWMRL7AY
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
X-Rspam-User:
X-Rspamd-Queue-Id: 32D14100010
X-Rspamd-Server: rspam03
X-Stat-Signature: jw75s1asfyu3nfdskq5bx7xfk59f3o9b
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972775-978874
X-HE-Meta: U2FsdGVkX1+jDlVccFX1/DSPgWXMwovK2yLaQ2HLc1Jbm4RVcCoJelawO0pMdDjH53mv7/fmTJVdOpMXTYdsgt3hyA1ZWfXO/0qqE/gRZopG5PM7GJh9I7qe5hE1J0QKQs8cCXmvldyETJMzn/rK9n/dwcn7JXS/YH82GrIHDqp4IIYYGF7k89G1z3oZ4Qlw+tEEIxMDwxsBQ5cCUizU4LiiLE4QpEBqv4ZP5VNa1kfSQBa9FSRXHwEDzlkhIROU2LGHByR/eQ3jLqZbSaQymRyhsG2aXeOIAGwk1zEqcqZdJPDV1gcP8jjhN22iPg8LZt0l8rYXuFKO62xJDQk6q6faOkcBY+HzInl8lie6/lc/4dJFmbVmFGU8W7DrEPsP13ZubfDXoaaQziDRA8mZ7KhEioErltZ8KMEbAtTiQa322RN2C07ZJ05NngxSXUKuLEp+yZCAQK2g/iuuE5W7yr56IvVtVSXU8bu5Ei7jGZANuY5fP9qCfdf7XxDprM1eQ2zq9H2hMnLyk67p5EPOMTzQLR3FuOtye6K4+5DUj4HCTY8QxmuZPGmpRXeCf5YQZfRNvDB/TvAD7fAom+mCeht+Qx4w9lyaJ13llGLwWECwiCqRInF09hjmV2m97PjKQDwqrPKVxygmfU4rb02H1TRA4qvYnl56gPVmKnJcFkbMZaMkFA3iNLxAhzj6rX5gtuxlQd0zZSlHd/RQ0uz0Tts8w87QPOGsTaQgkhitW/kVQimeLRCO9+A8P8PZqJ8orPG05fQxxPCM8ADB11WeqORO9VDWxyPio58vUSfVsPBEVrrJd51dFNeznaSAbSlbYTpmV9sacdMhnB+0NBYheXKPnt5Qow3MOCaS+qqnZgBAYkyMOjRSThRbrE8Q+L8aDf+Gy4Rw6VcaVBKTwI09qk1lmjSugZggkANU6ldjIwn6Cs9S47ikiYcEESuVXJMjhw4TPfhcyfRXwO0aq0w
 9ejV//Lw
 0JeBOticZNvvpe4qFdxzbQYIQIkojS3GHvMO4FMSn9/g0QJuaScdIrjYRnTxrzGz36UEnJALQV7NwWQbh1AgbQ6EswW9JeC++b/LguSegGxCyGQcxi7iHYl2DnCg/vEd83pCTC0hImBTuwHBP1luLWIBFKE/IfZeptkCJVfaDyQ5sBDTHmMl3k4Z8DxeK0gDyT25sPr5SH1BPONeO/af8zpKogO+qfjr1H/LHjV87UX073MuUUs5QrlaskWgBe9QyX8z3J0/lsVLAnT3p3BqK3+8qCC3amDgwvgdeRBs+VEVaW5p1hZtxmLKcl+VCKb9JEks8a9XT9zL342bvHpbCFFLWCPz0SRslvjXa6c6miuiAnXSTIx5z0TbtNceB/cfBMeWbwjqDSlSkvvW/8aFW1tpdVHHSvHDqv0GloQh0pYVKc+S80zSIoGyaIuUIYkyw4EveR+6UBdBMkq28W/6whF/hPAyx0rILOEZMqiDuTpHQzMJkL8II+K6KWG2y+7Ych1bb+8Jaa9FKZ9pzNbamTGXcMfK6R+H8t2RqBXKitIqDeR0MquJuHpIlEiKnXIIs+cXDiQMoPK0NLKyIKToZj65av/a6lPSyp0jD8tz667Sg9ghXD7BO2DJQMjB+aXDlRt+l6RjBMgIGj6JK+8xBSsTUUGnaatmxQznF74F0jtDY4KgDXIqz6DIqQnZcWURmzu8y2qqXqJqy5/aSHU79HBNuHCOJypQ68TcUheuW3oJVsBiqdnGDLGDv8UXcOBm66i/3lwU1AGM9XpG/gSGT31skKkHbOt0X3mtWLRoI7IZbRIDmsZ920F8d3aS+hSH3nPshawHsAXTPcRVZleZr8xAI7g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brendan Jackman <brendan.jackman@google.com>

The low-level page allocator accepts explicit allocator behavior flags,
but the folio helper hard-codes ALLOC_DEFAULT.

Add an MM-internal folio allocator that accepts alloc_flags. Keep the
exported __folio_alloc_noprof() interface as an ALLOC_DEFAULT wrapper.

No functional change intended.

Signed-off-by: Brendan Jackman <brendan.jackman@google.com>
Signed-off-by: Gregory Price <gourry@gourry.net>
---
 mm/page_alloc.c | 14 +++++++++++---
 mm/page_alloc.h |  6 ++++++
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 927059cdcffc..7d8ece0132ed 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5642,13 +5642,21 @@ struct page *alloc_pages_node_noprof(int nid, gfp_t gfp_mask, unsigned int order
 }
 EXPORT_SYMBOL(alloc_pages_node_noprof);
 
-struct folio *__folio_alloc_noprof(gfp_t gfp, unsigned int order, int preferred_nid,
-		nodemask_t *nodemask)
+struct folio *__folio_alloc_flags_noprof(gfp_t gfp, unsigned int order,
+		int preferred_nid, nodemask_t *nodemask,
+		unsigned int alloc_flags)
 {
 	struct page *page = __alloc_pages_noprof(gfp | __GFP_COMP, order,
-					preferred_nid, nodemask, ALLOC_DEFAULT);
+					preferred_nid, nodemask, alloc_flags);
 	return page_rmappable_folio(page);
 }
+
+struct folio *__folio_alloc_noprof(gfp_t gfp, unsigned int order,
+		int preferred_nid, nodemask_t *nodemask)
+{
+	return __folio_alloc_flags_noprof(gfp, order, preferred_nid, nodemask,
+					 ALLOC_DEFAULT);
+}
 EXPORT_SYMBOL(__folio_alloc_noprof);
 
 /*
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 3dd73ce641b5..dd031f5f4b41 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -279,6 +279,12 @@ struct page *__alloc_pages_noprof(gfp_t gfp, unsigned int order, int preferred_n
 		nodemask_t *nodemask, unsigned int alloc_flags);
 #define __alloc_pages(...)			alloc_hooks(__alloc_pages_noprof(__VA_ARGS__))
 
+struct folio *__folio_alloc_flags_noprof(gfp_t gfp, unsigned int order,
+		int preferred_nid, nodemask_t *nodemask,
+		unsigned int alloc_flags);
+#define __folio_alloc_flags(...) \
+	alloc_hooks(__folio_alloc_flags_noprof(__VA_ARGS__))
+
 extern void zone_pcp_reset(struct zone *zone);
 extern void zone_pcp_disable(struct zone *zone);
 extern void zone_pcp_enable(struct zone *zone);

-- 
2.56.1



