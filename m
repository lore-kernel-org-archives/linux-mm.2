Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7DD7606A682
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 06:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JvVpIoAX
Received: by kanga.kvack.org (Postfix)
	id 92EE66B05B0; Mon, 28 Dec 2026 01:20:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 906876B05B2; Mon, 28 Dec 2026 01:20:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 81C476B05B3; Mon, 28 Dec 2026 01:20:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5499C6B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 01:20:05 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 89399A03F3
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:20:04 +0000 (UTC)
X-FDA: 85592391528.10.749181B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id E5FF5C0004
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:20:02 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JvVpIoAX;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798438803;
	b=BCfLbzJ/IHdMMY7NyMH2ax6XsXfQn4GZQUeJdzP5TO9UAk2Nd1LaKEjayXbXlQtwa88iwh
	/JW0TLVBtiNzMlsgdfWQw2Y7Kl1cZgTRcCSFLKNpJQeneO8+uFhUc22+ZgJQLRFoUoVwPd
	GabGNsLe+5OYH0dr08xb/QW+en8zyTA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798438803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=TSLZJYpJiRdIga5L2o6CbSrfzsiaZz/jW0lxSY4Ykuo=;
	b=xz3az3Qb3rF6SrN358sKvSkC0Cz/Nnphkh379rF2Kuj4Z3qqwYLHz8koa+UTb03XEoy1L1
	zxPuKMwl2dUj8v/I2373svCn47JWqQRhUJgE/P0mgy4oEt5JHGmDT+ZP0/P6qLXPVIPqDL
	V9AuB4mbroHZ9Ejrni7kIjC0/ANFYEc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JvVpIoAX;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CDB65440B6;
	Mon, 28 Dec 2026 06:20:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A853F1F000D9;
	Mon, 28 Dec 2026 06:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798438801;
	bh=TSLZJYpJiRdIga5L2o6CbSrfzsiaZz/jW0lxSY4Ykuo=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=JvVpIoAXDXJ/4y+fe5UChLNSunXN1y2TxI9uUfd029Riyma/YR8NexEcKIMs3fv7D
	 +qPo1c7UgSUpSizbLYlESvOXQlrhJF7eS27PxwV8oVLZCBk8kdZfsYHz9fZWN9PQSS
	 OXSwfaMqnaKhqABbrh1qnnwwmU1UTH+gx2H/JydI=
Date: Sun, 27 Dec 2026 22:20:01 -0800
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>,
 Nickolai Zeldovich <nickolai@csail.mit.edu>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <503805ea3c6d40ad98477e440b5cb446.2@linux-foundation.org>
In-Reply-To: <503805ea3c6d40ad98477e440b5cb446.1@linux-foundation.org>
References: <503805ea3c6d40ad98477e440b5cb446.1@linux-foundation.org>
Subject: [PATCH 2/2] xarray: clear the parent slot before freeing the node
X-Stat-Signature: mwhgw5y5sf6eu5wxw3k1woxkgrgnwghh
X-Rspam-User:
X-Rspamd-Queue-Id: E5FF5C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798438802-181289
X-HE-Meta: U2FsdGVkX19Sw2W8rdoFw/H+7TR9S5zT53NzQyw0QBz39E0e7nKmhtGi/Lc1mR3ERGEtUjFr7GKsSuc/ssEe4+zIQ8D52W09IeW6JapUjeNxSNfIG0pa2XQkmSFvAUDuVz/Zt4H14CqVKQrxTul4aUifzg+54MFCZWEwUPgGrD++sDV88I9SGZsW5Xbnu+8ToJpsXatsxtwAd++KcsYXhvfhQM8wYVvKdladb6SMLdodNJqa5Tn+uAxdKqHhW9/qUqny/H8+p8oVaIBhYgRfgSMHYDFJ5uTa7A+a6cbgptorFndu1QX2Wmf0xRKL+lMJ0sSFb9iHFe1gCItzwoT0bRZaJiw8u4peOKP/HQ7jWFtXauBj4h8QDuHqBm2e9YwLpa2t5HKa5Rie7F9Q0PQ1R2GYAni8s8ygwxFVNhLqZ9/rXIE+r1wawC2cpouyoxtp9mOg3WJ8Yx+aOpxdlPw68duYnCrSS2Yh6ltEWuMTgsLPyN6Ne8hTBfWg3wnzHArJhopQHbGHMAkPFNZhdB32mWQm5kHvPgijqGwQIjkoeXn5gyY39KMGaE+JsbP+V4s1qThSaqEncPyE7uHYQjEGgqYBiT6tX+TzHePRnptkOICBwtI9PPid6K6J8Kcx/XW4TveZXB8eXGRFhk67k3xpO1KqC6Y3Itd5/PHAvMcnUzy+GzHQGcn2vU/Y8R6FFCigEfmBoe8riJdCnnpP84pQWMrZayCwXJkwe3EcStyGT0vEz07PcwdsYZ5DTj5qWsoLKbVIin8eF5A85Shs0nu5zth3Fpthv0NTPVwfNGrbnXjI2DzOre0EggLHSDkmBaswSqVZenja7rg3GJx5/WAl059joe/ezG8q4DByAyJ7izeoLk6BIjWR+qM3sxtfeVNo2Wd4JQAhL0V7jaZz4UwCMZUXtgyowVK/Uq5bet9o33T7IHlvliGNHcc4rCB1UN+T9trlM32oE3nXrPRNMVh
 ct4kI5o7
 hVFoebC6YXgPAFSDF/ADyIwNWqcdBlR5qJWWC0cHgFcPUmTk6Kdvqr6WFv59Me2nvZpp90OOdzIIpGrQBnzlYqTB54XI+hJt3IUoUxPPveOgZrohJJSBCgliTqJDelCoVh/diHRFNDhZN5+QI3ArvffklB8RWyiiU4xupRKTti/1BQF3CZZKpIFK0qrsdIg8IL8vGhYMQ/dVLYrzFJszXtXgDtpuzhLqrkVxesIV1J7iQyl93urg9ngqD0NpjJQWMoCa4BpXv/nqhvfNbOghQ7YpBdcJjAtK/0hXUaMxkFCihZmEzIhoznQnP8ADphM+At7MlP0suasiduJ3RD1xNdfijyPjK0Rhex/J+y0ytADfTo6qXI0QZQmcq5lTi9lTDarmQHXMMHdMlxXbD91lYmaJXmb1ma9CY9YyHjmgmym+7rpzaeWGDCsts+Grv+h3EGjSCcpkdJSLxZOZ7kG9x9/+9vXMdl0oWX2Fzg0kEmFJY7J5noKmHh0bPmjV8yRvhW6DO3fFUgjufgtGEfNtEF5jGjpC3v1KwMxIz1SH5JSk+rSEp1pEqSXtsTK3MwSlGe8bJUFTrrTwbvkN0Kr/7U8eKRq0xB9VTXXXs71EHRGfARDV6SfuFXa9Mgm760jFY84pJMqKvSaOleUTpIo/hgxW66w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>

