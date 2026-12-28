Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86B40606A689
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 06:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uPijnI3D
Received: by kanga.kvack.org (Postfix)
	id 7A8246B00EF; Mon, 28 Dec 2026 01:20:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 758976B05B0; Mon, 28 Dec 2026 01:20:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 648006B05B2; Mon, 28 Dec 2026 01:20:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4A7626B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 01:20:02 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B2B091A04F1
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:20:01 +0000 (UTC)
X-FDA: 85592391402.03.EECBF43
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3D81920002
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:20:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=uPijnI3D;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798438800;
	b=yF5qavNOjvrZT71HcMlwa/JjToXq53wMenuJmUL5L5h0m9U0W2zq6n/jNOEhLFmGQHuxSd
	D+AurtnrM+tYw6OtmAilc+wpqoKJ/li0LDj8GRBOx1lzHjTEGWaUk23Fg27wDrHxPmNUoT
	lqpD1vGGD0YUas63VQyraRDhzawHwkc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798438800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=tqpZY0jsJbyVzJ0PKh9gTBdB9B8cpe9U4OMiFtrO5yU=;
	b=JnGmXlTcsMOVS4rid1q+zlxli4mMqAk90a3Lo/GMY02KP3erf0/jl0EpvhKwEm82v9wN9B
	XuLps8Vb2oiqdKHIstENobEvajuscY0/40lu/A2rHnfr43yN/lhKSTkf3Et+BA6naCTVu0
	woudKoXmkOqbH5vd4rNmjNiWwFlS4+w=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=uPijnI3D;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5F79A60F66;
	Mon, 28 Dec 2026 06:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032321F000DD;
	Mon, 28 Dec 2026 06:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798438799;
	bh=tqpZY0jsJbyVzJ0PKh9gTBdB9B8cpe9U4OMiFtrO5yU=;
	h=Date:To:Cc:From:Subject;
	b=uPijnI3DyiUgwfRZU1CbMUyd6tlL940KbhitLpnOQGefRaZTTnDj76sllEwcpVGaD
	 sJuCSy+4XE5qPWtclVboDRlTtDm5WG9EmIyVbrQGHzClyZ0w8o0hIqDE4lj8wQjVA2
	 mlUqJe1ZcBZ9LqIgCQDOoNb2TFm71OEcH+Mf5fQc=
Date: Sun, 27 Dec 2026 22:19:58 -0800
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <503805ea3c6d40ad98477e440b5cb446.1@linux-foundation.org>
Subject: [PATCH 1/2] radix tree test suite: check that XArray nodes are unlinked before they are freed
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3D81920002
X-Stat-Signature: 6riptpwqsbgg836ysh1sxn6iucozgp39
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798438800-739738
X-HE-Meta: U2FsdGVkX1+iRWFhn3IUXvNkQ15q3ZhZuLbD3CbPpz7LOZPRfXg4h/D75cNZAC/BdE80c0/zqVzueaXT5mFketfPtFlDz6FFItHOCnVGi+rlDosUrm7bYxF5WW1DLxuhjSuFjp4AEEen88F+NzRZFEpBnGOQ2VgyBnYkHDci836RkRYbPz7x3Gzx9j/xe8iGFAo4I04d2CEB3tnoTTnE6EPbFiDdj0TzGGlqx0Q6QZp1aexQJqg3nqCKWUD3i0tYXQbhURMcr8BTD1lHY122oUOEuSL7dXIg4X7cElX6zsUSZ7HIICrU08+OjBjNWKYWdpgWkFkfMp2eIAK04+xtvFVt1of0k/rYk1Q28mVmCo3sizc+8UMdWqLODPC2eRb6eoj8CqZd6nwCkqdqHlpZ1y9sMoNdb8zZbWK/0v4HEMN8IMSl50VlcojAH24IXxQZXlUHoP/F0JUN5TmOHZTFKAtpisubD8dii7GM9ofRIDHKIvWfUIvMqt7JLZZ3dEchQD1s6s70BE2JX53QVC/F7mRYEQ7P6jIbDWK8WICzVjk+rIQ/yyK7nGcRLoky/SicPnpTa8IDDAx6QnK66+7oxGcLCKLtHpslNsbSUEH81PdMySmTz8qcN5H19D9AvDiQUHxTt86q9qTAtXs9ZHMyKY6G2XQNwDjOoRI4qnQ4a092aDoYNSyH3ZVE4k+Mzi2EZk2LC/mIF4814McW8selZLOBdaZfKZYtDnIeTu8w4Z8CnsIVwMUbaKww+71B1YN60oGe1jgWWUlCTeJwQLSGix66mfYjmCerPkdUnx1X28rrCN6P1cJPsws9i/ZV35ulRofjfOjG+8V45sT0gi5BDPx3Z0Eu2hX3zc0ZhbHNWIZgJmRpiy6tKdJl2WSPceESE2tVBbevLhr4FJendW8LZxBtubMowQM6/7Xz4iGFC1Pqadw//fDbOjirsoY8ugEHF5RJeDTJJT+qqpcnGK9
 UsOtr8RG
 zotejqTflcs11tUIIEfY1Ic8eaCrkVANUARX19Am8cKAHj27Clk4OrAw1mtUVPXcjdcRkUJEDAfrdMVz5OdhWGAdOJR9EPMrPh2jOpS/oalgXaEscZrVeIj9BoiBrKsJgj6Fyjy0HdXcg5b96prkJIO7M95ZHr3FIkH+dcfCUN8yoe1lMPAsGwtMKRhIxTvS8SA0hAAZHk+drkh3quq8EWVHzejUYoMJJryDCgVTIvm5vmlxTmOJGjA7FkgLPmdsT373XE1Pn+Gsg38F7gKTa23nhQX0nc2jRrtk6Sb3HZ52UhEmrMMW/buuLY0r9ti89lomlP1IidTSeRk1AHC+wmvk1M9yzgwS8uwq6q6o7QaibzxiUcVDj/pZAD715WBswb5noQqxbl+LQNn/XDt3kQERqy939u4fYwyxvC3TTuvv2iR6N8AMED98wECct81luLXNBgjd34Q8LV1JWQUORRbwzbp4VfrCAdOSFMNgMnDaMzyQxzRcjMihpFJjoQwTVmBRfdmq5suL9NIRZ5fLIYF3QmjC3+jSvux0tqGXDSVPc+xApbQY9Fho3w7LVgEyK1iqtsjxXGUaWIBTVvBhk8YrQzA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Check that xas_delete_node() removes a node from its parent's slot, or
