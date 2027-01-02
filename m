Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4246A606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 16:11:25 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 2480F6B00EF; Sat,  2 Jan 2027 11:11:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21E0E6B05B1; Sat,  2 Jan 2027 11:11:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15C1C6B05B2; Sat,  2 Jan 2027 11:11:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E59656B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:11:23 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 51FD71205FA
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 16:11:23 +0000 (UTC)
X-FDA: 85612025646.09.8F7B276
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	by imf30.hostedemail.com (Postfix) with ESMTP id 5D60980003
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 16:11:21 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.193 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798906281;
	b=J0m4CfF9kgw9nfAzPBzZMIF4Hkcyg3rKlNzYMN8EnuZ5NgSF10L310NbXyjCtcdL0zv0tw
	l3HJcfgnHsIxje0FYtIdUYghRp0J0obwfJba44iyWKW05UrOXJsVVz+pB9EfBaqwbGheO0
	sF0rjH94duB7CAvGJK9kLB65cv746zc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798906281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=3OdvPKsqdV46CDzy0sV31/pUAOhQcaqDzHxARtjKVvw=;
	b=GV69RXOkVUeKE3kteLps+pvb+pMCJT4JBomBb35VvLLftD3tm7JR3OEuxKQFeh2IyrM+i7
	dulPZ8uKO2IHQyvyIS+VeXsJmpsr6Cp+s4vIh486yC5Yqu2XLsZsuC7tZ+uBOo8DWRcKpr
	Zlm4U/wrwlZKQ+XzCZumGRmvu1G+xfI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.193 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 872D23EBEC;
	Sat,  2 Jan 2027 16:11:16 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Chris Li <chrisl@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	cgroups@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>,
	stable@vger.kernel.org
Subject: [PATCH] mm: memcontrol: don't scan anon when zswap and writeback are disabled
Date: Sat,  2 Jan 2027 17:10:50 +0100
Message-ID: <20270102161114.3929963-1-alex@ghiti.fr>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTEsdT6bHclvEAUSk2Bk8H+rdjyZ1ZYh5YnJ8Atfnlmu3CTRH6LzX0Ax9fUJoYcUTGiA4k8/HBZNNYE9TPWn4C5OEG/Y/hEesiSZpo1Xo9AB7wmes1arPRzeDEtADaWYWfe3gA4I4jF/n00jM5sqzFyZLj2fbKZjKSWf7HqykrqS89ymTK6NxqlLxxhM/AbC0g/822U2YwafzPU9FwjuVZNZW5bA6pizom1TV8IQFWYdLqIAc5/Ftfofl0+Ph32/Y9j2HeCX9EDlH24mf4DsW9rfcf28sBpLFTdlqd9KJyfgW0zTaG383WC+OURyfibzOG0aQeMU2PXSJJgkr7oLU1a2UqNPXEQdsDBwd+lVeYgX1PLWk7atBdjwQAP9BbUJ8Z8cMWKi8TMVprGTirh+6XA18dPPq6ti1xH4WnECzI3xHXyeu1BXORhERatf76t2OJCRzeL84pgTxGOsZs7KXaigGMP4P4Ym7pOzdxw10ItdknG1zwIM4BZfkjngzzkgp7ZKF7wo/6QyjYzzQXkTUrH8tIvmfk11UpAI5bVxpOq0FUoThuNPpf1lWsMlB2Ca+0olYTGDzHtMl8mdSCfd7Oz1mbuODk87bP0zH+O6r3xdTS5CrCxINdi43Bz3uJ9U4HW2HeRaQyzFOdORBEOpQI+fXjdQLzqkYTxS3+2HZIw5Og
X-GND-State: clean
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5D60980003
X-Rspam-User:
X-Stat-Signature: 5rswr38cir5njx3hfoqzq8knwqbegw3x
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798906281-363176
X-HE-Meta: U2FsdGVkX1/2eqfYWMGhXp30nXbgqV4ZJYDJb7n7O0njFspgVgKnEnCBn4DnoQwGLMYeslRCdKbp4O2TJs+qcKTX4LvfNmBpJRpdrFW8kRDLk2Qe1VpGXUWhl/jmKIZuTlBQd1hqJtWdewfGShAUYvr6wrx3suPaEpkzAcgTJ/yHu7YmJaC0nGaGZvOFTlLYXT3Jh4iG56L9tYe2LjqHSo5n7+h6P/+yb3ItNrSD+tW117pc+HSE5hdVu1dBwibjWCHX+qtrzy2fnfWDlCj9Ll4IECs99IU4me9f+1uJY9TsyRSDpsDr9s5feWHayhtaRVYD+mqtne5K3V9jSXF0TQcOYpWsyorXXpAsbBfMJui/Zc+Nx1O9KlpQSON21/LmqrjtZ+spSsz02shM4Fg1OWDuQyY1QEYXNivwglp8R6gWCSNAO7LkkRZxGk+ANDZIrrQjG5tCsaj7jYQ3rbkelKMjujgHuChwaOgNrX3ZKegK3JBgAIsOOtUMn9OehsaT/N1tjPHG+W8LcUoxge6A4ltbYYbMO+tfp7nBDbHisxSSr9hRun5kaf0gH29/qfPWRoMEQUbRDSEVfEsP4IPSUAXulmnSRMEVW92R6e4/xrck0mZhfWXxi2na21EzTgcFoBs7XaIU8iwAMAjl9glWG6SNBnmrSbbigx+4qK+WUx3ZhRGJvfwDp34Sb+xLXJxJSFP8sa+aP/3/rIPfiBXTjX9mPDsalim9D8f3z/KlWzJVihns4afprZoOW6rzFkvlEPysFZpdXX/m5jF48dDAzuGEdgmpiRDIcRm/9uECVquV1bN8xd8W7qNZ4PfFnlozVkcub3CqHM3WFsihXTiqE4Z5meYVpj0Tz2uhIxuTBO06vraJP7MshWgh4c79ggHmmpPXGLa+OLFIs3EFOHyzHrCowukydZ37JgXJEGA6mICLll/qq8uV2pdgHailZeLeihIfMgQE1nJJOaDx7VH
 1Qo1MmRe
 hdIEFbJxzLBf5q0WkobAfcEUz1AjbzlLW2tC74Z9F1tP27CfOIS5xAis3jNEvQ9o7PJuAMatF9L6zmSE4RDndB5g63C4h5lgb4eXqLHfKxGWHnYVNqyVNbPR3A7vL9Gq6em8/hXJkSmHdOjBLUTXFdpwnANU1KVm+6kTDpXyNBKR8nqNQu3O1x1I+FnGN3ayu+HbONXMoJXs4j9DAAkmorv2z/kEbKoa3Sb+sRLa/Oe81n+Sg8s00GfjwJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With memory.zswap.writeback disabled, a folio that zswap fails to store is
