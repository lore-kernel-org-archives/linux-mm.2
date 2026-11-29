Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33AAF606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 14:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klDBowhS
Received: by kanga.kvack.org (Postfix)
	id 572A66B05B4; Sun, 29 Nov 2026 09:38:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 549386B05B5; Sun, 29 Nov 2026 09:38:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45DE36B05B6; Sun, 29 Nov 2026 09:38:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D5F156B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:38:29 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 59FD7C088B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:38:29 +0000 (UTC)
X-FDA: 85488412338.26.D452735
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id B7908C0003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:38:27 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=klDBowhS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795963107;
	b=dA8rbKoVAtNXFfXNxJI2vNwL9ot4y9npFZiVzodqHoisTjSZJAYzuqSPNJn3EAvk1PL6vM
	gMp7RuPA3w/VOzt1vSppDlgSfBaT/z2+7rWNdquyDzahtxryU393bxK+DOIDeSzPe8dAQG
	Rb1Mdn/DZvYi7OUDhF9afDy54x9uH+g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795963107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N1X6VrhZ1a53SxwK/SvulcuMxwx5l8tT4riurO22ats=;
	b=qnah+nkOHZ76wceojXYfWEBv9Hkh8dFdLe/43OowOLKQ+YQN+wZOlxlDfcPdYP7QTWqH1+
	aM1wr+GGs3UzSDH6/Pdp0FerzXO8AUvHQrqtNIOZxeEsdGPydmBD9e9KxoMoalyv/mzogU
	wPNpSFLY9SXHZvpJdoVSHtTaQRJw72A=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=klDBowhS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 037B660E5B;
	Sun, 29 Nov 2026 14:38:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8128A1F00898;
	Sun, 29 Nov 2026 14:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795963106;
	bh=N1X6VrhZ1a53SxwK/SvulcuMxwx5l8tT4riurO22ats=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=klDBowhSdXe5s1gWG+QnRNzI+9TOpiwR7cpnGt8eTz5kcpsfd3FcmqanXv2lzksxp
	 K+8dStRezybFj8IujnAOazFI+ALZlM/ylFsrogFdj+PGTf2hLTTV6L2TNPVJrsXV8O
	 B0sSqwGOaN3diFDaTrhI9aeVpjEgZG2M6CMSV8iYpPkVLH4mb8jAUOCjcvhhNzy2bB
	 XoL2QdVWtiQwh0qTA2Fc7SCvrsk3hKBmxtaepoQ1KuumMIFeIuxurtYdgm0ej2xt69
	 pEvbGrizo6zsNp+ZdU93Xlb2PyzOKmxrgkrbo19tLYm6zIjl0S4T/ZXIjY1TidkOHF
	 Kh+xuVlOuiNdA==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mason@kernel.org,
	david@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	ridong.chen@linux.dev,
	yuzhao@google.com,
	Barry Song <baohua@kernel.org>