from xa_head, before it passes the node to call_rcu().  Otherwise an RCU
walker which starts after the grace period has begun can still reach the
node and use it after it has been freed.

The check is in the userspace build only: xarray-shared.c wraps the
call_rcu() in lib/xarray.c and counts nodes which are still reachable from
the array under test when they are queued.  Erasing the only entry of a
two-level array frees a leaf node and then the root node.

This test fails until "xarray: clear the parent slot before freeing the
node" is applied: both nodes are still linked when they are queued.

Link: https://lore.kernel.org/20261212150802.177832-1-malhyuk97@gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
Tested with tools/testing/radix-tree's xarray program: without the fix
check_free_unlinked() sees two linked frees and fails, with only the
leaf or only the root half of the fix it sees one, and with the fix it
sees none and the whole suite passes.

 tools/testing/radix-tree/xarray.c    |   17 ++++++++++++++++
 tools/testing/shared/xarray-shared.c |   26 +++++++++++++++++++++++++
 tools/testing/shared/xarray-shared.h |    4 +++
 3 files changed, 47 insertions(+)

--- a/tools/testing/radix-tree/xarray.c~radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed
+++ a/tools/testing/radix-tree/xarray.c
@@ -10,8 +10,25 @@
 #undef XA_DEBUG
 #include "../../../lib/test_xarray.c"
 
+/*
+ * Erasing the only entry frees a leaf node and then the root node; both
+ * must be unlinked before they are freed.
+ */
+static void check_free_unlinked(void)
+{
+	DEFINE_XARRAY(xa);
+
+	xa_store(&xa, XA_CHUNK_SIZE, xa_mk_value(0), GFP_KERNEL);
+	xa_linked_frees = 0;
+	xa_check_unlinked = &xa;
+	xa_erase(&xa, XA_CHUNK_SIZE);
+	xa_check_unlinked = NULL;
+	XA_BUG_ON(&xa, xa_linked_frees);
+}
+
 void xarray_tests(void)
 {
+	check_free_unlinked();
 	xarray_checks();
 	xarray_exit();
 }
--- a/tools/testing/shared/xarray-shared.c~radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed
+++ a/tools/testing/shared/xarray-shared.c
@@ -1,5 +1,31 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
 #include "xarray-shared.h"
+#include <linux/radix-tree.h>
+
+struct xarray *xa_check_unlinked;
+unsigned int xa_linked_frees;
+
+/*
+ * An RCU walker which starts after the grace period has begun can still
+ * find a node which is reachable from xa_head, so count those.
+ */
+static void xa_check_call_rcu(struct rcu_head *head,
+		void (*func)(struct rcu_head *head))
+{
+	struct xa_node *node = container_of(head, struct xa_node, rcu_head);
+	struct xa_node *parent;
+
+	while (xa_check_unlinked && (parent = node->parent) &&
+	       parent->slots[node->offset] == xa_mk_node(node))
+		node = parent;
+	if (xa_check_unlinked && !node->parent &&
+	    xa_check_unlinked->xa_head == xa_mk_node(node))
+		xa_linked_frees++;
+	trace_call_rcu(head, func);
+}
+
+#undef call_rcu
+#define call_rcu(x, y) xa_check_call_rcu(x, y)
 
 #include "../../../lib/xarray.c"
--- a/tools/testing/shared/xarray-shared.h~radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed
+++ a/tools/testing/shared/xarray-shared.h
@@ -5,4 +5,8 @@
 #define XA_DEBUG
 #include "shared.h"
 
+struct xarray;
+extern struct xarray *xa_check_unlinked;
+extern unsigned int xa_linked_frees;
+
 #endif /* __XARRAY_SHARED_H__ */
_

