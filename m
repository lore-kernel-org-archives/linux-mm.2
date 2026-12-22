Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4141B606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjbCt+mP
Received: by kanga.kvack.org (Postfix)
	id 5A16F6B05B1; Mon, 21 Dec 2026 23:56:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52B096B05B2; Mon, 21 Dec 2026 23:56:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F54E6B05B3; Mon, 21 Dec 2026 23:56:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C119B6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:56:28 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4DDF01A01BA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:56:28 +0000 (UTC)
X-FDA: 85570408056.21.92DECB2
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf12.hostedemail.com (Postfix) with ESMTP id 890F74000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:56:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gjbCt+mP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of baixi010011@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=baixi010011@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797915386;
	b=V4oBkle52HSfidXvTCwl47vzR/Kh2uQr860ejzcX8dPGx33fJtST6qDPDyhWanbpqLH9Bd
	ykFlAYOXRJxSzeTRUxQjHAA7y6RTz0IATh+RcExqXbJ6baX84m+TGm8Jy5AURF+17Xkki7
	aB9e3sEPTVIl7kgiOrkdgelH3UXXbak=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797915386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Yy2rPQlcob3OF83UQtCKGAIqYcs5CnyOd0GqBuHWaOM=;
	b=T+JyafsTQQBQ+HDbEnavZv2FDQHYxXs6eQ07QvDjM2IAsHlJHPLmROnatuk+YkVuU8LLZF
	aOQ8v5HmZTbD9/J+SvvqWcuR+HsXH3+8cuKacA6lo1/tlTtq1JlP8sMFWik7U5OA81lwtY
	2S6l9rxrcHdM+NU1TGh3GhdlwWGZMhE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gjbCt+mP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of baixi010011@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=baixi010011@gmail.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd69954c755so348143a12.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915385; x=1798520185; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yy2rPQlcob3OF83UQtCKGAIqYcs5CnyOd0GqBuHWaOM=;
        b=gjbCt+mPmHqJAQuDSvx3wLvuwCElWjMX7JlmWRN/OJxydRAnXWPWWc1Qu8RAhFcKh4
         6MnMNaB+F+1Ztlvk4WXgs0ERG37KUxz66Sujhb0jFtjxR8TOzwtziKDDhWzN36hqGEdd
         36Il8kYPN0DyI5wiHjmUoSwfOcDHoBPAVDiJ+wg63LXuzLNOoGyYWTracMW0pf7/dScA
         58s/fZmqE0oxIXSbOuXgDsdsG8G8QQPJ8TAyA2KCUJDXyUzo8tJGEvtcmGKD140vLx23
         kGuCShU+qSk6kG+UnZWE9KXjREhDSLqMJGO1vs5A++P9ZnXbTzE2cM8GBRmf84hDFuIt
         Sl2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915385; x=1798520185;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yy2rPQlcob3OF83UQtCKGAIqYcs5CnyOd0GqBuHWaOM=;
        b=mpFD+qupkRTsxbjUG0po1Lg8Yq1r7/nKWIunMFTD3LkjbQUpbcHk7NQyFyx6RTioLN
         Au2Y8M8YTmyi1ju2eHX6FE1yV8e3xj0U2ZutTSd49raeMH1TXdRwpyVuGgYVJCO5Vu7N
         VSfe86wFmT/zGsfAYhe9VS740BplO05kyWzNkAJfC6AVpAqXKnOtmZ35D72u7oSRWKc/
         FtHeeUa0rqJuXeka/SLwSyfgBCVABRPPHOrcsH9xxSJAZkC8Jq5c/rWimYGBsODwXzkH
         x4/4fm8rzv5F9HgT1pdRvT0HSKkf3Lc3oJr3cquFOI1QWOboX+6PPc3FaQNq4/b9/Yd1
         Z19Q==
X-Gm-Message-State: AB4q+uFSVJCCM5zpxqvf0yR8jAuT1MdHmAYsGhuMsseX6xx0Vzf4QgMS
	aufrnwCxbmJoONNiKSYSrUP+Smap/sVOhS5yuAQKwSC92j9KJSV5ozSe
