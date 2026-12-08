Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84A12606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E2ZFnPuA
Received: by kanga.kvack.org (Postfix)
	id 714446B05B3; Tue,  8 Dec 2026 00:30:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C1236B05B5; Tue,  8 Dec 2026 00:30:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AFB36B05B7; Tue,  8 Dec 2026 00:30:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 365056B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:30:15 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AA1E2140A23
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:13 +0000 (UTC)
X-FDA: 85519689906.28.08E2F2E
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	by imf24.hostedemail.com (Postfix) with ESMTP id 47940180010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:09 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=E2ZFnPuA;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf24.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796707812;
	b=RoPyjNH00St91mOeAC/vhzidwextT2PJsflNfP72M2Wbk3t0+xp6E2fE4YpCO7/1j+Wr+9
	E2YkheSHx9CRLHtup6ItikMCtT24BCPSkTDWlIcY3PAP3EpjTTaG8BbAKTgHrh5qpNnVE2
	2/5fJPsCn4HAzNWbGxpPLwlq4gx8QRw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796707812;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oH71n1TvA/TBLjArQLVyJotYxJCalD+LBn/tbXQSo9s=;
	b=vhhguS8SKjcjSVemzE8ZmpeglhyVbRXuzfyTSeU8wRP3/qMERVvs43WlmQMgLzkCmmuBe7
	RpWifwnNfJKwl8nEdhEfq/StXYbLbzUBARGDZs7peF+/cyRIxxBUHmcGAJWJF58R7D0Yen
	DiI2N/BrdVCkZDvIz/an3qaEKy++ohQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=E2ZFnPuA;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf24.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707806; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=oH71n1TvA/TBLjArQLVyJotYxJCalD+LBn/tbXQSo9s=;
	b=E2ZFnPuAEHL/w6M2p5eH/lt5Ukl2bg5Z836UfoOQ4eUFTnNIpXOSxDfQ1A/df4Jyyn1iGDHkcDdf1Ln1Ntj8TgCPGk+I5l31KnIN6ZLmHapbsuWnu69014Kt4PIuvDF4uOSQZefw8zrvzPV28FkV+apkUez7TOrd5lcXpB8SjcY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixPy_1796707803;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixPy_1796707803 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:30:05 +0800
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
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] mm: shmem: avoid NULL pointer arithmetic for casefold flag
Date: Tue,  8 Dec 2026 13:29:44 +0800
Message-ID: <cf7255740274034ac3617e42b4636fd6d01ef263.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: c7b5ghnbsb6niqzr5maacbnud7a7wgri
X-Rspamd-Queue-Id: 47940180010
X-HE-Tag: 1796707809-953307
X-HE-Meta: U2FsdGVkX1++ItU6s8LFQD8GI17NhRg2VZBnYfD5bEZedq8XHfDsWgmIhQrnpa92VVy8dRIYMvF3HYKHAbl+VPRC37LmEO8GEcsyxNjxC6CE+tCm4/En33sahQTqWN/MRIoNkaTOrPb/Ocu33cKsBOTHNacgCIDMuCv9kuRezPC6OBuSSWG5ZMGOZLcc/a5nn3XRUgnne/41a9ijizWOH+vwxr1q9TMeb99+PIpT2k30CVxakfy1gXRh6Yrud96ss5BuOLeuXMHgcHXAz2PG2i3riuKltQW7zwyaMe9qcZN4JcwlYVMqfkwYzZGHEhC6fQmK53saeQuWz2SVf/hZ/li+97G9otqysPmYG+HiHNXnXF48WWQBg0DheI+3+vzf/rPjh4TSHcFgZXhjiCFH4Kxo65JunYw9NvkAoEX2Em8ieHu9cLQhwj5jXB3r6fjmZfEGc+APKic3uDOLhXIldsO/Wgovi4zBsyboA+vceOpV7XCZVq1uDY3dIU3u2P+kpMq1JXpSGH1mrwZ0teyzRJN84e21VW22B0g35JKdEnW+1HKAkW5bbogWBeiqqNApZ725qgkYks4J1c570FVWkraORWu3fTadz5txKU94wJOOBnHE+UZDU4k+BG7TyKaXv3U0uAuaHtVtPJBF7rQ9rZeYX9dmCgovHg4Pl5Zg8P5gnMi9xbm2wuJ//9bfuVmF7DLkdqcrxjTixNePnDQbZ3tYcP8zztNMRtiII5y75pbCZkII20CsHcBK8gcs+N80YpooNfZySKiUNBJKhq8bgUBQb11f5Ldydpseqid2BNCB85pd8DqWXLkXO71p+cRwZHuu7NAFYkjwxQcblP8IzZtXsQvgpXDIB6qNxHPCaL1kaZqR+CEPJHi33axF4pIoW4Rzd9/hZpa8zHtT1+43QpkRbQ5FhwzSlOH+LTZnpDZJpdXYj8n5aLTpeqE61xB7wQx64gHD68gyPJM1FZo
 8+jzooT9
 N2bXI0Ye8vHb0G7P3wHBSPDBcRj2UAJGbwwPuaEpbTfRMLon79Vzecj6iQnm1WCyhV0swfbtDit9H1XIT0lBa5ZMwbt2maIOpUds24WTCvqMSWsRywEo2h1Ee1Rgkjmq1m8x8VUA1PHtNwR1BNr3nOpGaauyN8e5IAt8+4UP0YBtF8uee1ej1zPyqbakdzbuXL62ewTizEvS36F7gqHnyJQPa4pIHq5D6CxtG93FHAuBlrM9gd7oat+yK8ao9DrPvthel5CZY72+jegBEKJ4CvmUHSuFhUzCdwwzLEBq9I8GJUixt3x+4OCZJVzXGZTF14lKTM5ReACyIQD8uvTnv3o+KQ88OWVbatY5SHWECmqCoRguUAofLq31fIAMmi0HzuA6wdTlGw7rKnl0Gk54NSfBJUkyVX8AcuAGmUDp3kb9owc86Wjel1llXNa4Hm9+RhY4qIDyyaTdQ+nzZyuu0oWpaDcjtzcnTEDxNCAKcPMibmag=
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
index 074f2ef36281..319683321e2b 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -4882,16 +4882,18 @@ static int shmem_parse_opt_casefold(struct fs_context *fc, struct fs_parameter *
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


