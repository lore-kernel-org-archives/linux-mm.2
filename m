Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CCB7606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=stld7HW7
Received: by kanga.kvack.org (Postfix)
	id 3E95A6B05B0; Mon, 21 Dec 2026 23:52:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39AA66B05B4; Mon, 21 Dec 2026 23:52:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DD196B05B6; Mon, 21 Dec 2026 23:52:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0A4A76B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:52:25 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3EBB11613AA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:52:24 +0000 (UTC)
X-FDA: 85570397808.19.CE7E008
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2B03240007
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:52:21 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=stld7HW7;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf04.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797915142;
	b=7qz5lOpW5niNRY4oQDMSBUsZtoK93Zif7tb38C+uUp/xF+YCNn7/aEl//EBruiy36idLMr
	pqgBDfvn+Ro2Lp6HSdANuK42r8v3ff5Ot5TIfsBPjsEonLPeK9b2KGyCZb5vW5cq4UKbJs
	vKpMQYQ7bW/7yF008wwhQcnUlABkwuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797915142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YsDR6V+kurflc7huBfsQsU6KN2Fy73x2G7kSS3fNucQ=;
	b=SiNEoA7Kz1YQrTVkLbP6ojoOzBEwWf834xTyvMgfZhREoMfDAbmAaB+srJL8tbiN3oDzfQ
	d2K9Udqe0kDc7Pj7WRkC+pF94o6LSbmNmXu6Znh9P+p9Y4tKNurni111wgDve8/bYMvCTy
	h4YTJKJRUXHvSGcJdMrskTxkssX2ED4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=stld7HW7;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf04.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=YsDR6V+kurflc7huBfsQsU6KN2Fy73x2G7kSS3fNucQ=;
	b=stld7HW7CkdqngRkQZnJLNmFleeJm/81T+RwoDFlqwpDQ1VDLfg1Oh/Af1Wr+1htOm5gWTlN7
	6hYX2ZcT/7A9PySHsn74QzQluKbnakahimmSLn85T23f5UgvDQShbvNzVrGukmDY4j9uLAM+2Rm
	7sGoaXw66ewzl+4V3UFyk74=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jtjPF74cYz1K9XB;
	Tue, 22 Dec 2026 12:50:41 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id E505440586;
	Tue, 22 Dec 2026 12:52:17 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 12:52:17 +0800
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
Subject: [PATCH v5 2/2] selftests/liveupdate: verify seals cannot be added while preserved
Date: Tue, 22 Dec 2026 12:50:05 +0800
Message-ID: <20261222045005.1049317-3-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
References: <20261222045005.1049317-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2B03240007
X-Stat-Signature: 16w3k14c1baeiraqx7rzycaizydh9qs6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797915141-581713
X-HE-Meta: U2FsdGVkX19hPEOFVWTeSvgdvPuAFxRcsmHrxTdvCnReKsJ1igNwLlwLfT9MI1oLku6uHTEaXx0t53l6Z48vRZ9kUMNIUYw96RG+qKXQhU2RD/XviqunlpBPfe+rIYlLVex4ojzmV986uBq7pMQV/Ct/wd9hgkbq0eqaca+Ib7POZOG2ZmUmZMUXJhy0q+STOhZ+Kd/EF6BHKjMGIs9hTCIlkrtBmwamOQvh1lypYUqQmPZBI9trtuP4+jmJmMVlPEqfVuCLlgmLhGZoYmbemThIx4nHpUHX30jclLyovK1fmHoq9YbPE9BGOKJ4AKHIpaoBKoGNtlsyJAlyOAZs+YsMbX2PHV+1zFaPXiY9AUiI5AW+PPbBJfgV4Wmkmd4DkR5xbPrtfhiWZYMdfRmkDq+hZk4oKgbzMDN6yl9zYc405J/gHgvvh1iLWZrZRTFEOnDUhKcu74REH7aD4T1z759wxXmyLTvWCxKSG2D96fMt5OmyFbL90lwP8fKmiQAEUzsSzQVpvVBNQDDQ2scLJYONHD5DlRbTuuP9FMEzFB5TZF6uq7uXfIFjx9az/rDQaqjcvS1411f59I287sPO5Ru394qrSS9xxKDYiVW2HdSMac18WVn4nrOTJhZZWwQEXyiYVKMcUX4tKuNNAbxf39+/gM6vxDCYxHs5iLdaN8DYROFPMsd8+G5fH/d02v/zSOJxmy8j8a6HGOGEL+HOfuGIX7rwl54WGGAF9ByJ63koDqtGUX4q+0SuV4a5F0rbf1H2hWGAvDaoLqJ1RsOwt7Agw84Ojq1vDVYJ5NWyF92AE0bo+voYN5NpOoOnr3is2A1RJuBejLIiSs/DLxQlhhKAy/WsQ6J1+CKy9qajDgbeOrdvDbABZmYWSLZk+LeG9DdKPEiDgpUyYqqqhJ11TeLbTEuXprYEzAcsjAirZNte1Uh8yERoGwnzN42vqzYFZs6zxPyz0O0rs+Nkcbv
 qBWSGtLP
 fxWvce0g6tQ09VJs5o8TAANHyvCOs5k5LtcJ60LDByuvaOuTA/EAaFBX7GGiSs7A/niPwC9OLznQkYh+zYWNjwyqgTs531OPCcSQW0Ww40qLjT5kRxUNfLppMk9moxTDbPzHRYacWZ0Symxhl2BpMlj4lxe03YQFnqfhNraZ9wD+mzo2mdu7SrvUOtt/K5cKbJeXPakHu+xRS1e4A4P/6OOZYk8lHPQZEX7A6JYx8PtW/WyR99tjt0I59jvPDIZvYJ0cYJqF0lmd27BUK9HOveaGst2qIqHye8Y85APndRzaaVlDgdnG26Vi0GyC9VbXzoASrjk5tPXsDUDBIQ2oNLJt1Qf6dlIKyUHz1RgDZEYJWLon+hOWKAxhsnDibX9ttv+ZKCxb2ZYjx0j6bFvkWV2kDMRYEB0SW+eVSVUked3C6+kVzYxTm4eexBsvpJR1+RxaIKlSbNxIp9IwcHY7q/3Omew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While a memfd is preserved, adding a new seal must fail with -EBUSY;
