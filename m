Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF9FE606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9rPsfyT
Received: by kanga.kvack.org (Postfix)
	id 49E456B05B7; Tue,  8 Dec 2026 13:12:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44E856B05B8; Tue,  8 Dec 2026 13:12:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3171A6B05B9; Tue,  8 Dec 2026 13:12:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 09FE66B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:12:37 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 53C18A4ECE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:36 +0000 (UTC)
X-FDA: 85521611112.17.1E8D0C6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id B2AF1140014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:34 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D9rPsfyT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796753554;
	b=nTxzfgmBqGPrAdpLVkHfFOCQcE4x7DsHUQx9vXP2+xfPz4J0wugOO0actZ10IcMJS+h63u
	dOaodHBjf5g+gwBwkq02u9krOdkzkElSnvHs/Y8Ha7YjAy/XXOpDCWeE2ymlSA35Q3FXRx
	qjxPhZOkIZnjEYmR4MploJzXE8veRXY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796753554;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ChO2MuHbVwMwZXVidD9Oa9K3wwRq3CSLmepy45Ne7v8=;
	b=vegmPjyB8CwcSg4qs+WMmSA+jTcFn2/rExvbNoT7WnTTySONDtBzD34Qg9NzPli0urAxYA
	hEZhcaeVXLvMjLtDY8SzSrha/dYD9+jlhz8FQQCVYnnzZ96hbMTbJg+GC6dIJUcbpDiiWv
	HQZqzXyxVpgx26CVURUSIXt5zizsFu8=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D9rPsfyT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4867B62728;
	Tue,  8 Dec 2026 18:12:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777171F00A04;
	Tue,  8 Dec 2026 18:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753554;
	bh=ChO2MuHbVwMwZXVidD9Oa9K3wwRq3CSLmepy45Ne7v8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=D9rPsfyTKTe/+Ug3OkeXwEZQ5qHwlizkUOaLs46ezRAOOj4WsY3W8PdyprQuhqvIi
	 ITfFll+xjhL+MucKM5EwHrfNi44Qpba17dWSk7t4+h3JF3D++LSRNOIETr4ksPM+j9
	 7QHlTA7iZKqmu19U8xGy5boBwEp/KMtHpuxq6u+j3BWfNeoUogNATXhIlTU6ZGIsfi
	 HX4pbOou0X8QbhWg3hx3+ConvU+maAM17woEmi1vhOpIJDsnQkJ28iNUkGpy8HhZN3
	 A1BAERwZeu1i3HYX+Ttd7Zh7Qk5KNOc0JIu5Ng1xrvG7irLyMkwqB1FWA5Abf6/Hja
	 b4xiXqOtwL0jQ==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 08 Dec 2026 19:12:04 +0100
Subject: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma folio
 when pinning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
