Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F83D606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GhXKRfK/
Received: by kanga.kvack.org (Postfix)
	id 88B6C6B05B5; Wed,  9 Dec 2026 02:11:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 862F26B05B8; Wed,  9 Dec 2026 02:11:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79C836B05B5; Wed,  9 Dec 2026 02:11:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 456566B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:11:20 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A020DC02D7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:19 +0000 (UTC)
X-FDA: 85523573478.21.E5187D7
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7D22C1A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:17 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="GhXKRfK/";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf19.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796800278;
	b=krLFY/ByLa/FGw+EObKNRJHVrbQn6I1LdMDHadUeV7LHCJG8use5lZsYPatJyj0zjeTnDl
	3Qslzlf/KfeHuQpThUb7pfwkP/Y7C5MFnOaCFZdvW08QwTWcUNjGYJg7yUVWfz/JXp5bxP
	SLn64ORyg3VyU2XaOk6sIKU71QHGJI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796800278;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rFh/LrRwXOFNKdY2UNHzM6BnyMfqb+YQw4q8ecbTby4=;
	b=qbcZBvd6f5TqQTeasaj+ioIPlvhHm0HoDvkFPpB7GXZJbKNLhASOCybGK05xC/iqv4+dgZ
	PyWDLGBM4+OVC8kZS9tBefOULSEvDrVft3bFvGYgaa4iKfjY+i/ezk6I7gL/07r4kaYL8g
	/rait73H5mpDvwsreXzt/gmL6Czi83g=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="GhXKRfK/";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf19.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800274; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=rFh/LrRwXOFNKdY2UNHzM6BnyMfqb+YQw4q8ecbTby4=;
	b=GhXKRfK/fyjX5QK4HtZrC5cSeOGuk+K4CbbJugbxJqXH9yP0tiiFaiBOe2ftx3hiU0mM90ujT/8//neboF6Wpcp3wx3npDMG7hYhTkj/DhvaOe7Q9syaBilG0HWkaLbVjsVvlF5qWQiskFiPZgMuLj1eSMvWtdMofFMAurcO47U=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R681e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgNg_1796800271;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgNg_1796800271 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:13 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] mm: shmem: avoid NULL pointer arithmetic for casefold flag
Date: Wed,  9 Dec 2026 15:10:50 +0800
Message-ID: <929afe91617ca686e3d20e58c6cb4b0c6afa7c98.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7D22C1A000B
X-Stat-Signature: ahnqyaeobuymzy6ubz3fnphgjr3nspf8
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796800277-181715
X-HE-Meta: U2FsdGVkX19PR2TMvNluCmHL915r6oH1PHmbwUOTcjARtw8QGuPtFoNl12Sw6ITQV6F1XSrw/QSnWHqhzEaaTxHP4ExMN+rPDchc7PdodytEO7pyd2jfkRpSfJ+F6JbauiIhkv1TSYK6Ms67VCL7DJFnIpF61GoctLNqxZSfr3M/2PQ5kY2ZqCA0Ij1MvbAEiDXqoA/ylkBEYqJrprpCY5EJkqtfVN80jJUcq8YS3kkBsjqlDVyB32vzxWac+MgXB4v5o9ygEDe9qU6dDDk/0Iw1OJrBh7JZIG5CKLmxB0EIJ5b/z2PNboDAfpjsSHv2LS3AiDLCjG9kn3vTPp4q+QMNMFa8oohjysiKn2kq2QVKJCAdXeyR/Ym6Vz+Kyiiyzmg5Qh5jIqL8zEQ489tIRZ3cRXbrs3Ciq3JW1hV/cXEivtvF8p3gel4UgOd1TWBsQi6PVUh0zfuTPS6FviOJ01cwnT03eKvnwYET2dPzPGMifcBf0KJbDg1OmWyvDjGc9oe+jLAkpp3zyHmC/oD4kQzFifi40nEFjIh8VlE6ojOMzqw6yDWiCL2kTqavBvnIlqg9CppWC7LJaiORY6g/kk4D6F+wKiLHEo5LVwSbXcRkkrHTlpEqWSYvYiJoiiHU24yj7qN3SgE8tEL09sZlwVkz3OilyEQsye8o08TQGKkSVqbFXpQhbF1JMh547u79X3T5NhchVmIGRHxVqP87D64PMqErc1dNtRe04EfBIYpNvbgnK3dDjFhmJmjK1f21VaKZBOy+TumzjWORAIN56Tk2l1L53Y7U08qr4JLxyFBLZVybImO/zU1LNaCKc00jI+bsFypLhgFoMfoDtct4JSszcjM0+WbvoYrrdPgzvaRvQuXKpPSLra3/jDaZjtPF56f7sQF79249H9pex75wbVu9oJKvTBSyKvcAFvTbmPAhH0p2R1aUymED0TelHZJpWYfWylbRKWeQIfTYiZH
 VN5W31ST
 U6JWowoYs/n10rd9CCgeiQ/u9xUNXQeicE36dEjkjLhC9h5PBWPM7vDPs/TOKQCTF555byOyM9tVD81KvvIeIMz+uV5sy1BwOOKT64iSyXS78T4ovNaS52WN9Ru5Yy0mxDmjE75pz9MZ4cmMj8srdFsMYYcYNq5u5t0i7NziznCRf6+CyZ1pyfSeD7ymk9WwWcZ+JRwpb2dtBrjtBiutVSVMlcqwj46M+FmBonYn3gbrnBPyjrnhBhpjLzhnJZKsTdgNlZXttn1EzfNKyM4OaWWmhE53LrIg9hliZD6DVX+jbEZAkn3WG1S0TIA8p4Wg7KUXtO5CiY0XfI2Xndvks8uucqk2MVypZ9RhAcq0yMNoj7doCqnx2uFLerUwd7UzByv/Ls58tVck+Ut/vI40HQ8L6BTmMSa8dskVFP/A/ddxVH4RzRq44vFAYDpNHOXbuTT7C1PKMMGdVlT0Sf3zprpjoVZGnyjLF9ur4g81swzgLoTo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bare casefold mount option leaves param->string NULL. Computing
param->string + 5 is undefined even though latest_version skips parsing
and the resulting pointer is never dereferenced.

Compute version_str only for explicit versions, after validating the
utf8- prefix. This also avoids forming an out-of-bounds pointer for short
invalid strings. Keep the default version and error handling unchanged.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ed476476-bdd1-4542-9007-787ae8acfd65
Fixes: 58e55efd6c72 ("tmpfs: Add casefold lookup support")
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 7d12af659f62..b40ab9dd3671 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -4914,16 +4914,18 @@ static int shmem_parse_opt_casefold(struct fs_context *fc, struct fs_parameter *
 	struct shmem_options *ctx = fc->fs_private;
 	int version = UTF8_LATEST;
 	struct unicode_map *encoding;
-	char *version_str = param->string + 5;
 
 	if (ctx->encoding)
 		return invalfc(fc, "casefold parameter cannot be specified twice\n");
 
 	if (!latest_version) {
+		char *version_str;
+
 		if (strncmp(param->string, "utf8-", 5))
 			return invalfc(fc, "Only UTF-8 encodings are supported "
 				       "in the format: utf8-<version number>");
 
+		version_str = param->string + 5;
 		version = utf8_parse_version(version_str);
 		if (version < 0)
 			return invalfc(fc, "Invalid UTF-8 version: %s", version_str);
-- 
2.47.3


