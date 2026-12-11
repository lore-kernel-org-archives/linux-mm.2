Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F402F606A6AF
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTsAXBmo
Received: by kanga.kvack.org (Postfix)
	id B68BD6B061A; Fri, 11 Dec 2026 11:40:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF1F36B061B; Fri, 11 Dec 2026 11:40:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E0A56B061C; Fri, 11 Dec 2026 11:40:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7D44C6B061A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:06 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 168AE80AEE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
X-FDA: 85532264412.18.CAECBFD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 805BC4000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:04 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fTsAXBmo;
	spf=pass (imf11.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007204;
	b=Gil9haZkivw2VjlcXFC8QJkKRVO7EWt7yNJO9K8JNAgC50YN1DzfixCv9u7L5tFBLFgxcQ
	TmQNTbg4P+19hVGtlEReQ81xXqjdctEM4a0guY0h2WTPHCSRL+u37MCGQuapr1JIriCZFN
	pftiTAaqyC/KQ1MGF2QsuPweNX+soTs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007204;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6CxPiKYkbD765ss7SH8APFSwNJFyu4Iadwe4mYjY8F4=;
	b=OJUQ+q4yeTvX55Is4Xb6l4SA0TXZlNciJasElVkioHFfzJgYK23SYCl+qVSOPTlHWm3CLp
	IOm86Cmgh8G3+e7c+jQlvz0724Dlql1uNY62blhwxiRNEIWrd/L7++ik8dBmYvMqhskyTB
	20GpM8R3BD0tOrTPfdJ1kmX0kmLm+to=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fTsAXBmo;
	spf=pass (imf11.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6D2346874;
	Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401DD1F0156A;
	Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007203;
	bh=6CxPiKYkbD765ss7SH8APFSwNJFyu4Iadwe4mYjY8F4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fTsAXBmo2rxBepAtYajdIXAhIhrcmD/KUF+qWcDvJPmHjxwNg9mLXOCt5M1dh1Qv5
	 +Nl2Ac3hcdujAlXZVtzskLr6KqEEIdEujf2GB8DYD9PdmBQA0+Helen3vxk71cv/Ov
	 QIStdbbJ3FANNfe4V6FGLwF+iceMKbula1kn8KLFJ0BUhpW6HjGGe1Wm1jbcUoW6N0
	 sUzB1tccTjU/owTWkH/0KZAFqLJuszt1SCkCohFkWul37dSm8KTZbfmbhfVxelG9OU
	 3Aw2cF+LJvLZglqCzItNh7qzeiJJSGjDvOOCYpslTaJJdUX8FOIIlGT5Y2ByeRyRiV
	 x0Hfe3ULstaGA==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->lock
Date: Fri, 11 Dec 2026 16:39:48 +0000
Message-ID: <20261211163954.2782889-5-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 805BC4000A
X-Rspam-User:
X-Stat-Signature: 188r3jb3ba8pa3bn5xqx8t3nmjxg6g18
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007204-474195
X-HE-Meta: U2FsdGVkX1+mCDiTscwThe91mhQwiH6ynQ8ilgIhBTcc7NbSbbdqEMJJfCOjz0EgHDP6pekEepmfHQbDKUJTMf/bQ64YNkNBtcQQfUfYzqNOCZ+mN6sLN2qob9Tvq59fXN0DfJTqOZJakfWl0yzO6y6AJvaFjy9mvwxxLcUbvyK8tI1tXVT3vIi6gSEYZQC0eMyyM65ZCvXn/BvaOpLqrQjQ3MgcYixcTtUblWRqxx7CR/OoSbtOYio3+VKVfzkD6XWI4TPgQ1x4ujjw1q+jfNuiyizG+C+F280wjUXOJR5hdn4XeN3cRdkeYvsf0kM7/PkhP8AJ9LOGL0H8Z2mbg5JAwvX3aX9vt+twF7Rd6vJfqiKyV/Mh0ji1R5d7jWkGiN9nH0GfmZ5eInS71/y74k6QvT07GkPgL0noWH2trqkbAuMnPTVFDTEJyuatPKg+kzPUlDlYSc3Mf0blo/QDP5TQf79vmOnumuF1RbXP/hBvz7Bgv6Jdp1+RIszupxtLHKC5ekn4thhZJ4UNJnkEBY+6+cjGhucU3z2h94Tofx9wcd5TKSL6SXTFZhOZJ5UOEn6zo8HCOshyfY40jS+T/gPRWyE5GeYnPcCA7pPNjAP+mw4s9Rv1RZ2saAIjlB+w84IeyFv1EkF7oePu2QtcyU5MlEAYwUJqhu0ZfgucXMcoSKaCqeYE8R7CZqNLjW3LLjYf3CiiJSfBvoSSlWViUFeqfyC7MFLIjz92GUBiZH82JxsRzjPeJElLrlOtd1wSM5I+E7QcuzkVTyevcgiu/P8xQJk8GAoyP0cRu1jWwyyq+ZwtF2ZDRpsga86ijJHzgBfLJdAuxUtCYuCDOTiXqEBYsR9X5SMgiNVBc2ceAL07XG2IQzYTZtEIxDjpCSACzAY7YxctPIk80hBWPcm9Vicp14l4TAHq24vw6NXlNE5Y8ddTMKG6aDp3QHhhJDqZ6lviYmGqWS8DI1Y1tXz
 fKelCopj
 KXZ2IWZdIm4EJI7RT058C6covr9Dw1Y6CYXhe+ZR/OKMyLaCyhf4VGW4fBMW3tMFWr7zSwyhfXMQdeXudp1hI1j16emAq/kKgBOT7sLz2jZoi5TcVMPQA3nRWva0vsJA/xa3f8y842+lrGQCnl/k/HU3XYD5lpSbQRJGvrhBAdv9aFSKam0UfsTHEKF38Oe+xEv4j4fbBfQwquOUqNxgketfsq7LXnar+fhiHhYf7+tyedqwnmdxnjR45+Q7E/7sf7wYHNDVaGn54Fq2dYr7UdaiHkxgPszTSDCYLGKwU6BKJ/lqh3LY2TPpfORyokAh9EhYc0bx7WwkT2DwxUInXP604decmptbBnWFaiMiNEGZ/qRZZNKlniAEiPRz9paET2AqQ1hzptRXDQPf0t34NQawmqEQMja1GNRWF/lJaa4VaR0Rjyg2mqR0hlUJrHBfgyg6ztAfplLm+abvjDTPqE778OQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In obj_class_get_and_lock() for !ZS_OBJ_CLASS_BITS (32-bit, UML), drop
pool->lock after resolving the size class, then acquire class->lock and
re-read the handle to obtain its zpdesc and zspage.

This is safe because:
- Under the pool lock, neither page migration nor compaction can move
  the object, and the handle remains allocated for the duration of the
  call (i.e. cannot race with freeing or rebinding), so looking up the
  zspage's class is stable.
- An object's size class is immutable for its lifetime: page migration
  keeps objects in the same zspage and compaction only moves objects
  between zspages of the same size class.
- Both page migration and compaction hold class->lock before moving
  objects or updating handles, so re-reading the handle under
  class->lock yields a stable PFN and zspage in that class.

The tradeoff on !ZS_OBJ_CLASS_BITS is resolving the handle to its zspage
twice instead of once, in exchange for shortening pool->lock hold time,
allowing obj_class_get_and_lock() to be unified across configs, and
simplifying new code that has to handle both ZS_OBJ_CLASS_BITS and
!ZS_OBJ_CLASS_BITS.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f263bd2b8d468..3abfd5947ead3 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1452,10 +1452,14 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	read_lock(&pool->lock);
 	obj = handle_to_obj(handle);
 	obj_to_zpdesc(obj, &f_zpdesc);
-	*zspagep = get_zspage(f_zpdesc);
-	*classp = zspage_class(pool, *zspagep);
-	spin_lock(&(*classp)->lock);
+	*classp = zspage_class(pool, get_zspage(f_zpdesc));
 	read_unlock(&pool->lock);
+
+	spin_lock(&(*classp)->lock);
+	/* Re-read under class->lock: PFN is now stable vs migration. */
+	obj = handle_to_obj(handle);
+	obj_to_zpdesc(obj, &f_zpdesc);
+	*zspagep = get_zspage(f_zpdesc);
 	*objp = obj;
 }
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog


