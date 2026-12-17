Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9584606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 11:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=y9Qu8pTL
Received: by kanga.kvack.org (Postfix)
	id 9AC496B05B2; Thu, 17 Dec 2026 06:41:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 984BE6B05B5; Thu, 17 Dec 2026 06:41:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C12B6B05B6; Thu, 17 Dec 2026 06:41:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 252C26B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:41:32 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B7066A0288
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:41:31 +0000 (UTC)
X-FDA: 85553284782.16.6F99049
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	by imf01.hostedemail.com (Postfix) with ESMTP id 65F1940008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:41:27 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=y9Qu8pTL;
	spf=pass (imf01.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.226 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797507689;
	b=Grr3qLFeHfOe5HBvKOkKZLM4c+4UQfzfoOXTKYiRAqHUkZWUC0DKK76q4TiwSXW6MXVXet
	uWcPPlR0pjLA9eyXhC/76EQFzaTRHETgIHWB4IIMqc2JoxFkE03Y1XWxsYDLaMhd/fZKU4
	emfQh2+38CqMVvpwbE/jHc6MPOic2Bw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797507689;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OmBwxXNCW2+1MBF9y4iZ2FTXdecnevU+sQGmkdVZAl0=;
	b=kPU/jhx7qhp/c6U4H9FfVX83lzHwZj/E/9uFtWbuON1hstgpyEWLNSJB0QiZddxuZLej6t
	rRxvRf2buEtj6J+eXl6Qbtm1qehJBBeKz82XfVjWguuEjPBfPAtw5hC5xDVBHHCA1wmNzr
	otqpuif/Xg0gzZ3OJZWEfA3vb4XBODk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=y9Qu8pTL;
	spf=pass (imf01.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.226 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=OmBwxXNCW2+1MBF9y4iZ2FTXdecnevU+sQGmkdVZAl0=;
	b=y9Qu8pTLzLJuN1DCHcUoptiNKDxGPXi1L1eWHqeGVlddAjo+YF8IRytesXDpg6WP19YeAWBW+
	2hu0MtrNaV7gX5wL6b7XFSLRlEF98VeNE7F5F26NRbQHckN+uRGpOpYtCG9jxnRzmJ6OT49EXza
	8VG+q68zyUgS6ocCntzU+mM=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jqpjX123DzKm79;
	Thu, 17 Dec 2026 19:39:44 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 8C5F240580;
	Thu, 17 Dec 2026 19:41:18 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 19:41:17 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v3 1/2] mm/memfd: reject seal additions while the mapping is frozen
Date: Thu, 17 Dec 2026 19:38:19 +0800
Message-ID: <20261217113820.220143-2-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217113820.220143-1-longwei27@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspam-User:
X-Rspamd-Queue-Id: 65F1940008
X-Rspamd-Server: rspam03
X-Stat-Signature: omz6aq1tx5koqyqdqhc1hqwizzwr8zk4
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797507687-584875
X-HE-Meta: U2FsdGVkX1/K6OBvHvRnGkKXGNq5KARi8nHpx4RlEUZDtOUHKoTWSPkOK3CbGs02Q2z4AlhyTbRCxiFnz9S63QLcqg4bSPVMwgQ2UfpLTsfJyqHYsBhG9KFkUVXzYYXgbmnTt+HOUSQUg4sKlUR3V2pobN5NkeTwqWWxp8G2z4Q55DBqAEImcQLXLf6XdZnmRH+BGm47qWS1PCxAB8jNCzV5e+/usRshthyhX1hgq1gQpq83ksN1E04qBlkPe0pE9DbC/meFvgaGPaaS+Q2bKcdo25wx5/1EZJj1sKzf3oxpgmxHi0lXr89nAmSwGISPER1BmgBE1rFjlnJ+J+7Yij81voaiyaQb/FcV6c54hbZjAjV6SGWx91r3f9LSR1FxApsn5RVJMBGH/VFKw8lwxEiCnK6WMpemg/1/CF3RFAdJOOHFIk0g+DCVya5VGgpOkuEktljXnjRaYxcsMb0prlYmSdpW4GeAb15z4+7h1weK7wI6pKZPh2yOUU4hMWbku7cww9Ob2WqiUg8k7SmqlWXRWiUwmPewzHE2FvG8btF2b37TRjd0jbsiJZtUrs+SzU3a1bx0CEnP7PjtriMWV1aGvj+p81WrbFzRThyP/bPOI8TIpr2t65f2H1Fk70v5TBTSzoPdt6vJTDkrVrRSabPDvIBFaAGFMCEzOhg0BIxSKPR3KxPDr2HanuGXnLhCVRJsEUSmTH28ehxwSi33wkyWCFi1utQXUe73AP9EJvGcbF2K7wsHBFqb+WAIeH0+WA7svujT777c/p4vTQKEOZOU6X+Z3QPOWFfl9RF7XN00tSrA5/dFwlighZ5IPt/RyIaSCPf/HD3LTb3KzOXaJmeGpw5+X9mBdpR5xiueE9AthDPoutHRpWBYjASmLakl3WZsvq5Fs/mVRU3EvGib2qPPfcSjb5d2947xUDFEj2eMfYaqUjYis7wob7rNDVShy+7PVD7+tzYFZ03/01S
 wbp7oCZc
 BJxE4BREZZarL+24X5p1FpZpY1D7FZMbgI1z7CMOIElKuajejqA+kGDLQDTDJc/0Y3gTF5s0tA1ipgX1HC2CFoPeeRW8ozvQ1KnNfroMlvhSP9PP3kpNvgAKS0YAM8A80j74b3aPUQO/7VSBpJ7zwXKgO1T3nbd7sMh5IHHw70JlcxPiQIizqQdyt1SnPssz2Um4ZUna263LuL4AptuVOWygUWG74T16/3wr3KuNcIgYBZPR4KZsoD6pHvbO8zSsTooVWbucfrcS/lBNDyMRgCOWKLM3QIzXRfVWF/uYU3cF1RH88Vi8oIKoz4xMAVtxXfFwgGo0dnT+angYrBwh5CpC79LQEAgSE8dz8TbiyGe0v5f0FYOSTBDco+jxKUd8zGWNYf9KaJdM8DwUgmsT6/NevhBpxpnfTvQh5qAUojPYSyoriOeh/P3xlxnIv8lvbPFGHjR/YC2cdS6CkvdqGD5PU60SQzGaXxuGiTj2P/tAdiR4=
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
update is cancelled or completes, or the session is finished.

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
index 05088ab210ba..ab0731967a42 100644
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
@@ -281,6 +289,11 @@ int memfd_add_seals(struct file *file, unsigned int seals)
 
 	inode_lock(inode);
 
+	if (memfd_file_is_frozen(file)) {
+		error = -EBUSY;
+		goto unlock;
+	}
+
 	file_seals = memfd_file_seals_ptr(file);
 	if (!file_seals) {
 		error = -EINVAL;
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


