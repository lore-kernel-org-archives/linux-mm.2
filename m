Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BEFA606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKgrF+Mt
Received: by kanga.kvack.org (Postfix)
	id CF2A26B05BC; Mon,  7 Dec 2026 09:19:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA3416B05BD; Mon,  7 Dec 2026 09:19:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB91D6B05BE; Mon,  7 Dec 2026 09:19:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AD8716B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:19:56 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 081A4A077C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:56 +0000 (UTC)
X-FDA: 85517395992.30.971D8BC
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3C0A51C000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:54 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vKgrF+Mt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.172 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796653194;
	b=41SXFSxuwBE7wOfSRVznFB2N3d0WcByWJf3AQf4UJiCILlSz1XBBc25IHGyKTzZdY1ZVsg
	POw0rdUYqR5loT4JmYfnXH/pvyzwXSSebYayM0ZKR8KO5yESDBAe1g25N3QZ1exQkAydPu
	wd1jUyCRvMLUzhAoi4Pu/g00BhysQ4I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796653194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
	b=oAu96A42aFzu3bFNdoRaww/NQOEi0n+GshxcjoRxUsEXktlNGJIIpTt61IiSARqwy2EBM+
	8sOkX0Kiznr7RjA7KYOA0ZftLiSo0XP35Jhd70/kw4o2iz3JnZyVfkgaiGHhSSuta5/+de
	0IGiC/dSGGAuuIrrYv6FmldGKNUnuN8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vKgrF+Mt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.172 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4f14642adb4so2051964b6e.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653193; x=1797257993; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
        b=vKgrF+MtnHosqJFJcEy5w6lZ9NEGULL4vvTuTpC683zP/AIS9fAnXnC3ko82YjdoJT
         4yD51e9kNQ0zKkAYWpdnBqJWLbm32UOkwwUeJMaxO0TKqZAOY44O9e5fJ+x4NAyXrmUO
         ZWajQ3vVFglVVL+FwQNXo/7iaA9nGNJuL/4VJ8pgM3+Hjk2uGNuzxYrOd0MDPi9bIYoe
         OqDw/9KhHemWCVuRN9cIsBmui2OygDNKbS1vBvjY/ZyLTIaGYIbvYH1vDnCqU1EDqSHc
         3Z+wihirdqwb/kQkAIjRoF4vdJc5b9co2tU+2sbwiRwGcFUH32c5mUGd7AXDVy98v6G1
         CnjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653193; x=1797257993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
        b=S2KIMMk5ooxziWz28I6Yvk3U19S6v2GFjiqwiDW0iX5ZdZvSlVKkNJS7J0M6sxQrYi
         kQ+fSRFGoDV943iIeZ34hV3AIiRZzDGYp2xpblTFMEZ4yaZPWXC4k6x+kiLPRzx6sd1i
         fzgP9shMbyhQwToZO0K7HEQXM2yxBTygrsNt77k6ctSKVs3RRDUjqT6ctpx115Hw4sab
         aBF4ga3p1rtOwNeFcBNF/mjMsT/OP52taoRtKZmuNOnjZF+eMkQYTHrRP0tmanmzosGR
         hZBJAlrzEabt6M1JbU7TXUPmoZtaaU+QN4N21Hu0/HuQaJ70FLZMKwyv0ncU8Z3r83xy
         YogQ==
X-Forwarded-Encrypted: i=1; AL+hErGxkJTI+5whXnFCI3l/SEJ0NWJJ43YkfabgA5BdE/+py7fi1J7dEFVZfO9heoK8HgqK6Yjllv08kw==@kvack.org
X-Gm-Message-State: AB4q+uGvxw9AS78Mm5vX/Efp/hNrdaSxeJfm8z6idPzkMTm+SurVdu3X
	amE3ri3Ct4T4CPCf42E+D8/rlyyYy3Ol65eefG1RD0M125lRmCm1UpGN
