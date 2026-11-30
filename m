Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B45A606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 06:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kncLomAz
Received: by kanga.kvack.org (Postfix)
	id EB12E6B05B0; Mon, 30 Nov 2026 01:47:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E62026B05B1; Mon, 30 Nov 2026 01:47:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D9EE36B05B2; Mon, 30 Nov 2026 01:47:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B7F1A6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:47:07 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1D3D8C09A2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:47:06 +0000 (UTC)
X-FDA: 85490853252.13.4D4F510
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf26.hostedemail.com (Postfix) with ESMTP id 906C414000E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:47:02 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=kncLomAz;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of zelin.deng@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=zelin.deng@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796021224;
	b=GVHQlC5Vi6n4UArX6XiM+K0y0KKOfXkEYswibGJgzrsXzGcfyr8W8IPfqDC7zK0Gsa6rNn
	hoh+Pn3fAmpl8+TCwbEjTUxDH1HZlC3GmKlcWvQtGly+OI7pKi9XCvUzuN9unLInpbaE0a
	zoDzU4IckDC26WTCPU/rE5jvAZCALKI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796021224;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=jL7oU57BsS17ib0Gjw9XKtCuom1jbC2DTFkADZrTSqM=;
	b=r4GooyETD2S0sN0RuHYquwii9A/bgQkzpkcLhL7a/b9i8zBbCkGYtwb8/d3sG4c+83hdjN
	XClOxIKv+1iwI181OQlI9VSpbkmaN4yaYLVxTVvmREFWkqfsqDMxW8ZfYHWgAd2+zRz8dx
	XWhAugr7SDPWnGIdijVb+6fGzKUWv5c=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=kncLomAz;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of zelin.deng@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=zelin.deng@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796021220; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=jL7oU57BsS17ib0Gjw9XKtCuom1jbC2DTFkADZrTSqM=;
	b=kncLomAzQoe7GUKWG8RCLYW5akwidb/JI5lYG63Uz177LPZ+jACzgvKkHjm1jKJsZOjuIPz0XYBKCc+rAQBiUFW0FrFLUIWWKM9Fu9As3KkiDWXDxfekz4ZgY9mUb4ykK0Xi511yhauAwFvoUB72slwv78Zo2ODpk8u/gQAQ2jc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=zelin.deng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XFfqhoS_1796021215;
