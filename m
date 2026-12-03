Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C1E0606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itU9R/Wc
Received: by kanga.kvack.org (Postfix)
	id 3828D6B05B6; Wed,  2 Dec 2026 21:25:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35B156B05B7; Wed,  2 Dec 2026 21:25:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26F856B05B8; Wed,  2 Dec 2026 21:25:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 054AE6B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:25:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A02F2C04D2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:25:54 +0000 (UTC)
X-FDA: 85501081428.09.A3CD9D9
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	by imf31.hostedemail.com (Postfix) with ESMTP id E5F2320004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:25:52 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="itU9R/Wc";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796264753;
	b=NGvd5Z14DFqc9zuvwoNyZfJNKT4E9uKopwxybPI8gtrJjGtDdSBOSBtq0/fCHc4ZPFeKCV
	pDoxKy57EqnTt2T5V48HtEmuYyOA68FJAIp0RECLtmiwon7tzV3oz5Q4qAmJ3/39QBenES
	5UYbjGcc4M7nwbste36Cu/0X6548mq4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796264753;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=dyDSL9/dKjgk91431ZTfhMPxcc9Vt1GJpygrZM67yyg=;
	b=30keQNqTlPs+xR615pldQKliWkM38RSBw3Rdfvau2/9vIJMti71wIoJr7Q6513APVRH4AM
	oft9FgPK1tN3ZcdBSpaQQu2Nm7yvI6EpJSoEzuRbEp898gTz+Uh2XBpSk0/xs9aOOcUyyW
	Sm7AoEOGqpQ17uAxaayYqwK4CC/sZHw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="itU9R/Wc";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8bddb1172a4so1323981b3a.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796264752; x=1796869552; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dyDSL9/dKjgk91431ZTfhMPxcc9Vt1GJpygrZM67yyg=;
        b=itU9R/Wcwz0dNDdGNQIm1ORRZILVOOmmT648mGO4+TnIEX3hKLx7Few/L8Fa6a8eE6
         4+3vti2WHE7O1UC95FPKh6ME3tlQAaSNVou8WgP6+3giz8NPqNXBK+7kIyMAe3n9/nPC
         snxAMYfSZigUmjWblcVoaTbhZWUbrLVSkqCV12yGiRTauWP2KHe1nkaFlws1rfGMqiQa
         D3KEnmVnQV6ppoqIWwWWKQCh5ul6uyfc1IlXpJ/Jczca5PmHeFMJO4D1E7U7pYCtnNoA
         wQR78zfW6AP3wZ0nRCuBu0kO7+CzynLGYaZ9iW99b2K3gYJ8ZHuYFTStw5RtJ3fKjm6H
         HQdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264752; x=1796869552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dyDSL9/dKjgk91431ZTfhMPxcc9Vt1GJpygrZM67yyg=;
        b=D0SJkueiba+i3N5jlu85sojZZe0TNP4/ASoeQCHkCpRXaZ+KM7p9x+O3YF1r8mS+oF
         vsR/3gqrbRWFB2LCiNAopZGRvBhy9fqgIbpb+zFjbrdj+7HzCKgUblDfKHwHlSZFtAdh
         y965zoLMbgDk3vvK02bxDwyCLg11RL19u0NGnvPmEgBYJziFGiN5OtOaciIdNDR8blNc
         mTQsxikM6bZ6DryfGQx5DdrlL0TSGqNK5N7dwmBsEvSmW8KHbrW4AJ9WTdM8MEQSJceS
         pGqCPou2qQDvMBxdMiqBDKojLMBV75NNMjY7cdwfB9blp8ddayl4p436QMRrvR0tVWmH
         yH8A==
X-Forwarded-Encrypted: i=1; AL+hErH1qjFX8HKPPycsIwa4D7O4dLEW+Dwr4vmP1f7LrQSxpBtA0BMNPSMZmHzmNiGQj6LEv3UQu9H1Kg==@kvack.org
X-Gm-Message-State: APuU4Z9ts7qENCGOxuhMZfTPmyg4zIx/NXcQqAecElDpZ/lCOEgdjFi4
	g/gHnQMwGd81dYtSAg1LeRC5N5uh+gII5qhR68xj9BiKyuvxsK+Vj1TS
