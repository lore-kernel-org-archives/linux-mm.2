Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B7A5606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7RFdtlC
Received: by kanga.kvack.org (Postfix)
	id AF6386B05B5; Mon,  7 Dec 2026 09:19:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA6EC6B05B7; Mon,  7 Dec 2026 09:19:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 947AC6B05B8; Mon,  7 Dec 2026 09:19:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5C9856B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:19:50 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B24041C3E8F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:49 +0000 (UTC)
X-FDA: 85517395698.30.E210930
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	by imf15.hostedemail.com (Postfix) with ESMTP id D355EA000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=j7RFdtlC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796653188;
	b=X5MD9RsFFgE7PZCaCMSftjJc4BcVqyFhLb2oDpJ7SQORMnJKk/cHvFSxd1q3gOGDpNB+nY
	Kp5SRE3TUssfTeHXTTpk91QzX92DJNsZaUtLk4bV4ILz0k+B20yzK2/7MiHQeghY05tJ6Y
	R0N7FpMeprhnfAlmOKR9NajapTXvVOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796653187;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cu+cTJ0hL/GwCE7XQ3GWlN1dT5x6HJrmKisyxShQ97Y=;
	b=WFSlJbLmYFJIM5N8wV2E20ajirEH5FT++HO8PMJo5RC+suhhCXo20EJBe7WvgOdpMGj8bX
	h2wJsOZkyh7xyIaGDkWG+cEozbIM8tcV7/CYNJB0eQOqMYnPnQHTsX4Us1FkTqXyAykw5J
	7/6Ca0lRKTWq2yubthu5VAi+VJMPQ30=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=j7RFdtlC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-716c0217635so3437729eaf.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653187; x=1797257987; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cu+cTJ0hL/GwCE7XQ3GWlN1dT5x6HJrmKisyxShQ97Y=;
        b=j7RFdtlCb3iAIXKTf+hmXsCMZppR8r6AVfjm9CN1agqkuxpDuDaEN2zZp3nXiA/ZZ0
         TZitFVhBF5/WD/8MX78I5ApPejeZ2WwHuHlptQ31wkOG2oJ4pYgtMhGryObt2gJ+o4Ci
         QmTRTaLRPx2rvn3PQhIqTGb2j0COkeV2InESYuL7fYZ/Iru3aQd1zh2K0HzKWz+CvizT
         7JOieHRmY67+RNdDcD2Ce0/ToB+ttN5V+uZopYSgQwPN9bGGaiw2ZRrrQmUKva1ZiDmU
         Gzs1w4e0fAT1cSHapre7IlGxQp4G4wWoS5k8Hm96uN0fZdu18VFlGKF2DgkfqIX3iXFJ
         HD1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653187; x=1797257987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cu+cTJ0hL/GwCE7XQ3GWlN1dT5x6HJrmKisyxShQ97Y=;
        b=RIBARH2zx6rWaTXWfFa9c38tnJDEJuwJCllSCfawsJegJkB2IxHXWvjH1iiM+H4wni
         cVAz7tejBtR2S/gr8X3DoGvCHtmxKr3ikPOMzEXvNdnvyh68Nmk8ezWU999DUkbc1MZh
         +2h4f026pwn4oYf5zqW2zk2oAK7hSW3rCSN5Gc14Eil0ugwl/Ig/jjq4cQqQmyAxrb3a
         W7yzNMlhTKk+HCsNlGx0x+7cUs7RbWrCrbD38ZV1Z5apuu0yCe8ynFOwdcVOKn+PEDxY
         NapNuKnuJgYOE1fTuNd/ft2/MbmKhOaMHmvqNyQ8eCt5UZS3+/kEO85MjejzZMSkQBip
         60JA==
X-Forwarded-Encrypted: i=1; AL+hErGF8Uoyii44Y/jNxuQwYlwpbUBwBrOGHp2hHpiwelKhc2JLrPMfCbD0XM89QgXLrO1uAbz1ZOpadA==@kvack.org
X-Gm-Message-State: APuU4Z+6XM6lzffklEYzqfpB8lEyawBzDaNf2b7QAxWFr7bT55UQSlcX
	Zt4ndLkOWs1uOKDWNX7a+JJ/WFuw8d0hoICgmY7BHX/lCBlUL2qxbI8Y