re-adding a seal it already has must succeed as a no-op; adding any
seal to a memfd that already has F_SEAL_SEAL must fail with -EPERM,
which takes precedence over the frozen state.  Sealing must work
again after the session is closed and the memfd unpreserved.

The test creates its own memfd with MFD_ALLOW_SEALING instead of
using the create_and_preserve_memfd() helper, which creates the
memfd without it and thus unsealable.

Signed-off-by: Long Wei <longwei27@huawei.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..cbd05e04c023 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -359,6 +359,68 @@ TEST_F(liveupdate_device, prevent_double_preservation)
 	ASSERT_EQ(close(session_fd2), 0);
 }
 
+/*
+ * Test Case: Prevent Seal Addition While Preserved
+ *
+ * Verifies that seals cannot be added to a memfd while it is preserved with
+ * a liveupdate session: F_ADD_SEALS fails with EBUSY. Sealing must work
+ * again after the session is closed and the memfd is unpreserved.
+ */
+TEST_F(liveupdate_device, no_seal_while_preserved)
+{
+	int session_fd, mem_fd, seal_fd, ret;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "no-seal-while-preserved");
+	ASSERT_GE(session_fd, 0);
+
+	mem_fd = memfd_create("test-memfd", MFD_ALLOW_SEALING);
+	ASSERT_GE(mem_fd, 0);
+
+	/* Seals that are already present stay addable as a no-op */
+	ASSERT_EQ(fcntl(mem_fd, F_ADD_SEALS, F_SEAL_SHRINK), 0);
+
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd, 0x1234), 0);
+
+	/* Adding a new seal is not allowed while the memfd is preserved */
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, -1);
+	EXPECT_EQ(errno, EBUSY);
+
+	/* Re-adding a seal the memfd already has is a no-op */
+	EXPECT_EQ(fcntl(mem_fd, F_ADD_SEALS, F_SEAL_SHRINK), 0);
+
+	/* Closing the session unpreserves the memfd */
+	ASSERT_EQ(close(session_fd), 0);
+
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, 0);
+
+	ASSERT_EQ(close(mem_fd), 0);
+
+	/* F_SEAL_SEAL keeps failing with EPERM while preserved */
+	session_fd = luo_create_session(self->fd1, "no-seal-while-preserved-2");
+	ASSERT_GE(session_fd, 0);
+
+	seal_fd = memfd_create("test-seal-seal", MFD_ALLOW_SEALING);
+	ASSERT_GE(seal_fd, 0);
+
+	ASSERT_EQ(fcntl(seal_fd, F_ADD_SEALS, F_SEAL_SEAL), 0);
+
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, seal_fd, 0x5678), 0);
+
+	ret = fcntl(seal_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, -1);
+	EXPECT_EQ(errno, EPERM);
+
+	ASSERT_EQ(close(session_fd), 0);
+	ASSERT_EQ(close(seal_fd), 0);
+}
+
 /*
  * Test Case: Create Session with No Null Termination
  *
-- 
2.43.0


