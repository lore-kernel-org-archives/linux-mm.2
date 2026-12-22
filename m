Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03CA2606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jHYuS427
Received: by kanga.kvack.org (Postfix)
	id 941256B05B4; Mon, 21 Dec 2026 23:52:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 917DF6B05B5; Mon, 21 Dec 2026 23:52:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 854C36B05B6; Mon, 21 Dec 2026 23:52:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2827A6B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:52:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 96EB98019A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:52:24 +0000 (UTC)
X-FDA: 85570397808.14.C469CA8
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf02.hostedemail.com (Postfix) with ESMTP id 000C580005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:52:21 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=jHYuS427;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf02.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797915142;
	b=uLRp/t18f+gC3iNsv+vL0L4vzqWF8oLkizkWE5fDfUWIXEtubXUwWPhJUBARo0wH6LyAF9
	3CNLOtliRdrpWZa9JZ5rzdEQBIaWNNkvpaAdnbSHx48O637zS5ek09Q2Sl9i3uwYSK7g25
	sJzjfK++VWKBXPj9j+QsdYChp2yr4C4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797915142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ck2cgfMYBC3nNxN5b7CcgG7P3f44k/jjfNLjYUUv87E=;
	b=V3oes+p2pAdQsyAvOxcEQC9J+Jn6QswMuGijPmio+RlySiBdhR27LsZi88s4jhmkp/MfHi
	Tlzu1cJ5G1JiQ0I8dvi1m4OJ+G0Cn9vTaDexDrHLRyQohxja025O7JYDk9bJmNqPqDmy6x
	VX2OEF0ICiKb52G6yGtpvmUEXhj55I4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=jHYuS427;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf02.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Ck2cgfMYBC3nNxN5b7CcgG7P3f44k/jjfNLjYUUv87E=;
	b=jHYuS427ZK37aVVKUNpevgRq8k7zl7fF+lToGcO4W6P19g7RmDEH4QcDcy5biyygr+RoBmJn3
	/pr2UARu+akRUsT9MjH6Wy0Wtq8C4DT1H7L2/z1c0NkJwZRJr6XiJojHqHkXowu0wRNOA5w509G
	PV+cqrv4QiQWlQqLSM9fG20=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtjPN2D0hz1T4KY;
	Tue, 22 Dec 2026 12:50:48 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 781B240538;
	Tue, 22 Dec 2026 12:52:16 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 12:52:15 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>, Pasha Tatashin
	<tatashin@kernel.org>
Subject: [PATCH v5 1/2] mm/memfd: reject seal additions while the mapping is frozen
Date: Tue, 22 Dec 2026 12:50:04 +0800
Message-ID: <20261222045005.1049317-2-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
References: <20261222045005.1049317-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Stat-Signature: 7ex9zsktd3mjcbn7xswnigfdfikqq7f1
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 000C580005
X-HE-Tag: 1797915141-904904
X-HE-Meta: U2FsdGVkX19db172VfZ+YgzQQDKeXZD3QSTVyv6M9iFFaWbpWPmDj8gEPA/fGXfC4AhuIW9Sn5tQtbedsJ2Q6p2cbsFz4jgx3zDQquQs1CcXsSixnT/r5fwR9/vvcwtXRe0kVHAvtyZRuN8xdIQH/5dMA+wfY97J/GY0oEr34iIoLMGOFqUNXlnS5L9lEU351EjtYu8549EMQrP82A+FPqp+Bq7GprK2XLR0MigU0lcxfFIVzOvURVYYDGO0z4wpEhRulSLdMn62KvRmrNSlBMj4//X+ve4iCicBBJZFjrXRXhGVMWWXHqYZk9MHaCKMKX8+cSGf97gNLAyljg4KrHW3DEmJnSlcixD+QBdDsKq1FIN0zC+Skvs8nCQDGwbtN/v20iwVB8QCE5I7Ay20i8PVs3Ox6cpL5CK5cXqofQR3GDOUrMN9hWW+jfYwFxAwyxzlNdPsZE5ixKfXPed/8z38nql7A7q+S0JAHP5O+wlEFi3J416pxr70Ilah5icoKKYMXrpZExeCbvo/kkuddDQXtF708yGfhLOssr56cL5RKlduizVNwr5GiRdfDGRsrWs9/HCsQbgYU7PQ/tPElCwc+WPOft3kwGzIUCqV5cOOfP4K+BAjvArOJgjwM6GqZmb12LWs0HLf2HzBciMUtY4o+BqYiZhbBoZwFRhSEoZiVwWVnvpufzaA6V7TmDhg5rcMG54RYXmQrT+xlJYSRakOFqBElT+TkvAlrqKAeyBEECQt+YbxqkYudiaoOh0rRd61jsaGRASoSjhxQzmJ223lI1YVRSqRVgGDkdZFqPvrQVBBaWgUVZRrE4JZHeviY95kPlAusXMfmJmPLsxfAXQw7KBUpRr0vD64baL+gPtcOd2Q12z3kjnaM25V+r/MjTuGNfZloUVMK3L0Xc1eRXy5i3PoJxH4mjVzjNpauvUZc6B6D0oiXevE8BJzISnleB5TXUYYVL+DWL4fFre
 QsGhphA6
 0eW8+52lOGDGCyuBPvTDlh8/QwOLVrZc3Ymjx/mR4QKbcuZsseTM4LG/G3Zqz1j8i1vq4sdmX0upzUtcWL3pj9EYnXJ2IaSalRZQ8quNpkXApnguoHV519R9iJj3mEgvSewsNC9Wnw7vBXnoe9Qd7of9uAV+hsZVUMzFL2C9OytS3kuOqaZ79h7txi4Lni8JKOScg8v9CVS4Okx3HUdqeq1D6s/puAZr8hh1+0Ocs6ENa2B3DGNXhvDXJl2v4jE+Ox4g6Owslx7U8bmQwWH+Y02//S8BClYn9uVRfWyJlwspelF1XIGH7tiBoTY8spDWGEuDEeP+8ggNC4C8XhKmYkKuvpbOqDkseKzsjsIxo7kR3GOol/alZifZN5CfjlgxQhy2hL5wvJFCj7C+Nbb3KQwbRidzTLx6AO61rKpUFkuUWJz+t+R4bUPJVPda36DIiKooLmGGgNRt4qlPWII3lZJchQWh8EDBhpr+ONI2VTvgmntNcI0E2Fna++VXM1o+hp6iT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_luo_preserve() snapshots file seals at preserve time, so a seal
added afterward is silently lost across kexec. Unlike ftruncate(),
fallocate(), and writes past EOF (already blocked by
SHMEM_F_MAPPING_FROZEN), adding seals is not yet rejected.

Add shmem_is_mapping_frozen() and return -EBUSY from memfd_add_seals()
when adding new seal bits to a frozen shmem mapping (between preserve
and unpreserve, and between retrieve and finish).

Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
Signed-off-by: Long Wei <longwei27@huawei.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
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