X-Gm-Gg: AZFdTZeH88cMcQHDxZr+4ux/KoLMSGgC18EoKz99tAQmDqmPx+DaHICUFA6toENkW1J
	zqUApoWHqbb2PAcv6ol7A2PVWkGoX0JnOLOWv875qVPQRKaBtY42mO1osRqypcRu5Ogcye6dnok
	6rG5f+NX7WEYHChx2WQSkH/eLq3L5ATpqK/wTl7yygPS0tJR9czgrf/Q/H2tL2OYPy17qcE8xOe
	1fRyrZlOxzvqpccSWnHHbhPbPUKJZad4TfPNdLJyS0N6yEnft69xmhxojizSfdRRv+YWkrBEp+k
	DoA/I46zGr868jUY/dvhaf+WaJ3HrwLQK8L0vJBbNAYFk25fiW0HQnIy+dS55AV7842L0/41vhk
	TdrRCUDxtRnf9MBwVD08XI341dJjYTr3tT3atOF+m9PyWAZ/re5Q33/F0t+OncJe3fp5g7/r5jK
	GwbN3Nd32vD8CfVdr+7bWA48ySmR+c/BSi8dmhBqOwkaEefZ61oTBDfJWpfuYVD0k6IiSlEMWiL
	s1sRhl8QvDV0Z9jNY9+Mz0rJnF65LQGPcZmbHERVnSdJcLsfy/t5y+Kjt4bae8686AEJ3+difPh
	DgW+7og0vkwBoq6jKpLv56jenW80RTRqeiHlohdrRV036TTjPvDCpQO5/DGcFkEQZeBwk2d2
X-Received: by 2002:a17:90b:3c84:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3bbbb4c77f6mr817112a91.37.1797915385231;
        Mon, 21 Dec 2026 20:56:25 -0800 (PST)
