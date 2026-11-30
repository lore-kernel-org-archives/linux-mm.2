Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1A6A606A332
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mK3wOlq6
Received: by kanga.kvack.org (Postfix)
	id 0D05D6B05B4; Mon, 30 Nov 2026 16:53:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 080A76B05B5; Mon, 30 Nov 2026 16:53:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB0B16B05B6; Mon, 30 Nov 2026 16:53:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8656C6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:53:14 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0DC17C0C55
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
X-FDA: 85493136288.10.D8E5658
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3BF05120009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:53:02 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mK3wOlq6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796075582;
	b=r4MIKyQcfchVpix/H7OOzcf//usY0XmfYFnyAsX6ypm9OivIOFS+YF97zs0m5LCJgzcaW6
	TtcLeZNM+eqLuYnucf7s/EacEKByywDk/T3bWuIMMKcjyI+4VlcGGS6xaZJc5+QW1xi1km
	/dFT5GP8v9fY63eWe9xZxgYe22BSs3U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796075582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JX8POcBsagax5eeiRFmemyANi0pWF2BYsLGSFu8gGYk=;
	b=2PNJ999DyIuNje6lwF3fFY5beBJ2ccmQ2QhFX0c9jf4zz1P9vJiOBEO1WgNZUyIsYUXsqZ
	vmOghDXgQaUvJao7EUwb8wYSEqGOdWQPVbs8MEgXtePdzFLiI6MZj6fShblkrVUE36XBs6
	C4bezzI2qxGvUfdLsOTfnYJtdE9/eKk=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mK3wOlq6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-70b875f6f13so8312803eaf.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075581; x=1796680381; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JX8POcBsagax5eeiRFmemyANi0pWF2BYsLGSFu8gGYk=;
        b=mK3wOlq6dl0wDj8tHJTlVMIrmp8JXc0I1WjZnUFww6PGDAwJb0XmmRgg0sDX6i7DPO
         uuELECUZDvdEAIGiOWBRjFBDKDLFPVr6254eQFav2h5sMmMF0PgGyfYNOBJ3VjXr8+Sp
         aV0xqHQY7Mg3XHnM53FUx8ql9FTGoNk1nJ6fkbU8QVKYAS0hMHElt6oFdQ2eLC0x+2rW
         J2MY7H07P7dBq8I5nUAI7VfTRav/xLQ4ZMVUIvYfcHxkxuDLGplj7iL9TTfRSjq/grq6
         rWagokI5LjWcM33SckLU2BexIl5GnOk0fJKpgkaYckFFzDPI55cZ4qMmOFO2Q5QXZ1Hj
         jHQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075581; x=1796680381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JX8POcBsagax5eeiRFmemyANi0pWF2BYsLGSFu8gGYk=;
        b=YiZwDJm14sIG7DgFedZeyaD9eFHKwdoVdpwfVwBBhrKfZ+3tLDZ8y+l5Wd61Mfp3Eq
         tt0tn1IRm1aedmxy00VFTp3+zGnJTMBsUgdkkSIvFz+m2UMSY9/R1Q4yDwqS/5jqmCPw
         9y0qy5Ghc9Eoq9LJEFR3iYFsz34ea3Ta7o+qiGP/j55jMD+cg6fm/bYr24aunC8gvVk9
         dWVTcnNJbPdlOEq+uNNk/01DxLAeLHNyEWSDSBvwoq3g0bQNxMar6AaHynBQTJaoG0S+
         U2jG3qOG2hH2R7cG0ZhF2mGWm08PsEQ4A0hlBN6A0jnCZwPRiQqyuacY8Y2sOWwKHtEe
         K0Cw==
X-Forwarded-Encrypted: i=1; AL+hErEsY4RqQwBn92ebicB6/YnlIG7b58DWMqlmcO+Zy7UKQC+1v2GqerCDQiSyv5E7FPeuMErfaimgxw==@kvack.org
X-Gm-Message-State: APuU4Z8lGN3zWk4P+mRmiMJOQqmkt58VtIahhHRrPtKSpY0BEjnr5ce2
	/dHhAa0BLx8FXuMwmwxLqSXuSn4AXyObt+lm+aKf81UJA0CJTPp0ECD0