X-Gm-Gg: AZFdTZd9Kr5qfZ9tKdHQABmIJj7o1oxI0ito+V115Yzs10V/OHRv+Xwe2AVpoWIXGVT
	xnfgLJcdIvhQfi86Hn/Ak7EIDCGkZRvSFqmQANhiDV1qK1fY2Iy+EJfCOF7HwRad5fwWAujDLiB
	eojfG/BZxSbr2gh808z7E8YbktwE5cmLjyA7NH6jrGbrAMnFv2tHBeNnmmuznC7Z6QaoW3cEcWX
	DIlyAxBcLxp4K5HUuezKBHwjRBAcu+y/Mn5s9tzFdlXU4xxNBdkDu+IY6yFOmv6RxsJfV8xVV4q
	ZyVgarkhmuc33rj4s3MyABRvwMoawDVECgjNQtx+83tVSYU6J8DwCv+tk7yXWRmhJdRJ5S0P2Cv
	GF9H7LqoZCd1K6tRnCc6xwf//+cz2n894pQgYBT0ZcRqIKgcHKzdzOtLsPFi+KUShHobBmA3RNP
	OiyQhM48AuC0pwdBW3euZYX5Gulrtg22C4ZiYNf3TgBb8tRt+WaAd7MM6gSmV9AmKBouPF8CF22
	iMjFM/d07thNwYhGiXa3eG1Zi6IlKd3s+59OeBM1797Mt+eXA1GtHzdGGxLBeYpFWV1lfI8PqSg
	XNMhR10M9+k1BRzXCANWp7PC+gP2E4VHuw0srZ8sPGH5H43Rvtd61bnqCgIGqLQ=
X-Received: by 2002:a17:90b:3883:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b5ce1e62e9mr669421a91.2.1796264751719;
        Wed, 02 Dec 2026 18:25:51 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm1694646a91.14.2026.12.02.18.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:25:51 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [PATCH v2] mm/mglru: remove the unused scan_control argument of isolate_folio()
