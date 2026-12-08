Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D64F9606A6A3
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU2+5HQ+
Received: by kanga.kvack.org (Postfix)
	id 08F7C6B05B8; Tue,  8 Dec 2026 07:14:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 067406B05B9; Tue,  8 Dec 2026 07:14:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E98F36B05BA; Tue,  8 Dec 2026 07:14:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C988B6B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:14:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 473E340C5F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:14:50 +0000 (UTC)
X-FDA: 85520709540.09.5C8A346
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9008320004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:14:48 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qU2+5HQ+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796732088;
	b=BMdf2qZ3oNd4G0XMkGdiduJVm0A7T+2DtC0yel8+W+LDETvE1W6S2IqhOpjhsYfGzNu79A
	6Ca4nqNOn0PPHAj0bbePcNtswhMI2eV3fYiEH1iwV2jM1jVHeLfiENdFuWN9AwkATCid2Y
	WuSXG52k1eivOModtwSK1CXRRpkdr0w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796732088;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=YRXerg3g5O6qIDKV+/tfFFtJyAgeHG8WZDOpRn4Nvd0=;
	b=5SL7pNKNNhkpZ+1VV3f5yK4fBuSke+KL1ghT6DlNCBXgFvqfg251IcySa7Kn1vbv5baMMY
	fBTH/lelyL1zcR9baDIwnPxSQyX3FB2rkSpiu4b7o16N948Z2pyDX6oA6Am0cHWo6U5pgc
	tdqyqIteK+su0Zm3UYS37GZC3Vih+3k=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qU2+5HQ+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ad2c6491fso502946eaf.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 04:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732087; x=1797336887; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YRXerg3g5O6qIDKV+/tfFFtJyAgeHG8WZDOpRn4Nvd0=;
        b=qU2+5HQ+PGkrwjKN0H8IxVsC40T4QtD5aqDxKdEYUMbnnqJJpzs9837E+1FQz6cN+w
         a7DSdLqsQ5NLmkqgN5rknpz7w+pSQL6CWPwBm67f27JpwtuLO61qXNBJw2oGZFbc/oIz
         FNVknasSD/Tad9rzsHsCKe1JW73dVv9j9ZJNnc/gsuk6w0uAc+HOZImYHwWtsvmHHdqS
         sK5HXZ2IeCqSwdxYUYMjCd+mbjgyTOgik8GZ/IZaRVE1gJbFza6Tx4Y03oVc959CWwWJ
         IfIjkhpmAn1Pu22DFDqYafycH4fRqnYeF8dQ8qWtbTn2EZUAhzTAjuIO6tUVJRMK5Mqd
         WYJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732087; x=1797336887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YRXerg3g5O6qIDKV+/tfFFtJyAgeHG8WZDOpRn4Nvd0=;
        b=vibD2itFuPhqht9wiNUraBVgfImBVoZohrpLXWfaKnITaUIX8gyVdIS19GrpQNuuRv
         AmRYznq8Qf7D+Dm05HEAsRvc92WsDrYMAFFmExzaj47BRlmeuyzHPtwsy71PpkqkLi/G
         ZVP4JzH2cPe+MYGDAg94PCXwQU6xskbhicp7Uob8ylFraPoYmYze6bKXRzJfEp9jjY/b
         pWSEVl1gEEbK3mwWpW56HCXx+mvN6yRnrxvxGM64muNdCj3BWU+PeLhwMn9G0jM9vj2l
         WOcDcvBtoXpGukmTsyC56w/3zgU/dHgZ1qC4dfoSEonYPAjrG7+UD3Z7+yQm797rGx0t
         W/ow==
X-Forwarded-Encrypted: i=1; AL+hErFRt1Zw/YobxFbyJ59Y5ODi2I5P6j8QL3M6+h5IFgw26HGz2BHy/vCygDCjd0omuqcHV+QAQqQsww==@kvack.org
X-Gm-Message-State: APuU4Z8wzaAnvwzXa9FlpNjVSkvrysPgx2tB8djaYbh3auueiBsr23ny
	xq5iEl9K00l5Kn9cQR96ukhM/0UwAoOiYpSMg3UUduysuX/DufFqyh86M/65rOsI