X-Gm-Gg: AZFdTZe6E0dT7raDBr2zDlHzQYWKRA/VJFO+k2ygBE182ngJ198GK14BuxzvyOhb3Vc
	U/mq1OdzlCK+8+W2IWhKo4nudMWw7S2h0l03AyjBf7UtY4/aaM0lQVqzcULN5jANOQ5mUwdGS5D
	ja7kV3jCDCIKtG8c2DFbN5anm8H/PzSBD0Zztt3OxCbVrvhUbSCBlR08OMoj68DsPFPzd2J0L7G
	w5x+v1U787b0WtKj3OkFXJmz1t09NEdBzSG9sBURj9M/vNdF8JDnfplgYYDlmL8A+iWPh1ib4wW
	Wr2MkrBGgjO6DhIAsZFg9GfV/naXtuHRyOVmARXex8yXcVzW7zDeFsFCyAYNxq5+iPeCcm1Zv7M
	HN/Kc3vtgON2Df3RPaHAt1dyQH7nh7vIuNdlQA0HHtsfQTnghSqbD/IqR/66H3/OafjMnXYZ4aX
	NUQP/ntmkXZ7rxi9lzqo/sIQn8Mlt+eax1uryFYbS1KpX8SZwfmZ0xCpl1C+k6reWP6qplqyGYE
	cOTAiUzuu7ZWt0hjOKpMpE6D5xBRGNEdV2q9iTDlmVctXsaDuQInkM4D2qreav4IuhDhLTitMHL
	A9kgelyeemQ92w5dEtVX3iil2GzaQbsplHsCf35PNklyNlMomdtj/f17P7sm+K0MTAdibuXa7zA
	Pvq0XTg==
