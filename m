Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75FA9606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:31:12 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 556046B05B2; Wed, 30 Dec 2026 21:31:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52C1D6B05B6; Wed, 30 Dec 2026 21:31:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 469156B05B7; Wed, 30 Dec 2026 21:31:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 218826B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:31:11 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9229C1C45AB
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:31:10 +0000 (UTC)
X-FDA: 85602701100.27.9D3BA29
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf18.hostedemail.com (Postfix) with ESMTP id 65E641C0006
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:31:07 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=none;
	spf=pass (imf18.hostedemail.com: domain of xiongweimin@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=xiongweimin@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798684268;
	b=tDRa7Xa1zR57H6/gz4z5i2XZjKubniMUNrNRux7fUYWcIcYTjuQUPYu6JUYhP6Al/mdEk7
	4Y5Gp9VIW0UiBTGhiz8PZ7HvVKxu7u583run7UpQzdUbk06PL8eTY4M9tr19Kr2EWmHKhT
	Z79ueBczxtmRsSTgBDTDgWiuNghRZAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798684268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=bkYB/rR/2ALZbHjeLavR6TenE97iCjJlnTmtmeGeaMo=;
	b=j4jztrOkBVcj2EP46SWMXLol+GFP4TBMS0MNAJ24Oq62OzxK+HeTLoRaKOKkWgCybgkY1C
	euSl0UOjp/4TOT8m6Y+z7xqGfbJBArdRVxT1tchCdr2SVXeYdadKa2ft3/C+6D4UrCKbgI
	nNKGYqxJ0pjt7SymYQSrioPCtWqCKnE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=none;
	spf=pass (imf18.hostedemail.com: domain of xiongweimin@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=xiongweimin@kylinos.cn;
	dmarc=none
X-UUID: 37041fb804c211f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a18e5b96-feae-441b-ad0d-ffbe54944958,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:894cc0e5b0dd564a0430b545e37f8120,BulkI
	D:nil,BulkQuantity:0,SF:102|136|865|898,TC:nil,Content:0|15|50|99,EDM:5|-1
	00,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,
	AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 37041fb804c211f29a56ed5b684f684d-20261231
X-User: xiongweimin@kylinos.cn
Received: from xwm-tianyi510pro-14imb.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <xiongweimin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 670964175; Thu, 31 Dec 2026 10:30:59 +0800
From: Xiong Weimin <xiongweimin@kylinos.cn>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/cma: use debugfs_create_u32() for order_per_bit
Date: Thu, 31 Dec 2026 10:30:59 +0800
Message-ID: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gb8bxzsfe136u4sgqxf1b3bbp71g5dzy
X-Rspam-User:
X-Rspamd-Queue-Id: 65E641C0006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798684267-426966
X-HE-Meta: U2FsdGVkX19vqb7/fKuh31BJG7qRDsk1bUNpZWjGEXEsD+BMJ+TfpaDGebdmSe+1X0PCYeQZEH9Me8La4a4GSGeuIse+aI9YzeIJA+Ja2iNDFCzomXaDYKqtvHx69It5840ffvNoN4egHRsXXig9KfstukTW7Pa0xPu+Y9ReWzvw6t+gd5XWWOxogCzkfbhqn+hZmJPma/hPA2qW2UjbGvL4jdnKKRGCsaNAFV0Fg+2GlIKYginE6/7yAv7etd+UTt21v80b+V4r06Cu6NTF2jxoIRYBm8ZdkvYS36hKfsZgc66ko0kU10vpDEGFzz27osEc03QKUbFjNYQOLr2i9H0AxuMcYE6JuyB/qNASMZJw+1lgj5xNhEFOMBlVJEXXJZ5FueVJai1BASrczLAWbNfPNhUskk/RYhU80auqROABHXWBLQQW3TGBV/ybp0o7FS4h1o0HtZWYEojsbu/ejiY7pnUVm1DEpaSLoQ1TwWVgJSnQjctNjwcSICgLsgXwdxtCS4o+XcDpbi0QDYgox7zB+tNw733WXchN1DpqmMnrm9ACtyPr2OAoMFULyoA0nNkgfFcAw/4ynzZezIeGYOdCh0Lk/5iA2t8ZHI6uMrgxZtt32di4QdNjuSZ9hNArZ9zRn7DkMTdN0iHUgZpk93XGxOLLa3n3FUqZFf21EXRKTppro1g9gNA0AvXU3yDscopzeijpy0E4sXdyurbIAv38aDb7JFFrYdOPf/I/ZKff8+WbfCJWIY6TPOjjEwdaMdX5wtN0Z4I6+9U76eZGdmj+cKso/LN7AMpTWeZ34uVs7kEsi/Y4WpYzzz8lllL0QigcHuFBaM/9IBmNDSOYESU9LyTOKwz823GOhOJnsYpUvVS/sfKRhNLHc0MTbJULtNtvP529NCfO8SS08iBO9gv6KVZ8cKs7ut6MiWCeIeXPlvs+qM/ptlUWBi1DbhxuHlJFo92/neff2045LSd
 OC9hKvVw
 LMFxqKt+Y/GAmBaCmWBjp4UuH272n9VRfPrpqsXSEzg/aYUd4f8EzUKM5LipLqT5XW+6OF0s8/4FORcdPZseYA1aFaodwhqBnT1pqBfUuSTcj9cA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CMA debugfs getter reads an unsigned long, but order_per_bit is an
unsigned int. On 64-bit architectures, reading the field through the
generic getter can also consume adjacent bytes and report a value that
does not match the configured order.

Register order_per_bit with the u32 helper so the debugfs read uses the
field's actual width. Keep the existing file name, permissions and
decimal format.

Tested by building mm/cma_debug.o with CMA debugfs enabled.

Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")

Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>
---
 mm/cma_debug.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/cma_debug.c b/mm/cma_debug.c
index 523ba4a0f9f7..c25ed495cb73 100644
--- a/mm/cma_debug.c
+++ b/mm/cma_debug.c
@@ -170,8 +170,7 @@ static void cma_debugfs_add_one(struct cma *cma, struct dentry *root_dentry)
 	debugfs_create_file("alloc", 0200, tmp, cma, &cma_alloc_fops);
 	debugfs_create_file("free", 0200, tmp, cma, &cma_free_fops);
 	debugfs_create_file("count", 0444, tmp, &cma->count, &cma_debugfs_fops);
-	debugfs_create_file("order_per_bit", 0444, tmp,
-			    &cma->order_per_bit, &cma_debugfs_fops);
+	debugfs_create_u32("order_per_bit", 0444, tmp, &cma->order_per_bit);
 	debugfs_create_file("used", 0444, tmp, cma, &cma_used_fops);
 	debugfs_create_file("maxchunk", 0444, tmp, cma, &cma_maxchunk_fops);
 

