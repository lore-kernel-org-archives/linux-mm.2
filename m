Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 103B9606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0gOnWg5
Received: by kanga.kvack.org (Postfix)
	id BAB276B05F7; Fri, 11 Dec 2026 11:35:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B82DF6B05F8; Fri, 11 Dec 2026 11:35:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A98AF6B05F9; Fri, 11 Dec 2026 11:35:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7E1666B05F7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:35:06 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 09A08120949
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:06 +0000 (UTC)
X-FDA: 85532251812.28.140F704
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	by imf18.hostedemail.com (Postfix) with ESMTP id 29C0F1C0009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:03 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I0gOnWg5;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797006904;
	b=CAX2sguLtGcanO/36BTdPAhne5ZqhbMC6DwPsV69pXITHMr8rnNGxcU/8CgMnlvtPfiEum
	cTaOU5/4AGYVGrFqYbpud1Fk0u7qxqNvy8VbJqaF2Rit7SpwxVr8WwrZkUpFE8fEIPlM0q
	GArV4monF0n83mLhOYn17VAf88wxukY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797006904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
	b=XBLUZ4UbF271MqgTpmpYjQf31epSZRXP1N+aTycEpccWubggCsgGn4VLatmi4gIbJDuigi
	nrt7NY3jQKXQii7zMRC3cVneX7NpLUL5G2+XJ0yc741ie+6xE2XOoM2F0aFRho1t4D9I9Y
	hu5LViDGK8NYqX+rHQ691Wdu2c8OUfA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I0gOnWg5;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-864496f9cffso596991a34.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006903; x=1797611703; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
        b=I0gOnWg5OeZgBwPuTYI64LyyAEBTfMnzo1QpfwSL7DsgVkkdvIzfu/T9Kr2Y67zhuA
         319q8JYgJxNs8MaN2w8mVHmCDV+3vVe9KMCmPj1nMqmUH9894jo92j4SqWVlT3VgMAfU
         rZY+pyreSUzAkOajIh/bTtp1BTShQu1KWjY0CZ7NkgZbJx/hsDETuREBFBqS9tSozH48
         UJOBXHk6YSU+6UkXJMoNChDe/qxZ2aWHkLYcejrQ0MeZAA4bhwcHZ/6UPcHohF1cOSo5
         QCKZ8nY3f4/eFYbEvIPY84une5HUHmXcNlaMW4PURZzmaXWyHHD90do8odSfOfnBmT97
         LTzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006903; x=1797611703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
        b=fZuHvcMHaHnHxEXAaBdqUj2zCEXhsJRiEBzAzyLrK2rz8mo2VtXKkB01TA2sA+LGLB
         7HCjO0KkOI0QaEei4Q1XU26JtQnfMNGedgHxHR/kYoRiI7Y1OB8fA2ss/Eje0onJ19SJ
         /48k4S7bsuYmVfMTFa9GXg1+bhXrgRif3nzZ/XVMhzAOqmGYfsIblseGJ7s+QGaNFVxZ
         /n2mmc9iehb3HtSBI88kJh1CU/7uq7SWwf5RJvIciHTp1M8PfHIST4gqn5orH+u5FSBS
         gr3Ij/9Rh6iYldIPiRBJ9JVHMGjsvsWGftdUt5V7qMgAcANeCV5xHnWeShUh5sj4y0p4
         yNpw==
X-Forwarded-Encrypted: i=1; AL+hErFv5AJorlAyg2i/xeZjrj2sag9ijafJLEAXPw/oOPzHHq9AgDKk9U4enBsTaHVVDCvgadhGWSqmow==@kvack.org
X-Gm-Message-State: APuU4Z+lruZ3HbIP4RVLSbLnZ/KLDp1Vs2Upp53Yw4Ie8lPnLccXCeBB
	iHEchid+XcijblDv0fQeMaW5QHNDxBKCcQVNuGAwJETnY3RoYPOy8xMp