X-Gm-Gg: AZFdTZdTUd0dLSQbB7Us2rU1dBG/PbAzOBAqFA7gwkJcMXQ1nFMwS0Mksyk5cSQH8gg
	vIvx6+g9VwUFvvoDMvRP7Zs0/dQ7UEXRYPQAGQCNLZxUAKPTcyLdI1CpO8PbJ9YqrvEXRMI0sOF
	meatmX96Z881ZTcvccxaYCyyKmQAYi/VDw1nw/cMD1VJvzREJHyDUIg4lUwfVgHZlIg4lYgdwrN
	KUQyHX4p/L5AmwhujbiVEYDlF3sJ2yDXhLr40rrz+PVGfWQQ8b5a0x2YpD5oHc8uVVwGqaCHNsM
	QUKtQhqoGHavkax6VDCkv/BNEFiT3PZXqa/sCdJ3juxcyUiw2j1HEp+3ERYCBOIW0E2U+sc4JtK
	wKZEj9AGvBw63+dSdFuPts8s+kbl+F2EJoHunNmHJYQcfCfFWlJ/IMeEjQ4n3QVGdhtqo/grZKF
	S3fuvBL+0QP/J4TsMb8UDa7OfkO4oyRBGM7288BZObBB6hhtVn0dt8sj7d30MyN48ouI0lrxbzo
	Yk14tM7LL216K+nTcib2XiUQVPrkujnCZRx1PEjhXKvv61+8pBudaURmnqnVB7krW34gc7b8m5i
	NUffUJTYfUzJg7ULiPv01S9jqnIByzidcXUgENgxhpgG1zHm24h6bZ9nD/vK0A==
X-Received: by 2002:a05:6820:1353:b0:71b:d841:8ff with SMTP id 006d021491bc7-71bdf72fb7bmr9541397eaf.49.1796653186840;
        Mon, 07 Dec 2026 06:19:46 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815e97asm11617248a34.1.2026.12.07.06.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:46 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 2/7] mm/page_counter: introduce per-CPU stock
