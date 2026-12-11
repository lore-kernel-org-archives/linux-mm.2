Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC5746071291
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksjjCFKY
Received: by kanga.kvack.org (Postfix)
	id DBBEC6B05C8; Fri, 11 Dec 2026 02:05:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6C7D6B05CC; Fri, 11 Dec 2026 02:05:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C34C36B05C9; Fri, 11 Dec 2026 02:05:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3D3206B05C5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:38 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8D838A8572
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:37 +0000 (UTC)
X-FDA: 85530816714.06.6C07031
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8F48810000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ksjjCFKY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972735;
	b=bCOjVdi1JneFTNWuKqdcRruA8lxAQW1PSYDeGpZrDfq/UF4UJtrXOK39edRZD2snVFc2sK
	gcCRdlcNgWzojFIHkrmvriTafSNmVJzhJHsXWTE1J7MFbH+G//CyJQDlfQ4P7mqSaoJG1R
	2avEyvwDb6wdUyzX+jr8NA2HH0RzfM0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972735;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7opHJ62Wbu13L39CFXpZXO01LXy8K53Y884SKOGLFiY=;
	b=S27/F2/XJjClfuSkLFY1EHBLyxFRBGHzdJLNh7EmnzVQ3b+T2NyNtvPZombs+xgczc2xMY
	E2gV9m1b/gdOPArxYIjtBtV1i1qGbbxpK1jpPMIlgAG+23Xf+397eq/vI1yvbDDWRPgqTQ
	OQ0u7OAL+dPnK9OZd1A7oVqVnbo6t58=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ksjjCFKY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33D79612EF;
	Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972734;
	b=3J/xxJbhg5O/nlet6bqD0e8WktEXl1KBG1oLFeknwLhr1rDbu1jcFsJnKt2/rrG9bukM
	 3apNAJnz3ctzowVHqq7pQf9G9F/o14NoaJK54CYCeoT9PNGlUsC0LYV1/4hgeWsdSb8aX
	 UKP6aG1qHdfx7/onRBqDQqg3YbLLRrJLOwKLh0dVUWSwEwdgM19nlywae9daeYh/xrMu9
	 1tHYNzoFAyXF77LSQ9uvQVbTr2ggbbZ3HXBBudMV2LdOVhqaLGF4P6lyNyp+bvPOxVu/C
	 bxcofZx+oaDp1IQ37yj4VjQQZPB8xoGVGmKabqCIVPk/Q4DmEWc9XWrlcWK69DyRYEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972734;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7opHJ62Wbu13L39CFXpZXO01LXy8K53Y884SKOGLFiY=;
	b=VoGEZFRYp0Bqyha30anPQa6sxv6hFvExF7tCbTpKjJ14/xJFh4nEx3JuT0c8IqdgStuC
	 2QxKafjsojzzbtPN9M59bjboBhLRs+vuxQ1ONDy0AdP2TAjtmDF9yPLZyhrAmO/lGvhs9
	 KW2LNFtDL9JnLj/u9KDGd5nuFzYr0s5WR4guagdW6xmxC1srVnd64SNbyzGrT58/RILzC
	 ikNoUhxW4VXDvEcjcz0E21R8rMlJkNI3n8muKM2A9334AzM0uX40X8pKa/tnHZBIIQwsL
	 +4jZUCSPz9/iTB1hOzF7EM+8xUHTniFekFcgnaNE9F9Xsk8i2tO5J9idpWk0da6BHEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A13101F0181C;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972734;
	bh=7opHJ62Wbu13L39CFXpZXO01LXy8K53Y884SKOGLFiY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ksjjCFKYEkqvUvyfTbA+Vh+NO4OC9MePdDecFqutF28o9dAHzlr3dSsWgtRETBjJy
	 NshtKBJQ2iZGfn+fczajB7HwKzC0DpKYGDFk+GUtyqgDEx9c9cgHGOOQOJ/cr3R2p9
	 SJLsdWP9XVhlPawthAELRQnXUjdV7FMm6X0dKlUD8cKACB7skrr4KHcD3WEXZ/58Ji
	 Q3WNciUG4FmEQal/Gm/CrYP1Fe19W/YXpRUMASCZy6VbTWLnUOaiT1y2eXgWKquJ3k
	 i7C2k+PHkrwV5fUviTivErPF4oho6YcaXO+T4EkDdTkdNH4AVJxe7vO4wPe93zCFLp
	 WF/4UyhPMmIaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F312A5260F;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:00 -0500