xas_delete_node() passes the node to xa_node_free(), which queues it with
call_rcu(), before it clears the pointer that still reaches the node:
xa_head for a root node, or parent->slots[offset] otherwise.  A lockless
walker that loads that pointer after the grace period has started can
climb into the node through it and read the node after it is freed, the
same way xas_find(), xas_find_marked(), xas_next() and xas_prev() step
into a slot.

This is the teardown-side counterpart of the bug 9378306c5d3d ("xarray:
clear the new head's parent before freeing the old head") fixed in
xas_shrink().  radix_tree_delete_node() unlinks the node before freeing
it.

Clear xa_head / the parent slot before freeing the node.

Found by auditing the node teardown paths for the same free-before-unlink
ordering after 9378306c5d3d.

Link: https://patch.msgid.link/20261212150802.177832-1-malhyuk97@gmail.com
Fixes: 58d6ea3085f2 ("xarray: Add XArray unconditional store operations")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>
---
Tested on x86_64 with lockdep.  The reader was xa_find() from
/proc/net/dev, the writer was deletion of dummy network devices
(xa_erase() on net->dev_by_index).

Without the patch, 5 minutes unmodified: no failure, but 4032 of 4159
nodes were still linked from their parent when passed to call_rcu().
With a test delay that holds a reader in the node after the grace period
has started, and KASAN on, a hit in 20 seconds:

  BUG: KASAN: slab-use-after-free in xas_find+0x605/0x730

freed by the RCU callback of the node erased by unlist_netdevice().

With KASAN off, and the freed node made to be reallocated for another
xarray (staged by the test; 60 seconds of ordinary stores on another
CPU never got the node), xa_find() returned an entry of that other
xarray in 2 of 236 windows, and dev_seq_next() used it as a net_device:

  BUG: kernel NULL pointer dereference, address: 00000000000001a9
  RIP: dev_seq_next+0x56/0x80

With the patch and the same delays: 3267 windows, no KASAN or lockdep
report, 0 of 4159 nodes linked when freed, and in the 60 second run with
reuse no BUG, oops or WARNING.  test_xarray.ko passed 158825714 of
158825714.  Not run: other architectures, readers other than xa_find().

 lib/xarray.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/lib/xarray.c~xarray-clear-the-parent-slot-before-freeing-the-node
+++ a/lib/xarray.c
@@ -503,16 +503,17 @@ static void xas_delete_node(struct xa_st
 		parent = xa_parent_locked(xas->xa, node);
 		xas->xa_node = parent;
 		xas->xa_offset = node->offset;
-		xa_node_free(node);
 
 		if (!parent) {
 			xas->xa->xa_head = NULL;
 			xas->xa_node = XAS_BOUNDS;
+			xa_node_free(node);
 			return;
 		}
 
 		parent->slots[xas->xa_offset] = NULL;
 		parent->count--;
+		xa_node_free(node);
 		XA_NODE_BUG_ON(parent, parent->count > XA_CHUNK_SIZE);
 		node = parent;
 		xas_update(xas, node);
_

