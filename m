Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96D9760A2612
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJKqjtZC
Received: by kanga.kvack.org (Postfix)
	id 55D1F6B05B5; Mon,  7 Dec 2026 03:54:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50E8E6B05B7; Mon,  7 Dec 2026 03:54:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FCCB6B05B8; Mon,  7 Dec 2026 03:54:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 15DD06B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:54:40 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6ACBA160906
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:54:39 +0000 (UTC)
X-FDA: 85516576278.24.A50C2E5
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id B1BCF40007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:54:37 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RJKqjtZC;
	spf=pass (imf11.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.172 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796633677;
	b=h/0SiGrUd66QLhkI4n/KiY2uTvOccLxj4OtoHs/kwvE+Gd3lkT/H8JWx2KTJooh0IIx5K/
	bvleb7zUvkTDvXAmhWMIqmlU6qBxOUQe3gveekCQR7wZhoIrShxV/Sy16EamdtaQxukYbk
	KuphSQodZj6kYmO2ZKRWaW+SmnG88UA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796633677;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=GATTp5DoO9pFbQ0zq0+I64oQtfJcwJ+WDtkaefC1SVw=;
	b=UERlprVpYfiLtLWIRxALKOIo88wIwXJgrJJBbvQvL5bziks7JymkDZmMgLDaCMwN/NgxdQ
	aXSgENcs43V6JGhiwRz7/gd0GVqxmIzOtc6DD87cCb8O6WMEUgUwIhEE1pYWthVgqXu/yA
	C67T9Qg+qYpxLPuVvjkj07qiVE637kY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RJKqjtZC;
	spf=pass (imf11.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.172 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53dbe9b8d6eso3044988b6e.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 00:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633677; x=1797238477; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GATTp5DoO9pFbQ0zq0+I64oQtfJcwJ+WDtkaefC1SVw=;
        b=RJKqjtZCmWes5w+acaiWlpAccM6yDzKXra8E3oKzkWAKvBC2JQrUiwtOJ8qjDsb5jo
         FbyOiEHyVvybBglmqB9sPSIxkDdwUUW+C2UbhIfB5bMTvTRZeBLbC+5IxuzOyvp0ehbZ
         7vQELTbd/1TSK7S6rmdCDnFJxbJrLRD13KTzOrjdYWeVONWdaMr1EoMQxTX61Ky0oIr8
         S3LcM9K20SLZsdPZsnJ18Q/h3xCle7fFvZwfV0gvI4EQSEC1dv3OEsww0xw56Lyn1rSf
         49CZzR5RCv64g9oDrTFI+6cXFDGfyeodbVCOvpcw8QuQ0uErVz4zFolHrrCv4RAj5DEV
         eQWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633677; x=1797238477;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GATTp5DoO9pFbQ0zq0+I64oQtfJcwJ+WDtkaefC1SVw=;
        b=iiynaVT/gAdIoj3PVyw1XNg+Tt1ulJojXRTGDRqLsB+aj9das8XdnqiqPHTvkI3nD4
         ClXfe8SugC4vf3AN4WZB3LPp/qkNIl7vBPsH3a4cJFvGI+DDxm01q/lgX7bH3CdySYiW
         Ocm+uwPdOwIuqLr6QCESt3XJ8NTzrS9PY5p9hU3I4+ZDNFHQp7iY6m4b1SJT94bMKTj7
         T/55pD16yXG3fqrAMy6jYA/jNekR7QYULV+OTP4PVT9xouFQXtbRRWYZxOE7APSIYxXN
         6pZF9WygqtGDqZpO7x2tgSWTJLihufMHKCpOK3G3nRC4eVWmPVVjO8lp1gaykK/7xq4l
         PYXw==
X-Forwarded-Encrypted: i=1; AL+hErFWj6CgXqY2quCeF4GmAccJcs+IVIFhpFXPPcERT4A8Nf08dDr067kWGa+wox36M0b6gqvY1asKSw==@kvack.org
X-Gm-Message-State: APuU4Z+yLVB3tF99Yo1MXdbS8bVrCaJEDhGyIJ5h7EwTMF6rWhhp74YB
	n+xkMtPr4HOi/DmKOjrsUE99pYcFGACieoG9kDyqPS/QP+b8bebzbPM4
X-Gm-Gg: AZFdTZdkIHSTJPGQP/xqdVqw7Rr94rI1EZu2FsW4PBeycPl3KhCc8y9DEo/CPwx/iVd
	VDY/0VoMFdU0fo2LWjFOMiAKOnEEmW/V1GURMNVubUg4n5IuURSIi27whk5h5sveZIHGuOdEzGZ
	yGSMsiuD5ei+kv0ZEf3Wj0k/yb0KEuxCRmPaFNYjMIF4h8gq7riUDI9zGDCTKnaFhb2QzJeWGUx
	x5D24DntQx4xP96dGr1MUnSO+jmlMTk8AFsQ+WlCsCn0gEHnWEAQEo1zWm9z3gPgC9Bu1KzI+vt
	9hg1MfGB9J1jluEfAUN9bSGX1xzyBP3s3rzbFOSlpbzPfqLHVIVZE97kV558QzZ1RAGWRNn0DG9
	pqT0KIq3AKcG6oooH6vIA5JXUq1vC0k9h+sWJ+zj2xc6dxtjgIRk/aWb2k+vA2ZMLBsqaIzxLK4
	IYMOyOJDmnms+JVPUsBwfebHv/+OkRVhvGIC6UvVsJRGltCyBBX0DTCco2mxiqK7WF5U7FcvuMj
	ri+OZVjfz0CLAFdu9Fqd3qXzuLJRv4hvFSRAFXM5v1hG+b5RJxntihtX3fyzu+7Hi0Gj/IkJEV0
	TspakxzqxeqBucVbuls8/WOW1+5Y2OG+T325ZV1WhwPiitVQd0F87Ghtmoyn
X-Received: by 2002:a05:6808:6789:b0:57e:812d:612e with SMTP id 5614622812f47-57f07b7b346mr8875823b6e.10.1796633676669;
        Mon, 07 Dec 2026 00:54:36 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f4336a5sm6697092b6e.1.2026.12.07.00.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:54:36 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Ying Huang <ying.huang@linux.alibaba.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while the node has room
Date: Mon,  7 Dec 2026 00:54:32 -0800
Message-ID: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ispkct9byyeu47cqtyjupq8c6tzsmdex
X-Rspam-User:
X-Rspamd-Queue-Id: B1BCF40007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796633677-576787
X-HE-Meta: U2FsdGVkX1+tJ09/xiAiCNp83kcbgGvO9HES8JsaV5ApDS25a2QUHQGXGbn9nvfDCdFfQix8x+TR+ASeaw7gxAjrDauaDsbYXBrpqQeRMViW+gsodtsjLEaMI2zTt17X2V+YoIT2PZkI13ddWnGAbRPGHNGOhFkGJZ9IhEuW51u71fCueIieQGwyW8k3BgeSae6N/RRwy5IdKHM0+wl+kSSmOgT2AP8tFmorkyCw5yzQeq2uWYFvQ67gqwvKfGgkpIGm3S2jlGs+UsGCOVrxyPpCZRAAfvUyO2H8kf18wAzCW7IFD/jIy6mOH4hnAinTtaRKK+ZuAFOPoLvXcC1yuecNIpVl2979rAoWTr6uJUIiQtg3X23xFJkqNFyrfQ8/B0kU/dyMvJEjNnK/eAatd4KD56ngU5DksAxqbHsT11woppsQbW0vepsliRuWXHKspM4B7SSE1snyd2SGFtsl8YGB00fLMDUcCdafXw4MMB0qSYgWLgLm3ACzkoRNHM4HjgXBcvR+WMPDAx7XMo7+sjS2XR5XYXJutWMyHMI50BfDfPeVjajHyaXIxVtIWixqqM4CA9TAhkgHPZ6YMmXy6NnVxSndLGyZxXROnfLAVSMgQ9gZHtD5HKJjPUWjz/eRzvVI6q8o1F9zj3mJ9N5+RQw8go+NhO+PR5fqoKcJ121ZcScpyopdKRfaB527cVblhCfeMyEGfPUVwhJINqKUvIlOxCiqoozzDqCMgXmv2YcBGVzppLrlairw+brCoPU2af4z6hc2onDNYlBAVF//W5Ufd9TlTj5401HSeAK3vhpDZQqVntcZ4NnJtHWrkJpC0S5MqAYCX4D/p1/KeXFsoWSqXJRgHZgUewMnmKACLbCNWge33uCy6yuFclwJNusVvMdpT6b07ITH4ENWOo5+PyqZkF7vhTMTJz9ViqBNNEWxs38T+cjFent5W54q+npfkDEQZJq0d6mxXk8acf8
 VPcG98Bn
 68s9iy5n4uDfxKnLnFzcH7/jB60Dr1Zn6Lk0yzq1GQaVCH3g+Mkpq5qFka9+UtFQLRhSsvz8wACX5PqyVoK/mTJwFAzhu2lJoGZYjUFQuIb/hy1jI8j6Z0SdiyITb210CZpqoPzy9B5skj3WmZP+fpLr38uHw7x9RDw3UuSjCSdaBPVVTQqg5qEJp4izfJQBR0fMh+QbV3BWc9/3az0xi7Ndq60M14JzBwDxrxgw22ZkltEsKjqaWjTwOSZEGty9XL6kuhh3xbo7jrVov7pMV/D54QUT1bFlLCtNwOkCujd0fkoHU4SCNcFg5dwflfHr/GPYnvc4KoyUt3EgZdCBFOKdNkdubcfJeN9R/4F/6mrTswpPOJHuHOvErJ5S8JlNRqIgWot13g8MYrPUgTFwEkLGJF6w8pM9qPrs0pYZxYDHosXhUPkFltvTok3UckVGRKIDp4gNg4u0NFNetoAZD34peGyqDb85RHfqg+qGa0ih0RSVZSViflbvzO7crEh8DQk1c+c2R7rCUfY9p6SaTZTwjnC6TsuTqxqSuP7/TGSWjnpKEqS368D5ZRyclprhdh9uiKitsJ7v3xxfqqVieZqA+D+uxkzBD0F+YvHGke6nvwjMD5Mc/pM7WA5/aoJ07jpLC8XMi4bBwrXnfuiV2kntajFdvLoqW5vNsQM9LtGxxzF0t9w5lDEstRTVduvTbetuCiauiUyIVjhe5bFDujaszPGiTz9HVL5IN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2 --> v1:
==========
- Use a new iterator to check the limit against WMARK_PROMO + step,
  rather than using pgdat_free_space_enough directly. Thank you 
  Ying for the suggestion!
- Factored out the check into "prefer_swap_to_demotion()" to make it
  easier to read.

When a memcg hits a memory limit, reclaim demotes folios from toptier
nodes and only swaps out the ones it fails to demote. This is so that
limit reclaim participates in the cross-node LRU aging process.

But demoted folios still stay charged, so it does not bring the memcg
closer to the limit. It still counts towards reclaim progress though:
- try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
  the pages are not swapped out.
- try_charge_memcg(): Demoted pages count towards progress, so retries
  are not used up.

When toptier nodes have room, this is the undercommit case that commit
3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
describes at the end. A memcg at its limit keeps demoting its own memory
to the lower tier with no bound, as long as demotion target nodes have
capacity to take the demotions. This leads to memcg-limit bound
workloads on otherwise empty machines to run mostly out of the lower
tier. If NUMA balancing tiering mode is on, the demotions constantly
churn against promotion that then brings those pages back to DRAM.

This has been observed in Meta production workloads, where we see
pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
continuously being hammered while DRAM still has 60% of its memory free.

In can_demote(), for non-proactive cgroup reclaim, don't demote from a
node whose free pages are above WMARK_PROMO plus a watermark step, as
long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
tiering mode. The extra step keeps a node that kswapd has just balanced
from immediately counting as having room.

This still leaves 3 participants in the cross-node aging process:
proactive reclaim, kswapd / global direct reclaim, and memcgs that
cannot swap out.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/vmscan.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b8628..9644f89d6ea44 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -235,6 +235,35 @@ static void flush_reclaim_state(struct scan_control *sc)
 	}
 }
 
+/*
+ * Demoted folios stay charged, so demotion for a memcg at its memory limit does
+ * not reduce the memcg's usage. Prefer swap over demotions when the node has
+ * more free pages than the promotion watermark, plus one extra step. The extra
+ * extra step keeps a node that kswapd just balanced from counting as having
+ * room. Proactive reclaim and memcgs that cannot swap still demote.
+ */
+static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_control *sc,
+				    struct mem_cgroup *memcg)
+{
+	struct zone *zone;
+	int z;
+
+	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
+		return false;
+	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
+		return false;
+
+	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
+		unsigned long promo = promo_wmark_pages(zone);
+		unsigned long mark = promo + (promo - high_wmark_pages(zone));
+
+		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
+			return true;
+	}
+
+	return false;
+}
+
 static bool can_demote(int nid, struct scan_control *sc,
 		       struct mem_cgroup *memcg)
 {
@@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
 	if (nodes_empty(allowed_mask))
 		return false;
 
+	if (prefer_swap_to_demotion(pgdat, sc, memcg))
+		return false;
+
 	/* Filter out nodes that are not in cgroup's mems_allowed. */
 	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
 	return !nodes_empty(allowed_mask);
-- 
2.53.1-Meta


