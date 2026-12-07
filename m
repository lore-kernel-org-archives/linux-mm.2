Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A9B4606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzKcQdd7
Received: by kanga.kvack.org (Postfix)
	id 78EB86B05B2; Mon,  7 Dec 2026 12:58:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7668A6B05B3; Mon,  7 Dec 2026 12:58:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 654986B05B5; Mon,  7 Dec 2026 12:58:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3B1EA6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:58:39 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C5363160A3F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:58:38 +0000 (UTC)
X-FDA: 85517947116.20.7A57F6F
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1BC61160013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:58:36 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DzKcQdd7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of kanishkasolanki456s@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanishkasolanki456s@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796666317;
	b=g6OR4JwVSigQANvj7i/LV7Iluyrl7GC9Wmi5mCBk2i89TyL1hYFoN9Ltl2VeVzKZWJQsdv
	TceD12aMPu5DDtqw+1gSb8CI9K5QReQM/CjI2bcYYWEcENWOG4ZO6lkdCHuZxPV1vV78Kg
	duBYDlHLhAcYzT8ohj2qmrEKGaFoBJA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796666317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=8qJj7jK97NmGSfCyc2rnQ4uvrPxHySoskD/ZfGWSW+k=;
	b=8RX+XMinI138M7amAKbt5iw4Uw9EKK/cXs4gX0Nzj/LSrvfrZYqUSBI1wEjVrHG5NgtocA
	vwTqQSgmVJC4U9buz/vqsEJJmGwqtBvW9dUg7M+/9gYWYhenIzCdP7nJdMiSzo3OhXMIKv
	gUxQPk2j/2LXRQx2OkaVQ8lKMNaPzEA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DzKcQdd7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of kanishkasolanki456s@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanishkasolanki456s@gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so3966291eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666316; x=1797271116; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qJj7jK97NmGSfCyc2rnQ4uvrPxHySoskD/ZfGWSW+k=;
        b=DzKcQdd7bXimZP3z67CtNKsSyToOtn+L9UiNy4ieka63XvLSkZ6GQ+dWFI1OYgCwbM
         xwlqBpgkbspouw6J6KnK+rz7P/Wwmv+Ph+QtA9NASIhZZANBpU3xQrhwBTJ4agFiEnY/
         xBl4z12pmmVwvbNrASlzuAgdab9dRKYv7yIudvidmjy+zQC9OibTnJW6y1V6kWh0id1O
         V7Qc1iZNbRqfr/B91+WgWWVszfS9q3vxJQ5AGY3uNPbrCDZt0Ra+v5Qbrds4jqyGDIpI
         JRP8eJuT+7lE6rlfSc26YzUkbgWA4V9hF9sA7p7zHfnO9YQyMK1pZiqZiHDpwF5sKBuX
         OFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666316; x=1797271116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qJj7jK97NmGSfCyc2rnQ4uvrPxHySoskD/ZfGWSW+k=;
        b=P+y4erDwLHfsOEi1BCv3EfoFm0NQlGX16dGpD6kvUbVOhEscHV57i00KJNwCgnAaSg
         9akb97xAofxPBsq5a5pGnoV57cn+dSk3BS2ld2BTJbMHGK+VP9rspKw6x00UsF/8Xw+J
         cH63EetdyJHFUpCOoTZkjqswrhm4UJy65MaGtELv4C/1VufqTGoMp/MJdb3XBehWJlG0
         FoR9ZrVG8MJkBjuFPwA1WXOBvUaZqfLK3zU75e4brLrDHXqI7ujfE6BNFqUtkFG+N6UZ
         CZjj9eYMOFPwu+Go49+6RWdYI8tEiR4J1/QaCIHlIoeOyJctnXn6VzmB5YSLnlN9brDF
         0iDA==
X-Forwarded-Encrypted: i=1; AL+hErEwIoPPT3r1G5mUD3IF3dXeBz4E+6a+KFwE1bSUoJC/zDxFshZxTCPv98QEq6GFvxlh/1diwe6kdA==@kvack.org
X-Gm-Message-State: AB4q+uGGeq8s6sVOzoq6KT496JhWlQEO8uenaPXAEbgLNf6eGBVuisfK
	9PBv7mN2mkdLM5KXhW1pnLajIxZ0ScjrlORsmA9hXz+3FQMaRqM93U1N