X-Received: by 2002:a05:6820:619:b0:71b:7de2:cb98 with SMTP id 006d021491bc7-71b7de2cf33mr17582304eaf.82.1796075581306;
        Mon, 30 Nov 2026 13:53:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:70::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b37ea818bsm24296695eaf.1.2026.11.30.13.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:53:00 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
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
Subject: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim while the node has room
Date: Mon, 30 Nov 2026 13:52:57 -0800
Message-ID: <20261130215258.2202513-3-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gfodcj9kmgtmy1putrxzfcqhpyucwsk8
X-Rspamd-Queue-Id: 3BF05120009
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796075582-530390
X-HE-Meta: U2FsdGVkX1/2KicZFpJnnbU328L3vDuGMt+uGMUgTAFYRafSCMHockqnS38TA6C+fYscC9f9oB8QW5QAj04gg1+y/OgKSHPU0F+arAOHkA9DNi3cVAvAAly0Va/4zXZ/I94l4j/IiZI/buZTFeksRsZNLTe1ndAUrHXMlvXLlKcuPkVg31xGGoUQ+A9/U0HeAKREzf5Ay03FNPsfzio0TPMMK6JfVrPJSEIKK2Uo4KjE5NKCQNIQthd2snKZiGaOT9L4wLJjfOLq4Fa3Ke7Z2HHtaQkeQYgaQfoHOcZ45Q0Ij/RX6p26HvyJeemoAWZ06yNvS/MRsuNvI/fKI+G62f2QLDnDkzJ4LZnxqOOngeYTzEJ0wR3yV8CSfdkTKOM7DRohb5PGjY7lmk8bKY10awMcT6jLoISjcfeRKLRalVHn+HSwp12O3Hs/Bq7iIorj0foYpAP+eRp0OyA1TN7UzIEGJKYgyTV/7kTLCn0CxSv6MFcsWFkbC7R/yrv0twEGT1YZ4hamwGeu9aJWX9gocFlQV10oxgOltOP8BUvXxyAsxM2uEUpVZVOfi5rhWhXA78ZW131nc3AtSFJh4KOpW0gNWq+SxTiegJjlR/O5u/7ZHcHevpsahrzbEyUXHQcaO4Ajc0XnsNXNARGf32DVS6QhzEnsPVZ8YfRvjH3UTR50vEsXk+IjmTjIMtKBz3cpeL13i7nvaePNgYfJ8ZvSnRsioNftixd4JkfCt3kdWnZtPfs/PoYIxDSpdNM3fI0Vws1kMOpEgHftFUhHt56kvf6HqIdke9ggAVpiHtfStr5+QN0IcziNR6IESRMOLEJH9rkFzQQ4xrAi1babRfIqNZoz7Q6Uf9olEOtzDtXARj3DOmMb41xFU1ZBs6ZIGeAulzNZFtL3JPvoubi+yD6sjDEQiYtCyuHaTJcHtB2E9h7/9zj7EIpwcUlr3pb+W8xTdBEmy1Gec4O3Fphimj6
 189MCRGw
 FQ117CAqA7lxjF9spnAggorCAZK3QTH+xvICh0Jr2Re588CJc8N5cKw6LS7ygeZU1iiWU0O3KWUPEiMA+NOboZFzrIS47yGznd5OXU3mf09uePj2rMxh5qzZ/z9SO+zUsfUvCpt4pck+AkE6dTRSOrzQwE/RBJE6cbadl/Fy9lg0D0vGysE1VfW8XnoOtQcGKi1+QDD3vEun8Jc6hLIsaj1tJG/dX8OVTnZC8ZYdHgiePxjTH+TklngrUCvrKy0Uq9/i8xKyxRVD07bQB+h6JRuk3MVr+TUeblw8wOrWzpS0eRCZD1lFXZRb50XgRvjWVvNg5/7XVdfQEoW4hIkZCkIW27h8iGpu3qmi8svUqpmSz83IfxBwFwwR6S8zKc6YiGq2wOEzimP3ovI+V9UzNLD1g3fCfF1fntdM+A7rKyZhP910op6A16LWxEr723jxwmWBtxExjqzmFOIj+kd467IFx12aSYonlg+DDq4vQykMELVWwqDcHMvE+2fSLW97+FAQ+L8pvYrwj/GU0I7CebE6EppgjHrijl6Ck3q/km9aLazkBivgzZpPdCeyESftXJKPfJc3JVZPPuvn1QbGD02jXg/uq0m984Wwl1QO2gp6Jn5v9vBR2vb3IGlE2c12yCCItzEncoPcHIeKHRwDLzRjtEfDUs7KicqZ8dNurLatl7LhYHOKo0oOCgJI9nUQoWn/MOUB0H7ukbPP7Y2TRGCYh9Tei8w/TN4tX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a memcg hits a memory limit, reclaim demotes folios from toptier
nodes and only swaps out the ones it fails to demote. Demoted folios
stay charged, so it does not bring the memcg closer to the limit.
It still counts towards reclaim progress though:
- try_to_free_mem_cgroup_pages(): If demotion can satisfy the nr_pages,
  pages are not swapped out.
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
node that pgdat_free_space_enough() considers to have enough room, as
long as memcg can swap. This is the same check that promotion makes
to determine when the toptier is full.

This still leaves 3 participants in the cross-node aging process:
proactive reclaim, kswapd / global direct reclaim, and memcgs that
cannot swap out.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memory-tiers.c | 3 +++
 mm/vmscan.c       | 5 +++++
 2 files changed, 8 insertions(+)

diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index caf28ca662f75..57a25cbd7741f 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -305,6 +305,9 @@ bool node_is_toptier(int node)
  * advantage of fast memory capacity, all recently accessed slow
  * memory pages will be migrated to fast memory node without
  * considering hot threshold.
+ *
+ * Memcg limit reclaim does not demote from such a node either; see
+ * can_demote().
  */
 bool pgdat_free_space_enough(pg_data_t *pgdat)
 {
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bc7579d47f9b4..cfd40771b4bf3 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -250,6 +250,11 @@ static bool can_demote(int nid, struct scan_control *sc,
 	if (nodes_empty(allowed_mask))
 		return false;
 
+	if (sc && cgroup_reclaim(sc) && !sc->proactive && memcg &&
+	    mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
+	    pgdat_free_space_enough(pgdat))
+		return false;
+
 	/* Filter out nodes that are not in cgroup's mems_allowed. */
 	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
 	return !nodes_empty(allowed_mask);
-- 
2.53.1-Meta


