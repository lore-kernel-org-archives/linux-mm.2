Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67C8A606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zubzDzug
Received: by kanga.kvack.org (Postfix)
	id E1C376B05F8; Fri, 11 Dec 2026 11:35:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCD766B05F9; Fri, 11 Dec 2026 11:35:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C94AF6B05FA; Fri, 11 Dec 2026 11:35:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F5126B05F8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:35:07 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2F1DD1407F4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:07 +0000 (UTC)
X-FDA: 85532251854.01.8C8B03C
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5AF1B14000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zubzDzug;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797006905;
	b=DtjAquFEFfLloL9K+KdEWTQdfcljR4oW7m4PGvwImKllgxYC40pSkimjcHNTA/d91aGG2X
	Km2bpAKsmnOF7BM+XliarQF7EbtC+EW8YAtasWfgE6KbcwenHtMhg6uznr2iFVTh5FsSkW
	aOIHY3AgNdp7obPNLnNfvDCW8tsYQYg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797006905;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
	b=wY+rxZLpyFkVMGoSL3QgfWYsOese+sAsIJOCs4W86h1hYzfc2LRaF3y83nSrnDkT+840yu
	szq41vef/NSVny08APLQ1sMNw1TFqI+6dLpY5XPGDp1ghfml41UMR7ikwXygh9o/Uuqczo
	yuuZ00DCwAcik6oxNX/Pi5DAVcVQp+o=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zubzDzug;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-70b875f6f13so1258943eaf.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006904; x=1797611704; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
        b=zubzDzugP4LKUZZX9Pvn01ONWgT2HVnYP1h5LSIGE/Xzgo3w0rsFnJNj/F4QVhsvjf
         utf/jibKpE6ysJQPy7uO5/0yIPEjrK26x6oXuBaZhZ5sl9kkoevjLFdoZhTPSmSKPoIO
         CcUX8QRZkzMWia4Pv+5oLO5VibS1Y+MNToVua0Dd3ZBJ3uhl2tpf1kQXP15Q0ZexUJck
         3yK4hvidWQ900N0ZlT9onNI3QR7I9dl7GxaI2ctxuAv1pKc+26AD5Wjs6DCEqVFNHbyI
         +MZNzELjWYo6avzrhKx42FALyTGprLr6vypSYcdwnROk7p/m8trAjSF5S8UksuQIzPi+
         ftFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006904; x=1797611704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
        b=Wp6cOF8QfokHZkAAKa4eJiPLkwHFlJHEt2wHC8Ikpqe/u66iQzOUL5zf7vGe4M/59a
         ibsJUmHPTPuk0FfpKHBXJod+4N8dNxTnB4f3Xz36rITvIKdnmUiSIkjSLj0tSvH04xQ4
         rD02GbPe1Vne6/M+p2xi+MIY+eGVKLiUwADRsWB14PovGyvUOtRiuc9rwt10YIj1e/sQ
         WA5WOPW69jVCRLekyl9UCs0dHcH/yZAe8ymHy61sID8VOG+V9kJpiNTO4MQQQjBn7H94
         yyiMLdYBMRdjsrlqQkxXlDfCQAavdZnDDA0hrFdLGeiByGptSp6pUkfDZVFDRigzRMdt
         B/Dw==
X-Forwarded-Encrypted: i=1; AL+hErGhF0kv/yFnPbqaSC/N19rYHTRK26smVdH9+KdoytndWP1QX9cEZ/gHtQr1r+LDg0KEptTpigaHAw==@kvack.org
X-Gm-Message-State: APuU4Z8dL/KdhKUttMNuPt+EobSg8BzA4jEpkOVMpl/nToaSg8Llcs1q
	MfjtkWamEuizyFH6RvCW4CawiIu6uaGWTO46Io5VgsFaEQS/e2QjfTqr
