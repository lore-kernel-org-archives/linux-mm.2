Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50B39606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L2HJbKwp
Received: by kanga.kvack.org (Postfix)
	id AD7286B05DD; Mon, 21 Dec 2026 22:18:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A87D06B05DE; Mon, 21 Dec 2026 22:18:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99DDA6B05DF; Mon, 21 Dec 2026 22:18:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 36FC16B05DD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:20 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5C7CFA015E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:17 +0000 (UTC)
X-FDA: 85570160634.09.75DD6AE
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf09.hostedemail.com (Postfix) with ESMTP id CE8F1140005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:15 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=L2HJbKwp;
	spf=pass (imf09.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909495;
	b=DdCI+qRc6Rz7l5R9ew13vJouOqfRsJmHgRtgA0hKZGNRLah8aSub9Czdab6F41ZZxAyPcI
	Ux/e53CeqrhevS8ZDlClhnE2DYEKFb2rRM5yTGkRs3bNfMQhpEw/9SMkmLXe1Luvzwc46X
	SA4KoyRMctdKr82vf2P8yXhX5wp39sw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v3m+W0qzAYjQgodbtQe1KIczQvVzTeMGyIhg1+8ry9A=;
	b=BSFbSh+LLmp65J2GssZTzyW5XPDFFNdDGj+n9DJ/6weYJ6Co5F0foVnFxGel7HsTC2rN2w
	TeUbRdZyyMJdzk0Ri5I68wbl1F993bF4E6F4Ol/huXO/vLXWora5NbntJG30eAtOic9vWU
	iytGPsl3Rz9lAj7j3nJlTE34DG8LVnw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=L2HJbKwp;
	spf=pass (imf09.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=v3m+W0qzAYjQgodbtQe1KIczQvVzTeMGyIhg1+8ry9A=; b=L2HJbKwp/Z14sgrETMvLyvwgUJ
	Qan3oZgmA1d4rLQwAdQK70Ox6XyzDVuRbr8b7jJCFTqdp6UJNCkjXnAD7ylQ9upnIlYAouiCcA7rC
	MzUi/3R1VsiCfsSR5ktxaq13SkbsDSQzQ1pMCCE867B1zdS7k58vCvj9GYL9hGmUVdAZ2gWkxGkYA
	/leyUwOza+CT0ZwgMTXRQII25DsrhpfsaFK8uFMvzicv5s/HswopKOs+OaG94n502F/LOPmSijsvs
	HQBMpLLIRK0DVhm77D+XM8WCLK+lcuDl0GEhS6MOtE7XLt0a2JATCQrK7jIMAaE+TNlXg9T0S5Jw1
	n5XcdC6A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOD-00000009Yl5-2PYa;
	Tue, 22 Dec 2026 03:18:13 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 37/45] maple_tree: test overflow and underflow single-index boundary resume
Date: Mon, 21 Dec 2026 22:16:29 -0500
Message-ID: <20261222031645.121343-38-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CE8F1140005
X-Rspam-User:
X-Stat-Signature: w5o1zfpsr797utewrwx64udry6opi7m3
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909495-979724
X-HE-Meta: U2FsdGVkX18pbImQOkdjDrSU71danypT6Qs6E7/47Rgnkzd/KkFz0wd4okc8sWnYofTxKIC848+uuv/UNvukKXPzBRYis9pNZ+IGNBV3kXGGKv/ZON0634yb2VGiHueojv8Ym4w2IdZ+2JSv37ZWoC+OMg+9aCQdHKm4b9g4kgAFLtyiKEzoIe9NnigxiUZU2QbB9xy4JxVE6znx0uBG9kzECebDAqeKZoMRvFjfJu1E36RuSlPooZn6QV/9Z8E8mtbDR6niEYMKHDoWVGyUEcgQ4Q7CxfA55msyyiGysShsCHwDRIXbwJOfQ82DaEBvWM51ZT84wLlagWGTQWlneET5LffHcfbC++/o8+OwagSUjQDPndX5fT0S08ePdH3blpGoT+OWNbuRKZrZL0ar6ruTpAlZBiK/8fA9ENb3o+oX6g/Sh9PjgFCwIRlfUfRSdJFQpi19Hb/W+b94QTOADJDfuQ3cOOO23o4UvvNszmIR/g+3cFCZ6E57teI4BChgGP/6AS9xic+AZZkP80TOCICtngF3fxeoSM1KxAOwbUJPjSbaEg2hWPCNAPWXY6hz0bsj3IUT5DBdy+wFRVdlvgKFPN56M5Mi3OOG9m4RnBLoLwDMHlvajYpCqBNjtscGHmHFv+retgGVjcMW66GoA1ovan4fHL+uUg/WlNqCRkFqJO8Bnt93snXKxQqhUcwL25JkuD83ILf0ZBsehh2Pob+kSH3VB1yK4pM9dMXyCkcQvav1cN5ulDT1r4YOKfqcoPgjZGOV7gEplCU2QMqDv+MbHkwgkn3Ki0SkrU4zqNOyyNxXrVFDXbaLDdUAy/rsIUnEVkfS1tAG/vyMmZisbF8Q3OezxGrKHZoyUHXycgcwsxsjYxZmoyKf+GppygOtUOmAuFcfZLmRyZqGjIDLNPLacgDg7W/TbSrIbGWisTfOPA5n8gMEbXGUZmRzKAf8R9e7PxrVzgGIso2Wbwz
 2r22u67i
 tT2kNQr17MdXOojkkjRvbFxjxs03bHR5SES+4000HYE9f3nmQo806vbV5Y8NO+31dRHGZ/EmLn55IVQhF1FQTYgkDZLXzhlGmNnB703bTaWRi218lox15y22VQgJeZn1rhgaLVwRiGTCM3dRqtcIQufGTZsxwzvjfmrY8JpxFKK5V0p81pLt+LGE5BYqOhQqE9yxz4sqA5iHdm2HsyFDRoDuC17ihyxFuY+pAICZ1DojF5qmpfydCnI4Ml8zLnlWmpkKQbwlpJfaGg4kJxwoSBdHCGbEXYUfEnZTNP/B4x7gPEZCTDYBdeWTWv2Ka/LB98juIkwODjkFT7v+PnR18X7Y0n8wPm0iAmVav8jve4PobFgby5Lcio+u6GKnU3uYNiH2ja2RXVQregOawFcyFqXcr100KGVTikTk7dLnMs+ZE8Ow0N08iRGGSpSNwnm+rLhwS/mpw/D1/9CdEMDk/CQq5iw3epWBS707JNtzwowk95KFeE1Wzw/d3hpCFnPn4TxsA6TObZQSupV2C3XgvR4x5Dmm97B2WXbebgYbWt70z0H9UQO3Idevhk0S/tjJ13XWD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test resuming forward and reverse iterators after overflow/underflow on
single-index and range boundary entries.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 71 ++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 1c9f41bed7eb8..34466c9b8c250 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -36629,6 +36629,76 @@ static inline int check_vma_modification(struct maple_tree *mt)
 	return 0;
 }
 