Date: Mon,  7 Dec 2026 06:19:35 -0800
Message-ID: <20261207141943.3506310-3-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D355EA000C
X-Stat-Signature: odzmpk3ou8pqhm1f3ihtoqjqoai4pdqg
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796653187-486640
X-HE-Meta: U2FsdGVkX18n+VucpPMW+F8NhqF597mOoDAlIG/s9DJJaSj640xo/KYvURVUhlTlXSMUuNQkd3uZUgiDR3v6o/qRNTPdQ9mvzkEWwu6rSWJLYfF768gH0/TgK+pntqzngRuMtAmM80jA9VPM+cHyCEplgUVaA7a44kZlQ4oBs2g69wKjDcte139PFROHTB7ph1R2ZEi5sDhNuDXBj5jj0oQZGOsBpUTEuJ/U43GEd7KX12XOjPE89G3RuKwNuSD8CmrEYqvyqD4W48Sy/jBX3s4hqGxoEpvBPKwvwEZkEvxOk58Oqrj6YYV/EThdHCdHDffQlN3MEPlLkfmue1NKqslaSYFE+J5mew6O2TuS9EnKKJIrrLr4Hxiti+AHjTDVeGd5c631zhH7Xh/ShnYFGsU1laHxCk+tHXuzJmB+14cF1wTmoLAz6FRM65HMTkxhKXZCynKdxOMDh/NSf2ijHhjKZ9y5Tpm4Qf6gWLVeyWmRzlZ1F0boPmmWWW0+679I//i2lO2y1xlSUlOLnkSUriaT23cJAZIwhJtHe1ffecbSv5KMbj7dW0Gqfv+yt/mXCRYGeh+Zf/Um1f7ZBb580kQ/hdk9DUbFW1d8gNXnh6BRL3fKPxWGRLB7xWgZecAj3kqsFscsejsacDjLFFEul5NxnWcaZMn7if2uNrGw6TpNffxEebFQ58GERqaG5dmGZ5vBsB1TiR2pbV0g2a5kHgzfotmV8Kt2W8Oe/pP2zhsXBchQc/J2ArV0iMveoTBCEEHDT/jGLT7e3p6ftLBegN++aOa7hGX8CTNBVw3bVpfpHLjVJbNXatjboOtMrF/Tq3icz+D4wCnNOzNHmIz1ppIvFXtyhXAQU+05umunl9OWLBeV5kuldFDNCI8Ss4Jgs4rGIRfciRIFnN7B3Z7ICPELZlffYxcgE9P8QWOCm6cKzO1bsWMCIq2br0X3zHZxEfwi8uYU1Pe+mhUOmBL
 31Ky4ZCb
 TVroM1B+HtQH3KRdBU8xHLjx3nwQQQHlDvqMJ6iDZeR5oYWlxDFJGsHeqM9CJvB6P5LQqOD4eSrh9hcbUueugFuhBdQAhuLgvD75Ck1pLwLTWp5GTLY2N5z3knZW35dlNKq67z2pjCTDLemrc2BJgX5fcSJdhgdk23E/rlOFoZJhWNrdF9C3lntOK4dbD/GO1ELDKL9EwjKR9Evt/EvHswbhGe2pnWGsvRTclrkdl3gLhf65r1fq6k0SxX+L2i2xo5+fOTfQvBq9GfuKlPltmsftniYfKmk22v8JCQDHUPuTjD6hUzVqH/IAgLZV3EYT8TsHktwfe83IRWzBspZkN8CJ2yehfGfC2423FI+ketqDcTq2f2abMUTzLW7kaUI5DDHkgjktog4AuzKaWqrqVv0nN4opQc6r3da8+4yfTesprC/vuorssRsSRBb1IydRBMzCYR5OOYBSaUbJWA8VKi3DKeEwi7WgDJh4yqRPJsjSQuo7yh9kmSg9Tgc20iQSRItyAHB1lxuQIeClEsdtkuhb4phZ4PxMqrx7kn6RDnVeXGaPmWmgIbIdef0nhxXIVtMlz1smNlFPiOfyuYgxIjX6XF2uviKf3zdUpO9rzGSxYPemFfpB+ti4FkMBg+aA4w+4FcdiC73hWz6Efw6/saqxwh+oBtJFVvtIiBdAlAbSjU6o7WmDBfQncpOLHbVib6PB6Y2gF9wpqz/+nONF0TwazF9tHk4ml9g5GQSpLURHuh+ng0mzUoMreun1UEMJHIxw/eEw63Ujes063Cb4oU0k0XugCQoKYBKD6O/wCxFpyhbSJUSe7O1aJmmDWbYbHs0xVmWi3Ug8Uaxs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce a copy of the seven-slot per-CPU stock representation from
memcg in the page_counter layer. struct page_counter_stock_pcp preserves
everything from struct memcg_stock_pcp, but adds a new backpointer to
the base of the percpu stock, since there will be multiple percpu stock
base pointers later in the series (one for memory, one for memsw).

struct page_counter also gets a pointer to the base of the percpu stock,
as well as a struct cgroup_subsys_state pointer to pin its owning CSS
as long as the cached counter remains reachable.

Let's also copy over the drain, refill, and "flush required" functions,
preserving all behaviors from the memcg equivalent. In this patch they
are not connected.

No functional changes intended.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 include/linux/page_counter.h |  31 ++++++++
 mm/page_counter.c            | 142 +++++++++++++++++++++++++++++++++++
 2 files changed, 173 insertions(+)

diff --git a/include/linux/page_counter.h b/include/linux/page_counter.h
index 2baf7a2b29b2e..cf627c5090093 100644
--- a/include/linux/page_counter.h
+++ b/include/linux/page_counter.h
@@ -5,8 +5,30 @@
 #include <linux/atomic.h>
 #include <linux/cache.h>
 #include <linux/limits.h>
+#include <linux/percpu.h>
+#include <linux/local_lock.h>
+#include <linux/workqueue_types.h>
 #include <asm/page.h>
 
