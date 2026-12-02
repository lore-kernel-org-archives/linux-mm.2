Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA675606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G2hbYDsR
Received: by kanga.kvack.org (Postfix)
	id 1D1196B060B; Wed,  2 Dec 2026 03:28:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A8B06B060C; Wed,  2 Dec 2026 03:28:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 096BF6B0610; Wed,  2 Dec 2026 03:28:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE41A6B060B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:28:56 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 74EDBA7889
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:28:56 +0000 (UTC)
X-FDA: 85498367472.29.1E5A819
Received: from mta0.migadu.com (out-107.mta0.migadu.com [91.218.175.107])
	by imf19.hostedemail.com (Postfix) with ESMTP id 5CD061A000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:28:54 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=G2hbYDsR;
	spf=pass (imf19.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.107 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796200134;
	b=yWna9LmleHe7zuT+sQeMXj05AxaHMtros3z/+FrG+wIsxEnBMny+9iZIN+uskg58qfGnh9
	zJtDPuU0vdBnQ9Dc7vqFepHlIAvhSdpx0tqV4FlBgyQFcEp9yRQf9XxHrgqwQuidVImHqe
	wGZwQMzeRiiiGFVngXqu7OFJxsCNspk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796200134;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=od3TC+BxoQmMlD4KLUukHC/y2McIAsSjtsu4iqjr1Us=;
	b=iYF6Dj7sEEXorlgN7GWIxpky8f3S0GYCrPTdKYtDv5JEMF8WzC1zG5VgsE+LycGJMukBXi
	TjUWnfa1yQKk8VddlI5NPhXApZCelFxyotJQub7SyERQRgllNvBHTosvvaCvtRxNXUdEK9
	uygOf9mMRcSqmqZJDMYI56E3Iz+6M+w=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=G2hbYDsR;
	spf=pass (imf19.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.107 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=rrKp+DWcf48e3l3CKVvjQHggGhW/Le3/82EGNP0FC3E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200133; v=1; x=1796804933;
 b=G2hbYDsRad9vM82sbQLb0FK8lwbuh296A8OgFqPlb8pz4YpaIX9mYYix5q+ZsTGQi4bPeNLq
 bfEd0sVmLRktmr1zQyqODxC1cfk1RkR08OHJyU3CLhHDhHfszRaeCJS91wV1vffybKPXGg2X3MC
 mSy3j4+rYoLJcRYWBMKO3ZcY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id ba18c68646a7d234;
	Wed, 02 Dec 2026 08:28:53 +0000
X-Mizu-Trace-ID: ba18c68646a7d234
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [RFC PATCH 1/2] mm: multi-gen LRU: use Jenkins hash for Bloom filter
Date: Wed,  2 Dec 2026 16:28:40 +0800
Message-ID: <20261202082841.294888-2-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202082841.294888-1-baoquan.he@linux.dev>
References: <20261202082841.294888-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5CD061A000B
X-Stat-Signature: r8njzhwcyrwt6e79thu3afruaikm6bzn
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796200134-969781
X-HE-Meta: U2FsdGVkX18Lbp3rhVnCZyukggUdatmP8w/Z8UDtjtFQkW20/rv5cBky3zgpzC7r8Kkv88E7hAq2ljpdj8u0zZmWaOP0V+ubSv2a/9yM/zx0nhJYrDT0VA4T6WvThSfU/xLIK0zP+6tlDTKue3y696ABROCWbUTqqqN6tE5Hk2CZ1afazhUa8Doj7wB9Pbwtwxf8lpM6i9R6mmobJufrl4/zT+huVDig2AfNHAXHDAGbWir6UAH3zRGCF9xuZUbgsCIcukK0oM0IAxeJ3RbLIb4BKsAQ/aGEX0g/OHwg4BLLW0TlylDZq4RUPYwdGyNTIbcHrxmVNlIM3AuMWgxIL2PJ+b2k+gbHz1ZqpCcSkaVVXoGnlaIRRXCmR7gp/3Rx63cqx7glNG9vZ1U9GBfAslxvVvm+Q6BUtvT98zvVb5fzWm+KAHKblBmsUUWl9eu5ENtx+nvdLdUjZW/q5f2shGJjprlQ2VBjqqd35822dR3F4ZbNZPOEx30YqcUje5lGLvGot+WQSnvwMWO0o7i7wfRcTGoiSmFxbSkAFhVwUlVpW2/lncbqsvE/zuSLb+9/gqJ8QsgUcO/4czThfIs4uY2xbw3tdfHUb94GFPfoMPQJ08t0NiAfH/RlznkiB582WKXChtc/hrsjPgonfUDIDhFxDQjGWrZqxrF3GTIAftvKk+y7vvqkRUlKJX2aBu1WFc29yAulS4db1hq+ONAxHmTTZv746d36FeJz/gLzomd9+HGL9nH0GB/1c8CFQzfdgUFPhSlGTfd/44tNQ2CbsQR23x/1yi9YDIH8DIN5r0GWFXyT2FQRZC3pMZrwvYAdJSbLjbN95N2PWsiWiT6vrcyqKFhQC/6xXPcMk3JUeNDNmjKmYUEcYnSsQLX+PKQOHNFZRTtMsgEYncspjMf+vKkCuJjsJjs/Cj2BUe5deZB0WHYfDY2k/Vrg0Cjso9UeV8nFxRliuhPI6dgEf6V
 CUWPTcoY
 i6q4JlvNS7S2jeUPuwaBHJy2NyZdXZrg0dOmRKZKw4/d4q0sJ4aZWvOxNMzKn/pr4gBu67IHEZkIz+J4BQWIhZCcWGa2/DvTFX6tl8EmKvVHkqUv/tqEoO/jBneCIukBrgL07SCxpZ5lHz20GJuZGhhIlE4Ue78SUSgZpOJ2wWNzWyKdV7loi1idDH96sEXAC+oQ850jG/J0D9EREWiI1uZsEK8A9Ee5AOmuQU/Puc995IwfIYkfTPrOuOoP8/h2OlfAH2dhybbhhTG0gJpozx1lDtlEvBE4e7zFQ4M6uNef0s2+OgnTyXBdpXGNBj3Gcxyx9hGJPDfQyldWuI3Rjs+MGzcw7N/jwEyzpD3aMQC8NVBSfcSypLO4CZU39pfnQaa2vU3czd/MAMrsbKIdKs4IxBlgB8Iw1Cdm7YdD94S8ml6EiR0cYbv5zmyzT3LwAToI4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

get_item_key() built its two keys by splitting one 30-bit hash in half, so
the keys were adjacent slices of a single multiplication and not
independent.  The false positive rate formula assumes k independent hash
functions, so the realised rate did not follow the formula.

Build the two keys from two jhash_2words() calls with different seeds
instead.  They can then be masked to any filter width without correlating
the two keys, which is what the dynamic sizing in the next patch needs.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
Signed-off-by: Baoquan He <baoquan.he@linux.dev>
---
 mm/vmscan.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 7b49a27bd3cc..e46f14b666d1 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -41,6 +41,7 @@
 #include <linux/memcontrol.h>
 #include <linux/migrate.h>
 #include <linux/delayacct.h>
+#include <linux/jhash.h>
 #include <linux/sysctl.h>
 #include <linux/memory-tiers.h>
 #include <linux/oom.h>
@@ -2872,7 +2873,6 @@ static bool __maybe_unused seq_is_valid(struct lruvec *lruvec)
  * 2. And when reallocating, it's worth scaling its size according to the number
  *    of inserted entries in the other filter, to reduce the memory overhead on
  *    small systems and false positives on large systems.
- * 3. Jenkins' hash function is an alternative to Knuth's.
  */
 #define BLOOM_FILTER_SHIFT	15
 
@@ -2881,14 +2881,21 @@ static inline int filter_gen_from_seq(unsigned long seq)
 	return seq % NR_BLOOM_FILTERS;
 }
 
+/*
+ * Produce two independent hash keys within [0, BIT(BLOOM_FILTER_SHIFT))
+ * using Jenkins hash (lookup3).  Two independent 32-bit hashes with
+ * different seeds replace the single Knuth multiplicative hash produced
+ * by hash_ptr(), yielding better distribution for PMD addresses.
+ */
 static void get_item_key(void *item, int *key)
 {
-	u32 hash = hash_ptr(item, BLOOM_FILTER_SHIFT * 2);
-
-	BUILD_BUG_ON(BLOOM_FILTER_SHIFT * 2 > BITS_PER_TYPE(u32));
+	unsigned long ptr = (unsigned long)item;
+	u32 lo = (u32)ptr;
+	u32 hi = (u32)(ptr >> 32);
+	u32 mask = BIT(BLOOM_FILTER_SHIFT) - 1;
 
-	key[0] = hash & (BIT(BLOOM_FILTER_SHIFT) - 1);
-	key[1] = hash >> BLOOM_FILTER_SHIFT;
+	key[0] = jhash_2words(lo, hi, 0) & mask;
+	key[1] = jhash_2words(lo, hi, 0x9e3779b9UL) & mask;
 }
 
 static bool test_bloom_filter(struct lru_gen_mm_state *mm_state, int level,
-- 
2.52.0


