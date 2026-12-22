Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEF1B606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 14:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SPz2gWD+
Received: by kanga.kvack.org (Postfix)
	id 7FFCE6B05B8; Tue, 22 Dec 2026 09:41:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AA086B05B9; Tue, 22 Dec 2026 09:41:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64B076B05BA; Tue, 22 Dec 2026 09:41:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 09A206B05B8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:41:16 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6F8851A17D2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:41:16 +0000 (UTC)
X-FDA: 85571881752.04.FC4E8C7
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by imf08.hostedemail.com (Postfix) with ESMTP id 660B916000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:41:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b=SPz2gWD+;
	spf=pass (imf08.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.104 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr;
	dmarc=pass (policy=none) header.from=inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797950474;
	b=a6kBWF7dwQbn3uQWNUHxzNWbbVQr5GB1GSGU6WZPqJF2CQq7Si6fRUkgNFDSOm5BTFFCL1
	L/AvigbedCisHR7nuPVhBKonnLm0nXiwe47n8GKLDTxO2XedXa2Zh4eI4gRJEen962y6Zo
	e3Y2/eo4LYUqJ111YT2aux78Wa+uS1g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797950474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=+J17wvxuO8QL1e1rjkqGNKytNy9qao9aWM6CkOO639Y=;
	b=ugErSVr7bjtMkSNdMZ0S2EkZYZlyNwy6h/R35/wqiZyqkb4T0EDVf7ZOvglymgl+56DCDQ
	VYLXTj/sfwWe99oudiTtFK4mEQZEO52CZuXQ1LWNa4pieRpdr+zu+u4GA7aapFFY5k03Ie
	w0F86OmHky3FKhEXhnX85nh+bJ7TCNA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b=SPz2gWD+;
	spf=pass (imf08.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.104 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr;
	dmarc=pass (policy=none) header.from=inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+J17wvxuO8QL1e1rjkqGNKytNy9qao9aWM6CkOO639Y=;
  b=SPz2gWD+JN3XvQmkWTMC1d3r83688zngWKUTBj4gGe6gjMYfFxNFjE8o
   1kvhxVa24KZ5YlCwpBO+a4OeynLPSYoXfS29lu5QgZpjXvgAqrKthM4XK
   T+gI+k6IpOvQnoDPISMUmHkQ2T1NSmS/jeVs7gqV1dCHGQ10+7RbY0eYA
   k=;
X-CSE-ConnectionGUID: qAd0gdidSSqjOLbc+2PK3w==
X-CSE-MsgGUID: pMYXsVIqSoO7+YBAbp9Vgw==
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="166330260"
Received: from nr-lil-536.grid5000.fr (HELO gros-99.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:41:07 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Christoph Lameter <cl@gentwo.org>,
	Mel Gorman <mel@csn.ul.ie>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org
Subject: [PATCH] mm/page_alloc: refresh percpu_drift_mark when watermarks change
Date: Tue, 22 Dec 2026 15:39:41 +0100
Message-Id: <20261222143940.389413-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 660B916000B
X-Stat-Signature: 5uaoyigynsj6hkkorrc55cj6mcm4sou8
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797950472-120577
X-HE-Meta: U2FsdGVkX189IpFMS+vHlzufqBtTjvossBuD9iIIEq50z2Xyn2aUtwjXrNEiXDUErkNkqHCtQKVxS9bp9EfZA/3SqIo3MBa6rm3kjoFC6reg7naDARg/uCkBcNOBdMJsgtKJ+mus753IcLDcbqRt9gE+XM1FcouI9YhCTVUfu/2g5GNk9MjcnDA+AzAe/tgR2iThvmbEA5QvXj5ubaUBI9hR4DP6VPKpHKVqSR7zUTc53SvZQv/xUfiQsuCp3XRZPIawxRNYpTApNq2BN74Y6gt3uhOWbgi1tn37PUZXIUp/3M+WtFjRvhwtvN67nyhi8X0k7lQmz/lUS2Ri+9UY14v2O/3dUNRhVKLgzLjBQyhVJsGvRxsP/vO4Iwe3X3Igmro6KYJTPubUbS7fzcJ2MpFapDQxjjQ31Wtcgmoh/1lRppK10V9N8v+qkBTzDMcdgsnQJp2A6gzsCBx9J8iXY0yfQ6uuzMjGhtldPsHustdJv1+ibHyE99NyZEx+8dIr22B9DL5pay6hPooGEMgxxmeYcULxIxYriWPgAHQZwno+eVimQkp/If3di+mp4esOugehA+Hfs4Pba0Ooai0kzP+uSbX9PaqY8x54pxwC3Q9eJYLyZluYfbBqGkZ90rN5TIqGJdFC808VxANA2VEzggIbrmsYmBoEoenUmW90s0wZFC3r6CUt1NWLjTWW6GI1W0IjNMHFw1LLInOB3ZnqaNpib0xEmWafRKmp78Fx+OKI/hIGSe6nnvVV9qXy9G0xVDM1b60wjBcXEB+d7Azquk3pX8ymKE2BEC26ilO4+hMNwNS4TfFB/ECKew0CGN73nftBOj8Bc7RQjm/ccXK/qAXpG0lM0FWH746FOfE3u9MirR+gggihzuv7UHyvcgyRjUEnuuD7JhPu96Hfag6AGm8q641dw+AYrZMatz96GYjj9/gukAjFH/9GEV1LIKq7Jb7utRl+j1lABbqGph0
 MNz7DJzZ
 ONbmGdANob8Mv2jECI5XhMsomQZwQDyG6Vd8knHRpJXWMwz7aN0Sv2Zzo3oZRXB9Y6iPcAQwyI/U4I8gH2CGSAvdA+Y8DzaoMpYSCR8NGSmHJgVGhjVePHkz931b3WiNsQmSF/AlxovsRvDvwDQ/cGjSv0ToQ9mf0cTSdHd2X5ltWkvwaf9rmhfpbPzl3dGbwWGqWscWfKLV78gtZxNyU7WOqKPXAg6ZPjIXUmQOBcEcat4a7KenwzQhBIW1IYZ2q3YhLGxcAHE25kcfoEvt5GB90IyLA6Fn7MgdfUAezPJSPkgyPOXvrUO0+M5ZWFe5TDpHZ4uiA4VkzLtjMRQg4X/SVxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

setup_per_zone_wmarks() updates the watermarks for each zone.
Accordingly, percpu_drift_mark should be recalculated. However, it
is not updated when the watermarks change via sysctl.

Make sure to update percpu_drift_mark by calling
refresh_zone_stat_thresholds() at the end of setup_per_zone_wmarks().
Since increasing the gap between the low and min watermarks can
make percpu_drift_mark unnecessary, clear it in that case.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: aa45484031dd ("mm: page allocator: calculate a better estimate of NR_FREE_PAGES when memory is low and kswapd is awake")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
One side effect: refresh_zone_stat_thresholds() also resets
stat_threshold to its normal value. If the watermarks are changed while
kswapd is awake, the lower threshold set by kswapd is lost until its
next full sleep and wakeup. During that time, the allocator may see a
larger drift in NR_FREE_PAGES. CPU and memory hotplug already have this
behavior, but it is new for the sysctl path. If needed, I address this
in a follow-up patch.
---
 mm/page_alloc.c | 4 +++-
 mm/vmstat.c     | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..c4810d4b72e8 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6763,6 +6763,9 @@ void setup_per_zone_wmarks(void)
 	 */
 	for_each_zone(zone)
 		zone_pcp_update(zone, 0);
+
+	/* percpu_drift_mark is based on the watermarks, too. */
+	refresh_zone_stat_thresholds();
 }
 
 /*
@@ -6805,7 +6808,6 @@ int __meminit init_per_zone_wmark_min(void)
 {
 	calculate_min_free_kbytes();
 	setup_per_zone_wmarks();
-	refresh_zone_stat_thresholds();
 	setup_per_zone_lowmem_reserve();
 
 #ifdef CONFIG_NUMA
diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be2bc..e22797d54e52 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -315,6 +315,8 @@ void refresh_zone_stat_thresholds(void)
 		if (max_drift > tolerate_drift)
 			zone->percpu_drift_mark = high_wmark_pages(zone) +
 					max_drift;
+		else
+			zone->percpu_drift_mark = 0;
 	}
 }
 
-- 
2.34.1


