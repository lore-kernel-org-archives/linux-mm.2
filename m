Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17C7F606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCxmlnYO
Received: by kanga.kvack.org (Postfix)
	id BE0986B05BB; Mon,  7 Dec 2026 09:19:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB8C46B05BC; Mon,  7 Dec 2026 09:19:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACF0B6B05BD; Mon,  7 Dec 2026 09:19:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7B1E26B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:19:55 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 07AC1140305
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:55 +0000 (UTC)
X-FDA: 85517395950.24.2B8E8EA
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	by imf26.hostedemail.com (Postfix) with ESMTP id 2A82D140003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:53 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yCxmlnYO;
	spf=pass (imf26.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796653193;
	b=XOIS+oGVxt3DFbCrmtsn0GaLhZg3qt6c6e3xX/fgYXoDn/8w9hXcNtkpSY8+3FBjxJOrSL
	FIpU9S0HQgkmp/V3y4ieYNAbXQmX69/F1HsEuwjYUkxdBPTtJlSPnyh2kZk+Bpg6kn/y8V
	AWBVigiHtyc9Xve/pQGoRs7d73i83oY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796653193;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7F5U7eTxiIWkvfd5RuDxyOeLjk/4vC2YBBk73QGB0Bw=;
	b=EbmspWTpbGvFYpREx9CvVtGJsdQ4ACZCWwKEV8i3TEqVxBkqyKclZTLNp00cuOXiHhhFb9
	BnwTrWVLkRGVy68I6voSfqSlccu1Yh+jQ5Q0jQgrmCC+zG1xDGHmvGUCKSzTQy0vwwGuyp
	c799cT/YMPpIjPLPKciyhZtUfUV/Uqg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yCxmlnYO;
	spf=pass (imf26.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862b3a39d0dso1641446a34.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653192; x=1797257992; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7F5U7eTxiIWkvfd5RuDxyOeLjk/4vC2YBBk73QGB0Bw=;
        b=yCxmlnYOTy4+gzBizanW4cY+Hg8QFT2vwWxkp5EzRV7BcuWKNWN87F4CWwPh6hYXRI
         nOQLEvqgspu1oDcSOAFpJN0YIT8gVlGOlF26uCx7N3FySAl0zQ42ixZ8jGeGc5DEtbv6
         K/zopi8Pmx1oABAYMYXVnCDpaPgiZbMxM7lpA8tOQT47K5GA2tOSawP0Z66rZ+chmsWh
         3F/8wEuwoM38N0ayXEbhtxhKKo6wek6fUbOLyDFn67nkPacRTZW+0qj5eNK/hkHbqKN+
         V3yTQVSn5YkO8IDcCBcWbLzXJhKEV5Bz7bmj1FEomzw8IjK+UyAjD/aHZdT7awSnWmqt
         i3Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653192; x=1797257992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7F5U7eTxiIWkvfd5RuDxyOeLjk/4vC2YBBk73QGB0Bw=;
        b=cqqhXFjgyLO9//k4PlkOP1yO1j7CS2DZknC7gU59TShvZBLPRKyBb66AYugJ4YyFIW
         0UgV2vUJTQseYJwbR+LL01ArXTdCO78amiiQ3sL5v/qKSbZPosjXwz04GQos5Q7CCF+s
         MDicjmfcm7Yq/9otOQuDlpaxsutr542GimyUlc+WJOQlblo+azhsu25DemvihQsaGVAv
         q9BCoxu05Vv+70y6qVmPq4RI1YV+RFAdhU36BtwM4vkqoUT3Jx1HINTlpmJC6B19QSth
         11HBh4J9pr5vIQNEUi2aDPlX5ObhodvcVzINLo++tB50kNWR5BwiIDQo14QH+I7u8sfN
         ISNw==
X-Forwarded-Encrypted: i=1; AL+hErEVZSVESSL6O+82TdHoeaTG1hb0dZRIKuQV4L4fn9pTbyiBoR+QMcxX9FeuknzQrCha+Hvy7Gg4FA==@kvack.org
X-Gm-Message-State: APuU4Z+Vv8WpfKVKbvXa0ncbsFfmKfc8ugxHYHVLVKEY2X14Ac94HmJx
	AkO32Ixo+p4LGsKVw9/DGl2oEdWho9i4H1I7vb+pMPLPMIwgq6YRyUL5
X-Gm-Gg: AZFdTZf2eJlyeSEeitdyFXCQeWcQhvtxq1xv0Y52hJXqTasY0Ne+xmZztt6JISYViM4
	xETIcgs7/g7z1DdC7ETqvucIbHpMWdoWbQ/XtdQRymLDFYI9w5C2iXcr8B0TYlqUhDbbTdY4q/x
	xhRtuk9SWPzK5nBhfF6YI7x+x85xxzNCOWA5WqpoxOatMvlqL55xYlcDvORh1lUsU5I4gVgpBoB
	Dh6eW5b/RtWilkd2FJK/M11a9aHZ7hdt0FFXjesebSHJZ/AbdEIS9y5gyId0I4yNiNy4sTfs+K+
	PWJmMtV5j7xWkkXwp/3w/qITzUFm2QLlOlRoFtXzfYGB5kOJ6WFeswhff8EpD7LzyQ0QXaRcRed
	YXWCkgQTuosnmr8dBj1ljr3GkiQOHyMuE2z3ueFs7jh/oc0nVS289sbaikSH7RC8bskEFb2fBGR
	EwB1OBo5dxtDwFPETkzHhMiWoRSCVji2SLLajp5yvhHaERpn3WH4UIpQ9mGP/AxO5fKQLvy6F6m
	Ryp/+vTrl7wo+BOlQpgTIutEQThqkGzFLCR0KotkrjTU4BjcXrP3g9VJB9lUKbNUcUuvOk1/zcx
	WALNzcpBxkPyvuCULIEIzYfQfBBNplRzNYygu6jeWLzjR92+EsKPGaWqolE5eQ==
X-Received: by 2002:a05:6830:230b:b0:862:c3b7:c2b0 with SMTP id 46e09a7af769-863f898c267mr11058473a34.9.1796653192243;
        Mon, 07 Dec 2026 06:19:52 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm10688441a34.18.2026.12.07.06.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:51 -0800 (PST)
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
Subject: [PATCH v9 RESEND 6/7] mm/memcontrol: add stock to the memsw page counter
Date: Mon,  7 Dec 2026 06:19:39 -0800
Message-ID: <20261207141943.3506310-7-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2A82D140003
X-Stat-Signature: 4aqgpdhpwog43aqbnif3dkkjob74wyez
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796653193-650174
X-HE-Meta: U2FsdGVkX18YTDLgwz5lStvY1vHA6256b4msyH7TxnbwGZhEzqpIgp/W684ukkxWVRtQE/VLByR1JT5GKdw8I9/ZS1ZPQE+e8YIuogjvgqli+Q6Tlitwe2iIkHITbwcPjY564Te0yXX2rNwSRUe8rHWwpqpgdLsQAs7HHPtH5/1VFwoFM47kuU4fcLsouWm84FyluZuLLbOAiszHVri/ryji/wv3AcFY235ywbRdLVzhj1JLbI/XFP/695YnNHdSqIMnFYqQbzfAq8pmdzH8xDIOstoUIyOHHNDcTPpZlJTTEI36nC4gzJahQBIz0DVfY38zuBn+7A9GVgevt6R+2GK1ZlSXIcJ64g7lEIk0MSk1V1Jy2rgbLG+eFU97+MOAKj0hwV6/xUrWzcCj1EAhlF+jG1ojdfZ18JrpaY7UqZAjXz+cK0UIF3Dr3Jogr/0gy856e7pSHGPgltZsRXMxkVv0wuBVLvIfyCW+a1vF+UCp2vW+4V20NvkqtHVqQK4vhobE2xanPSJNjfPBexgDzw8eyiVGcGiKUS2xPHPtyctdyt6vt06B01YeMw1mZyRsz6yVm7H5RDe1viGMoTeBOqLjS0ZNzAW1BTJfOS797L0KAg+yEWy7igzvLITWcwa97MB541vTNJ5yKYRrVZw9s3NELvscs2AUWVxsTzTC3B1Zx/LgJLZgqeH3oBntoUauRI2pHPzqceRZPJ8ntR1Ryvxb3vpp8uMZXv/l7XArV9F0CwEdh1suc2N6XPM3HngclMi/R/FQT1qiFxfVPeAXhHY9hj+TugqVIjsaQ3NUXDsQDJ56HwIylf0QtrLJJ1+KJPQItfHNCmbgJr6XNWGSTOzRh+RAyoEb7BwJovWGhXNvWiZ1qTWkTYaFdx3VVYXf3bkd40mv77tBCcV1I6GT0XRD7Lgf/BPJLy/fciMXwOEL+8WVEG4DIOjsfYT3/inoOHiXKTvhkPc3URlPvHw
 p2H/a//D
 PnD3RJi/+fGhuxkIyN6W/qNSw4+sRawcAw+GPwVxERY5PrsUmJX6xUSX8PmN3ezcKDweYPZGZPv+jZGxqn2ycWPe4Jhr2M7tZuU+onjzoS1DEw/MM5SUNrsYpYjKHmvQ4T1bRzwNDAAQvITMgP8cnd9CTI9WH1KqzqDTc+hr1gSpIvC2CN9XDXsCCOXUy+U5FUEGECIVdhnB3r2s3xgSCl5HZt+P2nH4vCwaN70F67RPFemq2AM1PgelnYrDCj0QVlfcFEykYwenajnQZOqGkQtE5tuSSXT6o6BrtI8Bq5vFktmEHTiC5o6EB8afaPbao2hTt6LrxMNFcw08dEgecMy/Z19ONnmN8qInupc66e8mrZLA/+Da7fcG2QYZj/V/SW8qQgpS4KmjycTSAFhCseSBTFIBKbEmNkj1+XOhuIz7ZxA9RTvyYui5BUM911ynd96OmADlS9PZvIx7+3u4idOHlH330WOoAtHv7fgWo7jpFyU9XixTSCCA5imkv1BlCIDbrAaXXkirtp/eHlQAZwLuAWCdKFsrhrRGjS0YZGly6DOqX34ppBQhlkgKY8UboBz8qyg7GGLHgcL9qH97VH65gUDoKwM0bMVwynZm25mm8jdYxGsMM+zvV0vcOZ/pkF9CN/e8+MEURUe7N/c9UomT7jyXe3zrI8fQWTLmav0k4FnBB9mwwZhT1mfAjuul7Y0iXoeByhc8BFtO82JhZstH9wcFbTSwv/t/V
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Attach legacy memsw page counters to their own seven-slot per-CPU
stock. Charge, refill, drain, and hotplug handling now operate on the
memory and memsw banks independently.

Factor the common drain scheduling into schedule_stock_drain() now
that both stocks use it.

If the memory charge fails, roll back only nr_pages from memsw. Any
batch surplus the memsw charge already placed in the memsw stock
stays cached, like any other stock slot.

The separate banks can hit, contend, evict, and drain independently,
so their raw counters can temporarily drift by their cached amounts.
The previous patch preserves the user-visible cgroup-v1
memory <= memory + swap invariant by reporting memory.usage_in_bytes
as the smaller raw value.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 64 ++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 48 insertions(+), 16 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d35b80569397..a9f32e31369d5 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2101,6 +2101,13 @@ static DEFINE_PER_CPU_ALIGNED(struct page_counter_stock_pcp, memory_stock) = {
 	.base = &memory_stock,
 };
 
+#ifdef CONFIG_MEMCG_V1
+static DEFINE_PER_CPU_ALIGNED(struct page_counter_stock_pcp, memsw_stock) = {
+	.lock = INIT_LOCAL_TRYLOCK(lock),
+	.base = &memsw_stock,
+};
+#endif
+
 /*
  * NR_OBJ_STOCK is sized so the entire hot path of obj_stock_pcp
  * (lock, accounting metadata, nr_bytes[] and cached[]) fits within a
@@ -2205,12 +2212,30 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
 	return true;
 }
 
+static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
+				 struct cgroup_subsys_state *root_css,
+				 int cpu, int curcpu)
+{
+	struct page_counter_stock_pcp *pcp_stock = per_cpu_ptr(stock, cpu);
+
+	if (test_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags) ||
+	    !page_counter_stock_flush_required(pcp_stock, root_css) ||
+	    test_and_set_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags))
+		return;
+
+	if (cpu == curcpu)
+		drain_local_stock(&pcp_stock->work);
+	else if (!schedule_drain_work(cpu, &pcp_stock->work))
+		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
  */
 void drain_all_stock(struct mem_cgroup *root_memcg)
 {
+	struct cgroup_subsys_state *root_css = &root_memcg->css;
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
@@ -2225,21 +2250,13 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	migrate_disable();
 	curcpu = smp_processor_id();
 	for_each_online_cpu(cpu) {
-		struct page_counter_stock_pcp *memory_st =
-			per_cpu_ptr(&memory_stock, cpu);
 		struct obj_stock_pcp *obj_st = &per_cpu(obj_stock, cpu);
 
-		if (!test_bit(FLUSHING_CACHED_CHARGE, &memory_st->flags) &&
-		    page_counter_stock_flush_required(memory_st,
-						      &root_memcg->css) &&
-		    !test_and_set_bit(FLUSHING_CACHED_CHARGE,
-				      &memory_st->flags)) {
-			if (cpu == curcpu)
-				drain_local_stock(&memory_st->work);
-			else if (!schedule_drain_work(cpu, &memory_st->work))
-				clear_bit(FLUSHING_CACHED_CHARGE,
-					  &memory_st->flags);
-		}
+		schedule_stock_drain(&memory_stock, root_css, cpu, curcpu);
+#ifdef CONFIG_MEMCG_V1
+		if (do_memsw_account())
+			schedule_stock_drain(&memsw_stock, root_css, cpu, curcpu);
+#endif
 
 		if (!test_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags) &&
 		    obj_stock_flush_required(obj_st, root_memcg) &&
@@ -2265,6 +2282,9 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	/* no need for the local lock */
 	drain_obj_stock(obj_st);
 	page_counter_drain_stock_fully(memory_st);
+#ifdef CONFIG_MEMCG_V1
+	page_counter_drain_stock_fully(per_cpu_ptr(&memsw_stock, cpu));
+#endif
 
 	/*
 	 * A drain work queued before the CPU went away is executed by an
@@ -2273,6 +2293,10 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	 * the CPU comes back online.
 	 */
 	clear_bit(FLUSHING_CACHED_CHARGE, &memory_st->flags);
+#ifdef CONFIG_MEMCG_V1
+	clear_bit(FLUSHING_CACHED_CHARGE,
+		  &per_cpu_ptr(&memsw_stock, cpu)->flags);
+#endif
 	clear_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags);
 
 	return 0;
@@ -2662,8 +2686,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 retry:
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter, false,
-				     NULL)) {
+	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter,
+				     may_batch, NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		goto reclaim;
 	}
@@ -3100,7 +3124,7 @@ static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
 	if (!mem_cgroup_is_root(memcg)) {
 		page_counter_refill_stock(&memcg->memory, nr_pages);
 		if (do_memsw_account())
-			page_counter_uncharge(&memcg->memsw, nr_pages);
+			page_counter_refill_stock(&memcg->memsw, nr_pages);
 	}
 
 	css_put(&memcg->css);
@@ -4230,6 +4254,10 @@ mem_cgroup_css_alloc(struct cgroup_subsys_state *parent_css)
 		memcg->memory.stock_css = &memcg->css;
 		page_counter_init(&memcg->swap, &parent->swap, false);
 #ifdef CONFIG_MEMCG_V1
+		if (!memcg_on_dfl) {
+			memcg->memsw.stock = &memsw_stock;
+			memcg->memsw.stock_css = &memcg->css;
+		}
 		WRITE_ONCE(memcg->swappiness, mem_cgroup_swappiness(parent));
 		memcg->memory.track_failcnt = !memcg_on_dfl;
 		memcg->memsw.track_failcnt = !memcg_on_dfl;
@@ -5863,6 +5891,10 @@ int __init mem_cgroup_init(void)
 	for_each_possible_cpu(cpu) {
 		INIT_WORK(&per_cpu_ptr(&memory_stock, cpu)->work,
 			  drain_local_stock);
+#ifdef CONFIG_MEMCG_V1
+		INIT_WORK(&per_cpu_ptr(&memsw_stock, cpu)->work,
+			  drain_local_stock);
+#endif
 		INIT_WORK(&per_cpu_ptr(&obj_stock, cpu)->work,
 			  drain_local_obj_stock);
 	}
-- 
2.53.1-Meta