To: Alexander Lobakin <alobakin@pm.me>, 
 Mel Gorman <mgorman@techsingularity.net>, 
 "David Hildenbrand (Red Hat)" <david@kernel.org>, 
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: 7en57mrd9inm7io75zm7459xmfjzs6gq
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B2AF1140014
X-Rspamd-Server: rspam07
X-HE-Tag: 1796753554-46599
X-HE-Meta: U2FsdGVkX18WxZE+a+zG4+2j2Kp28x+6H3eA65teM3q1LQGdU96CGBEQ2dJsx8rXCF+OZDSWrJVgo0VTBPUK339wGlH3Xz7WHrJTB5ISNoUVe7i7flAPNbjPFagw8RLKR2u4pfYPGCFPG+0vo4GzxWDG9FYeJpgXkS0ALn4eYooAtk1lfIU6oXBIUlu0yWtEAi1FiQ0bwrCSTLd5f3Kcq0EzKYUSeyo4WGYIHA5+5xuzr4V2aKplF30k7DdYdOtF2l9wDl686RUfJXFDehsinm0yJhuzT5nPA7v2IuNOOZGzx77LF8Xi5MmUggl+xNix884bH/gRC5msJ5sL+IJiy5KQt1YcEbL2PaUY6P8wPLuFQfxG/CbBPY4ceRieNvcoKMLl9QhIQZ9v+GdgZdxKuJBUmgHhC27RzcnN0VE1b1pnpzklwHxTEn8RYbJ7r+jROwHkdVgSiVSmdnhZk7UeVFCrGfBfHxMMhmHx+sLNpDvt+nirnFwHhyeU7QU6SQVhx/l6WT94SpG7fiQrSyfpBS+esipk1uBmyIMASzmnNpcOxqUkLOvHHIqYvJIRvKAp3eplUyHI3Q0fRMEO+RTl0LCBX3Ovg1J7osEh4nAWsE1vRwAyf72ETbytzKJ9Ole9vUbs+5RmelZIsWflYegLrF7gMkJNuXMuuX5VciCMOYNEv8mzP4sTyyBq/d4H81F5Or7HUc80WZ/5LsKQJBN6LgG/6yJqegsqYcST75uxTVtBRhrWG7lLoHjga2srGYkytpoFkHVMwunfyP2u1nq32vBrfWZpwT3n3v5UY6Q35CK8dMZhozqKdrjzDVAAMt7I0NozUlDRZzcLH+6ySFRkqyHus+8m6sz2cIGOqOcmN9SHPGAGo3KUIkXVioo2KmlKn47VkOj/MK6PDVqJFoTqN3uhU7sYcyQcu217WKZzbvArcx4BW0lK3Cr5jsTD5rhe/IyRQJxrwBAIFzRJS+j
 +ZHShkej
 w3gkYgU3QxTBYvNz3/r0q616ybwZYupPo/I2yRPG10YHcZXSWsTwRhC56I1zdBqDD+FdvEsIDRDhG3MGxxajJkkfjx+SaQUvhuq9t8QjEMU9A0UCmxwuywSMuIx04IEFEu4VeHBW6HcCIkVF3EYOZkG8k9DBWzu/7QU0rudmpOrw8QE/CBC6cCdVLQ0ngNbfvlQOZSqZ/9efFDxEtHMsRFIdSoHUfQQexI6hJv207vXekaTdFl80+wkt7kyLYT/j4606SnTL8LKkkmQrXBFRtgOH4VbgP+hSYOqG7+cqeWenfStoFcY+3F2+/lnDMeYqCoFe3yzSjfq3ZSLOWEo7qtASbBFLlwkQxTgB+h4ZMeOIvNOFROAu33XQBdEdEnvFgoEOCLpt0Dan6484MFRxS5tqyjZyqmSbxrN3Sr21g+in8/Ko6Mj0dcCEr+uBKiU4qN5K8tpGS0un8bwixtCLsjx1a5V3v1Zt4fthuDdHI6KDpN+HaVs1OWDcEsvMS0T8XW1Se79vvyMfgZfJzzpYPx7UQmwDXTFufe83BvcwjfRRK8ibtnbJuZwxPIyHmq4db9xEc3+bgtUY2ROQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A local LLM review of the fix for [1] flagged that with hugetlb_cma we
can also allocate a folio using hugetlb_cma_alloc_frozen_folio() when
pinning, but these folios are not pinnable.

Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA range
succeeds, the pin also succeeds instead of a previous -ENOMEM.

This however doesn't address the case when the folio was already mapped,
so the pin will still fail in these cases.

There is also a user visible effect where pins can now fail with
-EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated or
hugetlb_cma_only is set.

Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE mapping
fails to allocate for COW, it calls unmap_ref_private() to unmap the
folio from child processes and then retries. The comment there notes
that a child may be killed if it later faults.

Before the patch, a pin-triggered COW in the owner allocated a CMA
folio, so that path was not taken. With the patch, when the allocation
fails, the children lose their mapping and the owner reuses the
original folio. The pin then succeeds only if that folio is itself
pinnable.

[1] https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b

Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic hugepages")
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/hugetlb.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index da5d04edf7c1..664bacc41d59 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1364,9 +1364,12 @@ static struct folio *alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
 {
 	struct folio *folio;
 
-	folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
-	if (folio)
-		return folio;
+	/* CMA folios are not longterm pinnable */
+	if (!(current->flags & PF_MEMALLOC_PIN)) {
+		folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
+		if (folio)
+			return folio;
+	}
 
 	if (hugetlb_cma_exclusive_alloc())
 		return NULL;

-- 
2.56.1


