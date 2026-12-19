Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16E98606A338
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XpukXFre
Received: by kanga.kvack.org (Postfix)
	id C00E96B05BD; Sat, 19 Dec 2026 05:43:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB1BB6B05BE; Sat, 19 Dec 2026 05:43:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC7776B05BF; Sat, 19 Dec 2026 05:43:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 44AB66B05BD
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:43:48 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A9C9440C43
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:43:47 +0000 (UTC)
X-FDA: 85560396894.28.1957722
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf12.hostedemail.com (Postfix) with ESMTP id 24EAD4000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:43:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=XpukXFre;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf12.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797677026;
	b=x87iP6mvZranCK1IEzMhATEMq/6WYQV2iOVXKrqggwLQGYOOqM6+11u0pCM+3jW27zUbDw
	TtVkOVejzY9MF8SjGgITa7YjxdkS/mPj5Iv0HdFR8uUtEoq7Ron6YL1eHwJszX40If4O35
	roiJucWkfdy5NjGul14bomP1/FyYT0M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797677026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NA5HHu18hPj39ZqHymi4OS1Wg4JBBsycSypdweCaKyU=;
	b=iH44FLZa5g+hhKjSbXO31RO0pLgtl0SUCLchDjcUfVkI5PC2R7yyVMD2/2XP8qrDrDSmso
	e0QZKk8mlwlXkvb5AJH1sYU4gmdksxLXe089q4Q9QyNRQXBuFg3e6t+hwtv2niqU4D9rBn
	tZ2OWaFaCQOakYKJcraueXpB6vA+czY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=XpukXFre;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf12.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=NA5HHu18hPj39ZqHymi4OS1Wg4JBBsycSypdweCaKyU=;
	b=XpukXFreXpYC6ArDVd0KG7qDm1ZaxtpoiJ33IHtcTJzFLHCp4MwXVeSSEXdeigMabp+ICXPFA
	dbCl8jd8XinSYV/+tz2dmnmW1l8aE/txA1+RHkRkmrg0KSNkN9rMdfhJlYpkb/ZfIhrEjsMFz8l
	pK11OAc0mXQ+BFZU0lTCICE=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4js1LH4HVlz1T4KL;
	Sat, 19 Dec 2026 18:42:15 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id CA1A9202E6;
	Sat, 19 Dec 2026 18:43:39 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 18:43:33 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v4 1/2] mm/memfd: reject seal additions while the mapping is frozen
Date: Sat, 19 Dec 2026 18:40:38 +0800
Message-ID: <20261219104039.40070-2-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219104039.40070-1-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: u38mubu57wcpj7s776kan5wmc9dekmhb
X-Rspamd-Queue-Id: 24EAD4000A
X-HE-Tag: 1797677024-361393
X-HE-Meta: U2FsdGVkX18GH+kVVMqleTojrR8+pPBL1uNvoIHOHRdYbnwNEP/yGHaXCOx+AM999t5RWGiRxA0nt3KaURJSpBE/OzpiTciIsz6X58pVg41wee/47BRFJFhS4apH7Bb5S8iT3UoVeeczGGiTz1SiybZnzmqLa7sRK4hhzyRSBvZvt+6VV4ZtbaVQDuxbJ7bCqAWRDoTuyxvYmtEVJqWMU5TEr0TostDcZzuQG4aSm2bsjMydogEVsQD/exgPTQ1qAOBqSnQhqKH7k1HS/eZDd+dKZQvSWIc4dSFvxCACyG8EW7wiqEcZQwTSQqjZg8xo+aDntxEJp3bssngFHT4f4W8n5O3KTHy9MRl+ouFDSZtb7MwbI5hnd3bmPlUm8JJPgi+H8TV+Alk4BCW1G3Y5wYeYqb32sjZmRN7DNQIfcGbsjXx7BPDhgbm5+cnblfaOQ5LJP5zIXji35m6nF+ifw1FGDcAChrbGxRTpnHRwowptrUi3n7FYJITh7ngENXRJgvi1xg6bst2AFkhuacM/En3zKGqR37bZlmrkNinUdLHjkBqYxVkQQkJtSsT5Uvfu6vn8RZGSFCDOjylvC06jk2hXDsGSvbocSV66zQ/8vQI9DWAtUPG5We4PxT0kXGOmjqW28o0wQnijdNyze/4o/54ixZDx5SEQoTpnfQvRqJpvoKcLQJwg2bYMq+plQsCKyoCBXO3JvrqMFly7RhoV5ZalVMlwG1fEbEu6kZQWVBjEMd9l1tHOh4jIiSlUinchq+S8g+U/shkehaOIQEyCQwdMssAH7VuO/QBr5eF+b2Ixqpi6E5tELDsAc0eiVjZq4WGloif0JjpXnxB/K3yoXWP7R0Y26VdNvJib3swkru+vN+grXyluyBpKGyntNozxaVZ6mqKnTZJluYg1eBqkTvuZCwkmLTw0FIAMh5DOMn0y7OxYF2FPD9rSlkXPGWgt2U50S2ZfLGahhj1TWim
 /xYFZCHT
 ZJ6iqJ73OQn0PQpCahIn/CmsP6XO3vX8BNpRjAAIdVV8MMbW2ihNxwkDYFHiBw3dF5T0V512+HpkiRbP6WmzwSbQP0Jb9TM0NQhxdYLZQyCZSiMNKUPMACknh7oBuBvHScYTJ0MVtANFbk09HBjP6Uc8jWn+V5uP8lNGgoqg8x5JZDm3ojc6XSIRkKfjpPJYJpNqOrLGPbPZFE8G+4UQ19jpCzJh0bnPchD0zNU25DnK164o7vSs/f799kWs2NCJW7/mhOHQp0A0vUIQNRFx36faxENDazFT8nX6+yIT+WKkIFAa/1ulrJ1BarRm5XW5aKdEKo5XGREaVJbzgCJ5oFjErjneTKLikSQMobj53uiMOAwgTcq2euOmfuh6FsPpxOqBgeRkIzZ2uGDE8p1wqkqO8WvUbVqXAcAAZdQik3DNd/GWZaA9htWlBjqPR52gIKN9pS4u3muig14ig25RL/mLArjrdbEllUKTpRnTpT7E+XW4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A seal added to a memfd after the memfd was preserved with a