Subject: [PATCH v7 14/65] mm: base hash distribution on common memory nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-14-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=752;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=s7GMnn90qd6t5y1tlXCUQ62gBB7qK2yszO2K5zaHymU=;
 b=OME4+8S51vZ/jiiISIsT9Mnfl+qhlfQvcM+/JrkfX15bOQ0JJYieE9+W3GYafkZkoq36eSDE9
 7rwDg3hNGycCG/rk5NO8hHkRLQBwxfsyHaezgU1d8rIsqO/SaspJkpv
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ypry3da4qgbnciyopzcssztcupwqmmjj
X-Rspamd-Queue-Id: 8F48810000A
X-HE-Tag: 1796972735-448065
X-HE-Meta: U2FsdGVkX19bIIo70AcM5k2kaEcrrhS5W7i4QTEzfx17rDMK4jxTME4Du/SRHTmOT1EH3NMmdhXdJP65YfMtSG1aq2eetP/sExD1FeZRmfZOEjonPZ/z9WvyGExfd6zGvCw2HMS7RU6nj+C93l9LeWc24eHP6LMOS4O8EaJv8oF6UegdnZp2tJVKYfxONG8MORhjUvAjkQBWaE47gsCV+kmPd43KcnaBGIqYffRubJWbp3ovOygEgcMS4ZCeTtfxPJc17lJNnPfZ7IzzcS5lnk8pid47Jb3G0gn5F7AjInj3Tm9ELrpXuYcwNFaWTwroLjYW2pcO28SsTz6Q9QzD4lBD1ShLCPhFnHkomwclLABr+vGKPNmK/65aunbZOyIn12QpdCBtEDrxzkVvSAN6uu1K2qh2Et9xkPsuaA351LsUk/bc/Le/S0Sg9G4JdzJ1oTBhibT66dvn2G20NAlVsTpj0e5b8VgXI8Jk4M5ZDIpm6aGuA+94ThCtOvtP7b+2dmeyCQjjGKnfTm1ozS70MorFnNkl5p7I8QH4VlYw2nvCVSwQe28LUpZ9Lh9E5qmL48If36KLa8MglYnjvbzzWBt1zgvVUlS9FOFdzUPr5kNhZ0CVKcMA9cg9sUOhDgSUT4zgyqqhx2qjzxkaxLmCclqpOnDd0fgBIhEw3/VfxKyutyZ3cr9D11Ey5+oZRsiHkxGSWq5Llw6ufYc7/VYjTH62XPCDQs/moygw1+hY0Fd/qzslvT4WiVyCdUAkwBwVEdjyYvQrkjys8Z5jaRyWH036WPPoGFim9byG6w6s2KRmoAZufTJuAHESqkYaoNt4ao2xFHNBFFTtNkfzf8h0EHkic1TQ4OQlZwQZagH+IWnwbM+yfHPGsDFORKdIH7Kx7tKh7r1XDjyPmhcmtC816ULwqMmVyHDB2sI64rh0pnS2gSmqFd5rqow9hLcB/TjaMSL0kA4ZniY0ZQrvuWS
 JxD4qKCG
 Fo7s4bbo/YPT5+UXtFUjaPckeg8zqKATA8kDk95Mu60CQn9P/p5Ls8zXP8PJfEOy7TND4X1FRZ1ui4GAKNcmpUlSK5vwEJjJ2tIhs2S++kKaTaPhZ6KdvyTkzEPOZr0ylgZ7csg2jowXDJ7dxHo8gWcUujISdJ0uF4dVjX8OKLFYLprz81moQIwOb7J3mckvWE/VKbAvvKJbOUUTwj40YciEN6G4xJ7zvwci4EQqaG26ffZ+jbC3TeIAGze+8QKK4gxvsNZI+QcdnqnxBDsvNpB4vdFXIdMKC5x4vQKHITE2ssGPpmDLfE91DcKQYWDrLqCHS2gufSa9jaJLDyBp2Fy/JQW1ZE4jbAYqhn8DxPNvO/hUoSTTIiD0mqM/hwnwoEkRdsuQF6vp2/xxsPACxJhtcwld5wntGm7Bw/8gSAPDq+q+SUwkAfQTn21pULYHAbtlF0EQBF+Fr0urWLGcwTWNPZtn5d6Qb23nP45ExcaU9crncm6n2rGYkiWM62Xo7KrrJESubXivsMgMUOiVFx1O6rsH+1LJfO+y0nzalVbStU8DYkx1nQzjnRMylbkZsnTwgxOelNp1r/05ezmVx27jz0QNYdSWK9e44LI+8Vb3V8fJeZ+2jNEPx4GFVv0eKilUuUg4Wkig2mXsQImDZmP8UD92WUrzhSVmXjYQeDORFNST+z6y3kBV+exmtYWI/L81nY/D695cDPjwV5Z9NRQde1Jm4uLDQkiEQ6GVH5glTpr2jY5M2UMT1ogRyk/JGEwRHmfbrWA55kmg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

hashdist is useful when large kernel hash tables can be allocated across
multiple NUMA nodes. The tables come from ordinary allocations, which
only N_MEMORY_COMMON nodes serve.

Count N_MEMORY_COMMON nodes when applying the single-node optimization.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mm_init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/mm_init.c b/mm/mm_init.c
index aa08ab16e1be..ec1d70e59e4d 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -697,7 +697,7 @@ __setup("hashdist=", set_hashdist);
 
 static inline void fixup_hashdist(void)
 {
-	if (num_node_state(N_MEMORY) == 1)
+	if (num_node_state(N_MEMORY_COMMON) == 1)
 		hashdist = false;
 }
 #else

-- 
2.56.1