+/*
+ * The value of NR_PAGE_COUNTER_STOCK is selected to keep the cached counters
+ * and their nr_pages in a single cacheline. This may change in the future.
+ */
+#define NR_PAGE_COUNTER_STOCK 7
+#define PAGE_COUNTER_STOCK_BATCH 64UL
+struct cgroup_subsys_state;
+struct page_counter;
+struct page_counter_stock_pcp {
+	local_trylock_t lock;
+	u8 nr_pages[NR_PAGE_COUNTER_STOCK];
+	struct page_counter *cached[NR_PAGE_COUNTER_STOCK];
+
+	struct page_counter_stock_pcp __percpu *base;
+	struct work_struct work;
+	unsigned long flags;
+	u8 drain_idx;
+};
+
 struct page_counter {
 	/*
 	 * Make sure 'usage' does not share cacheline with any other field in
@@ -41,6 +63,8 @@ struct page_counter {
 	unsigned long high;
 	unsigned long max;
 	struct page_counter *parent;
+	struct page_counter_stock_pcp __percpu *stock;
+	struct cgroup_subsys_state *stock_css;
 } ____cacheline_internodealigned_in_smp;
 
 #if BITS_PER_LONG == 32
@@ -61,6 +85,8 @@ static inline void page_counter_init(struct page_counter *counter,
 	counter->parent = parent;
 	counter->protection_support = protection_support;
 	counter->track_failcnt = false;
+	counter->stock = NULL;
+	counter->stock_css = NULL;
 }
 
 static inline unsigned long page_counter_read(const struct page_counter *counter)
@@ -74,6 +100,11 @@ void page_counter_charge(struct page_counter *counter, unsigned long nr_pages);
 bool page_counter_try_charge(struct page_counter *counter,
 			     unsigned long nr_pages,
 			     struct page_counter **fail);
+void page_counter_refill_stock(struct page_counter *counter,
+			       unsigned long nr_pages);
+void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock);
+bool page_counter_stock_flush_required(struct page_counter_stock_pcp *stock,
+				       struct cgroup_subsys_state *root_css);
 void page_counter_uncharge(struct page_counter *counter, unsigned long nr_pages);
 void page_counter_set_min(struct page_counter *counter, unsigned long nr_pages);
 void page_counter_set_low(struct page_counter *counter, unsigned long nr_pages);
diff --git a/mm/page_counter.c b/mm/page_counter.c
index 5293460831f80..70d76689e3212 100644
--- a/mm/page_counter.c
+++ b/mm/page_counter.c
@@ -7,6 +7,7 @@
 
 #include <linux/page_counter.h>
 #include <linux/atomic.h>
+#include <linux/cgroup.h>
 #include <linux/kernel.h>
 #include <linux/math64.h>
 #include <linux/string.h>
@@ -14,6 +15,14 @@
 #include <linux/bug.h>
 #include <asm/page.h>
 
+/*
+ * Watermarks for a charge stock slot, in the spirit of pcp->high and
+ * pcp->batch: PAGE_COUNTER_STOCK_HIGH is the high watermark at which a slot is
+ * trimmed down to PAGE_COUNTER_STOCK_LOW rather than emptied.
+ */
+#define PAGE_COUNTER_STOCK_LOW (PAGE_COUNTER_STOCK_BATCH / 2)
+#define PAGE_COUNTER_STOCK_HIGH PAGE_COUNTER_STOCK_BATCH
+
 static bool track_protection(struct page_counter *c)
 {
 	return c->protection_support;
@@ -127,6 +136,24 @@ void page_counter_charge(struct page_counter *counter, unsigned long nr_pages)
 	}
 }
 
