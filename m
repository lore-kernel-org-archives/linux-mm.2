Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 969F3606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=suVWL9Sd
Received: by kanga.kvack.org (Postfix)
	id 755306B05D5; Mon, 21 Dec 2026 22:18:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7040E6B05D6; Mon, 21 Dec 2026 22:18:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F33F6B05D7; Mon, 21 Dec 2026 22:18:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 325546B05D5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:04 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8B99F1C54DA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:03 +0000 (UTC)
X-FDA: 85570160046.08.058153A
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf12.hostedemail.com (Postfix) with ESMTP id 12FC340010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:01 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=suVWL9Sd;
	spf=pass (imf12.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909482;
	b=WTttS8nylSfI0UWs8xjt2Au7QT85NgDy185UDbV2Ora4pJpG5ZmqnnqS6918qPlmkG3ZtG
	Pr7eI/+cCduPbC3HvEH5ubOBD9mPzFr4qXen+EqUGsCVWIUjch6Phdr+leklcxdvCwfxlo
	eRiwWm7E3Mtj3tRiKWGCjDKYP4StFHw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qPT2taHTRLqHf74yO2BzNenEV2AczZ9bHqyUmUEVrkI=;
	b=uqCT4Gx0KeXuuwQl4/DALpGIIZXw4uzvGcE7/7d8v9T+JerHZ3WN85247kL34zV37kdTxH
	k5D/uMe7nmwBKTE7UkDSkx1a9gbUqz6esdVI/MaixXrMfv+IN79T6UDRL/Jyj+1L61BJvE
	l6LeIcVbA3SjAM1aRJBi5DNNqKJDwqE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=suVWL9Sd;
	spf=pass (imf12.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=qPT2taHTRLqHf74yO2BzNenEV2AczZ9bHqyUmUEVrkI=; b=suVWL9SdCQeinP2NBJpcsm1one
	/+RBwoD+6Il30p5zyHS+6X2rNZ4e+XX3Ws3aKR9zHboJZ+wl9MeiPz/X7/UOXo70jwEqAv+Mksy8C
	fhsGmx7YPLv2aMoCt2D80bl4XHx11Vs8X7eZRmjJYXdQhddQeOWIX+vDSdhi6wwtthXsf5XSdw/t7
	DKVrBJp2Vn3xf3RbLjK/hwU7kpFqRE+d2z1lrH1wNJIEGo36VWEz+pJFjPe08QwxaJhFYIwtP4Zqe
	KQsMefoXklKZ9J+Rnvn0SDl11x/vfYQ2S2Uoz783Y8Xv534vFDe4PcXk1+fF8SwAmkSkTxsG9RM0e
	Dv+BqU0Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO0-00000009Yg1-41dj;
	Tue, 22 Dec 2026 03:18:01 +0000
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
Subject: [PATCH 31/45] maple_tree: test mas_preallocate() error handling and range restore
Date: Mon, 21 Dec 2026 22:16:23 -0500
Message-ID: <20261222031645.121343-32-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: oj59p65edhkpwqd8nu1t36x58gihir61
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 12FC340010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797909481-347000
X-HE-Meta: U2FsdGVkX1/cSIA59mg2OOK3S94IUuJest3/Yhmz/GMI3vyqex2vS4Bjs5iAKht7F8XEfJ2IIWBJj+8JebVRh8g4riY6/UZhfVjs505TnhU4SdLLWOxiFjVzp7kZTP0rdUodJFenixJSegDFdh6r0ba2OxdI10uaPJtgy6qBBHzEAgNuPmfmtz+mzb5cHqVLqGZRwnTBTDYIpRsz4mAUw8T1FkbmaDxyQf9JWswdMPHhd70pw4NU+7MqPI83KfgWwG57OJlQl4qNgh/tzuRFjI872azKBMmhPjqtoAx7PSvcCHGcWnVqlUqEYt0QFSLMNA4fxsMH57QUzDTr+MNDb+csYqXZ/BwQoCWaej9DRhqtcDgokGy+Z06TBB6MSCih2RN2wiORhBsXlh2BrgrTrNYkKBkJ/F7zZzYcp57PFMonZMTdxy62Vark4nKfjrRK+u7PUlu3VcPe61vuge/3gV1f4/GU01qrHsJm+8E44c/OfoRGvekADZloEb6yj4VK0OlSCX6ItPbQMqbO1W+WKzNvoXAIMHPnmBkKRllglFkMikAq1Kg9jFXE9LE70o63c5oZeeDOyvjqNTa9vRG1k0OaVBGgky1a2Iho79iMX7ReDoHsczQ73ENLguEWB+tpti9y4AtQie8RW9FK7melc73mcqnAglsscCbUJwdhvv6+wwXX/YjE0jl4th/nVyZ9e1I+bMWtThqf4+GmFxk7I5all5D2A46sR7ZsYLr5zxzPDlRFp0Ix9+9g2fpcBb9JVXgvAMMqwGxu6LKFJrdq0ZX5FI2HOSUQWohFdES3PRA4Agap320QhsE0LLj+Q+hySTMOAToiybj6FKlt+H1Clh60ZvJcwsjU49UU6tPE6pB90cWEjpRSFx1jirrds+nm/Ym5c+XICV+Lvl4YJyHmr25z4C2BybQ03if0kGnVgfJVfQvlyIYIruyR5ZJbKALVyY4UN71tM5rS4vNnQs6
 POcScn0l
 r77GCLm18ZmHAVyKYc23YwFFDLgHN+JHCEfPd6wsJsI5cjz+MZ5Emzfz5SoYFrStns3E9WQnmi4cDt4/dhLEUp7MBsyvO1J58r9ljx+Fo0LSIda5370wb1WUA/XdxGJaez3me2N8i8g1tLm3R/XxRQJWEQ1Z2DAUw+723ARWMjq77tXUcTyM48cIPoNIdUbyK64On9W63mfWGSWtpflciAYn49WIFXz1eLwEfzrX0daN9AX0rJweAmosVZMKswZnNsNtPwXBpkwz2pdmlxhCIoUVXSVlIZF8fvH+Wj+Tx0PnAPzRGY+GmDYQU2QYZf/hrhF0GbhUHhsSEAoy+SNn/36I/m83FL6bvZy85ahtbjN3kQHzeSfTYCjOMypHKZmx7n5rz9ydXQQ4Oj4K443HFr6WQ8Oq0Bo681fPK5MCsjExBvsRmcph/X2E2ePZ7/Z473p4TFPFo09l/0U2H1Fouy9yBCxiz9Zub0kCMCMBnbQWUYdjjspQAlnoowX0B57LrKlMxtEnRXCgvkaxi7cE1JwqdALq7WwTEWt93Dqjl3ogRD42eD1zt1VkRY4bpvzg4odcc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Verify in check_prealloc_nomem_restore() that mas_preallocate() returns
immediately on ma_error and preserves mas->index/mas->last after an
-ENOMEM failure.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index e0b06f739cfb1..1c9f41bed7eb8 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -35840,6 +35840,48 @@ static noinline void __init check_nomem_sheaf_refill(struct maple_tree *mt)
 	mtree_destroy(mt);
 }
 
+static noinline void __init check_prealloc_nomem_restore(struct maple_tree *mt)
+{
+	MA_STATE(ms, mt, 20, 200);
+	int i;
+
+	mt_init_flags(mt, MT_FLAGS_ALLOC_RANGE);
+	for (i = 0; i < 40; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, 10 + i * 10,
+						10 + i * 10 + 4,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	mas_set_err(&ms, -ENOMEM);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_preallocate(&ms, xa_mk_value(2),
+				      GFP_KERNEL) != -ENOMEM);
+	mas_destroy(&ms);
+
+	mas_reset(&ms);
+	mas_set_range(&ms, 20, 200);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(mt, mas_preallocate(&ms, NULL, GFP_NOWAIT) != -ENOMEM);
+	MT_BUG_ON(mt, ms.index != 20 || ms.last != 200);
+	mas_destroy(&ms);
+
+	mas_reset(&ms);
+	mas_set_range(&ms, 20, 200);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(mt, !!mas_store(&ms, NULL));
+	MT_BUG_ON(mt, !mas_is_err(&ms) || xa_err(ms.node) != -ENOMEM);
+	MT_BUG_ON(mt, ms.index != 20 || ms.last != 200);
+	mas_destroy(&ms);
+
+	mas_reset(&ms);
+	mas_set_range(&ms, 20, 200);
+	mt_set_non_kernel(0);
+	MT_BUG_ON(mt, mas_store_gfp(&ms, NULL, GFP_NOWAIT) != -ENOMEM);
+	MT_BUG_ON(mt, ms.index != 20 || ms.last != 200);
+	mas_destroy(&ms);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+}
+
 /* Checking for no memory is best done outside the kernel */
 static noinline void __init check_nomem(struct maple_tree *mt)
 {
@@ -35847,6 +35889,8 @@ static noinline void __init check_nomem(struct maple_tree *mt)
 
 	check_nomem_heights();
 
+	check_prealloc_nomem_restore(mt);
+
 	MT_BUG_ON(mt, !mtree_empty(mt));
 	/* Ensure no bypassing of allocation failures */
 	mt_set_non_kernel(0);
-- 
2.47.3


