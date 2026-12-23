Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89DCE606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTYDbM4B
Received: by kanga.kvack.org (Postfix)
	id 4E8676B05BA; Wed, 23 Dec 2026 12:14:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 498AD6B05BB; Wed, 23 Dec 2026 12:14:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D6666B05BC; Wed, 23 Dec 2026 12:14:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C2B0D6B05BB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:14:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 48DA11C2E12
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:25 +0000 (UTC)
X-FDA: 85575896490.14.1E22906
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9DE2510000A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:23 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XTYDbM4B;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798046063;
	b=g1uWWt5UyB7xx/mbEfeaAqOJiCOH5y30SbG+ltCtQzy3L+jSu/vo5wOLZjjwtCriD7Hgn6
	OFLvKEUAb6/EgKHYtOVhg0lmNi60lD+Nmt85XvSY8hUt0JOsxsU0s9LXNC1dfsOTwPgTor
	uLhIKiGdHkKJEG4rQl7LpZA6IFNkFsQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798046063;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VcZWMAyPfYmmuxDBGXfb9xMYRQmzK8Ke42SfcyHw/Ek=;
	b=VJovn9Ls7V+n/hvRa6wj+GBi1V9fncmHC3/BTl3e6ZFLM9sxAFcByTSY9IXegW4ebYdfbi
	G/fR68UYnmAQQikvsSrjKdYuAXyZXnKQNxGAnnfb9e6W43duDMK0Nc29OHNaflDcEbv3sT
	X/pZQIFFjCPM4raNfHBTwoXrOZtwixQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XTYDbM4B;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C71A44EFA;
	Wed, 23 Dec 2026 17:14:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59EF41F000DB;
	Wed, 23 Dec 2026 17:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046063;
	bh=VcZWMAyPfYmmuxDBGXfb9xMYRQmzK8Ke42SfcyHw/Ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XTYDbM4B7+rFodF27L4zdAMHQySnBpZIyqT3zjwaJ2pYfBuHof4rpkpPBURtZZHan
	 Seal4PWE6ivDlErNl19GgJHBFEsPf5imotemTsVlzbQD09JZuxVCrMtmQp6pQ9/FZx
	 hac+odGXvVfOYLtzeQDOK87jbyhEhiJWQCtegSyGLgzBXWG0S1RxZOZnLrVkOKk/ac
	 2yRyog/as66lQlC2F+hyf1I//KZFXL0tBAOnIPF21/vqTXd7tKGESrMqc5nO9IIk6/
	 fnSe0lKs9+mNdKuFZhYb5Dzj/soCJsi4RUPqsars+AhQwxK40PdK2gDiQ2Xsi+AKD3
	 k/G8p8NIjZbZQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	corbet@lwn.net,
	linux-api@vger.kernel.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: graf@amazon.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH v7 5/6] selftests: liveupdate: Add unit tests for LIVEUPDATE_SESSION_FREEZE
Date: Wed, 23 Dec 2026 12:13:59 -0500
Message-ID: <20261223171414.2923988-6-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9DE2510000A
X-Rspam-User:
X-Stat-Signature: y1mep8d7xqzpn6f9npsck6mwpaewjsdz
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798046063-915228
X-HE-Meta: U2FsdGVkX18my05J376gFjzHbCn5glzjl2fhqNpc0Jct4h7CF9zLZ8wpDBdonYwuXREC5colbRwCP9uL6KR0rWIPUSXPv0hDqhjiakjxW8F459T3/4Gj0u4Wfd014lwRGzbJIXDCZiPK6+299l3PyOh5s7+KPGrOlAtq8W6Nzg9zu0QbsLTc7CgmbACfUbuuz8vwTCh2/oKH3Z/0BwvnEowthX9MaIrxdNszNYLDcK2bAeP+YDDHwsGwAnKP+IBoQbHEfSYMfGUgGUWCSSXV3mVFix3XVj+fgog7igXTpUwSyOB453hC7zBGECvm3BQq3j9pMGCnCEm9YkJTKXIbsvXCWw2EC4YXc2JWvWoqaq7dZohY4mZNF3SW6312xoQtHy1yxtxIoY79uZyurTglUeVV4mNpv1yzd+icIQyykgfcncvYtNxHYmxkNEAwf1IMfprFyGs2PUOqx/+gmSucCdIRsJKWCQAlcdEkQzVBUqNVizQlqdKe8Vp1TkZaIIUV0Y/VbpOSWQOGO5xCFuW0tn8w/6GPsGgNYwWjUP64Qfx0SRsXT3AcGsh+ZCIQA8tdVNO9cu/RYsW3cXmGBsoLluyFzYjpa/kybyPAK3lzQcSwDlmh2xHKCbk29ha3BVswyoh/zZ9SuU4VppsqUWP8IwOWnDtfzDxPl/QFkqKJJonch2Adc5+stylGqdAktLD+di7lrJtYz8sAKKeG6NomnlNe1cr42CFRUhIcSwzg2qRRh7eYAC8AH7+dVknZ951s5LboH+t9PciHn2R0ZhkeWBhY/fshwv/9e2PL2aODNYKoH9jmLKM9N874CeOc5fO8lDJIblSaIXrJ4zMZEZqs7Ni1KWdou8KOy9DbTTRC7NXw9Fq0wLYB0O8SmYJsWFLLzNDa2ae7nt9bGIFMrdy9CjFGBhbWmH0rCunQNBqzHn09CN5BibKfhI9xsqwuFwI4258nsaztEfbQcfqKdsF
 TMMJgUtG
 0NvMPvfW8BdyzL4uQ0Oi7uBfytrv2OOng6is1sN+KjCTgNBVZrDj0dhYAeUhOn4XxCd+fpCrrHX9PWuxWqO91Ue9X+n9GHIOMS0owLqK7JGY0Tsh0J7NhTGUPudM0R0K028MgniZDdH24HB8TPHoz3NvStmydZH7ujnZtM9y49pPsiUxYtzSnROBfkazSpR+9PBMKJwyGWCN0vjuG6MiB6ZaX0RWNF95z8OFJ2LZQBfsJf75kctPfnLUCHnQfl/ECFNd+CjVRxl0jNYaidUAzAHVWg9IONYyjB64rzyST2fE2L5VKlSt6mWt/7P6+XSxqHDdJgVzyA7kaX1J5ADeYvll9b1q1JkLkhAX/o/gH4jCbYOcO+ekDLogqZm4aD2LACsAeecittfgkN9fx6S7+WaXSwrJ/l8/YxlqrFOfxEODlKPKfTOkZMdNYF/7unM7aT2BhINfM1ZWxlj5TKvQKE+ko7QPvQkQKcN85stIBJCC6+txAG0TLcNuKlUt+RGfMg9My
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a luo_session_freeze() helper and test that unsupported flags,
repeated uncommitted freezes and attempts to preserve another file
after freezing are rejected. Verify that closing the session lets
userspace reuse both the session name and the memfd.