X-Gm-Gg: AZFdTZesfIHYhnzQwTfP7IJ3qgfOaFv9Z1LcXfKe1IDXn/HSFmJluECpGsAt1qXpKsr
	q1oOsC4vLJWyetR/7o9Bme6N8vNYvUWek4duiDysent6+1sqUCwZmmT8gTtk5XNkMflfSaQqvj5
	SGWx0q81ab4NAFAb65gO03uS24uSNgmgX510vmEba9KpMyJC9pBLfHnnpBNnsTqz7DuFP56kypT
	pX32jk4sRRGTcAzm6ofrz+3NGaMBF4HuN/jH4e9uYb6qOAeXhDMhO/uvPegxbZKjEHtdUBZbaFX
	Qhym9CYxgavtlij4kMPJ2Y0i8x1YHotlhVk1R3BUdY07WycCO+PRbNkNhdYef5yltiXydK5AfHj
	2z39xik9N03LD3UVDX9wqKXW0dQ43FbiSOy8mvPxnyCi9uPPcFj3IFykg4F3iTdOQNtFadWNBBb
	/SAapGFetEpQlQBR9R/KbWCCWVRQnMbdgTJhPIC2ZrPfKfEOtkU1CeOZvf2B0cwo2G+euzRInNd
	2ohMllLmxSLby5NOLV5R2eY3kSTcnG8AO5LEgELqVcMlzRmZp3IlAzqcYTTNCq8iB3aNVPJRAyI
	LRVR9Q8y0x8F1gs8j6bZ2eiQuo341G6mgk4pbhLEv5f6Wlyx8Hyus6f7FuPo