X-Gm-Gg: AZFdTZeobh+07WpeEK9xkMpqzv6IhNfiT0ikSNdY6c/yxJDThoYcyckHN5TEqKtNtDS
	+M5f32X1yiaPsrofiX8sh2YqvXcrecql5CbAYkq+KQmf0Z0RT9IPC8+uftLzyFHzUN30eC5GybQ
	Vz5oTUVtf5WbejoG+iZPX6W1vylObR5br3bAyt2vEysgrzv1J1oSlqTz6jiLKd5xkM9K/1eQ+aE
	Zn1bTzAPYzX73gAXFv3yK3vgAbuU7SRuhFooiUKNA+Tp0gnAOmZuu92jcZ3UyT3c2DN3rJs6h3t
	F6RBjqZlEpd3BejlENkB12IeoB80HC3qBIFb80i8w89TwAPvqC8c6GkqI/EgRR99rsH0LmPBsC+
	J0oSMiaz810sv0Yqc2OolgCR9Vw2VEWQ7PSH1iIuxs2jvccuC+MKbhQSxyGbanzl5sc7hvZIAHI
	YZcH3vcfmQS7JLTS3/GTUzYnd3EJm1hLoF8oUAV4W6RkghaMMU1sOjt1cMqJIWYG1+CODZ0Wbsk
	/f9PdbhBkNv95QH6B88Fxo+7FTevhaBR+62Ymo+QjNw7eteafqxJMOggyB1Cb0Bu/f0+2hPBbNV
	tFGO4Guyd+5hknrB4YA/ETtlI/qeQxkO6J6VjG4l5dBvZT4PZNvRoTUNfMP3Y90l/R7Q71HnWwi
	dwFXjrw==
X-Received: by 2002:a05:6820:1889:b0:71b:7a02:9597 with SMTP id 006d021491bc7-71c4cf62d7emr2338260eaf.50.1797006904341;
        Fri, 11 Dec 2026 08:35:04 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:17::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadd209bb8sm2378070fac.5.2026.12.11.08.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:35:04 -0800 (PST)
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
Subject: [PATCH v10 7/7] mm/memcontrol: restrict memory stock to leaf cgroups on v2
Date: Fri, 11 Dec 2026 08:34:54 -0800
Message-ID: <20261211163455.2088401-8-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6s896beiatx5w4gsppmah4caxyhkz54j
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5AF1B14000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797006905-193783
X-HE-Meta: U2FsdGVkX1//XH9MBvdNirL5Pyv3cpChXW/ZsSh/nrp48DXrGy5JDG6mCKXWWnr4DZpcWhetFWikRRfFvpSvjXyQPm+jutUU2VYI77As2ULmXolbyCuzXmHiguT8EgOXR6F6YOHCRxEDmAu9asbx5+VX3c93uuuttUNiKwlzUmwtPvE+uqTwVZWN1uOtfI2gtAaEPCiMYthBbMn6geypYNIthMgH0zivEP15dwuqqFoagDY2aP/vkMI0AXyl+jWToK2403w8W4rmB9NgZatSAvkTMUILY0vd026exHxD/WKjyhUv6Nazcg0ChNRyd8w5Fa7ZhNKIfnFlf/w276JimK+3fm2aP7wY1EC8hQIIP6ZFCQu9oMkShx5u5dKh2LEmiYX1qCrsR7/E4x5knH88hmb5aT1ZfNwHfDO9DoY5R9PGdMuz+DVuhnaA7lCu3Ld6t641opXomYPXra0KDEdriF6uHt0CIHG6l+XKK5krTHaNXG6Ld+n0vev8TUxj5/besVpot/PssFOMAhTX/neAQi6aWmFhaivaiENvZnMniISZWusBUAYbtlurp7HR9B1SseSF8xf3mhH7+8ajk0kHVQLS2lYuVX8IoT5IjqhU6ZAdVsNA5ia5i+8l7qSr2fpsYT3qf5bPRLR5X3b2PYRskDwaSEvr3ruWQ2oXDhtbjd3/IpsI6djyx8khdh6DWC/HdI7q5jHiEFWtm5CKbW4T/cEFzbFmjDKEt1WJnX+X+EhZzUS7yVFjb6aU8nKHxjWbi1RMmM4EUZniccA3ym/wanVazo2c6XTOR4fFcc8lJWUfFaLcBv2TDJ9EjPUsjsDSQn/+SuvDbe0HqWYfQ/mG2eXVYa1nQUWcG5SSKeOW0YA6wKCLG067F8BY9Oz+Gt+Z9bNxBW7+odv91x18o8vodaQJR4aPWv5PFKZ+7McdI0wgEzg/LcspuFO8ks5WHTjgikg287cPJVsea+F2TXf
 EMTn9w7V
 um1e56uEDSZFCOXqmdUiD0A4rNuzezIUQR3tqJ5u9PMlUn6mjxoCpooIZnfIiXwPDeUE+jNIvDPejDLmJGrZ9g60xi+ZjVf0se48M4eIHXEtUYdW07mE3WWQS2BT4zrYDGN0/hAb7T1H8S9nnp2QMhwIdOhncljSyohSE4gLgeKOTyILu+4CEb5qsLFcOxEMJ0HkQkc/q2mgnyGWUhyl/lNtfl00eZzQL0s4LmL6sr/SaGnteTxopha7Kmn14GhBdIab+GXATq1wkqfbn/F6/4GoYpUu5BpVwK789PJRfEFVfWmi5NgVm4OCwNzD6a6RGCX+VLOXF+IEdgE6+3SruAwyiEkzLXoOrUzrpAzmAhdmXO0vFpl+zb+ZwpjbUiM2KSNo9YkZ6Oxo2tk5yw2RJs+ZDJJ6V1/lYXMOq/X2TdPrIWHMsBjO4tadw3ldLPMiNNgJpxvf4SAC/Gx1tjaeGaqWYlSmT/umM7dhDpodEMgwntobccXD+VcbWVGhGD6YG9IyhZtDQegcR7iEYsuJvOS2OfHUNzTJq1SjoM1/thdjww4SWBNLmW0P87gfATiwwtwZoKbjKG89UWbrpp6fx/2CpcG/bcb9yI+nkzpXb1FiSuU3bGeBPGpgGIm/nzeIxFqB8jvk/HBXqD8w2BRyKUqU2DFT6XEj3tuFOYcn50rP0+Xc7krRg2uhOBfQeBqNvrA4jEq2QcS4IfR6UgurQvoNS2lNW6n5ZAo7Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the old memcg_stock world, non-leaf cgroups in cgroup v2 usually did
