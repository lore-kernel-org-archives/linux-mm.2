Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32C45606A697
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUd3ZGZp
Received: by kanga.kvack.org (Postfix)
	id 24AAF6B05B9; Mon,  7 Dec 2026 13:25:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2227A6B05BA; Mon,  7 Dec 2026 13:25:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EA466B05BB; Mon,  7 Dec 2026 13:25:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D4C266B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:25:01 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 69E6CC0A74
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:25:01 +0000 (UTC)
X-FDA: 85518013602.14.FDCC249
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 540784000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:24:59 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fUd3ZGZp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667899;
	b=x81qvaV6ZTVj3zMYVb6yxVji2SNUfIwoh42fubtE08qJjrdCgDjie31+bsLan7jbtRb9wi
	v0isL27o1dLawjJwe/nH/qz/pPuUidzAS6ONXza5VoGVOXKCanYwdVDOP8bLdtYXWKeKl5
	wIVpI8TqOgnQtoFUwfMjqSTzobRul1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667899;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WaL7LYv9srak05Jhk/UOeqqySj8AzdVgpUYhtZ+UCOs=;
	b=KHF64uxotLDKl7ZMaLt2yX/7F5dHswwrEzETzGBm3U9xnHj68OnX8Fkm9shiUmkjasljNJ
	pzb77fxFp5hXSGJzPigqmOkOZRuh9v/OIArIm9rLQkMS0BkjO17FSsexvpDM60ZGLf1CFH
	VEYslxvWbKT8muAVC2pN726LrbdT2uc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fUd3ZGZp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8944540108;
	Mon,  7 Dec 2026 18:24:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9741C1F00936;
	Mon,  7 Dec 2026 18:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667898;
	bh=WaL7LYv9srak05Jhk/UOeqqySj8AzdVgpUYhtZ+UCOs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fUd3ZGZpA16k4ViVkaT9FLnbr/EaJAL8ZLTcv8lHc+aULWZ+lXQPI5mPaRn0Wqml2
	 C9ujd4td+ho5vZMatfUn5gtVkG8fwKHLgmeVt7rv7GkFDn1h9Ilwe2fQEmGh8xZEwZ
	 UUasrQWX6XN0wkDb77LJMwkOQFICcnu1y6V/AJcMgOSq0G0cq2qj86gGTaJX8n1hQQ
	 vxVPd2FgD1HknYZOGd3EsPVFw8m4pqqzGJA0L/2vJkJK9Dy5v3bq9kKkDrJ8WPttHC
	 h2GWCzkX71q/TSmhKmbN95nMDY4bGDBnObE+L/26+rLOKi5qosVG0PSuHX/5fLtWTc
	 gtKEt2I1w9nUw==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id 933D7198004A;
	Mon,  7 Dec 2026 13:24:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 13:24:55 -0500
X-ME-Sender: <xms:9fkWa2Xbefkwk1FZlGOUBRKUdtfn4aINoixqTpSjyFgynqUimnIX5A>
    <xme:9fkWax1g0a9Tb1Rv1s_BL33BcGlQN0yaIKiziYzDPJUoDtlrV9sBT1t0Yjlmvksu5
    CV7WfW6msCkReGRtTgU6D_DH2HnfE6_LY7FGlM2ddkfbXR_TlbLRhHw>
X-ME-Received: <xmr:9fkWa9PumtN77aFD0T6Vkr067mDv6wa6RPUV2iOl-YhvSWQiQQchotc5-Ac>
X-ME-Proxy-Cause: dmFkZTE2QLxZ/PufktRNZNWZD78ifO/yCn+N4nTiY3QkGp6NrSl/gu+7Djg26GF5dn/6XB
    szOVD+vRKodxOL7hfNv/S9/rLJv/kBNIiNpfilAWoSv0U3lFIdLjFafZgl+S+U8JAKusHE
    GP4CuIg2o85KFVIzyW8c5nQRfe754Npvb4ISIQLbApPvhW4xnqBCy+H7EBG+vhvepzNKLu
    Iw7eml6YgngdK6qenxKV0fSd/iARrEfkkcbpnxws93pJWOhdB03+9DBV+As+PWqSEkTsa1
    y0HdHHKdAT4GiJbNkxC3dZgMDAPpGkoMZypjObpO1Vk/zMBdl1SaxOz4bSTnOchZjEkOTt
    hpxsYwnSN61cNwEJ9T4wKPx0AkTPK0Fm5BejVwVhEjtqQCgFSDsELB1WfU76rU1b2O+S6n
    ZRJR8oRaDChWjUVJYs9+05CBqMrB2DjMM8kDj51TbnNcuhXwrkfGV71KpnbEnR+1lKmk/o
    6XCV2TsQAJpjlBq4QEHfZPKPxeBuc3tFHnJQ3kmcnVf/WvgZaAC/NJuJdHETxhGx4J3gUK
    dbLmoE22uHeDW3UuaxqElUzXD/1/BxU/AgGK1SfkJNkH9f2Jy7e03FkgfkVG327u8j4o+B
    RPkQhPW4RpCMvwmgNs5zC1J/kkZSIjs/ALKZdYuPo1PDe3X6kyMTpGkXQhPg