+static void page_counter_drain_stock(struct page_counter_stock_pcp *stock,
+				     int i)
+{
+	struct page_counter *counter = stock->cached[i];
+	u8 nr_pages;
+
+	if (!counter)
+		return;
+
+	nr_pages = stock->nr_pages[i];
+	if (nr_pages) {
+		page_counter_uncharge(counter, nr_pages);
+		WRITE_ONCE(stock->nr_pages[i], 0);
+	}
+	WRITE_ONCE(stock->cached[i], NULL);
+	css_put(counter->stock_css);
+}
+
 /**
  * page_counter_try_charge - try to hierarchically charge pages
  * @counter: counter
@@ -192,6 +219,121 @@ bool page_counter_try_charge(struct page_counter *counter,
 	return false;
 }
 
+void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock)
+{
+	int i;
+
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++)
+		page_counter_drain_stock(stock, i);
+}
+
+bool page_counter_stock_flush_required(struct page_counter_stock_pcp *stock,
+				       struct cgroup_subsys_state *root_css)
+{
+	struct cgroup_subsys_state *css;
+	struct page_counter *counter;
+	bool flush = false;
+	int i;
+
+	rcu_read_lock();
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
+		counter = READ_ONCE(stock->cached[i]);
+		if (!counter)
+			continue;
+		css = READ_ONCE(counter->stock_css);
+
+		if (READ_ONCE(stock->nr_pages[i]) &&
+		    cgroup_is_descendant(css->cgroup, root_css->cgroup)) {
+			flush = true;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return flush;
+}
+
+/**
+ * page_counter_refill_stock - return pages to a counter's stock
+ * @counter: counter to return pages to
+ * @nr_pages: number of pages to return
+ *
+ * If the stock cannot accept the pages, uncharge them from the hierarchy.
+ */
+void page_counter_refill_stock(struct page_counter *counter,
+			       unsigned long nr_pages)
+{
+	struct page_counter_stock_pcp __percpu *stock = READ_ONCE(counter->stock);
+	struct page_counter_stock_pcp *pcp_stock;
+	struct page_counter *cached;
+	unsigned int stock_pages;
+	int empty_slot = -1;
+	int i;
+
+	/*
+	 * nr_pages[] is a u8 and a slot is capped at PAGE_COUNTER_STOCK_HIGH.
+	 * Raising PAGE_COUNTER_STOCK_BATCH beyond 127 would need careful
+	 * handling of nr_pages[] in struct page_counter_stock_pcp.
+	 */
+	BUILD_BUG_ON(PAGE_COUNTER_STOCK_BATCH > S8_MAX);
+	BUILD_BUG_ON(PAGE_COUNTER_STOCK_HIGH > U8_MAX);
+
+	if (unlikely(!stock || nr_pages > PAGE_COUNTER_STOCK_BATCH ||
+		     !local_trylock(&stock->lock))) {
+		/*
+		 * For a larger-than-batch refill or an unlikely failure to lock
+		 * the per-CPU stock, uncharge the hierarchy directly.
+		 */
+		page_counter_uncharge(counter, nr_pages);
+		return;
+	}
+
+	pcp_stock = this_cpu_ptr(stock);
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
+		cached = pcp_stock->cached[i];
+		if (!cached && empty_slot == -1)
+			empty_slot = i;
+		if (counter != cached)
+			continue;
+
+		stock_pages = pcp_stock->nr_pages[i] + nr_pages;
+		if (unlikely(stock_pages > PAGE_COUNTER_STOCK_HIGH)) {
+			WRITE_ONCE(pcp_stock->nr_pages[i], PAGE_COUNTER_STOCK_LOW);
+			stock_pages -= PAGE_COUNTER_STOCK_LOW;
+		} else {
+			WRITE_ONCE(pcp_stock->nr_pages[i], stock_pages);
+			stock_pages = 0;
+		}
+		local_unlock(&stock->lock);
+
+		if (unlikely(stock_pages))
+			page_counter_uncharge(counter, stock_pages);
+		return;
+	}
+
+	cached = NULL;
+	stock_pages = 0;
+
+	i = empty_slot;
+	if (i == -1) {
+		i = pcp_stock->drain_idx++;
+		if (pcp_stock->drain_idx == NR_PAGE_COUNTER_STOCK)
+			pcp_stock->drain_idx = 0;
+
+		cached = pcp_stock->cached[i];
+		stock_pages = pcp_stock->nr_pages[i];
+	}
+	css_get(counter->stock_css);
+	WRITE_ONCE(pcp_stock->cached[i], counter);
+	WRITE_ONCE(pcp_stock->nr_pages[i], nr_pages);
+	local_unlock(&stock->lock);
+
+	if (unlikely(cached)) {
+		if (stock_pages)
+			page_counter_uncharge(cached, stock_pages);
+		css_put(cached->stock_css);
+	}
+}
+
 /**
  * page_counter_uncharge - hierarchically uncharge pages
  * @counter: counter
-- 
2.53.1-Meta


