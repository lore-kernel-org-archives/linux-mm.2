Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38161606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATYI38j6
Received: by kanga.kvack.org (Postfix)
	id D6ED96B05E0; Fri, 11 Dec 2026 02:05:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF81D6B05E1; Fri, 11 Dec 2026 02:05:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC01D6B05E2; Fri, 11 Dec 2026 02:05:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 584F06B05E1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9B247A8120
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
X-FDA: 85530817050.01.0B114B1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9095080002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ATYI38j6;
	spf=pass (imf30.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972743;
	b=pbHJB+SEckspmj/CqOjXSGfi5DVoD7sE6G9KAFuIy2IpyoOKJk9znPomDO+A2S1D61f2TT
	fXWlO6IBtOoZHgLIMoMX/FLx5jBN3pW44cVmeWa3yhfrYeYfj7Hc0HOnGS93HLV5inZuYj
	ZQmr7phZOp7/GU415k6Bxo0SPzjjiUE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972743;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=boMx20ewXZMphFYgEdIBQfWr0nTdTLzU8QjWqmKaqXA=;
	b=LGy3s1BDq91ThUu2uhWLqgDyDbGHXDyfetuljxQ4ugKorh5bWZR/KjtYYJy9g3LTgWYUuE
	Z6H3Qw2FXRN6kVOv0pOFJzptNSH0Z8oFEzIBFyLE88cpGiSM2axj2cKU3jCwZKvj3WtcnD
	GjKAtw/ATdVGchzLzkwUcWdA+1iPzP8=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ATYI38j6;
	spf=pass (imf30.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3076F61F4D;
	Fri, 11 Dec 2026 07:05:43 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972742;
	b=HP2/hNY/Rfu3NmIuJZhAaMp3B7Fe+uJzXAt2AsZPoRBG80pVU3L2lyvK1Fal0x2gwlOd
	 ZNy9ArHCT9YaHF0ZTGewNZrW8e+tvyeB0bom3SxbZCPtqX3KI9KNNlz1oFFYBX8lqFqtw
	 irL3kjykcY4dqp7xz89KnBpKXAugVcrSXAytvK4Sw5fvAEz7N+LgSP4TUht8B6bU5jWqx
	 ZvpKwtrxKv0l5LXUQAFfIZ0oLqGHqY2S8CMExaf4o3Cg/qh9VEcL5bQ6HjV8TmsbiRQzv
	 r5tcbyeB1AXtjJHv4cqkpv00ZMJ/M56xKxLcE8O6PcyJXiX/YBD/3A3sWNFfxueOAlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=boMx20ewXZMphFYgEdIBQfWr0nTdTLzU8QjWqmKaqXA=;
	b=JvNsBWOazdrAAr4CLSCdH2y/pGmJMta/NYfJYBBCmOoCGexqipjLqykiH5jsX6MNL5cY
	 hxOR4BICVxvwLsDPJVKP6jO04gfQWz8oc+GK5uqvoJ9Et+98iW+PilD78RhM31DWB4h1a
	 qSbH9RmmZ9TsWieM5b9Go0nBIKruYjwD9g0jlRsIWYVWl9AwrwhlABUhiu/JfXHsqUdNp
	 Dk19kC3v46NmvEXVVbOUPWqw2Tx+bK+NBNIzH4bOI0n0Vw4m8FAnBrAd4LmevCeFRb3jR
	 ypBUhmHTJsosVH9K7vm/Zhr7KAB3l9kl1w/4LroeU/kdft54GJKXb/pve+EdFsHsAHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DD9B1F01832;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972742;
	bh=boMx20ewXZMphFYgEdIBQfWr0nTdTLzU8QjWqmKaqXA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ATYI38j6wzSX3lk+puK6TA4cma+kUr4hbxtpggtHAuZUlkUsxD/ZD2Lgzo0pPnyKq
	 w5teyRqrmoiJD60XOIa0zW5CaPg6tQX4RqVz2vSIQf2fNy0AUqxg0xqydOAh7MdJ+E
	 F/+EiSnRS7V3CylZDPMfMLRtGihLdShlpkiV4cvuIj+5ug9n+GGyu4kVOMuqdqgKDf
	 YX+3HWNy63yZBwJi/b5W/xOwnaQoGZBhX4F/NhakMf80ke2dDc47nskwWds7mUQYTi
	 y4qwNy7U4mCpF/BSNzJKksMjWsJSzJ2f3NP1ppDB5YoI53wttVgKg6rZgS1P11K5/1
	 rHkSZE0vPSPCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62B4052616;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:02 -0500
Subject: [PATCH v7 16/65] mm/oom_kill: compare OOM constraints against
 common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-16-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1433;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=wu1JPRuQI5pPqD00aNKlBsNxdKjkXC17EYdksi2nM7M=;
 b=eveiFSu01TZEIJXcz078WOzD6inROe95/PDqmEcD+i0tLAi1q4M2q6YCSXhQEzxAG+iPA2Uoo
 7C8wmvw5jMJAk1t1c0zj7stImjelKfK6IHH5YQ3kvYOzx163XQj1yx1
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9095080002
X-Stat-Signature: 9fay4317hjsi7xg4pnyi5it5satu63xd
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972743-735234
X-HE-Meta: U2FsdGVkX19RUQQNzvAv+syipMNhee5BEhk+m0+RE3DDrfD2iH0b7GE3HaUfrDFZbRjyr1f+9wWTbDavCIKMTiYUS82YxjE4PfN0NwcI/1sWmxJkcsc/ezI6Tl/OAsGA9Kwa5FFISN/zoUFEmqv3HLrkoNi5sfQ//38tDM5L5ZGuJuy7LeHVEuMYcJszfQp7TYO2C7BxF3n4IVz30qUnRgrzPYsoHxaRcNDOOVWlWPK3+IrCfVOcb79HzOxfiZ05R+UJj/ew/Kiur5Dy7gs89L+t7PizSp+Su6HLocmR0E/ycNWirCtZm4OmKDEZMpsHue3ekHHAsfKYZqpTsdgfI4CjS4n8HsSkv1wDPuy36lz6HmXjUeVfpEHptQQ7PxteMsW+SJmdLwUekCt57V35005EqkGbqtstMMclnISyBlyjyloc4GapUKmw98d4a6rbg1GF43xzgj8Fi9pvpfqe0ixCsH+vRr38QwiiF56cv55Akq7xUp2zzAuc0wbLvF/dfhtqKwHy25ppLiqpKI7SJce53XUzu94jHNlkO/pIXEGV1ngGNQfj7OF8FhUz2ACqA0QmdDPXHvf2N/488n506uwLWBp9WCCWWhm97CaAmFQEU9/pKyy3xgvjRXTPkVncOJO6cP4D9DKpnfQM6qnPinIr4f4D/LEKsDLBdBn7E8GBwkMcLM4icg6HrOdrVqZMPtfbA2wgTGziDBjKi1jP1RtdTp1RYjSQa7tRFSRPxYnd/Y4X4PFDHLu5M6y1qhtXUxowhqySE0UhHiQx9cTN0DKf8hRVpm0KjFx/kwbyOOMeRNo0HfE4Wnf8Ca3dJdUkkxRzaVvHGAGFiRbCIEhmmG+zsMnNCX6inTjwP6pyfOwpy2mq/tFpd1mdZtVnhUbA3L8GxsBHxes1jmlAto0CiJMC0XXEbcsa+uB1XMVnXKCz0JdrrfpByu8NgIOD6omXz9mgQyV+q0gZmWRmO/B
 FfVh3Cad
 fBGUsG3tUYzc+eqzCVVJ7wI6KhRSuThm9+XZzA6NRZ5ovWrfkEhNB8aeGp7FcStt9yDgdfOlSLV2ZnUO+4dFr/XlqZxSFGD9EG9Wds+i1gHk5aVu0Y7ssce3TD93zkXqGDrsQKmpEW111o1XjMVulKleDO0DBciy0o63AcR6de8lc6WoOzmMjCHerR6UKGjGAbLh7b6URqjSKBPhMmjL4LVIUARV9UcpxTa/NVF6ZSnEeiNQArQNYjZeIPfs+Ki0V6kHGcRJRsbFiT5fvvEEq3XDvIqmqQwhPjfcn2HEgE61SsJ/tcxh1BDgFyAcPKdNWIEFzrtHqef5pxmVPz4aQLcHKhaygaxyNUYKZUVob4c/3nJXALdsl/dE/bQI5IPRGcRcnB+zw28Kl3hmjknD4N0ZortgEVethmtUwLc2DnryIgRm+zeFJDnk6KC397/zrruU2bo68oa+YSGDLaLry7n3iKYkXQu0Sbh/T8S8S+C73Wl8rKtNMR10K3eWYjORpc8TNSguZVVLbjcWwY1ISLIHET59AfyiOZekPBrPlsKrrVKqxC8KOmkAXyg4Y0D1wPLR14f5CbXFgTxWuAb5Ttj08HHpBKTv87N09e+ehfEESYOxTtODxnz/tXHNd4v80IB0VfEnC6TW29ju4GYrrBc1uuB3NbuCh4i6SlLE6Nzy3j4ts6viDzInUyoH5DoZ9p9slDX3ANyDjZynoq1Sne93RBemMHLQ6BPk9X49hgaBvgF5aMZyB4KGdPFc0vmUKNDua3SpXaZSPqDrwa6tiSmKe58y0RmHZCvLUxJuxDT+g5X77zBo1atTf/Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Ordinary allocations reach only common-memory zonelists. Compare policy
and cpuset constraints against N_MEMORY_COMMON, so nodes outside it
neither make an otherwise global policy appear constrained nor inflate
the constrained capacity.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/oom_kill.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 3fb70495f082..f2d1ad228478 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -274,9 +274,9 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 	 * get_page_from_freelist().
 	 */
 	if (oc->nodemask &&
-	    !nodes_subset(node_states[N_MEMORY], *oc->nodemask)) {
+	    !nodes_subset(node_states[N_MEMORY_COMMON], *oc->nodemask)) {
 		oc->totalpages = total_swap_pages;
-		for_each_node_mask(nid, *oc->nodemask)
+		for_each_node_mask_state(nid, *oc->nodemask, N_MEMORY_COMMON)
 			oc->totalpages += node_present_pages(nid);
 		return CONSTRAINT_MEMORY_POLICY;
 	}
@@ -289,7 +289,8 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 
 	if (cpuset_limited) {
 		oc->totalpages = total_swap_pages;
-		for_each_node_mask(nid, cpuset_current_mems_allowed)
+		for_each_node_mask_state(nid, cpuset_current_mems_allowed,
+					 N_MEMORY_COMMON)
 			oc->totalpages += node_present_pages(nid);
 		return CONSTRAINT_CPUSET;
 	}

-- 
2.56.1