X-ME-Proxy: <xmx:9fkWa00Z3-wfYZ8U_Etru2O2v4dX2XSJz5zgCPMCR86gbH7FYbhYHA>
    <xmx:9fkWa008AZgdJPjXhc1BichICBXq5uxowhVYGA5p_Wz_SAwbpDie-A>
    <xmx:9fkWa68psw2zF-uy-f223YdyJiVYypNdEp-CasmFFpik6Nk95iBgEA>
    <xmx:9fkWa4bgIwVNBlUFHQre3Bg3V_uVOc2n6f7Da45hgDI0VGI798VToA>
    <xmx:9fkWaxzn-e5V9ALB4VW7VMPJCvn1axD8p_X2TAiFENKH3FpOdYvCPEkF>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:24:52 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Dev Jain <dev.jain@arm.com>,
	Rik van Riel <riel@surriel.com>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Mel Gorman <mgorman@techsingularity.net>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour ALLOC_NOFRAGMENT
Date: Mon,  7 Dec 2026 10:24:37 -0800
Message-ID: <20261207182441.2810512-3-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 540784000C
X-Stat-Signature: wx187ju7qbparhy5y438dcna5ah7iwrr
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796667899-244724
X-HE-Meta: U2FsdGVkX18wCgShlB5AlugqvEUWb42gZBnyDaibpWlCk33V3tTa4+TKDb1J9Rck9yJUVHVqD8dp4ykHq0Uknb4/B2QpbjmSlffEco1JB77uxo23ciQJy9jVbPXiSTB/vsVrrUI1FwFhnfxWxGfA6rTABaICNhXYLJ3JtxKfbB2BjASOPmVfN0fihw/W92H7sQOGdFiIq2/MdpkA4mIxWES/XgfxTBVPbpwL6B+0rpCa3rXjj8xw1dYiVNDlh1hgLAoxwmf9uNNXoERSGNshWXhEjA8otN+57IS4y2iBgkr+6TrA5XJ/cUsq1SnF51wQu/1tsfGgAM4Cf5NLDy8wv8/mZAKg6RivSVP5lUH/i4vJUJLH0rb4uhvEYRefKRwOLkkLac3a/fq88sposFXpdzDM/17YsK3AabeqdSrUO2nYnVeHuCGqFmHcU1VVJpOI56BWTkVxS/th8sBY5O0qM4k2RAuQoMshYKOELE4Cypj9bBSUPjaFY7lv3mccF41c5SD7+H9O5alkuLnhFi9i/QBFJSw9SGerVdKAAMKL6sRy/bgBymi4hAZ9TRcPSrhAxpVosFjVm3goa2YxfEVBeG83VO2BYCzQPCyT5WZUTELxmLFarrwW6RSNt+JHukuvPoHyeHqH0Qihg8ZlaQZHj0yJ8739sZ82ffY/l0bLjuuYyUiOxljfXk9RkS8pDqa+5jBHrVBNh72fOl2JAJrNkCgCb4SDGd3xrzGA173Y5i0MBSaLAo1kOLbUagdWygKVJUVDtYkoPocFMJL47ik0a3NC1frs57YG1BxXmsj3l0snQASDyqYID1PtlXqW8HpI1FChCoB/ee9h59q+wyf2+3enklVrL9oYNaQ+jTjhmzifmlIcEG3BBGxV6A5ki0escn4vbJohgoBEOmV3GeksG+1jYbPLgG5qqCD2Q3wsABjUqN0pWvnKw2xPhR28sQ5WKzU5DUkftG1qKHQfMQO
 PuvmviTq
 LRTkMuTWnd/ufXabS0H/o7S41aoBe8ZCSgVommEPHFkGRTs4xNybqSQ1y6ZEc9qU+Gump6CsCbqsdImSQj6NJlN6lMeLyDnKeF0DTZvzXxKrU5SWi4f4SVADe94/Q6IbYzgJRln65fh4VKuwxxNjemJn5M4olaQ5cn9yJnkFPZ6a2MsEpbHlSn5s6+oUlwSKvksjn4ZzPd+8/lFoLhEUoqsFhd8EeNEPj5cMNpHEFvCeMauSoyIMbEC6z3QJamRv7++bg9XoYORi2BDdDMoOLNPDDOrZzz024R4J56U+0toh3uAyAuLMJ9U47KM9pepaoAHUwa8eyoXdA/4IX59UL2Hp+C+x3M5ycSz30g0jWSzx5LSxkg/kzpnTK6rSQK/RUDqLVbJgwuLmS3/ZsvArfZFa6vy0Q0I3LSdpgfUy7NH97zLmQP6n9+n9Yk1k84po3RR6kbuMbtLzjqHp6w1NWuUhaTZN0CAzIZi8hmVXldEJjMqpMIpbt3VYvCetGSs2pRIpBa/Mppg+fvdCCQFKryA4ukpQ+kuYg7OeQ/2R5yHACyOQTZnwC/kgGB3T0gZlqt9IL+o18g/mbXxJ9Sj9Q1mn7Sw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With defrag_mode, slowpath allocations carry ALLOC_NOFRAGMENT until