+static noinline void __init
+check_underflow_overflow_single_index(struct maple_tree *mt)
+{
+	static const unsigned int flags[] = {
+		0, MT_FLAGS_ALLOC_RANGE, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_USE_RCU,
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(flags); i++) {
+		MA_STATE(mas, mt, 0, 0);
+		void *v0 = xa_mk_value(0x10);
+		void *v1 = xa_mk_value(0x20);
+		void *v2 = xa_mk_value(0x30);
+
+		mt_init_flags(mt, flags[i]);
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, 0, v0, GFP_KERNEL));
+		MT_BUG_ON(mt, mtree_store_range(mt, 5, 5, v1, GFP_KERNEL));
+		MT_BUG_ON(mt, mtree_store_range(mt, 10, 15, v2, GFP_KERNEL));
+
+		mas_lock(&mas);
+		mas_set(&mas, 0);
+		MT_BUG_ON(mt, mas_walk(&mas) != v0);
+		MT_BUG_ON(mt, mas_prev(&mas, 0) != NULL);
+		MT_BUG_ON(mt, !mas_is_underflow(&mas));
+		MT_BUG_ON(mt, mas_find(&mas, 0) != v0);
+		MT_BUG_ON(mt, mas_find(&mas, 0) != NULL);
+
+		mas_set(&mas, 0);
+		MT_BUG_ON(mt, mas_walk(&mas) != v0);
+		MT_BUG_ON(mt, mas_prev(&mas, 0) != NULL);
+		MT_BUG_ON(mt, !mas_is_underflow(&mas));
+		MT_BUG_ON(mt, mas_next(&mas, 0) != v0);
+		MT_BUG_ON(mt, mas_next(&mas, 0) != NULL);
+		MT_BUG_ON(mt, !mas_is_overflow(&mas));
+
+		mas_set(&mas, 5);
+		MT_BUG_ON(mt, mas_walk(&mas) != v1);
+		MT_BUG_ON(mt, mas_next(&mas, 5) != NULL);
+		MT_BUG_ON(mt, !mas_is_overflow(&mas));
+		MT_BUG_ON(mt, mas_find_rev(&mas, 5) != v1);
+		MT_BUG_ON(mt, mas_find_rev(&mas, 5) != NULL);
+
+		mas_set(&mas, 5);
+		MT_BUG_ON(mt, mas_walk(&mas) != v1);
+		MT_BUG_ON(mt, mas_next(&mas, 5) != NULL);
+		MT_BUG_ON(mt, !mas_is_overflow(&mas));
+		MT_BUG_ON(mt, mas_prev(&mas, 5) != v1);
+		MT_BUG_ON(mt, mas_prev(&mas, 5) != NULL);
+		MT_BUG_ON(mt, !mas_is_underflow(&mas));
+
+		mas_set(&mas, 10);
+		MT_BUG_ON(mt, mas_walk(&mas) != v2);
+		MT_BUG_ON(mt, mas_next(&mas, 12) != NULL);
+		MT_BUG_ON(mt, !mas_is_overflow(&mas));
+		MT_BUG_ON(mt, mas_find_rev(&mas, 12) != v2);
+
+		mas_set(&mas, 10);
+		MT_BUG_ON(mt, mas_walk(&mas) != v2);
+		MT_BUG_ON(mt, mas_prev(&mas, 10) != NULL);
+		MT_BUG_ON(mt, !mas_is_underflow(&mas));
+		MT_BUG_ON(mt, mas_next(&mas, 12) != v2);
+		mas_unlock(&mas);
+
+		mt_validate(mt);
+		if (flags[i] & MT_FLAGS_USE_RCU)
+			rcu_barrier();
+		mtree_destroy(mt);
+	}
+}
+
 void farmer_tests(void)
 {
 	struct maple_node *node;
@@ -36708,6 +36778,7 @@ void farmer_tests(void)
 	mtree_destroy(&tree);
 
 	check_full_root_erase(&tree);
+	check_underflow_overflow_single_index(&tree);
 
 	if (!MAPLE_32BIT) {
 		mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
-- 
2.47.3


