Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 635E6606A338
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BQAaNMXs
Received: by kanga.kvack.org (Postfix)
	id 264926B05C1; Thu,  3 Dec 2026 11:44:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23C7D6B05C2; Thu,  3 Dec 2026 11:44:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 179D96B05C3; Thu,  3 Dec 2026 11:44:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E89246B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:31 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7A85B1605C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:31 +0000 (UTC)
X-FDA: 85503245142.12.A2C6541
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	by imf11.hostedemail.com (Postfix) with ESMTP id 6B18E4000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:29 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BQAaNMXs;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.158 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316269;
	b=BnkWL8Zzxf6LBVDqcAWjNGJOeeuLuTRGY3ikhR1Fa6gcbU1cyK4kMb88ZTr33XBerGfKMf
	PQ82Ab/ru1uLz642Cx5vq1JKBSxbHTmgZomITNEA7YTaLA5CtFF2BsJaMOvPZj8Yvb1dwf
	agrNK5eB2byWSG9UTNKV30zKwv58Zmw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DYQ7zJ50rb8VOoPYOra9GdI41CkUpWQlSUYJOOJtLao=;
	b=sbKFJWpiAUlaDY6l65tuf7cqDqAwlDGqI9LC3UQ0ll6d67VWXNrN8QuxPCIOGtNGcesHn9
	ExKpuMymnos9Y4zdkw85idFaAbvONLmC1bB0NzibD2fsPr4K2QaSrlXgqqDdCpbGK+FBH/
	7dvM6+bqtVcH6Cve3e3gOZ0s/iIoiLc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BQAaNMXs;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.158 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+yAiuIFYVr3+0OQE+cv2N59mSojKiu1LmTrb6IwrG3Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316268; v=1; x=1796921068;
 b=BQAaNMXsWMju93f/BC5A2eo9L/g2etIJJlHdsVaphuFnFo1Eo0mEf3Wx5paHIdwD53sZoO2B
 AP1fP9iN7JxLylCzD0JpAHpTps6eGmYmSlJExec4PQgCWNPWTm076vQMZINeggyjRy1PfAjOhes
 RCIswHH9KpqSjyXOz0C8U36g=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 1ae6939a54407a5e;
	Thu, 03 Dec 2026 16:44:27 +0000
X-Mizu-Trace-ID: 1ae6939a54407a5e
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	corbet@lwn.net,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v8 08/14] mm, swap: require zswap for xswap devices
Date: Fri,  4 Dec 2026 00:43:30 +0800
Message-ID: <20261203164336.864691-9-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164336.864691-1-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 6B18E4000C
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: h8eyqbz4zyx33ko4hpdt5xcwduynew5r
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796316269-166054
X-HE-Meta: U2FsdGVkX18UkL6itPx7mW5aCjTgFxL019XiMv1AKfFqErrUDoVuugQNjkY24B9odR4RN+gT6qdbIlDwc97sm3MH9kVRuc6ew9WM9ZwMian2QoMTgiU210fhDbgey6+7ZAqU6sy3uIjKCAMlY7Qc8gV1OubNPMBhYCh+ErIu6A90uDKEhreboKxsUX1GmnTOwMoNkPYCl6iRhCOd2nGgPZgrsrKXU511Rco6U0b0bfcPuvC1e4Eg9GKmmCytKquw6cQWD43ZjhuH1nLSGIObIDn5Tt0AKYp4RL7sbhWb0Nife9NsWUp0cLLFgpHN96/1CJhc8o/YzquYWOcYdV33OaHKsR/1Ucys1+BEHFjrOHM2jSV9EU2bgW2B4bXr5WTx6mu31qSuY8kNP9mtOzg2U1KaAq7tN5V9+L4liVeAtQmkuKR5nd3Qs7KbNV2JXMyyT9VtE7lhbPe8J33U4Ay9PZWjWoezw5fdAK4FzyyuJihtO37RX4zdxoWyLVIrifFbeU4mOSc7HCTXhxQfYlACRkDKWxB1NFB4y48mgEESfP8pYj0TRpPkeDYU010LvDOrB3cWHrJAVqDt8kkoqz+Yjnb+vtmhz/LiSVwSluAkyplZ7jX6uoClRGFaDMFsJ/6QGpi1JIgpIWjw/5tsTvy+qHc2+HCWinxcrOWpuJafpBAa9rHVYko4COHXSgHA4vQM2UlE07pzHZKfVhzN0s8GsxyyNwQdh9MYzz16lIBBqHP6gL4ks056K3gdI7bFLY5Dkl3MuaSxCQtkvJ2OC4VW9UdYAGA5d4tEXtKqj/ISz161joKLPu9PKI+As5Zhde1QSRHP5PSAmSrELx3KTzZfjx3n1+tsGUvS46VaAKe3cI1zh+muM/cVgEh4XuLNURT0IZc9T/kjscOjr1Ii57k14M1b5GuJqsnZgOFucQZ0X96AOXjZGZK3IHDReLSd4HgHANI0qTLwNY4uRWoUcwB
 1M5yUTay
 Iz5Z/FNGBunI9gBtjzE/rfLUtPxOP5ah9/dQ+VSeKQHD9e6ea9pMXPc05Im5Wfas8UrEbvroEXE56aRKD/tlV8CqMuYjJjYGtkoT7KycdxHEOos2Gv+mwa5VqQsz6Xl388Z/GO0e/WH5CDtbx76hgY9xlog+23RdOsEp1HsUjJJbK6teLQGwq8rlaja1rTfhaPt8iDGx5/oP3+ukJQk3utJeap4Feylwe9SsXV/XKK83Sytp2PMMPJSU08W0bVYWEWqQYwpHpLy5SsY90NDkjh/g88mMW7ybHVb+n4DfmXlkaXC8wy50D9Rn9ZSanOe/jRxuyHjvzBVcEwgtRKY+oRyp87Ns/0e8uwGLv3ABmKq8OwddDY2ybcG+2iQyiRHoljT16XtcyCm9YbMqjrSWUB6b0YoHw1XjRp8EibCGv0eTbA1u2RP4dKqyWUlRdWlcgy2s2vHn6Td+1wmx+ItMc/95een4+3nNvm7y7NVO7Eq9OQCN0Y/4+4asxSgcDKMudAVrokMjfWN3mTfJNZtcSaJPDebZPK4BdoZXL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

xswap pages live only in zswap.  Without zswap, swapout cannot
free the page, but still takes a swap entry.  So the device consumes
swap entries without freeing memory.  Fail to create a device when
zswap is unavailable.

Acked-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 1f319e365b68..ba899e349e99 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -4089,6 +4089,10 @@ static int xswap_create(int prio)
 	unsigned int type;
 	int error;
 
+	/* xswap has no backing store, it relies on zswap. */
+	if (!zswap_is_enabled())
+		return -EOPNOTSUPP;
+
 	mutex_lock(&xswap_ctl_lock);
 
 	spin_lock(&swap_lock);
-- 
2.54.0