reclaim and compaction have failed.  A request below pageblock_order may
take a page of its own migratetype or claim a whole free block, but not
steal from another migratetype's block.

compaction_capture() ignores the flag.  Below pageblock_order it refuses
only movable blocks to non-movable requests, so an unmovable request can
capture a page from a reclaimable block and the other way around.

Under defrag_mode, order-0 unmovable and reclaimable requests compact at
pageblock_order but capture at order 0.  They take the first page of the
other type that compaction frees, mostly pages it flushes from the
per-cpu lists.

This is the mixing defrag_mode is meant to prevent.  An unmovable page
in a reclaimable block keeps the block from ever being freed whole.
With slab churn on a full 16G VM, 9 to 58 pages a minute are captured
from a block of the other non-movable type.

Pass alloc_flags in capture_control and apply the rule of the freelists:
under ALLOC_NOFRAGMENT, refuse a page below pageblock_order from a block
of another migratetype.  A whole block is still captured, since the
freelists would claim it too.

With the check, no such page is captured in the same test.
compact_stall, compaction failures and throughput stay within run-to-run
noise.

Fixes: e3aa7df331bc ("mm: page_alloc: defrag_mode")
Reported-by: Dev Jain <dev.jain@arm.com>
Closes: https://lore.kernel.org/all/2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com/
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 mm/internal.h   |  1 +
 mm/page_alloc.c | 10 ++++++++++
 2 files changed, 11 insertions(+)

diff --git a/mm/internal.h b/mm/internal.h
index 887412565150..b8b16ec8fa0a 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -903,6 +903,7 @@ struct capture_control {
 	 * original allocation order so prep_new_page() is consistent.
 	 */
 	int order;
+	unsigned int alloc_flags;
 	struct page *page;
 };
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 0d637b993df0..0bc2c81fe8f8 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -739,6 +739,15 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	if (migratetype == MIGRATE_HIGHATOMIC)
 		return false;
 
+	/*
+	 * Under ALLOC_NOFRAGMENT the freelists give a request below
+	 * pageblock_order only its own migratetype, or a whole block to
+	 * claim. Do not hand out what they would refuse.
+	 */
+	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
+	    order < pageblock_order && migratetype != capc->migratetype)
+		return false;
+
 	/*
 	 * Do not let lower order allocations pollute a movable pageblock
 	 * unless compaction is also requesting movable pages.
@@ -4224,6 +4233,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 		.zone = NULL,
 		.migratetype = ac->migratetype,
 		.order = order,
+		.alloc_flags = alloc_flags,
 		.page = NULL,
 	};
 	int compact_order = ac->reclaim_compact_order;
-- 
2.54.0


