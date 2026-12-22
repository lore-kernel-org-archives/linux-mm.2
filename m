Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33436606A33C
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhgVDAbF
Received: by kanga.kvack.org (Postfix)
	id 1859B6B05B2; Mon, 21 Dec 2026 22:17:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15D4D6B05B3; Mon, 21 Dec 2026 22:17:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3FD66B05B4; Mon, 21 Dec 2026 22:17:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C82F46B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:03 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2B0474171C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:03 +0000 (UTC)
X-FDA: 85570157526.10.7433E86
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8326020015
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:01 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=mhgVDAbF;
	spf=pass (imf03.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909421;
	b=XHQjPewWkm0fpXT0YI5qup5fgjVfaKdZAN2iu/8CMLKfeaMQwPABqzdnsMHi0oXfE3pbPM
	cNZfYcY1qaql7R8ZqFCXfDkO5XQ9AgQG72WiXDcjcld22kiQ57KpsdwLKDEAsV0/T1Zs1/
	UEKiZH9PcfaSo4OqLi//rpuYiXnTD9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kSNqJiU9rhRtXCP3nDblGEj/F57EGySJrL39rARl5Jo=;
	b=Gre5FIafL5/bzVrsGbAExdxK3B+CylXqsQ0uGzwyEPx+7LiZIvUx6hBjUcTXj0IYE0OwxJ
	p9crYJ0eW85571RfxpDdgtqIR7Qwvcvmu19x/AW9micPIYU5JqwZ8plYyrirFO8XRay6nk
	A6sKitidNuCmL2DO69/z7dXfUevJpzQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=mhgVDAbF;
	spf=pass (imf03.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=kSNqJiU9rhRtXCP3nDblGEj/F57EGySJrL39rARl5Jo=; b=mhgVDAbFWJqf/YEoZwNJl6ka4I
	S2wyVjlsHN1thaP1lbrg8LO8Pem8ZaBHAfZ51e1dkpT2iM4SPzzfeJ5moCTM8S5LciYsXnb5wnH/U
	WQ3B3b2omInyDIqw60jC5SJwS3jZKncJfvmTCzDCsu4nYfAHETB3/BkX+riEmsoF817DaqIHvJBKF
	oS7G/6ODBIt0xI5YKJ/xkRdLajYdwP1jJdA3tX0dPdvOIWhG1ckbiZ8JvYd6+ns0su7SAyWhBnvXq
	QSfR5uKVjNHP423HZU8a8hTM9xvWoNEnJlN7A5qb42infoBpSVT9frBwLhaETmHj5IkeUyXQVWfB0
	ML458acA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqN2-00000009YHl-1X0k;
	Tue, 22 Dec 2026 03:17:00 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>
Subject: [PATCH 02/45] tools/testing: build maple-shim and tests for the host's word size
Date: Mon, 21 Dec 2026 22:15:54 -0500
Message-ID: <20261222031645.121343-3-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3f6s99aq7jtzeo6j49w7fyzzd7hf9yyi
X-Rspam-User:
X-Rspamd-Queue-Id: 8326020015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909421-918095
X-HE-Meta: U2FsdGVkX1+8GW747q/v+9rTGB5jm8ope1Ai1dHx8hYEI7PT+hTWzXIv+94waLKzWL8RywXIO4VtZYKfeMBoIOCt+zTqcd1Ez7UTWrzu4CP9FIOGnYnK5lEpFjRb6F3UBmX9YOSHalStfDdlaqYgf07TblElz684gv3tzLDJkCZX9Aa09aEiuBVhU4BtN/KCJ/1pXuWzaeZ/fS2c2+gw7ZZ/5mYR0zcGZ/RmK4xb5wR9YDhWTcie/b4mh9i3jHkmEGtC26hHfM35V9Q91rhJD+5fnuU9tzf+jqLvzxPyVMSU2sS/CGYl/ROa0L+9KMY4LeL0quuoB4INlvSG4MdDCZOGRxHphX9sVaoXuEbcAlN1z46WE3nPIWjlcWKRB4PyWSRidqBuJfXIDtzv1GNRqU96WcuZQgWDBic6Vg+qySRweiEw8B02hGaCR8cBaVGDJIfnEOCTO+juNP3D609Ud5YSpFgU9lAZNc3SCtO8Z/c9y4oH1MvZQDws6R367o4UFTh9r/wafRvsoyUdcZ7uhvJTAOPc8jxE7NSYIugGOUZeUXfa33R5v1cCTAL+Lg6GVZqbnpi8Uv1bMaM0IT07t11zC/gSiVCEnx/HckeTi00YqCOkmWx00GCEoHPMRPaV5M7Z4YTFNNTgK9cms8ouPxBlr0R7DPJRGuLHoXhwZ1LN6IIdXRvwZPCXMPKn+gfnz9SBNZsCPbbE8RImrCsIbwNdT10fJlW2oE80fhSFciYNOYWG7ZfeVC4P0QHFvtOlUFAvR83hcf06OYyKnB2mml0vY1/g8gTTd+cnvRECF6oB6BQGTLr30HoSo5sbYWKfJChGAurZ1GlusEGPeuRO5fObIx4cglp4hHuk3wMVHSsMc6onEUlsf33U34praRSj40yFEcktLTnHVmegxKWMe2edKzX0wvZgq76OhW5DXROHMl2w8P7Nv6hrxjOHPTEd+/0b/MXWUUSH8LgxTpb
 QPceIuHO
 DXQLP3WuXjf14Yz/zsp2XmBn32I8zU5Cnb4Auj9lv1TGn7hDwTeBYQ40GJ1+Ds95/iefW3EjiSWrgFZvlxsyxRaN1NEPfOSKT9AUeyQOHxsW58vxaOSKvBufgaN0SDW9irVv0tPsdTsmxWynjEdsS1F2LITQ6J4bXDekzTvcwJIca455TRvHsY17fSTAcx+dj4L0JTnM6X2K/9/8o5y/Sk6u03xYm8Wd5B6e1ujHCQ5E4ID2xw8j144iQbrfEJ9741qSSYgHRHbuyBdbMvw4mNT8kE5pqwkfnlnZ0xKOQtGLvD0tm2Qxrhiah9uqlL23szWQ1UCOWr5nR3KM9B/ejFn2UT96v/tnNhY3j0UOy9jFuch4hv3lARC9AVVOLx39XSU0MDJHvfsZ0iTK/mSVpvUHFnr1n902T1CSz+SlyrLMRZgrnGVNLXRHimJXuXu1yMVre
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

maple-shim includes lib/maple_tree.c, which needs bit-length.h set to
create the right size nodes.  Without including bit-length.h, the 32bit
nodes will use 8 byte pointers and cause the nodes to be 512B, which
will disagree with objects that do include the generated header.

Include generated/bit-length.h in maple-shared.h and share the
maple-shim.o rule in shared.mk so both tools/testing/vma and
tools/testing/rbtree build with the host word size and depend on the
generated headers.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/rbtree/Makefile       | 2 +-
 tools/testing/shared/maple-shared.h | 1 +
 tools/testing/shared/shared.mk      | 4 ++--
 tools/testing/vma/Makefile          | 3 ++-
 4 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/tools/testing/rbtree/Makefile b/tools/testing/rbtree/Makefile
index d7bbae2af4c78..782f6fe692583 100644
--- a/tools/testing/rbtree/Makefile
+++ b/tools/testing/rbtree/Makefile
@@ -26,7 +26,7 @@ rbtree-shim.o: $(DEPS)
 rbtree_test.o:  ../../../lib/rbtree_test.c
 interval_tree-shim.o: $(DEPS)
 interval_tree-shim.o: CFLAGS += -DCONFIG_INTERVAL_TREE_SPAN_ITER
-interval_tree_test.o: 	../../../lib/interval_tree_test.c
+interval_tree_test.o: 	../../../lib/interval_tree_test.c $(SHARED_DEPS)
 interval_tree_test.o: CFLAGS += -DCONFIG_INTERVAL_TREE_SPAN_ITER
 
 clean:
diff --git a/tools/testing/shared/maple-shared.h b/tools/testing/shared/maple-shared.h
index 5f827709773a0..b83e095f0dfd4 100644
--- a/tools/testing/shared/maple-shared.h
+++ b/tools/testing/shared/maple-shared.h
@@ -5,6 +5,7 @@
 #define CONFIG_DEBUG_MAPLE_TREE
 #define CONFIG_MAPLE_SEARCH
 #define MAPLE_32BIT (MAPLE_NODE_SLOTS > 31)
+#include "generated/bit-length.h"
 #include "shared.h"
 #include <stdlib.h>
 #include <time.h>
diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
index 4d3c530617856..04d5c5e4c861c 100644
--- a/tools/testing/shared/shared.mk
+++ b/tools/testing/shared/shared.mk
@@ -58,8 +58,8 @@ idr.c: ../../../lib/idr.c
 xarray-shared.o: ../shared/xarray-shared.c ../../../lib/xarray.c \
 	../../../lib/test_xarray.c
 
-maple-shared.o: ../shared/maple-shared.c ../../../lib/maple_tree.c \
-	../../../lib/test_maple_tree.c
+maple-shim.o: CFLAGS += -include generated/bit-length.h
+maple-shim.o: $(SHARED_DEPS)
 
 generated/autoconf.h:
 	@mkdir -p generated
diff --git a/tools/testing/vma/Makefile b/tools/testing/vma/Makefile
index ef6cc558afe10..4720603b6ceed 100644
--- a/tools/testing/vma/Makefile
+++ b/tools/testing/vma/Makefile
@@ -12,7 +12,8 @@ TARGETS = vma
 # These can be varied to test different sizes.
 CFLAGS += -DNUM_VMA_FLAG_BITS=64 -DNUM_MM_FLAG_BITS=64
 
-main.o: main.c shared.c shared.h vma_internal.h tests/merge.c tests/mmap.c tests/vma.c ../../../mm/vma.c ../../../mm/vma_init.c ../../../mm/vma_exec.c ../../../mm/vma.h include/custom.h include/dup.h include/stubs.h
+main.o: main.c shared.c shared.h vma_internal.h tests/merge.c tests/mmap.c tests/vma.c ../../../mm/vma.c ../../../mm/vma_init.c ../../../mm/vma_exec.c ../../../mm/vma.h include/custom.h include/dup.h include/stubs.h $(SHARED_DEPS)
+shared.o: shared.c shared.h $(SHARED_DEPS)
 
 vma:	$(OFILES)
 	$(CC) $(CFLAGS) -o $@ $(OFILES) $(LDLIBS)
-- 
2.47.3


