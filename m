Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79C34606A331
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GEmVUwii
Received: by kanga.kvack.org (Postfix)
	id 76D926B05BC; Sat, 19 Dec 2026 05:43:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 745356B05BE; Sat, 19 Dec 2026 05:43:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65B0B6B05BF; Sat, 19 Dec 2026 05:43:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 431156B05BC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:43:48 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B85EFA8B69
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:43:47 +0000 (UTC)
X-FDA: 85560396894.29.308AD84
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf15.hostedemail.com (Postfix) with ESMTP id C2B75A000C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:43:44 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=GEmVUwii;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf15.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797677026;
	b=tl2xuR0o20eD28xdhXYfR0xyVwfmj8KSQS6yo1809FtVL2kgEnGDh/NI2iobtk+68eAsh7
	5TMa+GaUdUh0Xn0h3o4TOHT+Nt+fcnUGwML/xLqSovt8Te3++iW59XjN57Pqr8WO0PHtW3
	KW8MwodYpgRu5mIdAemBCE3xcfGsgeg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797677026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QAmEWW1zstPhyZUabWTzV90Agb5/DrFLyfymWOV/c/A=;
	b=RXdhuHHU7hZhQBm/XXmJMyqrQRr2ZkR3OUkNWsb3wJDRZ3vlqoFlzgA34QZ7/18mzA+CuA
	s+5hlQwldJI+Z6KhBPt8aj6iedEACsZF7xB0i1WhDMfVEpx7LJc1o5jNAqo3Xf9bCbnG4t
	4fYWY4N8O7TDoO66pWktg1bXr3EJ0kE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=GEmVUwii;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf15.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QAmEWW1zstPhyZUabWTzV90Agb5/DrFLyfymWOV/c/A=;
	b=GEmVUwiigLh152ITRpuBZGTsmrc9Ob4abxL4PzjFo6LDsXfSDM13Lj9GbC8yzk7eM3S4IVCgV
	XuFr0WdHDYGYaDo8ZgxN97QZtdFjzY+1z56ObITmyYZ30hkbUZbVOaM/RF2bE9W7h9nJ++Uh+7j
	OpF//KqQ3jbZ3OCvSGwXHCI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4js1LH3Kbyz1T4GL;
	Sat, 19 Dec 2026 18:42:15 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id AB63A202E6;
	Sat, 19 Dec 2026 18:43:39 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 18:43:35 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be added while preserved
Date: Sat, 19 Dec 2026 18:40:39 +0800
Message-ID: <20261219104039.40070-3-longwei27@huawei.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: weohdedwcr7qjibbrrxqrfsg1rpo1333
X-Rspamd-Queue-Id: C2B75A000C
X-HE-Tag: 1797677024-46375
X-HE-Meta: U2FsdGVkX1/V5b4VgaYlHAnmMGvZ/vmDk/bd4hXxY24WiIEkbQ3nMDOqM0tDAWHOfygbMsVyNbRJdjWDau30VX+0XdUAddX6l3YA1jNBQNgJYIygKhSZ5CKjsxU+0nlO9TVcfLiJP16xGGa/iSmeaJsSdYM7jq3oHMyTVf4N4VAkwjZvb3XCSQ71xUYix599atrLKAJR7Mfe1a+p1fSBMLDIGD95BR9tK9BpM1dzGkBP5TLghOkPNZSIogs2H6QAOnT8l36IEMYJvTCfoJps3zlTbhgLO6Y2enY/w49zUppbuPXwT9Ehxb8ihisgP4Axpc62JZDtNymdzl55icw4mqU16cCE1F5oa0KM7sK+m62tsBKVB03XAEz+hEmwutvsV39wsmedJlNzLBxli8j3Mr4YBt7qGMsxMgEcgrBPxwOzRIopqxPEEHB1dZaLesbqf6jL21Wjegu3EgjQasrJONA5MsjSP5aN86vFn3bGK8eabiuKdYj6HDWTNgXdmn2ClHOvkqmJi45UromwKYCG9bI3/KNNvXOrrIgZUwg/KQDD8nBXEbueFvW3f4WO1niBRYI1pjZcmcKGFul8r8E+TKvUvw79S8MGPT231Lohh2OKtCVNstCYn+sLdrfXPkWYurf1KEDo1m40v07NWnajpwh0vLbJ4gcCDcIGATtkG39YNEjL3C7sxR4VI9VWFms860cntYwzVA6ReKhDq9ek936kDwVTBfPlcWNGpTeRAWk6Gb2eQzErWyGhlfKQY8oYEDz/M2TXzOtfCJGX0e8a20R90FdogQMQfkMhKTCq1fdLLVe0hqYiPOJUyFpE3YvRihfRl+cQw5UT4qklPDYuuRJgv3GXlwWH/+r3EsqLSc2I/POJKHVIRuZHQZLkeWH8AWN0ssxC8TF1STSPEA6K8Ia44hliqDh2WDKDx43gzczllobi4NdSZ7WC9iKCZF2/CM6oDiCPckIm7oj+mLv
 BjHpDJ3T
 y3x92/G5s2aJqgFj0P+jdUD+HaNRjohvoF+/0+5Wepp3r5Z9w0xLbmHj6G7WmKEK0D9C7rnJBGxwcpvPKA37lNCAXRjwgaBgn3YgsFOvY6BlJtGLIMmMyVceO2LEQEPAsCV9/1j80E2bCVUVe9NFkc+CLfU9fTmgMsXjxd92jilpHlzvT1IsaYY6jaiqmTiFz8PY0P+RbdsHFh6yIF+ZNzKExQ9c98Xa6WZkdO/x4p6xqcJB0mX4ANACzcE7Y+tLPHIsR14OjVCxDeX7cbLRqIu4j7GjtRFrEyhq7Je6PfqcpIeUnF7n9iwVxQcZ+gCThmXTUVJVAr7M1emFSTI4A9+TdlMvScyPeorU2NDWRarNIBqM2hUdJURAC3eJw9PWpM0hxa7F2nZ8q2mhzhICiJCoK6SgYeGdudJ8gdhWwckoxNFwIiLu3qSbXhBha6NEKjSNi1PEMM9TqMKt1PFvpLu2U7xg6CTe3zlRK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a non-kexec case to liveupdate.c.  While a memfd is preserved,
adding a new seal must fail with -EBUSY; re-adding a seal it
already has must succeed as a no-op; adding any seal to a memfd
that already has F_SEAL_SEAL must fail with -EPERM, which takes
precedence over the frozen state.  Sealing must work again after
the session is closed and the memfd unpreserved.

The test creates its own memfd with MFD_ALLOW_SEALING instead of
using the create_and_preserve_memfd() helper, which creates the
memfd without it and thus unsealable.

Signed-off-by: Long Wei <longwei27@huawei.com>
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