Date: Thu,  3 Dec 2026 10:25:45 +0800
Message-Id: <20261203022545.505520-1-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E5F2320004
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: jehzda7q59id9ana7xd1rabquf4u3eio
X-HE-Tag: 1796264752-975644
X-HE-Meta: U2FsdGVkX19AckdF22P/wa782sAWhBvyebkNb7GSIswXShfilMbzxQMr8oIDidtzQAT2EZyJYoif+ckqDigLsq0ZKYhVTD4jgvkv/MFNvtD7IwKuwEaURA86Bn5ZytPPbHwmrb0ycbnQ7eDxVIMAY6sB8OlIqDqFMtNANECvhkYvfF5wUOfj3nC0UywZ4jbRUqZ5nSOi/ri/zTbjo0MSMZxwwTSydbegKABRf6vunYee9eZvNoyYcnrG6upgU2TaUtTu3zsROqlk9bjG8Zd7ZTQNP/akjatJugtPPtdQjSNTH/5WqIcpUVAHbErUBI8hU3TSQA4TEAIzkLYFZgSKtE7Xsozx4VJHqazXViJOIcrh6pjd3Wi/bMPKh2KbmJxIdBxs8qZdJTkv/I4YuJqKz/EvSYq7yyDKs+Oa4wWBdAoRPawX8K2uRJsLAPSj0XxjjczlyYv4EMtJQIajyL7HpvPpjKFNj/P0+JDiTGQ1tQnaPoXE6NO/7dk5xzripQXEfDJ2saIvN/dblbvdC3tRvXO3WZ1CP01yKB1XuWQtyFzDEIhNWEW8nJbOpfdXcgIvVR1AmWbo3epW0Po6x7t+vX/54n0B+ByuBcquewEo7UU6z8KK7x3EgXXLCtx+9TZfl0XzQ7Wmwxr1n1HT0zsnz9m5ehGe9gTxNyP3UY/LfZ7dnuOij6U2Gh2vUW/oM/oK3ZDYexLzTVTQoKsS/9FMX986v2HQDZAIyBjeszdnSqWkVtJe4BhJm7yphcYS1rJ28WOm/2S33AzKmwtZh9Olw9gApFiTD/nLsq2TC91x2noAmte31Jxf+xAGqdKj6TK7qERJjbmIkcyDuPJVONfH0HjE3yejV3F3+xub1/CDnrnWsBDcCKVGH0WoOxGVHr5HlUaMXTTG3drWmcodU4CeH1AooYtKx5B69Klhzy4o02ptOlnIi5DiN0aKazBMY+eIiv4zp4ku4Q5rTLattwB
 80wVsMWR
 jUilycaNqDH62Qdj030PmXoyu8Fe4lajVGAfgpYw75Zi1WyaGRjcj931CYKEjBhSwMa/zwZfxySUn4RdNaE6FQ/cmqcDobAdCchS78cogN7CGrPq07UbPDhIg5gg+PdS2pjuNdiTQJIugEiR1Kne+JCzdW84uyA7rlQ6SQRTyEXmmkLmWGWrCo4yyT/thovW8O36xrxKcxShMyD6aZeR4pf0OUv5syyEBd4GNf0035cL6a870P+FP/OGxL+/62VvRj9LgZ5Yl3pnOLcwJsg5w+lk93tKV45iYfCowkYtgy6Olb1WjGK5xbmulrw+WqmZovIwfEm3vHUYT51YA91eTn0XtOG++iUMc8e6W32oTN5nLU2uqM637Cogt8Pf1grFJTbOpwgnl8u1aRjJE003s0BD8cTpp/r4tNE9fOs/3ormSredbjHzW9G2oeUiJhviin4pJp/Gd90q3jOeT0bEyjRsCoT5rtZTKfLX6DppEhElyVJE2Wlk5Gp4iC1mI4ILdmi1hEOshiZYee0nfYjzxFTUwk5GhHXyjrkDaUtoq15/zSkKNqv2+fUifrPuSFzrIx0t5IfnDgb2ughp6if/aNCdwI4PjQod8cPQBoRPaSkcMDX9u7VfxgL7icnGnZXCjKn/4sEaHaEbwiMcsF403M3ZQJOq0fia6oln7PP7mMovUfe+6D6QLPJuN6bUXrk8E2KEUaKu+z2Rp+w/B2eLWFc9ASAzIykfEYH/N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

Since commit acd22fbb9f47 ("mm/mglru: remove redundant swap constrained
check upon isolation") removed the sc->gfp_mask check, isolate_folio()
no longer uses its scan_control argument. Remove it.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Reviewed-by: Barry Song <baohua@kernel.org>
---
v2:
 - Fix the From/Signed-off-by mismatch (Barry, Andrew)
 - Add Reviewed-by from Barry
v1: https://lore.kernel.org/linux-mm/20261202135055.5703-1-hanchuanhua@xiaomi.com/

 mm/vmscan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 99cb209797b4..1bb6bcfb041d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4798,7 +4798,7 @@ static bool sort_folio(struct lruvec *lruvec, struct folio *folio, struct scan_c
 	return false;
 }
 
-static bool isolate_folio(struct lruvec *lruvec, struct folio *folio, struct scan_control *sc)
+static bool isolate_folio(struct lruvec *lruvec, struct folio *folio)
 {
 	bool success;
 
@@ -4894,7 +4894,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 			scanned += delta;
 			if (sort_folio(lruvec, folio, sc, gen, max_gen, tier))
 				sorted += delta;
-			else if (isolate_folio(lruvec, folio, sc)) {
+			else if (isolate_folio(lruvec, folio)) {
 				list_add(&folio->lru, list);
 				isolated += delta;
 			} else {
-- 
2.34.1


