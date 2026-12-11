Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CC3E606A334
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScDGor4h
Received: by kanga.kvack.org (Postfix)
	id 5A6866B05D3; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E1116B05D0; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22A5A6B05D0; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D6766B05D0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 18F0116092A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:41 +0000 (UTC)
X-FDA: 85530816882.09.50A1900
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 0C3C01C0003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:38 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ScDGor4h;
	spf=pass (imf20.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972739;
	b=f0YbycBQGfFJKvDisriKxoObI6rzLxCUjNZTYzT7fAkHWNchuJFEEDltBqcXZQrjXdYXqS
	H3LPktrHL4s81IacdHC6BI46q/x9OKzHHiedy0TvSCb0Z4e3/qPZf5JAL4AZqYaOUw/p5h
	uIidhvU+CRLXtiIEf63EcgAUvXFVm88=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972739;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TixRIcK0v0BKLPvahDy32WsREF0C1yV5bFh8uaLwf6A=;
	b=RjIAi6HjvDrsCcEbmivsIl+oxZ+MzgMWD32/WM0vJ0alZd2dxpfbWew26kxw+z/gbGuJee
	HdnNBI9nTA0ip2g+UUK3fMD8LkEZ0/6Mmpjxwymjeqr8HFRT9H19gqnagP/5zjeL/ZKp19
	cFo9YiEiAv7NjiKXsVdu0HgWSvevFr0=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ScDGor4h;
	spf=pass (imf20.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A1667612FA;
	Fri, 11 Dec 2026 07:05:38 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972738;
	b=F1yz9srw+ggQZaZq23huEMJu/+cz/EWvTVzC1GEoZXX4V77Ds/JX83oXe7adtjOK6dx8
	 3tnMa8tMJXWK0dguEJAWiTGz6s5Qj3xkv3oRnmaAEaj+Yg5tSFBGgVNDmirbYT1EsBXIO
	 d5JLYPSn9skCkaZabS85tcJN+/t9FOQLYeW+sl4Ywrt9WAJYn+aDLAR6xU5VaTJxms92W
	 i3tlkICgb05gZaPYb2GFHpsgzNKmIDQ1TtVDjdtPVCwPcuASsGaxO53A2XqjKmGdHHkBn
	 Y+VBYop0qHSk7tM5lXymCUJrkoKx02NJQCJE1zUzrop7VLe0An7cVuJXjwPhdm4isZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972738;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TixRIcK0v0BKLPvahDy32WsREF0C1yV5bFh8uaLwf6A=;
	b=SCszZsr6eyII5GZEhpNX9ATC5XCl9N1avdE3YjTmaXVXi1w3AmKUH/BcqBTQbDuYZ8cU
	 QcePu+XXt4xDceboBGLVfIdI577dv81opbSVp6S9wQ+MdhvAAaXK9xCNbi19wXhHE/qYI
	 gcB2U9PyDDrzJBZ4FeqWkdckZLX7otod7F5t0539PG3JJNmLNVz8TrnTGuJFM4a52RP2Z
	 26YU9u+XHsjdTDIx8tEPkMW0Y9wUgw+AcBOBp4YstxDEgkCDPUyofwk0SRYEHD2TqkUGA
	 gSw9XnZQ46WUt4RxeU9qg6sux6BNJ/XrFPFrj0mUUbG+2Aw81iAfMi6Dg0RTfM1rOXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 917431F00A18;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972738;
	bh=TixRIcK0v0BKLPvahDy32WsREF0C1yV5bFh8uaLwf6A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ScDGor4hxjCslYECf2Va0g7FAdDN8IM30NXa92uq7qYCq39eO9CJyDsgJbbBbtbzw
	 qTExltq7/jy34e+7NLS5NpJ1yvBSG4hmO5kwrtFcv9XyKa6AahkC1cIVHs7XgOjRdB
	 iOvyrGTpuoe5YLnTebKkB73ULi0VpQc1ewviadGiM5u37eOzejgWYG1UzuNbzcpRdG
	 X+HTMCDPeAtFygqTQ7/iVEHwQDl8XWwY3GLCc1zwz/T89N7fdXalNQTobnxsv8dgSX
	 5RlZ9tWZT8ecNnwP/oK2o/xmuXFdYkJ88bUCYsjNIvnfyc86R1nP96M9000lBwnsXR
	 B1T0B1M4aJcCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EE90A525FB;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:55 -0500
Subject: [PATCH v7 09/65] mm/damon: reject migration destinations outside
 common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-9-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=912;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=yC9XsvtNHjfZ2vcr6J/+jt57xpTh/yvc0ilnpp2BCZg=;
 b=UH87p6d4/77/HODE3ziSkRqGkGVDXya6SIzpTTwgLHIPf9qCKYueOxlzMqHJWl4KA3IQheJ9a
 yleZw3InMuaBZyML1zesvhUutm3jzP6YpS5DoRsm8x8scWuseOzG9r/
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hj54r581h37ciiece5dckncxr9b5btwg
X-Rspam-User:
X-Rspamd-Queue-Id: 0C3C01C0003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972738-973924
X-HE-Meta: U2FsdGVkX1+k+DY/02stutB4JUeBSWDPkgdHZhHq0k0Ht5RCPVjnQdXNo0Ki0xn2rsRkstsSsia/DFIZOJD8Eyc1TpnVCDIxcUxHyBoXGw+3vlNfpmA+roZhVUsZ5A7IBUsJPfsrToRGXqhiw/q0YwPEuXnx+SAkwwuPRNaUYp3DiVoyR+u93KFbFCW6CWUlxOHvDuxTxnK0bZBupOX/MREO+Dwxhu7M8m38QQ2BXp5L3QfLnCn2LSF4nxGViXYt+rCc0f5EE40J4NiRWYLuDm1SAJDFhUc/CWdLER7egdsNabHeEOs7KnY98J2sERNZCY3g1z3WEE2k5KbP7lYOTH16Limen+UhA9CCb5gdiCOhnM4rmgTeZgtBm9xnnuAkdaYKN+1VMgKHAVWGG7MtCuRsxeZ6JXUKomqSCuCLSYUQUUkifvF2yVMhXXtqDUzNZuL8pOi/p08peku4kUl/iQ9jEEY7h2w1EISd/MrPitpJwmO+YI4r9Chb3W6b2jhSisc5xFSXCD48250S1fpu2aPx7yuiDaZP0eOQLIVhYc6yTIssFqDAbIjG/jHO73JqbqJTp3vON6l4/wYJbTx//q7yCbi0Uu7VOSs4nCSwNvN7zrIn8OcyW0ZzuuyS+si+j345zpNoxhUOcDMKcpZTB9KJI8xO/Revm+2/I890eQ2VzcorqknRjBSQm5LudA//DJUkQdvLdyQRt5WGAEUkQJuBsP8bYbtUJRpjqpOhW6bNPE3Jw/+xax1nVNszLSjGjnlk4V/jqmI/zXlNRGbwU2ZLtYsDz6Uxlubb/C/ISPXE8w8ipQPLlTucRk6YpHSrP7hHcaPIIH/7zkKUcIgTCwM3vKC8XXJwidQaVlkt6RctqO/gQjBqR6+3r+Zfj6Ecl9jzaf16hrjvwRh8t5FlanhVXLKK4Gy0HysNozzEjEdBdKmguDJKHcwv92sPO16LO7DlPwkucArQsAaRJ0k
 t3z6RcRM
 GzuGoR/XPmNLz0Q5gVSFJdNnMsFXXjfG5s6AnZ6N1lzs/JbZgu+/mp+0m4Z7W7+Ctt3Nn+xGu1tO5QOonLMKYqY8ouWQDClT5P6r0lgGdusDYraxVPHv83lenKbKfI1YnsAcD+x1qLiWEks52wdJzZ2PvsGGGiSZH7MIr6k2KE/mQVba9E/ISzUW3HhaLwDWQDkZ0DiwpGtJGo8eL79BbZhnwLxmHYZesvzPG6gAjUG80yv4vsnT5ehg7lf3IWtY7gjv0/EnFL9aV9VEMNzkOSvswwxTMs/SxzE00g1snryqo222kuOTbFT7OrIJZGUqGz6gUmVAUiO1yfreTP/C9D0zrWoT2+67JREZ+25qUz+QKlwLDY+dQ/+M+Jau3EieBObW7COKMIZjf0mDVbh8aD9tpRsBmRD9I8Gvdxm2BuFT+kAwIX1zWUeNIfgmLSqFDqiieVZOSgr9IjJN51WNhsH8s5r5q2z0ZwO9qMcfD7Huq+KWkFpJtw5k7CBBBAXSCRjbVy0/lFHtNGjae/AvZZuRRXJOTpmFx0kORWiUDGR6C2wcZ8T2NYejOIBHihG+2y2uxo/sIkHAnwrDT6zbRbiAVp1zS5P2upvgEWLvH5pkPDdUfW2QsyMnKJXzWNDryV31LR4Xns1cmMatGA5tvFnSeg52/xMI1lD4dUGegLQ1Umo4hXr5wkYoe5v69tNklvfNGhdc83a26w2/kcBI08WCjcQo+cMF50aHtLndNzuYvaKKTcqnQO6WNE36yZNXhKXc94/tveb4lpnw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

DAMOS migration actions move folios to a node the user picks. As with
move_pages(2), the destination should be general purpose memory.

Reject a destination outside N_MEMORY_COMMON, exactly the same as a
node without memory is rejected today.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/damon/ops-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..c20b69658a38 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -515,7 +515,7 @@ unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid)
 		return nr_migrated;
 
 	if (target_nid < 0 || target_nid >= MAX_NUMNODES ||
-			!node_state(target_nid, N_MEMORY)) {
+			!node_state(target_nid, N_MEMORY_COMMON)) {
 		damon_putback_folio_list(folio_list);
 		return nr_migrated;
 	}

-- 
2.56.1



