Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EF1F606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+eyjn2v
Received: by kanga.kvack.org (Postfix)
	id 272376B05D0; Mon, 21 Dec 2026 22:17:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 222766B05D1; Mon, 21 Dec 2026 22:17:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EA326B05D2; Mon, 21 Dec 2026 22:17:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D82196B05D0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:58 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E81F2A144C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:52 +0000 (UTC)
X-FDA: 85570159584.03.511121A
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7098C14000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:51 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=j+eyjn2v;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf23.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909471;
	b=XQH4Kckh4J8h2QcNE4RhxkkujFJyzTh+E9jYAb9re18ykqYred03+6piuDTw3IcjVgaaKk
	1iIvVH5Vs6r8n0tmEZCAjcEsIDmkTM43fEPn+kzpRgY4V03/97ACBrzz3d0s1X0PpnAzq1
	TiDlS5UmitXsUbGN+jdM7a42bwrNj24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909471;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eLjysP5QicOKGjOdsigGQ9KZhFYi8MPaAStjJOSEoHY=;
	b=3acg4u8WI66MLCU0ic6XtN3dlgna4AYO6hZ9Z6ozL0HkEa4OzkkbLW4Z1Ji+Hwi1NSgTQo
	i7J6Ampt2upyX2eFFz2QaZye3aTO9XdR01gF2MWq2ykIBbxV9NhqsW+Bx+UX1UdA1oCYqj
	EmX6pxrW6DTzQmQlV6Bgt/jEbYIg2oU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=j+eyjn2v;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf23.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=eLjysP5QicOKGjOdsigGQ9KZhFYi8MPaAStjJOSEoHY=; b=j+eyjn2vcmjILCIYNZOhReG5Jv
	8BuDpCeVAnpj5qm37uH58KqvPRks4ZDXgi7STBynI/a+k7Az4YfJJiKrTVfS5tFgoBiLc/AR+tVIs
	hiZmHzUZFz7AAf+vtIp7MrBbN806eSF+Vb8Zn+4ffuLJJFvobDF5x6vAumqtg3YCs/6wnlWM+hBqb
	NAETBKCI5yRfBfsieu/BV70sIuIHZ/AJwY/M0/V64zhAZChLwAn94Vd/s/mL9X3LRfrrFID2zIRPW
	0rO5o7hRkVDUIkbZRf3Wgbf4KmUwbCc72Y+h9f9WsCoRjoT6o/s7wYqfEYypn9XQxXF6k6O4XDzYX
	gsrqLl8g==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNq-00000009YbK-1ZRf;
	Tue, 22 Dec 2026 03:17:50 +0000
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
Subject: [PATCH 26/45] maple_tree: test sheaf refill failure in check_nomem()
Date: Mon, 21 Dec 2026 22:16:18 -0500
Message-ID: <20261222031645.121343-27-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1if3y4q6osu68p7trf78oaejrtqit7up
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7098C14000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797909471-706611
X-HE-Meta: U2FsdGVkX1/2BjXXKTw7GiIY65jL5nTIVhqNe9i/yW/5i4o4jubJAaD2VPA0RyyBMYbKZUkCUPh4x6qEDBNOOKnR9veQSZNAOzIq60aBaYnLXTdp2STxeCgO0TvXDFDKs5raCMd2Vwa4YoZTwMA3WGirbolDzLlmKb9absWPwEOFSFrALXIZG4zcuPHOsdkK/TjKdL+lnrk6NjwvbMlBG5jNgd4xUw7fABz0Cha+wW5uN9spAqyVeSUB4vHRdTYNyYl+xSwnYt9Y2w9XFx4cc8/Q0WQjsucbyf/5Ko+qxYC/GyEMOcy5XZQDsA+i0XGzSZMM8s3OvyLxH9TI+ui4FI4/kcUlbkLrAMypoVM+h+RhS8sOHGSGKaKrptsgwRdBHr/YB/tTSMIRZ59q8uCZEfwVpwFHMKv0jScliyKK1bGZ9xZKSJDLTejWXcZXHypH43rwqySlLcU28Ku3diduQ1bNrJaVAPQngGlXEOaimiGwlPTeJJy91gSqA96Bz/zHTu+wfl+VTiAcVLyJxaWaRxuZolm41K+o7IBSMAHFJOyaNCckwgiDJtWdCGHtApHNjPM6c2sjFUeRYatCTxG/7+i1cieHVV+N0VP86kC2zH06KbIYbOuQ6WxH7kfqRNzQDeDO+PP+JtK+AX5mSTKSevuztZ3EmkMwA/2X/fMYvwFPSxo8n/x3d7CyNZIRIqFxiHYQcsDhKxZYJndvhkclFk/r0ApDsVPGXuRI+1MFrePIszKIzFBqj8nO09oOb7/zyYmhvcxNa8h0e9sfzhVsiOceGU5A1rtKCpalIutix7whio6KoT17gBG/qSvzOrNMQ1oNcEP/NTejMOP5Jp3mdjvK0g74BxCtOemjVZQesrWurOlBg4vt4GTB7URh3YdSibJzmaH8JKmOfafpRUBC+P6zjQkk40ndPs8ULiQBySgjJ7CG6uhmLeaJXyvf9ssuYGp0bMemBwgJpVNrKRX
 fzm7tcit
 vO78I/DqejomJreGKzJcUFN3dKDINGBdxhkVaMrkmPCVN9bECAv0HpkTsWvlfeuw9OKHVHYlzIcVWqSBgsrWQjl8xiT3SFKuE5Q8ytrS1dr1ufsDIGDT0EzsmqzPmk5js8PMlC5Zq373mlXauiV/jgY79DSQ76Go8Y/ZqOIPt2UEvwNC0mjyi175hpr6B7WSYGDs8BXzaZv5pEapJso6FiTjqgh7s5++wzMRVZYJK7F7bdu0eXjG4qivAIBm+4wwGCdmNnqF7UaKdgA4RakN8oWDcDOZl+ZDuh589BLej4uzEg2FOJWZ5Y+gdI93qZ1d3VTwJjDbjjrFUWkv4u/dRSAkpWU5BzZP10fhh6e4B17OGQlrj9YT1o79/hipZyPT2eTehkhYSbTaU44z6mV5KdjlZ7ANdaiB8KOIfvoxA4fOc9C7+eW7AOCjs0sqBW2WO3hIlpdfy37VpoixJ30Pkz6eIfw9YBqFdmHoz5H56Xjy77FjyU8DmN1JBttLu5i3fnNef2FkfYmb+AVqDVaiX9f61Mhh34Pl5hSUm/SBUDNzP8a/kpoIj9x64kSPOw5quKz/w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Verify that mas_alloc_nodes() clears mas->node_request on reuse and that
