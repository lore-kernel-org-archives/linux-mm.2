Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 411EF606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vq8Y4lak
Received: by kanga.kvack.org (Postfix)
	id 67C9F6B0610; Wed,  2 Dec 2026 09:25:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DF596B063D; Wed,  2 Dec 2026 09:25:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CDE56B063E; Wed,  2 Dec 2026 09:25:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1CFC06B0610
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:25:33 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5FB301C35E6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:33 +0000 (UTC)
X-FDA: 85499266146.21.A5E823B
Received: from mta0.migadu.com (out-28.mta0.migadu.com [91.218.175.28])
	by imf25.hostedemail.com (Postfix) with ESMTP id 79A53A0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:31 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vq8Y4lak;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.28 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221531;
	b=MiYriDDqnltun8rUhQElOXfpDRUAXX5dIUNOT4Qt/oL9Scz7V2nzetaxZrWPrm5JVwe4bA
	6AJpMFQ1/EDZ2qST5LToaXvLfaIQlJgcfHObj3HUYHSBAUgVlMfywAtBQb8fOLHvakxvmA
	QfhzvX6diTPx9Pyb1LZ6H5bmWbwvdP0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221531;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UFbBw0OYXmL+UnWUZefR/a+ViBxnVAymuYvwu7jKQT4=;
	b=OCyb8+0Vm5p6LBt7+jep0smxT1GEYYGyphfCjyJLkqj9iboJ2llYZl2O8JGiI4lCfvvB+v
	n8AG/R2PJhDUGHguSaqPm+qt5Eirk9csuuVytEorqidb7EAy8HMVozTqHIp1Jbfs8LNuxA
	cyw/xU+OnyM5pzOVPipXQ4gsAMin444=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vq8Y4lak;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.28 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=40iLxNTHHqWq/4jWoVnVt3MCsf2agEpk7UFklAEHqrE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221530; v=1; x=1796826330;
 b=vq8Y4lakZnXWUIFU6HYBs09qlYDUafatGIsKuwiXUGR349rftebhbeKndjR3corCP8MI6vUc
 f9je4YA6f6BggPGrSF+553YUMVJSycfu7/UItnmTS5SOqmcVQuA2eiBFYZA9gPGVL10C57HBteN
 O7QQvxJImg6DeZDY3qW2Ypgg=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 147ad8aed80b9d9f;
	Wed, 02 Dec 2026 14:25:26 +0000
X-Mizu-Trace-ID: 147ad8aed80b9d9f
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio migration
Date: Wed,  2 Dec 2026 06:24:36 -0800
Message-ID: <20261202142513.2951661-2-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pdd3tk3eahk8wt5dxhjzxsfjri7ssabq
X-Rspam-User:
X-Rspamd-Queue-Id: 79A53A0012
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796221531-691290
X-HE-Meta: U2FsdGVkX18VjoV+Gdaq0jgbqmmlK5GQgmxF/IDPh6hJarHJ30DhZuA7+KNw3J2EpfeoQuAVXK+KuZnJKUWuydSTgjKA96VQkAXsV5wDUw7MBoC+hbY0gkQGuG++tUEKA9nk88jdyZd0jVx+8k21HwOz+zao/4ULGDvF10D4pwmT2X6fAgw+sBKwzJ5AWNWYMyBrhgz+5e/nbtUp+8CvnoLckpuleatoO3nsyY5LT+qzEEdnMBgZ7qCIWj9a4jkkNKfPfC6QGj8ZIdkCUraxsAFJPMWg0lWW3uEoSC7lJ4IPk+/w5XiH3+Nxaf0EHEnvltqVpRqNMZgsq+HfdWfOuTkMu1CseRqpYG2mMQnW+zAe7zXhUAzK04P3Gj0ikqFbZuMk0XmEFZMhTpvWBYWoBx07/2e2Ck1+KEbVKW+Mgj4AtKcramEDsNWMZ7LNeJr7bjzT6hvFwc0MCwB5OlRDwhPloDCL++cB1twQUYJMs1JGwQMOIUSKZ+cBFQd1+iWc6CTPLGPKBeTAXUh6NRLjuHfccK78TKb2I2vtJfC7M6YXKK3tHqqIyarj80nUICN2YEAnlWzNb1s5zT9bUoCH6q70j9i08fVPA8XqFb/TOabdqPAfk+vK69Widegub9RrLkNrXT2puPw/T5LDoIyn9fX5cEQAuy928S7xRy/0Hm7OyDaXWt+6ai7c5Av2IlpNGAPlVcqJnZmjQB0v/ylNOA+qQ8Pv6XutAu8jkRGDpOxJfyQxXQOfyUptptx4yczOVGonh2Ec1IyTwWmwZiUW0PP+9ptHf3mdReGWn3JisCt548tVRD0jK+06uaaOy+DMqOrjhp3Etd4ohfpxK0Jvm2QrCylEkUc8ccQJHBtO7FZZtmidlP8MOsRQgOW22M0Q9Aj0b79Fbful3ZJ2Hd/pib9i+VunW52H9TPSxF6ROzLY+Kp0pq0aG/Zt8DdX9NZEZ5TwsTzDJEUiWwBsEb0
 fwEElYua
 Diypf3d6JYGpeiYKZY5ujYaoOO0JSg6z9U7fqhB29MThbCOjQ0ZMmL7NbBUK+cAgCfJ6v2EYbRRHiMRbVgzzVj9T5BvrYzFaN4DKkfVQTnQihacY6Lv2uR4kpdHM2B8O5+KhcJ41018lnl+cOSEhC/ePW5kfm7kbRqzW4v95SpxsRQJSWbe1SXwuly6irN/NCt1/p73z3bwzvHAg18S9JxtAFao0TzSTs4dO7Phd46pimg4CgbRL1EHpKGkYx62SPVdgGumA+gMdU3H3nRVTXH2cFQsyxvRQndKJpZXZPNTx8OantWjyPixpJs//mgcXYM35Tw0cXpY9fCMnipJTOP8MXNKdxpB2q03S98HXWXBRgevjPmn85Guz72/OhONNBlltIXa/Q61PgwMikTnIdCIEF/Kl/zTY5joH0DiGfh4NXvouRlEbxwtA/NKg722nHG5zxGBg8tiI1OKJhfjeGt8L21XGvquRTMUCLzzhEQrw22ukpyKy0Lx26uJntjpRz39Yxye0Sqpb6Z+yHFQNFAgXcgggMX87xLzDAXprqKZe05kainy39JI6Dj+/O/WOQUQogF2F8UpoD03E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
migrated dirty dropbehind folio is cleaned without decrementing
WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
kick asks the flusher for that many more pages. Copy the flag along with
PG_dirty, before the new folio becomes visible.

With RWF_DONTCACHE writes and compaction running for five minutes, 1313
to 1709 pages leaked, all of them migrated.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/migrate.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 96b66a272379f9..81a8e46778610f 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_space *mapping,
 		folio_clear_dirty(folio);
 		folio_set_dirty(newfolio);
 	}
+	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind */
+	if (folio_test_dropbehind(folio))
+		folio_set_dropbehind(newfolio);
 
 	if (folio_test_swapcache(folio))
 		__swap_cache_replace_folio(ci, folio, newfolio);
-- 
2.53.1-Meta