liveupdate session is accepted without any error, but the seal is
silently gone once the kexec handover is over: the retrieved memfd
no longer has it.

memfd_luo_preserve() snapshots the file seals into the serialized
state, but userspace may keep operating on the memfd until the
handover, so the preserve-time snapshot can diverge from the file:
seals can be added at any point in the window between preserve()
and kexec.  Operations that SHMEM_F_MAPPING_FROZEN already rejects
(ftruncate, fallocate, writes past the end of the file) cannot
diverge from the snapshot in the first place; the seal set is the
one preserved property with a change path still open.

Reject the change at the source instead of resampling the seals at
freeze time: memfd_add_seals() now fails with -EBUSY whenever the
shmem mapping is frozen, i.e. from preserve() until unpreserve(),
and after retrieve() until finish().  -EBUSY rather than -EPERM,
because the condition is temporary: it goes away once the live
update is cancelled or completes, or the session is finished.  The
permanent F_SEAL_SEAL rejection comes first, so adding seals to a
memfd that already has F_SEAL_SEAL keeps failing with -EPERM while
it is preserved.  Seals that are already present stay addable as a
no-op: the call only fails when it would add new seal bits,
consistent with memfd_add_seals()'s existing idempotency and with
shmem_setattr(), which also allows the same-size no-op truncate
while the mapping is frozen.

In-range content writes are unaffected: the folios are preserved
in place, so writes to them still carry over naturally.

Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
Signed-off-by: Long Wei <longwei27@huawei.com>
---
 include/linux/shmem_fs.h |  6 ++++++
 mm/memfd.c               | 13 +++++++++++++
 mm/memfd_luo.c           |  5 +----
 3 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
index f89b4b151133..ecc319766a3c 100644
--- a/include/linux/shmem_fs.h
+++ b/include/linux/shmem_fs.h
@@ -208,6 +208,12 @@ static inline void shmem_freeze(struct inode *inode, bool freeze)
 		SHMEM_I(inode)->flags &= ~SHMEM_F_MAPPING_FROZEN;
 }
 
+/* Must be called with inode lock taken exclusive. */
+static inline bool shmem_is_mapping_frozen(struct inode *inode)
+{
+	return SHMEM_I(inode)->flags & SHMEM_F_MAPPING_FROZEN;
+}
+
 /*
  * If fallocate(FALLOC_FL_KEEP_SIZE) has been used, there may be pages
  * beyond i_size's notion of EOF, which fallocate has committed to reserving:
diff --git a/mm/memfd.c b/mm/memfd.c
index 05088ab210ba..3b5a33afa290 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -229,6 +229,14 @@ static unsigned int *memfd_file_seals_ptr(struct file *file)
 	return NULL;
 }
 
+static bool memfd_file_is_frozen(struct file *file)
+{
+	if (!shmem_file(file))
+		return false;
+
+	return shmem_is_mapping_frozen(file_inode(file));
+}
+
 #define F_ALL_SEALS (F_SEAL_SEAL | \
 		     F_SEAL_EXEC | \
 		     F_SEAL_SHRINK | \
@@ -292,6 +300,11 @@ int memfd_add_seals(struct file *file, unsigned int seals)
 		goto unlock;
 	}
 
+	if ((seals & ~(*file_seals)) && memfd_file_is_frozen(file)) {
+		error = -EBUSY;
+		goto unlock;
+	}
+
 	/*
 	 * SEAL_EXEC implies SEAL_WRITE, making W^X from the start.
 	 */
diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..277582211aab 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -63,10 +63,7 @@
  * ``ftruncate()`` and writes past the end of the file fail. ``fallocate()``
  * fails in all modes.
  *
- * Adding ``F_SEAL_WRITE`` also fails with ``-EBUSY`` while the memfd is
- * preserved, and after it is retrieved until the session is finished.
- * memfd_luo holds an extra reference on the memfd's folios, which the seal
- * treats as outstanding pins.
+ * Adding seals also fails with ``-EBUSY`` during that interval.
  *
  * Non-Preserved Properties
  * ========================
-- 
2.43.0