mas_store_gfp(..., GFP_NOWAIT) returns -ENOMEM when refilling a smaller
sheaf fails.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 9183243480a24..e0b06f739cfb1 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -35813,6 +35813,33 @@ static noinline void __init check_nomem_heights(void)
 	mt_set_private(NULL);
 }
 
+static noinline void __init check_nomem_sheaf_refill(struct maple_tree *mt)
+{
+	MA_STATE(ms, mt, 10, 500);
+	int i;
+
+	mt_init_flags(mt, MT_FLAGS_ALLOC_RANGE);
+	for (i = 0; i < 60; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, i * 10, i * 10 + 4,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_preallocate(&ms, xa_mk_value(999), GFP_KERNEL));
+	mtree_unlock(mt);
+
+	for (i = 60; i < 6000; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, i * 10, i * 10 + 4,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	mtree_lock(mt);
+	mas_set_range(&ms, 10, 50000);
+	MT_BUG_ON(mt, mas_store_gfp(&ms, xa_mk_value(777),
+				    GFP_NOWAIT) != -ENOMEM);
+	mas_destroy(&ms);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+}
+
 /* Checking for no memory is best done outside the kernel */
 static noinline void __init check_nomem(struct maple_tree *mt)
 {
@@ -35850,6 +35877,21 @@ static noinline void __init check_nomem(struct maple_tree *mt)
 	mtree_unlock(mt);
 	mas_destroy(&ms);
 	mtree_destroy(mt);
+
+	mt_init_flags(mt, 0);
+	MT_BUG_ON(mt, mtree_insert(mt, 0, xa_mk_value(1), GFP_KERNEL));
+	mtree_lock(mt);
+	mas_set_range(&ms, 5, 5);
+	MT_BUG_ON(mt, mas_preallocate(&ms, xa_mk_value(2), GFP_KERNEL));
+	MT_BUG_ON(mt, ms.node_request != 0 || !ms.alloc);
+	ms.node_request = 1;
+	mas_alloc_nodes(&ms, GFP_KERNEL);
+	MT_BUG_ON(mt, ms.node_request != 0);
+	mas_destroy(&ms);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	check_nomem_sheaf_refill(mt);
 }
 
 static noinline void __init check_locky(struct maple_tree *mt)
-- 
2.47.3