Received: from localhost(mailfrom:zelin.deng@linux.alibaba.com fp:SMTPD_---0XFfqhoS_1796021215 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 14:46:55 +0800
From: Zelin Deng <zelin.deng@linux.alibaba.com>
To: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	stable@vger.kernel.org,
	Zelin Deng <zelin.deng@linux.alibaba.com>
Subject: [PATCH] mm: vmscan: fix inverted free page check in allow_direct_reclaim()
Date: Mon, 30 Nov 2026 14:46:52 +0800
Message-ID: <20261130064652.184634-1-zelin.deng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 906C414000E
X-Stat-Signature: j1ekrz1zquubz7u3ct4iagnh8jqjejdt
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796021222-873027
X-HE-Meta: U2FsdGVkX19bx7tbCoDdleFnGnP3RV5pYn2HFib1SknV3qF66K4QbYO6Jy1pKEeRZz3ubGKUECOGGTorqNstz8EXDPR/aoN1GuxPouuhMMHzB+YSy9DD8SZyPJhOk/PJAVTEvqyIofIc8L5UlHRSgiJDF0LGdnC+hbzFWQP7UTJoBH0J3L8ptuzVdGLy/MZQzi85z0OCR8qR2dUokpPJRWAwuopaQfcJOfW67WzcGYuSaeCRo+ZexZA6hxL8s/C4tmlnQHJin2HAzc5aT0KubcxCCEdS4IncbJRPf4WeoIf5rptCS7SFVF65BeoFGS9iamN6qfy/9n7olOUxSZ7dKH1xUT1pVbiZ3x9/03z+Qaw2lkwwWTu6bmdvPNSb1GU17LCIcdDa2afl5E3t3X3IZ7iwJLwz3TCpOwNU/ieeF50vwbtmAK/7SqTvZgHkJVh0hgMv49KgkixF5GlfDL7Ci+zpGPEpsXO/5KiDuqkRacKwwsh11WLe858cGLhquwOJygZY2dhgL7cNCbGy45bB6GRvKWLUzMsTsTe/8cn7Uti/KxV8VhINVikcfyZS/c7BK8u8c3ael/8QQVyy6fJVDk7A06HHnmvLMBTTtkicS9WV0EsFzH7V2rXddIUzG4cjcOTwbPhVD7pM3P28ZYEkM0rkzqYwinGafMCjGPFAa6bYkd6ZtcaPUwKW1cF+KPOdNuPc7SDITDVAoIspwhJEA4jFnO3fldmMQ8Rezi8HoMM/jH0cZZKOzUA8/62cxbYUemm9H0NC2rAkURCY2BCE1/W7psPSJ/Yjy5Fgwl0yT4OzcvPWOPBHKfn0zfWOBZYtwP2l7JBY1+GN88a9704gsva2wN5FPmnogA53UGL6rmNQF6fGWDroijOf6zVkPSn1PWjeNoVgUEes1XkYt8fHPVpMHthR4TDRN3ALPwySV2VekyNlFtWUk+rCWlPuhTqksNIukLoW8lWem+CA/NF
 zlwDD6L6
 VD3dG/TBwW8kL9YPD65zCgp18x73A7X68Kx102sIDEikSaCSqCJy+J/XvE4ZSztSQqizoRxp1ikH2mvt7YQxd/iiVyApJuODsGk5S5iNJIJFmNGtTzdEXmh5oYGKxh5s7FUOJsSqbBTNZsgISvuIN7OArgpO69enVBqLgRb08tOT+kVu6A/oJB+Hkw1KqXi3px1MgBdF3LhU4Bdu4+1jQEVsua7ViI1vHbdzGPJqs5AMelHZdU+x0V0EQErHcIM/4evPLuDyD3zx3iLf7pgy97EZ69eBVwzVDXDzLaWHAT82pcbdUKhFKwolOQtBXRAj6QrTwoFh7BOSTzZxR9dmUYwx+JHRm9d5QCE6MA+qjGDR7+W3jqcN8MYHPH0/5JQT6nY/7tLWrRi+aIrhRtXK8pMWiO1tB6Z5+WIuGxXmn0hwHvlVHhd2j++cjqFBbn4SnAbUXMZQgq95HbTiCXtc14skxpA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in
should_reclaim_retry()") removed the free-page fallback from
zone_reclaimable_pages() and added an explicit check in
allow_direct_reclaim().

Before that change, allow_direct_reclaim() skipped a zone only when it had
neither reclaimable nor free pages. The new check was inverted: it skips a
zone when it has no reclaimable pages but does have free pages. It also
keeps a zone that has neither, adding its watermark without adding any free
pages.

As a result, allow_direct_reclaim() can keep returning false and leave
direct reclaimers throttled even though free pages are available.

Negate the free-page test to restore the previous behavior while keeping
free pages out of zone_reclaimable_pages().

Fixes: 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in should_reclaim_retry()")
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: stable@vger.kernel.org
Signed-off-by: Zelin Deng <zelin.deng@linux.alibaba.com>
---
 mm/vmscan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 851d813d0937..71f91a8a003b 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -6858,7 +6858,8 @@ static bool allow_direct_reclaim(pg_data_t *pgdat)
 		return true;
 
 	for_each_managed_zone_pgdat(zone, pgdat, i, ZONE_NORMAL) {
-		if (!zone_reclaimable_pages(zone) && zone_page_state_snapshot(zone, NR_FREE_PAGES))
+		if (!zone_reclaimable_pages(zone) &&
+		    !zone_page_state_snapshot(zone, NR_FREE_PAGES))
 			continue;
 
 		pfmemalloc_reserve += min_wmark_pages(zone);

base-commit: 890dc639d8a33e674caa7ea9993dbd2416660447
-- 
2.43.7


