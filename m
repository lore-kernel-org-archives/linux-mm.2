Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6E80606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ewyzm9zB
Received: by kanga.kvack.org (Postfix)
	id A0D716B05CA; Wed,  9 Dec 2026 04:26:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BDFE6B05CB; Wed,  9 Dec 2026 04:26:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 838366B05CC; Wed,  9 Dec 2026 04:26:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 612BF6B05CA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:26:53 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 42F8A4034E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:53 +0000 (UTC)
X-FDA: 85523915106.14.E5FE92E
Received: from mta1.migadu.com (out-18.mta1.migadu.com [95.215.58.18])
	by imf02.hostedemail.com (Postfix) with ESMTP id DC77880016
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:50 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ewyzm9zB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.18 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808411;
	b=PoHPTorODEf9Wtnibw3WZPtapDqBjFlJx5p9bFxj1VjOPBeOSmunM/Wxjx0q+0bAboypaw
	qJ4a4I+ysHEhSuf64BO40sl4pANlBv2tvo9ZKUxHAXPqxH8eVVBCxtzZAXEPXy6wpZCaWh
	ub5u+47qz7Li+I/mPNVO2mO08zvg3aw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808411;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nbLkK+t4xLX81YjLlANNJ9C/3L+aRV9tYO1+OvKi/No=;
	b=wAb/O1SHolbspMSlBhUARbXjKxc1p0fBeF87qVXyu5Z3UXK2xtu08/B+OaTzCauwIMNvGq
	SFrSp0rDo3SX5Suzu4iTuTx7AxVUvfjPhbuAs9RpNPmnClk5KUN2+J3n98sG7hG64KmgX3
	scGMXbq5AsZfvFCVs86CuKy72MAkpRM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ewyzm9zB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.18 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=v4NHCa+qRZNYgtctX8K1ILzwJebubMklYM04mGKlHVE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808409; v=1; x=1797413209;
 b=ewyzm9zBAbH4Akgq9//al69ceOBboyf/fQa59veezhO09+KEt5KK8X6BFa0ZbEtVC9tdngEF
 a7wxlhLhMrzb5T9Ad1xKfPRtxDTH6eDR5x8wVlyIbFhgxGEjvKryMJcETj92NcTFy2EkMOqOxoz
 OKWyTbNhQjQCbUAGgg/iBmLk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8135746c84ca8acf;
	Wed, 09 Dec 2026 09:26:49 +0000