X-Gm-Gg: AZFdTZc+HEZwJurz7He8r51PqN+DQu29YekjA9HTSV5qoqRdzCjFzhkiw1B+ETDPzuD
	Qd7kdQpgLXsNpK6QarzKX+daKYLHFFCFZFo0KWeU6D9/emHBdiNfMAG4tTze1SPMWUqCW4/646D
	mQnO9q/ZmC8O8foiNP+R7Qgxw8UDR89A/eAikeRPEIa5DmR7/tzC7Ag4RKDBlvuChiYuJFn71cc
	P+c+8gjEF74Av0OafbcutK4XmE0Mcm5aE9ky1KrKlwWK11Ad6vV/1QKvmY9G6ioHeL5zlYAnz7T
	WkWDfnI2wnzeE+ak38iwm8bnPIdQcdy1JMjMWKEfCi4fvZtJltVyYeiznjwKFXjsHa1a44vUczp
	6HdGpiZxISjoDS8dZSTGYex9Mkh8RTZm8S4Bv0M1CANAQz0Ivf/f6izQrKA1ru72I6bUViYC2S1
	zyYh0x4nHcdfqo97/ZcrvM5JKcEIBL4PX+lhO7qiGzJpGUbFBbqMQWGE+7jjFZ5bjm9IlS8IAKc
	mljre+Sa4bdJ9MKK9EwcdDhXWyFQaPtABc6YH9kdJth5S8btOqaPw6SQ7psN17F+1yNzh2aYnlr
	qiXUWe+x707hoxxNgP7xv76s2TjWnU8tYVMLoS5pbq5LPL2/+n7zD4t3nc4mlDfPHXnJkhAxmmq
	S4qtUZUAOZ5oxbU/eu+2kQweOLy08
X-Received: by 2002:a05:7301:606:b0:389:acac:40f1 with SMTP id 5a478bee46e88-389acac4276mr107547eec.29.1796666315670;
        Mon, 07 Dec 2026 09:58:35 -0800 (PST)
Received: from kanishka-Inspiron-15-3530.kiet.edu ([59.145.191.142])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm41238486eec.29.2026.12.07.09.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:58:35 -0800 (PST)
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Kanishka Solanki <kanishkasolanki456s@gmail.com>
Subject: [PATCH] mm/page_owner: use per-CPU buffer for saving stack traces
Date: Mon,  7 Dec 2026 23:28:06 +0530
Message-ID: <20261207175806.82385-1-kanishkasolanki456s@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: u5bsu7e6cxqed8q74boemp89ho8z3mdy
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1BC61160013
X-Rspamd-Server: rspam07
X-HE-Tag: 1796666316-330225
X-HE-Meta: U2FsdGVkX19s5ve5tdvmY4NcEsSABCFGOCPycAkGRffyRoeCz9LrcmHn6Mdl58ejB01jhoE09O3T03oaYWG2GxqatmS9ImtkCEPWAySLwuHLUvseaV3zibAQyb5K99If9s/tpf0a/pR9qRjl0J/s4V2z3usZsFSwvfSPDgq3pG7llIZcDz18XtS8TuEJrHEKjs88XkJqIxK26QkVlGI47DegM9EBb7MKFNau+Rr/EiAZ7wEEKZv8lmgi9In/rQ7pcgFsZj+NVxhvEzakasPsgChqNWk0yHd0buic6+98lvpbPL3Vv2dIb83IV8ixkS7exSFMJuN2hq97ZAJ+xWNCdZH99Ds8Gmlm7lIFpA/Klxd1Fwbk/308j2XEwVOyAOygyHkv2l5NFoSk9yEP9IvAhTqVifTauq8YWHQlhpJkvNGCRn7SnQVwhLfpE7dY8lIIeIEry3rUqufkvduR/ihpD4tzlHDxL6yM0jX8F8ayEHltAN7eSOsD8TgaI8ePQNU3woEoqc9o1DD8msMeLv0LH66QhSVK14p3O5/64RyZUm5RAJhiaaLOEo9vFtT5KVm7drADcrEVyrEHFZ9YAIU0kgGhVwBabpKApbkGAtx/pZtKy2PrECgPRgoAaqLCqjd29RIlksEubag/caTaUTwlCz/RCc7sRRYpg9lw0/JSfBE7Oi3KYiBQxbcH3XxT5Z0DDyyOIM4wyjw3Fucz5lJ8rsHwH1gJVdvzb7cxUWCvMt6wZ9jhwUvEFR2gLjW4XE6sV6FC1ydzsDrNgbecaJmgmTth08b/ulOuVxvkaOAOrPwQDLbF5YiNBiAnFacDRLUwj1Yjnx9LTYrzWIKNlCKtPjZZxcCfa9oUyfU9gkFp4GCobjM6scQBWs3FVzLY91kHuiFcrRO51HQB7bty6hHp1qMUwg8yVmOgRbG+qfCF4PcAkXZiYC5E3quTvj7XRGRs0ipV5S1wanyANXhcyCG
 d94jkl5/
 moA0VWe1++8FBXu85pscJQ7ldGfMJJ66zXmWP+ZAs2alEGIk7D7vJla+0oTPNTzDqiLj9qEfBsQs+6AbkA+CEzIT+sv+GS6nhyXhQ9De5JWNf3dKI+V6CDFSvE3JV6csXpuWtaF92rj33QPG6PAbXpraYx+oSxt3VVURgldzgDjrr6gmOwfNOtCwoQk5T4YQwV9LGUllEFl2LPs2iaK6FZnOjE8S0g8qIlO2yz0DKtt+chKuCUjrt9YKBqP/F5pk4qY1buhjLOF8vRBNa4YrxKxPRnUt73ytVUlRDtizxj1FurVLPtsubmM35FxDr7kMw5t7IzSsnm1zwjW8glkhE1mPr6YJuaLvANPtkMBTPrkeLzAzv2PqFnMnEdrDsvV5P14uewEctsshXLAXwUaOWueX1pcl95xG0iJBEXAUr7zK3e59+iZQhV0UF/ef8VJEJwgIZa0ht7NhChN+9GPgPXI909PrLV5hWl8gdYimH1O19Y2zTZaHHq8MKPiovT1i42pPtP845HTyNIqhDHhcdPTBf+Kc0J1riiAxSCVhnalsL6ng2P2EVzcvHgDqXwcwHSM6sqWMlKRi0bYZHY+mts8sq8jpnAw3n0NVHwknWXLHBRJlqlFpHasmWXS0mZx95Oy/5Brc8wtEP1UC0lNaw+2xdbkL7MRQgyTJREX2YcYT2OsK0hhlGtqy2VSStq1Gxeqnyb2XXhs+27LLOschQDGSFcQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, save_stack() allocates an entries[PAGE_OWNER_STACK_DEPTH]