X-Gm-Gg: AZFdTZcnqXxcDxmtjHVc//aPR1FLVNVZTcW+PGeFvXugqUVv+w9JqI+Mz2oaXH6M2YQ
	+ahQIC2cBvV87n+pouLHlMAW8m5fB/oCrI28kNuffopWkEIo4+fp4xG2bg0o2V7lQGfp2CcTQMv
	RD4gM76LsXxN99Yczv0eI1RApnZ87UCovBSoeHRiYnvsNhHC+nemULkwmDmuWBJLFGSY9SOQIHf
	FatJMPrtBwXXdIJ8XTERAyScFmPs4pPAglBRGuZNrfuDpQmRn/xBLICbdMoye6JX0UwH97pfZVi
	rIZuo5dnhA9UVRQhCETsZp1aN1rF3v8ocGw458/vuHEsMCgQSX9xK0j29Kj3J7CAKJJVH8pZbn6
	o33nqHn7LewGHdl3pF54BlhB8Hf9WiE7eLg4nFinfc3Wge0psb2OShblehRAUEdQ+HtbX+dQA2P
	Ww3lwkIzBmWETzQ8LdL5j97wVmSpQCD4gF3jImBNGwCu/ioTJrA+OPMpjxnhJWN45KGuBxu11zn
	aJ0bzqKaR/Vx1ItGlUDihmYgYZZ+Nm3ul8Sm4T6p2+uahyKlHLuao7EJAo7AzeizxcGqdYmEezR
	YdkCpw6LkEtN83+qgxqeCPwKHuTT+cBjn1Tmuo5CcpL3qJ2ghkpXpx3zb5t2
X-Received: by 2002:a05:6808:50a7:b0:4dd:18c7:544d with SMTP id 5614622812f47-57f207123bemr10263680b6e.31.1796653193228;
        Mon, 07 Dec 2026 06:19:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f4316d6sm7886083b6e.2.2026.12.07.06.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:52 -0800 (PST)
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
Subject: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to leaf cgroups on v2
Date: Mon,  7 Dec 2026 06:19:40 -0800
Message-ID: <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pz8px1s6aquzybbx3b71jzc7shz5xq9w
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3C0A51C000F
X-HE-Tag: 1796653194-621574
X-HE-Meta: U2FsdGVkX18GDUYGCz++RleqUdcy3xJzs6GxX2IidG1QFTZzVpL2urRXeRQqXFQ+iUd2qfpliHOf5SqU7JAKvCTp0776JtUFTHawSVgyerP0UhmxPr+FXG+U2F609hHxl5QgEUhYZ1mWSVfCMXwL0eGR/N5lOgJfuaT2mCK1nkYZLUTXNPomwSXKYsB3wtTB2IlOGJ0jYoj5+UxLX5GNip8OcQiTkfOkXWUWrB6k4+xLMs3gLDPhl7yC6fzapBTP46Pmm1dm9LwuwYOiMrckq2hgLPNotkXT4100hQVFK2fT1S2kediP1cXYAzPxaoohWdM2O4oyNuTQ8fRj0UAgIXhfWlrSQXR7R+wvu+DcxHMyecaG955YwTdydXHHFJZXaLP2gKLB7uPyGUA6l6Ek+trAUuG72e8gGDHjsBwENjryh38m+JeiXxCUf6nUJBdsfdBFqwjJeBFGS9XBvbSwijIeGVak2EDLwe7YjJQsfkSj5GhkuRaKhkjYDYaMnxvp+P50PcpHe8Kd9tC8TOJR9dhqHgXgR3902WXXlY948AC294i/dfGGosof9k0cj6uf7H1ZgMeP7W8Q1IHyjTsCpGVdc+4eWDieLapUfTXAm5c4snb2bKbC/2SLOlvGWGKDGaXm4sfpqTtNV/XjFwJ/cLkx+g0/lgQcYCTyUduAe8DTvxTX70p4ilwJsbVy4JsrbfoFVVIneKfy7osDvcnpq4TXmfKKx1F7UIR/wQnMHPy+bXLwgddRUIzxqaT6ibuiLAToeQiPPQoRewqtOwyyI8HYD1aUhlnCKiU9I49nMyr6/p612tBvQ3oKEVWzYu6GzrKqjRJ2jEamZ4JeVDnpT9LZ3LBb08JeptNOGMeVA+7AdTNm4BGImYTnTwYy8EYncvu+GCOPYn/oxVyGUdXP79Ga8ZQmnsZ0HZkdxj7TgOoEKwKiEw85lbJe9KV5EBqYZFNtTEqJ1kUAYJMDWPJ
 MohRlOo7
 rD2pShpOt+iik1lVeNl69YSefoMQ4PKk7vJveGr21I50tP8x1NrWXYhh9Qr8B+Lg2SiayDj2HpaLoeTfk/qku2IUn7WEjzl92TCysL+PxYGZM+T3foP2Z8sqkqw8hdT7nSEajTWIWdOBarzzOkCCHpKnWaUucvo3XkkCNkcb65q0xukIwv+VrI+3sBzkjWe1+g5HumKDxXf1G0QxtNnjOav1bu2WOwDNsBKQR4FehBFhYByI+cArJFEhhgQ2YUVcyoABJLuyxlVPbh6tXfLk5377Z4GG7iExDi+Ha4vwfMjOCIA1KZQMNnLn0YKAFksZBDLWSicRbTquvNL0pfdxXbRMIdmGOS4zB9/5gbr+PYZyZg/dJTTKGRsGZd7oU8dQ30s//rjLACiJNu1tHCM3tiTQ9s8Dxt6E45cwV2Ni1CCRMWinIu34HYkfLm67adPLRcm+OymAom0Fe1C3orZMxnpXPsUUj6vkOH+Fh9kVrxIYPoO1EnbsRfNm4/TUacLZWsTw9hzbcFOS+Wb3PpU6OZXO3qa2wPHe6AGcizbSlcKn7LLEPazXR1pLHsyN+LKZo2qI9PgJ9An7znBIWjxmW1Awo1IuzJbJaJP8qzwXaOWoOr4fowUHemdgksdykMeL5sUF5InkyYETk0JAuqZlQPW/U6gBgmy2utT4HsdUG/riCgoGJVz/v1sNojSb9iwiG0zW6kBX4VX0wChKWCjwiXOScMABy3TwmVzvC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the old memcg_stock world, non-leaf cgroups in cgroup v2 usually did