Received: from DESKTOP-V69TFRH ([113.123.229.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm10384611a91.5.2026.12.21.20.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:56:25 -0800 (PST)
From: =?UTF-8?q?=E7=99=BD=E6=99=9E?= <baixi010011@gmail.com>
To: vbabka@kernel.org,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	akpm@linux-foundation.org
Subject: [PATCH] tools/mm: page_owner_sort: keep timestamps for secondary sort keys
Date: Tue, 22 Dec 2026 12:54:59 +0800
Message-ID: <20261222045459.1254-1-baixi010011@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 5d6et7o3t9erw96wrpj961eebyi4e5mu
X-Rspamd-Queue-Id: 890F74000E
X-HE-Tag: 1797915386-253536
X-HE-Meta: U2FsdGVkX19N79kFLr+t4Ru/DB2VP/+mwqAFAw9end9CLoiCHp/S2fRGkdEXBDuAuC7D8TNut+/O5N8GvZkg6dQLAyq45eTd1RV5AzotLReOler7Z5NWbwgAVh4rBrclsHGBUYhHAimIaloKmjTR5SESUidPQshQQ3hXuE2EY9DY/mSAD3NjeM+OfZJkIwxHog8u6iPA3JSNW/NUUlg6G34hlZEIh/x7u3FUeC3i2w0UrLCJzrJV0pTy1tt31EnbrI7VodW6PUOcOJDYju8OAZVCJH4iM5sV7RFQ4joEqRvRN89MCChy9MTaoZrBI+UsWYrY+dV7pHMFrLKnGo6waC07/NnVxurJoeZN2Hns79f97wPk0/6BC6U5iRMkDt9yhFJvRZDKZyT9oIrGmalQ8xXah28uZ7WXOZeY7Prb+xwVPGxekqSC/YrmQ88+XbT1+5qPGkalLbhOmg521LKYYAPffMV8jtaM/4+ZSJZ8tbN53i8CcPQXJaxXmIpHmLqHfAErh0oAEVR0gsfInEg50+Fu/DcIUOY5pjmJ1Jyk9fh4eFBo7V9P8ClszqqfzEZJKsxIjfQFk1yVJCKtxa2KhRhqbK8iC81ySLXlcfl1srx726gAwCKsws+GBTJHbvXytoXwSr/OWmc/MnBZsBpXAyQtsueDZY59LnRXw8RLgcEAENom36So6KW2xBJnk31xcckT3wLv/WYNx/K58qBuuOXkFNdllddoozz8wUvcqc63bhuOHTD8sFX4uXjAQqDQksZgGLrwcdmulWDEulzUL4oUjV+9abrLWLoPerVxx5FrWY9fXuEw2AXJDlEuJTeicK2dCwzSq1rglxgpWwaQY1mO6eoWKj2EOEOJbOcgSkkJtmfEUHcepYNwIjwtCJJpsF48jPIs64+qlYp5Q3OPR79tvvmwOMH9Kj9C/Z0EIffSria1LbBZ3hgViO17NELOrdIpYePcNChDIEmz+ny
 P0UfBt+W
 7XPZtQEdNdLeWoqNJRwA8AZuMDe9O23Y41KHnIolqyfIotMtakmfdK/aAWiop5OjaGIibd9JB4GJTI/5FQtNwm31s1tifddDI+2Dgz8sjbCPoE4/cffG70/2UFlfEQo+G2eaV6KXa9VaXqdEp/Fk5SrXU19KlbQaA/FECxe5hBx1uSH24PdksglQJbHj3iYmeQezZJ3BCY9tA4ZBhIiLLsr8B3mT60ANANqNkZGRfdUHvl4KsZfm757fiTJ4YtV2vCd418YF+m1136K790lQS4hK2xjd7SMTRlEnM8UNhZEFXYWO97kH90b3ilD2btEuGo2EYd6UG0nOfUcMNt2m3dPG3u5DoFRm74LXC1Lt9XUbHR5z1ZJNPe3o5G0L+V7cqH7jjUiGDWrKdTQ+LJHlSWlacvjiNzTt3mdK1YMhqzKFQi+zOxPxYwonwfg3psYxnzqxISz1iGCsG77tI65Wxu5Fz+aKGfFn8u3d/n13hhIzESw4r5642TcYnLtDlOJlS1Ejkwh0rLhH3K8VBLPQ4Coeq515iVyqkQ4DtWdOOXVCBeZLIbmQxBtcf1RshwC9iWigI1Uj2US3GiIWvw7rKEh6tXRjrQUj+yXlXCXyfRhlT3iXjYDkyOaRDXMokDaPmSxsk1lYDnoIq5SPxkWuAgdJY1HItWzNLoJz70G921v2p9WlmcycC3LzEBpf/pj4LicQG5t1oacQH/Ba8iiFcqky71/3fF4uht8SsW4OC8YjQHyE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With --sort=mod,at, two allocations with the same module and stack
that differ only in their timestamps collapse into a single record
with a blank timestamp. The default culling step compares the record
text before sorting, and add_list() strips the timestamp unless it
is the first sort key.

Check the final list of sort keys once before reading the input.
Keep timestamps whenever allocation time is a sort key so that the
sort can break ties. Leave explicit --cull grouping unchanged.

Tested ascending and descending timestamps, repeated --sort options,
short option overrides and explicit culling on synthetic records.

OpenAI Codex helped find and reproduce the issue, write and test the
fix, and draft this message during a review of Linux userspace tools.

Fixes: 63a150623a2b ("tools/mm: filter out timestamps for correct collation")
Signed-off-by: 白晞 <baixi010011@gmail.com>
---
 tools/mm/page_owner_sort.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index 6c2ac5d..1ac093e 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -101,6 +101,7 @@ struct sort_condition {
 	int (**cmps)(const void *, const void *);
 	int *signs;
 	int size;
+	bool keep_ts;
 };
 static struct filter_condition fc;
 static struct sort_condition sc;
@@ -589,9 +590,8 @@ static bool add_list(char *buf, int len, char *ext_buf)
 		return false;
 	}
 	memcpy(list[list_size].txt, buf, len);
-	if (sc.cmps[0] != compare_ts) {
+	if (!sc.keep_ts)
 		len = remove_pattern(&ts_nsec_pattern, list[list_size].txt, len);
-	}
 	list[list_size].txt[len] = 0;
 	list[list_size].len = len;
 	list[list_size].num = 1;
@@ -925,6 +925,14 @@ int main(int argc, char **argv)
 		exit(1);
 	}
 
+	/* Default culling must preserve timestamps used as tie-breakers. */
+	for (i = 0; i < sc.size; i++) {
+		if (sc.cmps[i] == compare_ts) {
+			sc.keep_ts = true;
+			break;
+		}
+	}
+
 	fin = fopen(argv[optind], "r");
 	if (!fin) {
 		usage();

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165