X-Received: by 2002:a05:6820:813:b0:71b:80a3:1048 with SMTP id 006d021491bc7-71c1ae4dc34mr1818897eaf.16.1796732087515;
        Tue, 08 Dec 2026 04:14:47 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2c::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beee02c30sm12545346eaf.0.2026.12.08.04.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:14:46 -0800 (PST)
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
Subject: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while the node has room
Date: Tue,  8 Dec 2026 04:14:45 -0800
Message-ID: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8zag8gyuc14kcskcr48da5k8n9ew3tm9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9008320004
X-HE-Tag: 1796732088-965381
X-HE-Meta: U2FsdGVkX19UhYbTqMb8aKdOaj8SyzFM1WrOvovT+uCcS181DLvW16IC+QPc8QKcgRdVkva6pSibP24Oh8aZf9h6wtP2p0EXVHbsh81RXMsT7q8QBW5+bNA7Z4bGvLpdWskUl+5+BVurr8DXn1i/OwwI7JoeV5Xouhy5hkWKgyAmbuLRX2eR7Pk84zBrOf4XHxZ/TFOLxmsrDQXUezGyeRx+nUvF7i4AGC1UgBgeU2eNCipGTcDF6MmzxsqS3L2Z1AtvB1i2ASxjRF6IGhMDc6I1P6W8SV1DZl6hVXgFgzfnwiUOuQ2ZD2t3QTmn43EBf1JzcZvxNkB3lm//3HKYpaLtxWilhiYeRYWLg8/Fu2ow4JFE8S7RuBVGu68XG7LfHBAqldms8FvGPxV9lc/28NSaRsc+vTfRw8NwSGUxn9ZaGttS49IYSCH6d0TK79FfuqUDxnaEyySk3eXbpqJe1Sh0zPhRgW5YVmDQETiSWXcTyN0Gp62eDwyaR6kxLmUWeY+HnmQV+zL3F++id1TO6EADmAtajobSfeYbZKx4TK3B1Yl+sET9GxTZ/jhC1uYD4lTAdoiXQE2vnBV8lLb302amT7GgbOsM2Xf8gWRw0hnCg4nIl6QQjSfIX4gSU8LBbebGtnp6c2ic5Cfs5NfCfA7waVGDg8tcQ5OzXIRm0u1ItMPqlnX6J9dwdl2mrTFue0o1oZbpTdnSpCvfVtKPejNocij2wFwbZKYrhueWP01YfYlsnlBzJSdzDeokWxn8vHsWGOL8evH7G2tMGLvew6/MiNgd1Y+CWyShbQsHE+6/6O7cZJ55X2W56b028zJAiDZTLLa7cdecqhaVShrsnQ5dmE1sOc/mtIcAY/GIbeiIjSNkmZsU5JFhcIH6BCMP2id8FqDqzzEz2B1ZHtDtx/dMox6vUIP4FKyqRuqQ/pQHF3z6x0w/gGRbiJNOwzWSQ6FyL3lqHXZ9H2Sqjt3
 89PXvWeY
 VfdHtaIhFFft4CMEv1OKXUPsDX7r6wakep3hJWU4fYjw9scKdxqWZXY4xU+vm1AVJqtjfhgoSeeB7Q12SU6BUXrSKklw+X31t16SLx0WmixgtHr9+lXOQtF9QSTgGocDQTAHSbQLRuFtgAo4JLR8DGx69Zjtn3b17icJ3yTWTV80LxaVjPQqYa7KC/hKfA+MIHS+o2LYAQ++UWqoIOhSMyR7rd47d4G2CDjQ5kzJQlH2hFSZy/xq3Lj5JWdpU1PDasQtAn+Q4E2LUMmMRgZtZdxpwMCccrtVw/jFQml84Atow7l+pEywaxpKPwp8y47dR4ZuBbCrp5ermAyBxIBPClCTNTRbJkongAJRbaYDASOxZVMxvNVBag/b/AxSYNhFoQNXNBY0Usf79m51uDTK6IA75BRyiwWr1sTjvFNXRfDgO3kvB5hrX+HqsgP5prEcHw4I+KpQI5ZhQE3Qsn1NoQo7GckPpcMCWaeGB9/ykySdD7yLaahVvkNPCizrWQnl+hcdDgbU0wI+jzKcqSBlg0jy16JD14UJ0aAUl/I92wSgpzjwyWksbnHzn/ooKgkVpEPfR21Fay4PS06xEWyIq+8z4av7nj5Sch+dgsegB6rEVX25GAIVucoQPw3ROQ8sZ9aIhXoCQWmy4ePvVc6HdCUHDx+bnpj1waAjSo7+YrWTQSJfMQRKLyilZJW9Rz+61b0zq26GNmfZlzapwLSoOqnK02p0lllMzhbmt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

The tradeoff is that while the toptier node has room, cold pages that
the memcg already has on the lower tier (e.g. from proactive reclaim
or earlier pressure on the node) can stay resident while warmer toptier
pages get swapped out first.

This still leaves 3 participants in the cross-node aging process:
proactive reclaim, kswapd / global direct reclaim, and memcgs that
cannot swap out.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
v2 --> v3:
==========
- Made sure not to let the watermark underflow. I opted to leave a
  comment there since it wasn't really obvious to me that this could
  happen.
- Wordsmithing

 mm/vmscan.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b8628..ddaca0d4806f0 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control *sc)
 	}
 }
 
+/*
+ * Demoted folios stay charged, so demotion for a memcg at its memory limit does
+ * not reduce the memcg's usage. Prefer swap over demotions when the node has
+ * more free pages than the promotion watermark, plus one extra step. The extra
+ * step keeps a node that kswapd just balanced from counting as having room.
+ * Proactive reclaim and memcgs that cannot swap still demote.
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
+		unsigned long high = high_wmark_pages(zone);
+		/* A concurrent watermark update can leave promo < high */
+		unsigned long mark = promo + (promo > high ? promo - high : 0);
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
@@ -250,6 +281,9 @@ static bool can_demote(int nid, struct scan_control *sc,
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