array (128 bytes) on the kernel stack on every page allocation and
free when page_owner is enabled, increasing stack pressure in deep
allocation paths.

Allocate a per-CPU struct page_owner_stack buffer via alloc_percpu()
during init_page_owner() and synchronize access with an atomic in_use
flag. When page_owner_stack is not yet initialized or the current
CPU's buffer is already in use (such as when a task holding it was
preempted), fall back to a stack-allocated array via
save_stack_fallback() and adjust skipnr so captured stack frames
remain aligned.

Signed-off-by: Kanishka Solanki  <kanishkasolanki456s@gmail.com>
---
 mm/page_owner.c | 66 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 57 insertions(+), 9 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index 02bb304b53cf..64d9b396ebd6 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -12,13 +12,11 @@
 #include <linux/seq_file.h>
 #include <linux/memcontrol.h>
 #include <linux/sched/clock.h>
+#include <linux/atomic.h>
+#include <linux/percpu.h>
 
 #include "page_alloc.h"
 
-/*
- * TODO: teach PAGE_OWNER_STACK_DEPTH (__dump_page_owner and save_stack)
- * to use off stack temporal storage
- */
 #define PAGE_OWNER_STACK_DEPTH (16)
 
 struct page_owner {
@@ -79,6 +77,13 @@ static depot_stack_handle_t dummy_handle;
 static depot_stack_handle_t failure_handle;
 static depot_stack_handle_t early_handle;
 
+struct page_owner_stack {
+	atomic_t in_use;
+	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
+};
+
+static struct page_owner_stack __percpu *page_owner_stack;
+
 static void init_early_allocated_pages(void);
 
 static inline void set_current_in_page_owner(void)
@@ -142,6 +147,7 @@ static __init void init_page_owner(void)
 	if (!page_owner_enabled)
 		return;
 
+	page_owner_stack = alloc_percpu(struct page_owner_stack);
 	register_dummy_stack();
 	register_failure_stack();
 	register_early_stack();
@@ -170,20 +176,62 @@ static inline struct page_owner *get_page_owner(struct page_ext *page_ext)
 	return page_ext_data(page_ext, &page_owner_ops);
 }
 
-static noinline depot_stack_handle_t save_stack(gfp_t flags)
+static struct page_owner_stack *acquire_page_owner_stack(void)
+{
+	struct page_owner_stack *pos;
+
+	if (!page_owner_stack)
+		return NULL;
+
+	pos = raw_cpu_ptr(page_owner_stack);
+	if (atomic_cmpxchg(&pos->in_use, 0, 1) == 0)
+		return pos;
+
+	return NULL;
+}
+
+static void release_page_owner_stack(struct page_owner_stack *pos)
+{
+	atomic_set_release(&pos->in_use, 0);
+}
+
+static noinline depot_stack_handle_t save_stack_fallback(gfp_t flags)
 {
 	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
 	depot_stack_handle_t handle;
 	unsigned int nr_entries;
 
+	nr_entries = stack_trace_save(entries, ARRAY_SIZE(entries), 3);
+	handle = stack_depot_save(entries, nr_entries, flags);
+	if (!handle)
+		handle = failure_handle;
+
+	return handle;
+}
+
+static noinline depot_stack_handle_t save_stack(gfp_t flags)
+{
+	struct page_owner_stack *pos;
+	depot_stack_handle_t handle;
+	unsigned int nr_entries;
+
 	if (current->in_page_owner)
 		return dummy_handle;
 
 	set_current_in_page_owner();
-	nr_entries = stack_trace_save(entries, ARRAY_SIZE(entries), 2);
-	handle = stack_depot_save(entries, nr_entries, flags);
-	if (!handle)
-		handle = failure_handle;
+
+	pos = acquire_page_owner_stack();
+	if (pos) {
+		nr_entries = stack_trace_save(pos->entries,
+					      ARRAY_SIZE(pos->entries), 2);
+		handle = stack_depot_save(pos->entries, nr_entries, flags);
+		if (!handle)
+			handle = failure_handle;
+		release_page_owner_stack(pos);
+	} else {
+		handle = save_stack_fallback(flags);
+	}
+
 	unset_current_in_page_owner();
 
 	return handle;
-- 
2.43.0