X-Gm-Gg: AZFdTZc9LjIodSn4gV4XVhCzKSlBKOYGCD5AzFjQEAyTcvMtpVRzWhLI+GTKyNpzscn
	SgjBKiYiQNXR9xs5phUITDaNT+SPsqZoEoaoau5BCjhI9RFVPwGi091m+VFydSHpoiBv2+EcSqS
	jcL8j1E2/8eJscykUqkqBM6RiwWi22gQmuAXMN60hpbviB8LU4rQONfp7peIBPVwBgQrxuXDrLH
	6TWiDhtIAUu9c4841zEi9ulQZJ/hxki9Z6UJlhdjIHhh5S10KlSj2Ceqmo5yDjbc87NzttToORl
	sAuxMAfITho2e+/YuC2Cu7sel43CyD+Xj77iiKSWYSxH+ZM3suD4+HLVb8fel1W8oIFmiR+PFmH
	vJHflVoyt9e4+Kq+xNlwuI3UfzcclJpCjWR9HGwEfXS1DadUEEYid1B4uNxaaL+eX9JHNCWxdxB
	VTW9mSpW2SdFLzQ3pQpx5k1V3XIEaQE7kw2uvya68g1+/k9r/BvJTcr27J0ociYZh332v795adQ
	Vodgaw/+hhx/fRXLYaFR3OfWhMJMsB77oHHMkoL3w1YzoJcSKrhCSKMaOuXVTgxfCqIXM5BJFIe
	c2hNbfcxRtFkI4xDL/uiSbPlEO2gx0RDosfoKHU+2XHGRn8b2HhLZYIRRAHN