not get directly charged, since new processes can only live in leaf
cgroups. This meant that stocking was usually only for leaf cgroups.

In the new page_counter_stock world, stock belongs to each page_counter.
To prevent unused stock from accumulating in non-leaf cgroups, prevent
stock refills on cgroups once they have children, and schedule drains on
non-isolated CPUs that stock the parent. When the parent becomes a leaf
again, re-enable stock.

CPUs that are not drained because they are isolated or because there was
a race with a refill may keep a stale slot for the parent. This is OK,
since the slot is never consumed or refilled, and will eventually get
drained like any other stale stock through stock eviction or draining.

One behavioral change is that processes that do charge directly to
interior cgroups now do not stock. Reparented objcgs or swap-in
charges used to refill and leave stock in non-leaf cgroups, but we drop
this in favor of not stranding unusable charges in parent cgroups.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 5f05a268c7144..c2cc014e107bf 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2231,6 +2231,44 @@ static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
 		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
 }
 
+static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
+{
+	struct page_counter_stock_pcp __percpu *stock = memcg->memory.stock;
+	int cpu, curcpu;
+
+	if (!stock)
+		return;
+
+	WRITE_ONCE(memcg->memory.stock, NULL);
+	migrate_disable();
+	curcpu = smp_processor_id();
+	for_each_online_cpu(cpu)
+		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
+	migrate_enable();
+}
+
+/*
+ * Called when a child's memory css goes offline. @memcg is a leaf again once
+ * it has no live children, or once memory is disabled for them. Both are
+ * updated before the child's ->css_offline() runs.
+ */
+static void mem_cgroup_enable_stock(struct mem_cgroup *memcg)
+{
+	struct cgroup *cgrp = memcg->css.cgroup;
+
+	lockdep_assert_held(&cgroup_mutex);
+
+	if (memcg->memory.stock || mem_cgroup_is_root(memcg) ||
+	    css_is_dying(&memcg->css))
+		return;
+
+	if (cgrp->nr_descendants &&
+	    (cgrp->subtree_ss_mask & BIT(memory_cgrp_id)))
+		return;
+
+	WRITE_ONCE(memcg->memory.stock, &memory_stock);
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
@@ -4350,6 +4388,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 	 */
 	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_objcg, GFP_KERNEL);
 
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
+
 	return 0;
 free_objcg:
 	for_each_node(nid) {
@@ -4402,6 +4443,9 @@ static void mem_cgroup_css_offline(struct cgroup_subsys_state *css)
 	drain_all_stock(memcg);
 
 	mem_cgroup_private_id_kill(memcg);
+
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_enable_stock(parent_mem_cgroup(memcg));
 }
 
 static void mem_cgroup_css_released(struct cgroup_subsys_state *css)
-- 
2.53.1-Meta


