Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F5A3606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KA+ZHGMh
Received: by kanga.kvack.org (Postfix)
	id 0CABA6B05C0; Wed,  2 Dec 2026 20:22:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07CF46B05C1; Wed,  2 Dec 2026 20:22:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED3836B05C2; Wed,  2 Dec 2026 20:22:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CE0AE6B05C0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:54 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 54676A80A4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:54 +0000 (UTC)
X-FDA: 85500922668.27.43117BC
Received: from mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	by imf12.hostedemail.com (Postfix) with ESMTP id 59DC64000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:52 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KA+ZHGMh;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.41 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260972;
	b=uyBwca35wJTL3F4fEF/NYjLfAHriUCVUQkRFkE7pseMnuqcXwltkxwpb+ByYOqlvQYYNas
	W7/yEaJdyWIwRydk/5S+9hOXGkdBuFODzrG0+03P78BUZ9HkKowcypv8zvKa82iIMOft1N
	AFHXTrJn3hJwnrwcZaNz3o0YF9T8C10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tDzJHFC904aVwCgbl0r6rfZx1PAOG3MydAE36KfDcEM=;
	b=Y4R6jw0AdQ9IfMk5+GKGTjkl5yzYU8RLAQNeRirh6Z5WcJT6/C9SilyYBO9ZQVRrRUTsmi
	PUmBN1unv+7eqIvFc6jN9PjBrbBnU+k564BE+7jcM967pwFN8bXRkHrXCrFYLZiJu7oP1N
	Q25DAL19tai6YadTsN/BjQRxcs7nWsQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KA+ZHGMh;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.41 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7+5Un4Zf/BjGpve+f3mIfkrXvAFXlJJiKuir+cfOZ+I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260971; v=1; x=1796865771;
 b=KA+ZHGMhHn/9sBZ8hskJAWN4URhcMR+drZw5LgWL8cSK3JIM/hKZrc5eK5kzcHRGK8BhqC9F
 n8z0fHdAPPgcP6x/lhAiF5OE1Fbo8cPZsSWnYAqgrrCa2DAh5DN8yeupEdHQ7ImvdIM0V+mNwMs
 xsXiwzH1A2isS0iyZI0AfQ+o=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 09cb735256056dfc;
	Thu, 03 Dec 2026 01:22:51 +0000
X-Mizu-Trace-ID: 09cb735256056dfc
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Thu, 03 Dec 2026 09:22:19 +0800
Subject: [PATCH 8/8] mm/vmalloc: compare addresses directly in
 vmap_init_free_space()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vmalloc_cleanup_1-v1-8-6ebde19040f4@linux.dev>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspamd-Queue-Id: 59DC64000D
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: s7tfwwzztyotz1y3bgm5ypd418ton5f9
X-HE-Tag: 1796260972-711506
X-HE-Meta: U2FsdGVkX1/UU6p0xm7MbaPLNkdGtLjUShvnGSV8uedjnJ+Ix5IoRqSGvmnJ4jGsKDCdSAjxusT62p8KCKXe8UHXQ1qzfARjrQhNnDhXPp7vq8AuzAkSrWkhRkWFW1KTMa+3Na25J/q8XeqkkU6Sd0NeYrcTD9GOApK3DWewMdjaaSkqe3wfEQ9OVl7J+iHfdyk1n1PBgX5NzNTZTrEpn929mxpAaUTH7tlVNeHoPievwK044RCDi4NSD9SXOnxIDJYT4WyUtipbOIupve2Ihh5xT65Xt9kZ+DDGcQ0Q1xrZtWxi3Qfa2Bzoshm40bC96kJbetNqxSg7wzx10Ih5k4EfpsfcFLxqZNzdGxrHS74eF0NgNuQCkEuNCtdEYKrSjW1bRXPg3I5O4pGRKiF85jsql0ZjGff3LzIXy4VzIxE0+rsUY/g7ebhvr44K5Mw4B3esGjBP/lJyTkuYqysF+SFDfMOYPOZ8AsuRx9jjZKccRce7w9JRR7BLScUa9t6w+/RBhhSxZeDbfy/hpEi3lQgL9LH1+0Gr++w5OsLtqEmb4f5NEAv5cCihaoSCavGtFQAznvprBl2o81k7w4MlcMoQHM7Nu7ylmEA3kxt3+tgvvFN6XV3veRAgdJXONZeStsQDT2UIGUcweOQsYqoSD2hjpqpMCnYSo9eTyzhaKCr4AnLL98gbmtpiQIUlYQd7mqRPnXeBGR/ybR4FqDpu6+MK13O/eJRrZYkqDDsxkL79byMkyVWoQoAIT/ne1fMyCvdOfniDl8zgtLXGO3is0Rf8HZHmXQG9pk1OGeAeec1WY6MTc7ilo9ZxfkQ1YRi+VbExLqTRoyyxQcWxNAB0te1S6VzNdIa/uD9Wf37g80/ud9yrRygR1nCtscs2SrdQlUXFyT9NodV7vXZacTJtjchF1QS1MGjTGv7YK6+KBGFKleiYGjeh48r8jMAMmCh9O53lwoW4I+ptX4MmnG+
 RCt4pYsH
 woypEWqf9zw7BTED80JElOHTN+BQHXIXZUjVGXWEHlU4p14dN7R9byg4OkQSGQkb7/AUhugee3NSkkoasS2e03b1NhHw98vsgub/ilFyoJxQZhOFNiSD7hEGI9fs/Q4yYisbUdL3/kLtOqF5/VMv/tDPn7z0+jcl1k3BqMGcN8wy1Khd0tBv+A+jYQ4KxyqjYnetr5D6ez+vY+soSVIytZ1VgXon0jEiKsMuCbSPVxCYN0FOBun1OF69pF4w+26UFuYVo2wf8wmlacdWBky9QNLUIX6wt/1oadsbGWSYzHnAtW1pFSPmOsarbvulpBpHsdjjS35zfj06KxxUtm+yHsn5CzsW+aGCsxLdSL9Uy8YoyUzjTgwzdKMdbtzbmE6sP6kWuaH6Ag0+htEhft9x2NFHY87Ny1RMfDBsJrI5Ho6mgAQNCOFbptYMAJKQTm/EluW8ieFJFm757ZiB2KhfCi3HtJmyCBKhMWEDnlS+/toQaEeickr8wx3j4wQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Use a local variable to avoid the repeated casts and compare the
addresses directly instead of relying on unsigned subtraction, which can
underflow.  No functional change.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 66206de44267..7eec038b8990 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5661,14 +5661,15 @@ static void __init vmap_init_free_space(void)
 	 *  |<--------------------------------->|
 	 */
 	for (busy = vmlist; busy; busy = busy->next) {
-		if ((unsigned long) busy->addr - vmap_start > 0)
-			vmap_insert_free_area(vmap_start,
-					      (unsigned long) busy->addr);
+		unsigned long addr = (unsigned long) busy->addr;
 
-		vmap_start = (unsigned long) busy->addr + busy->size;
+		if (addr > vmap_start)
+			vmap_insert_free_area(vmap_start, addr);
+
+		vmap_start = addr + busy->size;
 	}
 
-	if (vmap_end - vmap_start > 0)
+	if (vmap_start < vmap_end)
 		vmap_insert_free_area(vmap_start, vmap_end);
 }
 

-- 
2.25.1


