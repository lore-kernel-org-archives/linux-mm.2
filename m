Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AD06606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfshVmDd
Received: by kanga.kvack.org (Postfix)
	id 62C736B05F2; Fri, 11 Dec 2026 11:35:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60F196B05F3; Fri, 11 Dec 2026 11:35:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F47D6B05F4; Fri, 11 Dec 2026 11:35:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 11C266B05F2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:35:02 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A4E4E140AA4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:01 +0000 (UTC)
X-FDA: 85532251602.29.2FC15BC
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	by imf21.hostedemail.com (Postfix) with ESMTP id C7DBA1C0010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:34:59 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PfshVmDd;
	spf=pass (imf21.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797006899;
	b=0lCHy66V8GY/us3xTunNVMCxbR0ZNlIe1fhh5Tb0n3Ou9VL1s8SneO5iF/xi+KeYe6wCys
	MHLq+gXzIqq6feDw9m0EOUlJ41i4KLdKtsa+0rn4i6F0R0DdKntWru2uL4zP5yyMh7jhAU
	G6htMQwCOAgP2hnyPe0npd72lnYFRmw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797006899;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O1G+RHKtOY8TkHB8612Ca72ZYU/3zBUF2IluxkSURbA=;
	b=1ukS1NDs/7UWnFXdWKC1bVqtTTZMhOURXga0hP/KoXIsHOziOSDX83LD1WP1VArntFIxlw
	iShoRP3uvMx7vbdERkkkGQNlCHJgXXZqIq4fIEzvxk820cgd62Ru+mzmd/J8sgz8UCZno8
	UogO6KEw0ZzuD8Mm95Lu+1ULkPModP8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PfshVmDd;
	spf=pass (imf21.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86430b4ab3aso688117a34.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006899; x=1797611699; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O1G+RHKtOY8TkHB8612Ca72ZYU/3zBUF2IluxkSURbA=;
        b=PfshVmDdfu4uxEJVRHzsqrh8tYffLKnqx0xZyofWmjTDTco7d5M0Tq2yaGTEYAD+03
         salfijsH4ACQKQqUJ+s7qy2x2ibiLDTuN+X/V5kpgREdXI2QxwucoRb6HLMSzh2+Dxif
         oQrHtWXE/y6leepxcMvwZWb+dP9+khoVbGNIXMW0h9kcChQ6KfcXyyXxASzDOKVkk5Kt
         4+ighHGH6bw6NBl44VMIPtIgGBNpKxBLcOxRym3iqRK0BIgDTNBsF/OwguPizPlMfq1C
         qzuipCe2252wnaZKVWkAYc0iZptDiH6gvyIiwKSkc7eTx6My+65Y3L3aGQuuRz8mbCf6
         fcBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006899; x=1797611699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O1G+RHKtOY8TkHB8612Ca72ZYU/3zBUF2IluxkSURbA=;
        b=yTWAvz8LFPagXTsXn3GH6mNPCAOg+YJfM6lQAsAk9eoFGaX3HHr/un6J5GOvW+AMx3
         GBal3K/7dkkGNtoFk+GYuqKtfxuL73x6gu4/JF4tk6ITOwfz7ljaP+yxPxwKT3sn9ECi
         ZbaoZOIfDT5v0B1AwHtisXFPmlzUJCDcVWQfeS765tOAKbGP6IxkKUPEKk7/+n0PLNXa
         65zL9BJ+q5uvDcvSJF+1Tjz4sc1u0mL/TsM9YDJS+d3+bscp7+BG/+hLBcYQWatSapuv
         HEvNpIxKmpDnKFIGzxZoixAIDDu5c4zjL7Bl2JCuvknOqU81kAo0Cpr0RFa3mQTZm+OM
         WrWA==
X-Forwarded-Encrypted: i=1; AL+hErHUI2HO23sKITLJDtG2ACm+mpLu52f7io2p6NuSn+z/H10mErw5/gV9lb6ZFWdrBZlRDx41Db9nAA==@kvack.org
X-Gm-Message-State: APuU4Z/Vy0Az9cXPaIIoES/321+MlXEjlJU3PwfT4NYozDxAu2hX7cLN
	Xuh2D6Xh3RIIfFm/xr50ep9DGTLz8G0k+5ejhfQISDvh2S9Fj6724uE6
X-Gm-Gg: AZFdTZeTwIfs7D2cHqkIyFLwvcLMENQHxvwyzacnN5T2v2TonkenqspKgKtus8cpVwD
	TbE9pqA47AXUXyNAMPA6DoxiISTa1HaJm4Rl/+TZQ7NGTE93FN7+225eO4FXRj9qMybt6/NrZ46
	8CaOZfT6gWP0O//qROQ/GLVgrQ9m7wfa7jW3ruHW1mSr1JMsg4jhGU2BgzzGotYXpBwibxfkXfy
	udpj7KpW1NwjMzAFIRyVukblzIU6qLoRT3Vh/eCmpZsPycmikOBFYeliDadbVY2q1hgWqohcH0+
	gQcwG2kzcRe/43TH6qOc6gqsNEAxZ3VLUnHxdaB1lrA5PM3rFtBnfxu22UcUbMk0hL9z4VAAu/4
	ENqEPXW0ktEmOFMdqCY3EK0hzEk9gyKMpDUtrdqHgSVApp38h/Z1Qddjkb+N7tDJZRNk0DstFNR
	QlquZlJeRvViRkoK6xJcfgjLaYbC/LeFuMrHQGbR7CrSla8frkmH4rgHfssgyoVXy+/3wYG3nLR
	bT2CLOpIoflCkZA/mPghJ6wo0IH8AqiRUhEKLxGXGgwGR1YBmARysk/H23SX+PdmGIaRk5/wU3q
	xxpRJIUnzv5q38KterEWHfaiYVFsYF4bC5BaZh8KjIp0LZGOCsI28RO8Uug=
X-Received: by 2002:a05:6830:438f:b0:862:c3f1:633e with SMTP id 46e09a7af769-8645be24c5dmr3899592a34.1.1797006898852;
        Fri, 11 Dec 2026 08:34:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460cd42f9sm2003860a34.6.2026.12.11.08.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:58 -0800 (PST)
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
	Chris Down <chris@chrisdown.name>,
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
Subject: [PATCH v10 2/7] mm/page_counter: introduce per-CPU stock
Date: Fri, 11 Dec 2026 08:34:49 -0800
Message-ID: <20261211163455.2088401-3-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6pi8oz191ckoh4qn5hhcnxnc6ipcaex4
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C7DBA1C0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797006899-111475
X-HE-Meta: U2FsdGVkX18OWRr6ovq0E0xhclFCKgAUjkZQfM1jHuWNduasKdMIk19Mbs9aw+7k2iNwoG3g7qGgdzdUE3H+3Lp/YtKlBhNxk2vKLfT90iVkFUOOxKVdtpKsU2mQQ/S3yeFLXsxX79H+8dF0A9yykwbnNB3pMGc3pOQ3IvpLfjgBLQCJQKxmxu//5KMbSgM2OkL4gEj89oVdthHOvawhJ2WEKbPPg+S4FtkVVEqeLPRB3/W3cwnqxyXwl2bxXH+3alqfOcVvNj7KwFCThilZlrGw7K4c45AWy+SrI79eOWtX9MFtkzjteXabGltn5P5eG81PFfNR4N4PgRjFrjFfOyySA6s3k8STKnpGAsYGwx+uoTu6nVoVL9dCcaXSfqYqgKjBMXMrRALRUK5qxLmD0arWowZU+y5DYLNriAv9w05ZtpEtt9lHQZu7hMGegg3Qi9ga3ldYu4smyFaZRZdEmEhFW39yyO3N3XCv+PVMpYmCmAJkxtJBH7SHtaCrwNeNhhldL+RH4O4RqTh1WjIbW0/82V24lIvCY/phfmqgBtWRWjfV9PNGvmr5VxqwPlM93KiEcSOmkuajfNj4yDM3fS0bAl8j7r1VQAxjKhdiqIrfw/ACngR5fvc731cmtPlNqRhllWXd3KItq+CijjYmjvKb0pV3KdOGTJVEwa/oVESthCsu/+zm+cqSbN66Fu1tmZ7fG+kEilfGenql8l1cxxJBWsE8Z65sVrV1lmzJltqRQzQhr1tgJlzozxNPV9t8l731DLFCRt92JYeFa/XEaV41WCwBw3vY/UfAi1NE0GjmrX/EMMg0RaRIpmP6GY2uYkvO4lMFG/Rk8jY1mJ8WwwwzvVrVRB3c2WcfXkigftDNWMHWBlodFBr8cN3+9A8mQXK5xKsqdn3zMBTATCBCPHqbFgarxxpbMXOEkuDj0JYvngPKGPaHOePmfDSV5V43d+iOTusjY89gkpI2vAs
 x0hp7+cn
 ckFETNbnHobubBoKkuZWbwHb7tA7BFud0HiKmklNV//YjjqOmY6hFxQlo5RoDb5bvwtV/AT5Bx1WQqVJmC67msUUVFjDma8d+9F5wO3JN8c6VU4GIz14uZFxFiGLIVlKjs0/o1V0WyfXFzgEKUJoimbJkcZHJLmWZnAKayU7lYrY1HuayTC6IXNRM/BLj96Zg3/geWwDeWdAVdCAM7kJL+ABO7WRqtSCAw9nUacUYVqQRMEhZCuruRERES4EdOkhLW10NJweI/fReM2eZw8Jd5Z9D2PKoDV5dtn2XqO9fsw4oYYUhbqqcS19kRV9hcILGi7NUXIlKYxDcBMzAi81dzsnsJuNJUM7kNqFGAk2/qFITH4yay/12qbJXnNIPkr6oNil89ATU5C5yp2zZwn9nonlvdCR9m9UFiQBcHAO65l4UCoBloADuQ08RuajlHFnRRZX/B5pJIk3u4Ubl9qHKN6+FRvse1lcYsELNxT3uxhAcvphKJiH6+Bo/jeuI2Fc3u/Tx3Hnkuu+EakWWsqwW20fBJBsGDwJO9cepzsyfs364p2Mw6YXrPp5zSzYnjD13KrvhmdV6GwAIlISetnBi3RvQMPcCLDjrAOWCN4dvcKTvzYnGuSAc2477N4yNveO3CK/ZjxUuqo1I/yd4oSZw09zf5TOnKKbVUQyPG3G9GIVEYVXsXgWKwUzAkM2ntXp8QPwJq+XgXT0ob5kgDQLSeI95tiie2zeLiDZGsQtFx8avwhFT9+4zMKf7bzKa4OnOcVtYULEcGkSWA/318sQoeZY+jUXXXflkZPOUHkzMWfM1cfL2gQ06cYer5hlVnmN/5zKBx3w6u6DDMTg=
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
 include/linux/page_counter.h |  38 +++++++++
 mm/page_counter.c            | 158 +++++++++++++++++++++++++++++++++++
 2 files changed, 196 insertions(+)

diff --git a/include/linux/page_counter.h b/include/linux/page_counter.h
index 2baf7a2b29b2e..9cec5b3aa3842 100644
--- a/include/linux/page_counter.h
+++ b/include/linux/page_counter.h
@@ -5,8 +5,36 @@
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
+
+/*
+ * Per-CPU stock of pre-charged pages. Each slot pins its counter's stock_css.
+ * Slots change under ->lock on the owning CPU, or once that CPU is offline.
+ * Remote CPUs read slots under RCU, so counters must be RCU-freed.
+ */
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
@@ -41,6 +69,9 @@ struct page_counter {
 	unsigned long high;
 	unsigned long max;
 	struct page_counter *parent;
+	/* Optional, see struct page_counter_stock_pcp */
+	struct page_counter_stock_pcp __percpu *stock;
+	struct cgroup_subsys_state *stock_css;
 } ____cacheline_internodealigned_in_smp;
 
 #if BITS_PER_LONG == 32
@@ -61,6 +92,8 @@ static inline void page_counter_init(struct page_counter *counter,
 	counter->parent = parent;
 	counter->protection_support = protection_support;
 	counter->track_failcnt = false;
+	counter->stock = NULL;
+	counter->stock_css = NULL;
 }
 
 static inline unsigned long page_counter_read(const struct page_counter *counter)
@@ -74,6 +107,11 @@ void page_counter_charge(struct page_counter *counter, unsigned long nr_pages);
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
index 5293460831f80..4d8c0751a55ad 100644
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
@@ -192,6 +219,137 @@ bool page_counter_try_charge(struct page_counter *counter,
 	return false;
 }
 
+/**
+ * page_counter_drain_stock_fully - drain every slot of a per-CPU stock
+ * @stock: per-CPU stock to drain
+ *
+ * Context: @stock->lock held on its CPU, or that CPU is offline.
+ */
+void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock)
+{
+	int i;
+
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++)
+		page_counter_drain_stock(stock, i);
+}
+
+/**
+ * page_counter_stock_flush_required - check a stock for a subtree's pages
+ * @stock: per-CPU stock to check, possibly another CPU's
+ * @root_css: root of the subtree
+ *
+ * Reads @stock without its lock, so the result may be stale.
+ *
+ * Return: %true if @stock caches pages for @root_css or its descendants.
+ */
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
+ * The caller must hold a reference to @counter->stock_css.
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