X-Mizu-Trace-ID: 8135746c84ca8acf
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:26:41 +0800
Subject: [PATCH v2 1/8] mm/vmalloc: use ALIGN_DOWN for vmalloc end
 alignment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vmalloc_cleanup_1-v2-1-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>, Dev Jain <dev.jain@arm.com>
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4o57murgireyge8g4khj7ppbgyd5cdsk
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DC77880016
X-HE-Tag: 1796808410-981853
X-HE-Meta: U2FsdGVkX19i07v2fHZCOBKF0fsYkaszedt1dXLA+aYmlBAx/Ie5oUQh02sesdtJc83hFWGvygyFwDVKmBnglL+XGyum1GvY8G4UxnC748xnv6jSP297rzb3G7ucacD8CGUA2lAUf9ylTmcaVEQUgwZDTZ31wItnVl7I5lxxmOjwM5YWoexI/R5vXTCxGGK0CduAgdtAUNd1IZq88h/OoI+V0yk9moGHan02h4/JhYlJ71yxL9YfHOJqPxMusyJI9U7PPVanPiF1WuggD/JFd8f6khjSYgKzulnkY1kg6vyOUmfQHBU7ZQcT5ZUf3F0IStDCYcHqN/KxCHU5uQoAwpp9Owo78k7ZyC2iJXb3fqORiN88v2o96N2/3fLrBZonBwUlEEXBvbd3uP4Iy4ZEKxjOpJdMK70bHwDyxtOo6K8tRdZWCglKoSSt/jDslFkd3ZQaJ9GBzVjtkE4B76Cn+U776IkwYtzdKr2KEPRWf3gTTnxwFV5VoZp9ca/W6kMnHr8R4LqwNcf9I/wZ2HIBjW6WU+juLAWcx8vpfHGjgSL2QTSJIW9/DQKkbag5+Bo8NY9xM45c7ZK5vKuUNWcUfwwSX3iIVAVazhmahpfB191uI5aMPsjBgWys/7sCLNy4Y5oBkH2iNQ5Eh8X9JOjYJywpMO4t8m+yVEl9W56vdRTeiAa845pebxAT6nsZgUVl+LTR3mPYXHMtt3mh43nPr8AWcLdrUwipf4HPrqQH8tr9asPErMvCZvwto8ceFNYOlmVz028A40A87VzrzkeWyN5z5/z7AHbpwTxdvtGEY2MlNiYoPO6l5sYXjoxp5/4qmYwGry09w1zjicrvnvMIaE4u8CdJ9/KZSPEuCJzlzICArihh4YwDMLn0AvD//dI/Q5gC9P9plg4vdi4kabNCz85l9xu5SyU5jyunwaaaUu1Y+rEwhBsc9UaoyNMrA9VKeIv57S6wydv2K52dyMV
 BBlkQnby
 qoc2PkDm5EZnJLOtnB8YGXDvDyLMnG88kpnUApshmFtxabOwd1cLQ3/JFTcWoqjIx8HYnYMlBa0mv3VblBLfBwyGrpHT3dHgf5xKtcVGSdyZizPxJKVBSz2I/2q7wtqNahSG/fjr/4TNWBtjpqje36+obbipEi8Egcr52NwDoiD9wqL3LqEqJkBVgWST00nSDqkes4Lt+arCMW6v4/ygXl3tL4xzPOTMdzztYy143QF1NI09iIJfvzEWNA5OQ+KYG6P2RXGkHZZke/iSuAMBIiPb0AYXSXlnNL5oW/tVGsmB8wasFT4+GjD8yfgeN5tgJ41EYQpsA3cTuGxR7dDK7P0fKZ+qB1phcH8mWzvAFuAAZ7D8/I0i0/Rfeh5cjyoKY394u/b53KEXmM59RZFc0r+NFpAQhlxGDLy2JEYvW7NcfYpdwJfvi8t1i3isNz9fzoImRzOM08ZSaiss+PilbkQAotBckQISN/mL9WrJM756shCZvHMQDWBwMJ0w8KtF++xiFcyA0nzo0OM5PTFsZSoj1abfKsRp/w0vwg0u80DtwxGePZa5AnCyWuDKFgMErFLfe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Replace open-coded & ~(align - 1) with the standard ALIGN_DOWN()
macro, matching the existing ALIGN() usage on the adjacent
vmalloc_start line.  Do the same in addr_to_vb_idx().  No functional
change.

Reviewed-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index ee722162da7c..8a566e916e0e 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2771,7 +2771,7 @@ addr_to_vb_xa(unsigned long addr)
 
 static unsigned long addr_to_vb_idx(unsigned long addr)
 {
-	addr -= VMALLOC_START & ~(VMAP_BLOCK_SIZE-1);
+	addr -= ALIGN_DOWN(VMALLOC_START, VMAP_BLOCK_SIZE);
 	addr /= VMAP_BLOCK_SIZE;
 	return addr;
 }
@@ -5166,13 +5166,13 @@ pvm_find_va_enclose_addr(unsigned long addr)
 static unsigned long
 pvm_determine_end_from_reverse(struct vmap_area **va, unsigned long align)
 {
-	unsigned long vmalloc_end = VMALLOC_END & ~(align - 1);
+	unsigned long vmalloc_end = ALIGN_DOWN(VMALLOC_END, align);
 	unsigned long addr;
 
 	if (likely(*va)) {
 		list_for_each_entry_from_reverse((*va),
 				&free_vmap_area_list, list) {
-			addr = min((*va)->va_end & ~(align - 1), vmalloc_end);
+			addr = min(ALIGN_DOWN((*va)->va_end, align), vmalloc_end);
 			if ((*va)->va_start < addr)
 				return addr;
 		}
@@ -5211,7 +5211,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
 				     size_t align, gfp_t gfp)
 {
 	const unsigned long vmalloc_start = ALIGN(VMALLOC_START, align);
-	const unsigned long vmalloc_end = VMALLOC_END & ~(align - 1);
+	const unsigned long vmalloc_end = ALIGN_DOWN(VMALLOC_END, align);
 	struct vmap_area **vas, *va;
 	struct vm_struct **vms;
 	int area, area2, last_area, term_area;

-- 
2.25.1