not get directly charged, since new processes can only live in leaf
cgroups. This meant that stocking was usuaully only for leaf cgroups.

In the new page_counter_stock world, stock belongs to each page_counter.
To prevent unused stock from accumulating in non-leaf cgroups, prevent
stock refills on cgroups once they have children, and schedule drains on
non-isolated CPUs that stock the parent.

CPUs that are not drained because they are isolated or because there was
a race with a refill may keep a stale slot for the parent. This is OK,
since the slot is never consumed or refilled, and will eventually get
drained like any other stale stock through stock eviction or draining.

One behavioral change is that processes that do charge directly to
interior cgroups now do not stock. Reparented objcgs or swap-in
charges used to refill and leave stock in non-leaf cgroups, but we drop
this in favor of not stranding unusable charges in parent cgroups.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a9f32e31369d5..ac7f67b535446 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2229,6 +2229,22 @@ static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
 		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
 }
 
+static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
+{
+	struct page_counter_stock_pcp __percpu *stock;
+	int cpu, curcpu;
+
+	stock = xchg(&memcg->memory.stock, NULL);
+	if (!stock)
+		return;
+
+	migrate_disable();
+	curcpu = smp_processor_id();
+	for_each_online_cpu(cpu)
+		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
+	migrate_enable();
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
@@ -4341,6 +4357,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 	 */
 	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_objcg, GFP_KERNEL);
 
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
+
 	return 0;
 free_objcg:
 	for_each_node(nid) {
@@ -4393,6 +4412,20 @@ static void mem_cgroup_css_offline(struct cgroup_subsys_state *css)
 	drain_all_stock(memcg);
 
 	mem_cgroup_private_id_kill(memcg);
+
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
+		struct mem_cgroup *parent = parent_mem_cgroup(memcg);
+
+		/*
+		 * The parent's online_cnt counts itself and its children.
+		 * Once the current css is offlined, a parent with an online_cnt
+		 * of 2 will become a leaf again.
+		 */
+		if (parent && !css_is_dying(&parent->css) &&
+		    atomic_read(&parent->css.online_cnt) == 2 &&
+		    !mem_cgroup_is_root(parent))
+			WRITE_ONCE(parent->memory.stock, &memory_stock);
+	}
 }
 
 static void mem_cgroup_css_released(struct cgroup_subsys_state *css)
-- 
2.53.1-Meta


