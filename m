Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B199606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 11:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=e14KVurh
Received: by kanga.kvack.org (Postfix)
	id 20B546B05B5; Thu, 17 Dec 2026 06:41:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E3AD6B05B6; Thu, 17 Dec 2026 06:41:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDC356B05B7; Thu, 17 Dec 2026 06:41:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C857B6B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:41:32 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DEEEC1602A8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:41:31 +0000 (UTC)
X-FDA: 85553284782.27.9AC1680
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	by imf24.hostedemail.com (Postfix) with ESMTP id 96C50180013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:41:27 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=e14KVurh;
	spf=pass (imf24.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797507690;
	b=JPuYd6QwqAR933qv1WPp/hP8K0tH2duz48SYQaTa58Z6ohIMRLnqVFw2FAHivo9j9zybJr
	QzMOL/JrYqywPx6xyvMb1BtUioC0dNFG/eF2nK+qh9rSmWEgtlCcoJPjqTN3Y1ksDqO2Zb
	ixcm1sXQA1MSd/k1pb/bGASZXIWgws8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797507690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DZYNTmanBXFTXzegEmmv+oG5WzQJ9iVB/hiFpIb8v8Y=;
	b=Di+JZYBCQYbEWW3Eia5h4yvcWDW5D3cJFnnxiT0pWudfkjia2xjuO1kZwGksLOs7WmcVNE
	UkJzx84E7eM2E6SuGKrXFGEwHsitI1+mfDnqbJrSxvzsCqZhb27BpXUmL7t8sY5z1+mg4K
	pk4YEzL9RL2JeggjWalPiYOKcpNsgU0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=e14KVurh;
	spf=pass (imf24.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=DZYNTmanBXFTXzegEmmv+oG5WzQJ9iVB/hiFpIb8v8Y=;
	b=e14KVurh5aD5L7ZiMGKW0VpLaTUkUiJowjuE+TqUvPxHLloRWCWuaAj3FMU6/J/wdBW+wdVxq
	wRl5gQcuDL+SHZ6JI6xdoUsAy+LDvCwjLeIcz3/HJnshh+oABGanIqi4dUl+achBDJRepHPhtI9
	coaR1dwoatu7FvU/azBczu4=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jqpjb0MB6z1K9Wh;
	Thu, 17 Dec 2026 19:39:47 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 105964057A;
	Thu, 17 Dec 2026 19:41:20 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 19:41:19 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v3 2/2] selftests/liveupdate: verify seals cannot be added while preserved
Date: Thu, 17 Dec 2026 19:38:20 +0800
Message-ID: <20261217113820.220143-3-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217113820.220143-1-longwei27@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 96C50180013
X-Rspam-User:
X-Stat-Signature: kn5bi5u737yef11ad14x7awuz8niahm6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797507687-561100
X-HE-Meta: U2FsdGVkX197PHXo+atXzWQmCSRuhXAYQD8pwv+3/ceKtdSekZGltlQwAefyF3hALE+MOQb07RSvr6IyqHrvt4dZUuwSEEqh7/HuFd7ShNJ5QS+K8XqmEjVzyzCaBeXfLNaZAJfCT97wMUwLfoaSPBQziQfnMvPfqsCpVP7vogT/+dplo7whjdPx72bQVI4UyOZWMbqL9ER/HHwTGfj2jHYJ7g44SQAyPLwUYwE2B2NBRrKIXd5DPLoVMbzaDBQ9asV8VsqNors5u2nbLlgt+wnpgRLh99VZXA9Rlq2IvWBeu1zlVpJn37z9uQxoGzPN7w1N2AkJIHIFnGFB+T/ukr9euJjJlORpxjajuR/i/lSBZdg7S5b3QcsBz6PbIRvxFQOH3yl60+L+v2wdXuMjv2ILITvqIO0KrxIUCXQ2cZKx3ZeMTQLiS3LUIN5tKy1+J+A2oBx00eTb6esMmLvDK4ARlaoEVY1X1fCISlU6+AHxAiy8knHRJs0i0Q0x9IjE0IofwLpacccebt/lTpyOabrSHTprCHKR7aOx8fsEgfskI5NTKOxKhTpmqXXVz3m14N/H9ahEyeJRTDMyirsNdnTReukyIrDkz0eu/r51IqHlfKZIiI7z3yRvmL5toWU0yuSwOft75AuuGTwh/tjf2Gx37r8GRcu2fbvGutU/ld5kDjtgqC2NUVneQSQjXq6IOyv6QzyaCja26QGLcPiIOuudgNHgSxvMUMrKDfVHv6zEXQZKnoxj9oPjALRy9aLFJVu5XRgwh14NsEFgsMnlpPOsBUp1pymyRT+DV6AKzTuVeXOUwyizJXCJbFZPiccAtD9K1aWiEiT6FEKY+f0RE0g2c0Vs8QjpHB5Haq9Z7kiQTNeJ/NYtom9RhTPXA4tXx03WlHHx47KkZ/QAAYjOcyUY+hkALFxOcdmhekKTLTllMMo1vs0Y52ZY5iJwkEelkfTwdlRETGOxLHkU7uq
 SRrKobS/
 EkiXN8/ioD1ViMC+FtN4CUGYAjnoXI71cu0D1UpTctTY8rqtDy2K7F5MaC/nwVgafhbh0L16hE9LO5LcHRpDNYKCw6qCTfdbQFcSEzr+AMO2UCRgsZuEiXbrthAeFYvB140UVSu4ZkvWlpHpDRS31dSOA+Age/0xh5MyQeyTADqfcV40mvFXZe+sZvvFftZt9OktMjBL5/u0ZwegFJkAgpG/DE0+Dq5nsGAREy8Jxjv+a8JsARI1zhkqeN34BPSpaIMVuFtQ89P74KX3wcHXdWRBdJqWPLGuqwR/+7cQQRiFpRL+5MTMEaNsiGNej1FHpVXdNmpBiy8irrZkh0ZGjnpoTOis91NdyXtaJhMz7lNrgVTe7xh3nhhytC9AzMCNJVw1Fsq7kkXMeMoX9D7eh292JUKvtF4RQM+kZ+v4hSEskQgxIV0/1Z5ufDbE0OsIiua9OMo/Y2nwZStnepnbziLUx6ctvnZzKQbPy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a non-kexec case to liveupdate.c: while a memfd is preserved
F_ADD_SEALS must fail with -EBUSY, and sealing must work again
after the session is closed and the memfd unpreserved.

The test creates its own memfd with MFD_ALLOW_SEALING instead of
using the create_and_preserve_memfd() helper, which creates the
memfd without it and thus unsealable.

Signed-off-by: Long Wei <longwei27@huawei.com>
---
 .../testing/selftests/liveupdate/liveupdate.c | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..1f0c9eb9a8fd 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -359,6 +359,44 @@ TEST_F(liveupdate_device, prevent_double_preservation)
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
+	int session_fd, mem_fd, ret;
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
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd, 0x1234), 0);
+
+	/* Sealing is not allowed while the memfd is preserved */
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, -1);
+	EXPECT_EQ(errno, EBUSY);
+
+	/* Closing the session unpreserves the memfd */
+	ASSERT_EQ(close(session_fd), 0);
+
+	ret = fcntl(mem_fd, F_ADD_SEALS, F_SEAL_GROW);
+	EXPECT_EQ(ret, 0);
+
+	ASSERT_EQ(close(mem_fd), 0);
+}
+
 /*
  * Test Case: Create Session with No Null Termination
  *
-- 
2.43.0