not written to the swap device: swap_writeout() marks it dirty and returns
AOP_WRITEPAGE_ACTIVATE, so reclaim puts it back on the active list, still
in the swap cache.

If memory.zswap.max is also 0, in the cgroup or an ancestor, zswap_store()
always fails and no anon or shmem folio of the cgroup can leave memory.
But reclaim does not know that and keeps trying to reclaim anon folios,
which fail to be swapped out and come back on the LRU active and dirty.
We observed this never-ending reclaim loop in production, where the
workload was never OOM-killed and the whole host stalled.

Treat such a cgroup as having no swap space, as if memory.swap.max were 0.

This has two side effects:

- Zero-filled folios are not reclaimed anymore.

- Clean folios already in the swap cache cannot be reclaimed, the same
  behaviour as with memory.swap.max=0.

Fixes: 501a06fe8e4c ("zswap: memcontrol: implement zswap writeback disabling")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 Documentation/admin-guide/cgroup-v2.rst |  3 +++
 include/linux/memcontrol.h              |  6 ++++++
 mm/memcontrol.c                         | 18 +++++++++++++++++-
 3 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 99f19dd26f1d..cb912f884e3e 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1952,6 +1952,9 @@ The following nested keys are defined.
 
 	Note that this is subtly different from setting memory.swap.max to
 	0, as it still allows for pages to be written to the zswap pool.
+	If memory.zswap.max is also 0 (in this cgroup or an ancestor),
+	pages cannot be swapped out at all and reclaim treats the cgroup
+	as if memory.swap.max were 0.
 	This setting has no effect if zswap is disabled, and swapping
 	is allowed unless memory.swap.max is set to 0.
 
diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 886ca2fe6210..d5108e9fbac6 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1972,6 +1972,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool memcg_zswap_enabled(const struct mem_cgroup *memcg);
 
 static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
 {
@@ -1997,6 +1998,11 @@ static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	return true;
 }
 
+static inline bool memcg_zswap_enabled(const struct mem_cgroup *memcg)
+{
+	return false;
+}
+
 static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
 {
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c561..ba8e21072e2c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6132,8 +6132,12 @@ long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg)
 {
 	long nr_swap_pages = get_nr_swap_pages();
 
-	if (!mem_cgroup_disabled() && !do_memsw_account())
+	if (!mem_cgroup_disabled() && !do_memsw_account()) {
+		if (!memcg_zswap_writeback_enabled(memcg) &&
+		    !memcg_zswap_enabled(memcg))
+			return 0;
 		nr_swap_pages = min(nr_swap_pages, page_counter_margin(&memcg->swap));
+	}
 
 	return nr_swap_pages;
 }
@@ -6442,6 +6446,18 @@ bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	return true;
 }
 
+bool memcg_zswap_enabled(const struct mem_cgroup *memcg)
+{
+	if (!zswap_is_enabled())
+		return false;
+
+	for (; memcg && !mem_cgroup_is_root(memcg); memcg = parent_mem_cgroup(memcg))
+		if (!READ_ONCE(memcg->zswap_max))
+			return false;
+
+	return true;
+}
+
 static u64 zswap_current_read(struct cgroup_subsys_state *css,
 			      struct cftype *cft)
 {
-- 
2.53.1-Meta