X-Received: by 2002:a05:6830:270b:b0:862:af88:e9bb with SMTP id 46e09a7af769-8645faa1271mr1680416a34.1.1797006903171;
        Fri, 11 Dec 2026 08:35:03 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:d::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d98bc3sm1880991a34.22.2026.12.11.08.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:35:02 -0800 (PST)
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
Subject: [PATCH v10 6/7] mm/memcontrol: add stock to the memsw page counter
Date: Fri, 11 Dec 2026 08:34:53 -0800
Message-ID: <20261211163455.2088401-7-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 29C0F1C0009
X-Stat-Signature: i8xg9wp9no16599erir7bpytyoxc4gzw
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797006903-534566
X-HE-Meta: U2FsdGVkX1+3eKT6d4INaRSLeOeg78eNRlR+tjG8+TGQ6I6PP5Z6PUC74KIWWIt/UzS3400/wQ0YYAsXXlCc8yFuI3F49OVjKvwMQt5eauCOVAOUK8Eou9e7in7ZEG6HKOvIThvIlCGkUt5q0DsNuZN1XsqeUVhX1alUHCexWnlO/KyEtyDFmZ23KeH4gVR98b4RLBeZ1hLypBX1an+RpiLCZ/0deF7GqH0eIGoPEVkPAdl2oW27mNL28vTTyRowhKdqeDv7ON3o/l/5fz4xXSB0QY0fqjVe4KEebVbuU0c7QUpoicqywKJTbBJqPZD/2GAof6Mb6d+H8wt0iQvZdWbamhJuYg8dgilduTP3Hv942RU6Vbe1nO/SkCNX195Frw0ikhuV5+6he59Tp2yn4tDbk7pxG4H63aUm9uZscBK/wlT70vdEsMEBVEGAlYx872gGEmlA2LjcrXW4gQqapRlc4gyYxTITxDteOS0Uv4vykVioeg2MOXKFBJ3ia79/nX8qZVR2iyYnVuunMnx0jpeRCyBD8dacBDjTptNzbz28F9k1LIKTAFjW8uqLTbj58GHoIpRf0KegEcIsRtclFI69A3HnBpgktgXxTYgitL8g9pw4MXS8DHOekAEvK+0Wym52jmI8sf2Gj8QrZSR3Q1pPa6GdAq9DxBg4gUT+3/rhlXL1GmmZ39KvLAmamup+t+RAqSZsEAZGGLfan3fv39+6GbQcrzl9sbL3YeVL0FO035ZnLrurBYGgufHaGRggY1LRglVhlDhMi/Hc8TQ8xZJJOEvumwpZovIDV+z4iv/Xr14jV24jxB5WEg7VioEz3CedYfg6ppChDQZlwctJHmrbq1g4irZe+PCAvUUM22x6oHmUZaR7wtMvzQbqbeY/E3G4+3dyoMA6kE+gOc5pT3wlY3rtlMio6G6lufuSr2a6OB6XBzJVqv6wddFypq5WOqeTmIB6KSACe9WZFhL
 5HkP7s/3
 5OgObYYaYpY1kT7VyeqxDamQoYMu2UlFUI75SBU5/hvf5le2zGBXNVnNY6Scq/Qd5Yx3n63IUE5DUBNMZMP/WDW0fAt+DN22JwfJN7QoaZ3ZybHsw4c12djSU1SqCojZzVGFERp0MsCrvmXjDdvYvfeUB25kSQGAdON+iObqDnw1W3F3+vPw0qjteQYX4pDVogpSYcoGZpyf4zyTlg2r5q/x5neDcJ73W/vJoTFcUTD8Hm4RndY5ABqmBYzkHR5wJrllafJpcJmw8P48eU2XyTadKu0sQDhOzu3+/VcxnWcMItuGCkP63VwLfXrTDDeZhCzZOVWv8JjlwWGgVWJNOZat2m/AW75yYlnChQEZc4KqEO/cP/u3vG4gmrCFSAHZIGl+z0SySmYVD7RSlE/e1z7T/VAU6kxsV/NrB6yJY0cxtFYmLcjLGBe4AZjgzBp64BuNGFOdHODXLV3fPIu+sQog1nT0ctP6B2NeXfq9/hf7kabUlQDLplIjcumjcL+EfH1In08CZg3sHL5doFynHCkx0iSSP/rybddgnDEKWaJO2BDIsysa9ToPcYvdD6doc0hVozVF9LQiwnwRUbVwv8QkYVfpdmf4lrLL1JuVIKiwRYvMLVMLxkN4zoEHOgB6SjDzZVxlIQUURsTTkf82xWg3XXwrB76sxnjG4C1mPGaFffooLOOvmZS/oz9Dv1SSRQcikyYttCoS7aSujdm75g96zUm1j72SqZtc/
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
index bd14e6b84b726..5f05a268c7144 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2103,6 +2103,13 @@ static DEFINE_PER_CPU_ALIGNED(struct page_counter_stock_pcp, memory_stock) = {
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
@@ -2207,12 +2214,30 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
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
@@ -2227,21 +2252,13 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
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
@@ -2267,6 +2284,9 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	/* no need for the local lock */
 	drain_obj_stock(obj_st);
 	page_counter_drain_stock_fully(memory_st);
+#ifdef CONFIG_MEMCG_V1
+	page_counter_drain_stock_fully(per_cpu_ptr(&memsw_stock, cpu));
+#endif
 
 	/*
 	 * A drain work queued before the CPU went away is executed by an
@@ -2275,6 +2295,10 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	 * the CPU comes back online.
 	 */
 	clear_bit(FLUSHING_CACHED_CHARGE, &memory_st->flags);
+#ifdef CONFIG_MEMCG_V1
+	clear_bit(FLUSHING_CACHED_CHARGE,
+		  &per_cpu_ptr(&memsw_stock, cpu)->flags);
+#endif
 	clear_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags);
 
 	return 0;
@@ -2671,8 +2695,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 retry:
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter, false,
-				     NULL)) {
+	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter,
+				     may_batch, NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		goto reclaim;
 	}
@@ -3109,7 +3133,7 @@ static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
 	if (!mem_cgroup_is_root(memcg)) {
 		page_counter_refill_stock(&memcg->memory, nr_pages);
 		if (do_memsw_account())
-			page_counter_uncharge(&memcg->memsw, nr_pages);
+			page_counter_refill_stock(&memcg->memsw, nr_pages);
 	}
 
 	css_put(&memcg->css);
@@ -4239,6 +4263,10 @@ mem_cgroup_css_alloc(struct cgroup_subsys_state *parent_css)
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
@@ -5872,6 +5900,10 @@ int __init mem_cgroup_init(void)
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