Keep COMMIT out of the host tests because committed sessions survive
close() and would remain in the outgoing LUO state until reboot.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/lib/include/libliveupdate.h    |  1 +
 .../selftests/liveupdate/lib/lu_utils.c       | 13 +++++
 .../testing/selftests/liveupdate/liveupdate.c | 48 +++++++++++++++++++
 3 files changed, 62 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/lib/include/libliveupdate.h b/tools/testing/selftests/liveupdate/lib/include/libliveupdate.h
index fa07fed08364..34657d6eb67b 100644
--- a/tools/testing/selftests/liveupdate/lib/include/libliveupdate.h
+++ b/tools/testing/selftests/liveupdate/lib/include/libliveupdate.h
@@ -26,6 +26,7 @@ int luo_create_session(int luo_fd, const char *name);
 int luo_retrieve_session(int luo_fd, const char *name);
 int luo_session_finish(int session_fd);
 int luo_get_session_name(int session_fd, char *name, size_t name_len);
+int luo_session_freeze(int session_fd, __u32 flags);
 
 int luo_ensure_nofile_limit(long min_limit);
 int luo_session_preserve_fd(int session_fd, int fd, __u64 token);
diff --git a/tools/testing/selftests/liveupdate/lib/lu_utils.c b/tools/testing/selftests/liveupdate/lib/lu_utils.c
index 74d41115c281..51384374305d 100644
--- a/tools/testing/selftests/liveupdate/lib/lu_utils.c
+++ b/tools/testing/selftests/liveupdate/lib/lu_utils.c
@@ -198,6 +198,19 @@ int luo_session_finish(int session_fd)
 	return 0;
 }
 
+int luo_session_freeze(int session_fd, __u32 flags)
+{
+	struct liveupdate_session_freeze arg = {
+		.size = sizeof(arg),
+		.flags = flags,
+	};
+
+	if (ioctl(session_fd, LIVEUPDATE_SESSION_FREEZE, &arg) < 0)
+		return -errno;
+
+	return 0;
+}
+
 void create_state_file(int luo_fd, const char *session_name, int token,
 		       int next_stage)
 {
diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 3e5a29b070f5..368cb3b35861 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -570,4 +570,52 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+/*
+ * Test Case: Session Freeze
+ *
+ * Check that an uncommitted freeze blocks further preservation and that
+ * closing the session releases its name and memfd for reuse.
+ */
+TEST_F(liveupdate_device, session_freeze)
+{
+	int session_fd, mem_fd1, mem_fd2;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "session-freeze");
+	ASSERT_GE(session_fd, 0);
+
+	mem_fd1 = memfd_create("freeze-memfd-1", 0);
+	ASSERT_GE(mem_fd1, 0);
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd1, 0x1111), 0);
+
+	/* Unsupported flag bits must fail with -EOPNOTSUPP */
+	EXPECT_EQ(luo_session_freeze(session_fd, 1U << 31), -EOPNOTSUPP);
+
+	/* Freeze the session */
+	ASSERT_EQ(luo_session_freeze(session_fd, 0), 0);
+
+	/* Subsequent uncommitted freeze must fail with -EBUSY */
+	EXPECT_EQ(luo_session_freeze(session_fd, 0), -EBUSY);
+
+	/* Preserving a file after freeze must fail with -EBUSY */
+	mem_fd2 = memfd_create("freeze-memfd-2", 0);
+	ASSERT_GE(mem_fd2, 0);
+	EXPECT_EQ(luo_session_preserve_fd(session_fd, mem_fd2, 0x2222), -EBUSY);
+
+	/* Closing the session FD must unfreeze and unpreserve resources */
+	ASSERT_EQ(close(session_fd), 0);
+
+	session_fd = luo_create_session(self->fd1, "session-freeze");
+	ASSERT_GE(session_fd, 0);
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd1, 0x1111), 0);
+
+	ASSERT_EQ(close(session_fd), 0);
+	ASSERT_EQ(close(mem_fd1), 0);
+	ASSERT_EQ(close(mem_fd2), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.98.0.rc2.307.g244b56dba8-goog