Subject: [PATCH 1/3] mm/mglru: count all generations as evictable
Date: Sun, 29 Nov 2026 22:37:57 +0800
Message-Id: <20261129143759.96221-2-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261129143759.96221-1-baohua@kernel.org>
References: <20261129143759.96221-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: r71wt4uf9xdyj5py33h46e546k5m5s8s
X-Rspamd-Queue-Id: B7908C0003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795963107-264709
X-HE-Meta: U2FsdGVkX18rBA7xgIfWbqXHnjWaz4jFtsd5wf3R0MM2Ij16cofN8NlhTls2ccckTSuasMkOgPN7GWWRRL/5X3IdSqUwxhQogOd/CND4qc8vIZmsxXEttO5M1nm84d0GuTMSToZNns3XrCkefnvi9qaW9BfPkzB8ivG7th4owQivsDwWfgmyY/zszHvqYcEz9itEyT+lvymms2JbGyfFeBYjf+AEo8n0xDtjoor0ceRm/3ob29O5RuqB4glrVLEf1cJ03N7Od9kpHNlVDbOhxkQhpa9PMj57RGDvyLz1hgWUTd2cV50ajrXwoXXHr2Ntyhsa/dtAx1JBt0ABLMcZy12KG2VNfoH2FtOw6099i1n7OO5NlHOKakaiSKSY87/HEBizicVisOdQW9lgzL7fQedsj9aFft7/KUHp903aiBczIwnXr5mGiSisA8cvBaIjvf3K2A0WVg43fjHJ4pQMGdVeJGxdKSALMdpngZ2pWxt3YavMVJgBdBr3x9xlwJkEAT+X4P9iYdaGFASdCAnjIeUi59+EFQOkQ67kMsKCC6sryq4skdtF2ncXDsHqh+/xsI+UlihhVpjn2zlOknjEO209hG7ucCZDDlsODsjSgME5qbzkiKnstF747UdWod4uu3QD+KTY1/3/XXbPwMQ70nwpY2tI0sttL8mS843oQtrDsZYfU9eIabH7jOVwcP3wg3OZJz87O4pl3dDP98DrESLgMzjv0JU1E+YrUgfI3z/l/Tuw4Rj8AyaMEM970ggyBHRc/yNvUrWiF1q766GrzaEDWcxuGPnrCeaDBp4yHlnU/+qugJUb8pgccCDalhwUT/Amku4JlA8G3b51pwdwbv7hTREs6qEFDg9QnMrOcdxUiZIBC3amMvAKh3sq4ofUSOfIT9QZH6PDluUBlJqHrLEHfGWAR9Ue2VedSeusOg/iUN3Gie2kCcMER5gI7AwUAhm+2O8tcm7LCCOkLJC
 05Ph+CF7
 KfqSZzhiCefXRyE2m098f5BrGW0PHqRIqYNlxuRJoUTeyeEPknyh2AwNsHihS3YKGEEs2YEtVDkVT+vgiTJsjkuoRH0TflrHmnGe7z3RpksoSsjwRahgOVAiLya7kaVpvJz6nnqkiJhmrB0Iud/geji2zA4qOdnzhMgwc3bs1B64ohCbNIdMNYh/SMK7Lfqp2+Hwb+0aYch2nWJt+o1Qf99j1mtMETAKSKCPWdeV3nYsJdPWCUZE0GLSXWRQSBnTw+pGaROsww4VyqV6fZbkjQ+3dYa3/ZAmXf6yd0K3b7RuPXaYJevl+t+L4lh3OuCBccYWuMB+gyf2vLN2JYCwiBb87iOFH82BA/oPWCbM5jKY8dQnwW/DoC97hMMLwHLh70tcLGL/JEf9cLrkg2aFRu14NZFsxC79m1URfpZxsaXz+zHAl2lrBX4nVuzsmoQ+3Qp6ExJPfzcYbsxA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

With MGLRU enabled, clean page cache that was reparented from a removed
memory cgroup can stay unreclaimable for as long as the parent has no
other evictable folios on the same node.

try_to_shrink_lruvec() derives its scan count from
lruvec_evictable_size(), and with a count of 0 it runs neither eviction
nor aging. lruvec_evictable_size() adds up nr_pages[] only for the
generations from min_seq to max_seq. That sum is complete only if the
count of a generation is 0 by the time min_seq advances past it.

But try_to_inc_min_seq() ignores the counts: it advances min_seq past a
generation as soon as the lists of that generation are empty. A folio
that folio_update_gen() promoted is counted in its new generation, but
stays on the list of the generation that it came from. Normally min_seq
stops at that list, before it reaches the new generation.

Reparenting moves each list and each count to the same index in the
parent, where that index can stand for a different age:

    index (seq % MAX_NR_GENS)    0  1  2  3
    seq in the child             0  1  2  3
    seq in the parent            4  5  6  3

    folio F:  on folios[0], counted in nr_pages[3]
    child:    folios[0] holds min_seq at 0
    parent:   folios[3] is empty, so min_seq goes from 3 to 4
    sum:      nr_pages[0] + nr_pages[1] + nr_pages[2] = 0, without F

The fix used here is to add up nr_pages[] of all MAX_NR_GENS generations
in lruvec_evictable_size().

Fixes: 163bc3d68c9f ("mm/mglru: restructure the reclaim loop")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[Barry: Rebased onto mm-new and added comments]
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index cbed395955d4..60c416819c57 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4272,8 +4272,6 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 	int nid = lruvec_pgdat(lruvec)->node_id;
-	DEFINE_MAX_SEQ(lruvec);
-	DEFINE_MIN_SEQ(lruvec);
 
 	nr[LRU_GEN_ANON] = 0;
 	nr[LRU_GEN_FILE] = 0;
@@ -4281,7 +4279,12 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 	for_each_evictable_type(type, swappiness) {
 		if (type == LRU_GEN_ANON && !can_reclaim_anon_pages(memcg, nid, sc))
 			continue;
-		for (seq = min_seq[type]; seq <= max_seq; seq++)
+		/*
+		 * Reparenting can leave folios accounted for in
+		 * generations outside [min_seq, max_seq]. Count
+		 * them as well to ensure reclaim makes progress.
+		 */
+		for (seq = 0; seq < MAX_NR_GENS; seq++)
 			nr[type] += lruvec_gen_size(lrugen, type, seq, max_zone);
 	}
 }
-- 
2.39.3 (Apple Git-146)


