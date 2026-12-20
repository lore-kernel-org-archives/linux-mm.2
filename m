Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEA4C606A334
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBFjkKZk
Received: by kanga.kvack.org (Postfix)
	id BE4A36B05BA; Sun, 20 Dec 2026 14:37:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B93AA6B05BC; Sun, 20 Dec 2026 14:37:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5B876B05BD; Sun, 20 Dec 2026 14:37:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 628976B05BA
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:48 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8FB0A4123D
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:47 +0000 (UTC)
X-FDA: 85565371374.27.98E9B30
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	by imf25.hostedemail.com (Postfix) with ESMTP id BE210A000B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:45 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bBFjkKZk;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795465;
	b=31/rHGYriz85EfsGsYztOhIfUUMnwkLGElAgJ965UN/TDFPjWxdz4RpVixvhHjUmCYYOC1
	jrsEEA7ePzvGjM6b+3DJuAzPV6MYb5heIr2r+qHAXc1aUAHDQbB7nHypqhREkFVLlQWw9O
	wivO+5rXaFfrs2LpguU/K2YFSgDejXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
	b=BqE1+ss02VMSsG5arYD1oMwNcBrpN19215EpxhFbmBGzsS/ESCUGG36ZKXyATz4lkRzI8p
	9dmGh///CzInWhpfqTSsUgB6dObvyHhu2Tzvy1DPlmZ9+sIsGXNIYDY7WqUxRsuTlbp2Pw
	R7kF78J3JoKJ0e2XOWNtB6HcQZnijDU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bBFjkKZk;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-679b4ca950fso848835d50.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795465; x=1798400265; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
        b=bBFjkKZknR5iORay06/E9ujUEHl/M/dFumN2uNSpJ89bxxQWc7p5mIsXrbI5M8opM2
         d6RI80NZP/kID+BFGdkodVS618JbzzQaKrcFmXqmh7PdqDlzwzHUV03Mf5G9k5/QGZDe
         B1zs7c76Np4Kt/M+vDwngyIn7VYosUiR6llVZZIeItqrKYjRrYnrS1dFe89qv+Y0qfFb
         Hhamm7eTXtUkW03hAhAVb0mUyf0QSa0nT89JKbuQNE0CHSVCcfG5XnZDWaNeCoKBDRM+
         tk5uoSQpq1NnyZ7wqoVXl+woSfpLhO2TQxhzCJwh8OgjJ4FbSdkwaaMvPqflYCZFduCn
         MmoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795465; x=1798400265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
        b=oB081C32qiDzWXdPhx/1O3rF+kqxrh+eZmQEFGZ2X+nL4RWxf0qMucsSsoZZpRKonr
         2xt7octwdbqjHUIVuVgUdyUHDr4W6/UkL8QuSkejqsjPKkJbLtXiUMo3wEBgJP7Lr76J
         r7yg1BoCuzbMmo2iSbRXUJkg7slzaRMHEVuZlm1+ZXSMjQRNvuFAFveoR6Ic6K6inI+8
         uVKnOZ+yUrh2Bp1e5/qfNVPdFfwomf9R1ih4p3GdUbR/vwjurm8R3v4qaK58wUgw906C
         VXvK+A9947/J4ksA5lT1QNtCnJXLzHg3b8KDBb8zEwQzYWFry4B/LJljxh3wgcywCtaD
         nUvA==
X-Forwarded-Encrypted: i=1; AL+hErEmpRP7BK3jrAC2AcERgGsxy5kbfAc5QDA9H7/NunImDpQKtgC3OhRyuJEkrcMalNNUKdnDAYhguA==@kvack.org
X-Gm-Message-State: AB4q+uE21obGkTiskeEg+S7Qx8AxgNCNgs0nT/Z+Fz6ks2rFw+C4pTyx
	PlTM4k3aoGYX0u33/wdBKxGZ7z8DEQDarZEUvDB119NyL/OLe6JmGEo=
X-Gm-Gg: AZFdTZdWcfKLdyQTmamX4QtkaThGOfhezMrixsgI7mJ7Yq5f1NfYKiNhOqunYXUwUc0
	dqhInIfrdWhv3t/K8g22W0PuaIaO715qQTS+FK3I6909QHVkNkdTWokS1wHtax+oYt2r6FfrwU1
	/HgRCP93guw1bL1CHjwC75v5/0IjLyf838JhRNoTRPta7vq5hKHhI6pIGgZHfQ29GO91MsDRj5K
	ZMVbxntX8Kk0f5iKDhyQFFS+yRce8dqd6I1P3lSrpGbll0SpK0mDidTsylH7K1GrnPMemiFV/7M
	yBp5PE4E1yLSUp2lHH0I957NQ7rcUoU3DprwjhyJ/zltZODK4zcdRZDdY/bBFC9sMzcMwkHxgzU
	WQk7QirJbyDGkq35ez6WcIp1DksqJysqDgcF2LDeXFQXBOCVmHXpKdCCDbNWSQiWJ8kQbDMOWbW
	vYG/ZEAFAr8hM0/NjvfqV0/tpQ9hL2HJElo/BuvhjOmiwTInX3xIgudF2GNSIqz+euoFiEln0dJ
	ncgOq39KweBL1/5AWCKAalAMzVFTkWlzscRYHu2d1ExzDwodbz3Z9G8j6sttluV20ItNQVpKJse
	lCPmYFYEe6jUha30gi0nMnZmRJuC1hbmROdPxA7sCgJTaS+O8/1b+erXH+kOwU8Fs13mXPZRDv2
	XtgIjXQjtgcREC1wpvg==
X-Received: by 2002:a05:690e:1407:b0:67e:98f7:209 with SMTP id 956f58d0204a3-681d9edb726mr1421417d50.39.1797795464927;
        Sun, 20 Dec 2026 11:37:44 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:44 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v6 3/9] perf/core: add a kernel counter for physical address sampling
Date: Sun, 20 Dec 2026 11:37:27 -0800
Message-ID: <20261220193733.65292-4-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mc43bqywquibq1x43i7t8b54ty1j31zo
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BE210A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797795465-660159
X-HE-Meta: U2FsdGVkX1+ZJbinklvpdw/NVdVUOfv9YRtOhHaPweG+Kdqf0JcfKHFclfh36xHfzyLWzdRg6pbo/vD1RlC3mEAjP9HzXZqEj0hVxI3PtrFORKgcg6lIFTxBHAicZUz8zCOeFW8CMInJpCF3Bu/3e0nO/BVY8vIoEOZo7PyZgh995T29QAm9hR5DFJfcjvU37xQbFgmJxbQqr8pr9DuYntt/yMxfmd1TAltYQmdxb2R5pDsIwuA73TFRZ9JBEroTce3zZl+IgAmbNMsTIrrkYUGC4M+Fp3YpIZ6/wZAQCKpIsbzn/4LhZRaW+gXhOk2b2rs3pReDhmcdybyaIAQehVzArswJ74ZuVbm0ixsSerMFkOvGo2DCrs/C8vaFr6VB/fppea9Mpx1cUG7MnJ6Ho1EIZVqa8yRSowDfqYsSxibGPqske3mL86aD1hS71Z3uqYeCJ4IGHCwTWMPNYEDTYKH0cUAf/YNwdaisymT2xd9ZiSGtLhPza6h9RbM2Z25ATUM1qP78lamOcZNd8E2V+sUmrExT4H0JPplNZusA8VgbHNplTPQiZc+5QBYoevoL5s4rEGLuYUKnqzxuTMBpkNIiLle5OYnKhwc06Nnn1UYov/QZjstaBs9HoG2HuGyln3Esg8fqLTcxmwxLrPpOMXjVEUQMbjw1FISSM/NQDI9iCo9yJWF7FABejPqy/Czp+YJYWKFJu/i5QyHpdsbGlXb+uPe9MpBwn0rseVm0H4Y6r9knZiVKp0fkGnzV88ZDW1qYTyqU3bSXNCsJyIZntputvQGlE1LTF1slYSA5kuNkQOfUe/SPQQ94yEyDxZyew5TwygqMleiDDvYVIyjRD0M242K16a9ZoxfYr8HoR8K7+TIw6d8x3LTEDNhjDAUkmMqDJw0CcGEztwnwu2/XG5vLn3WQqViL3CcAhJyqjo0+6G+76WSeguTgXdmS/1taBcX9Ikn+4u7jkZW8jLw
 t24MCeV1
 m/Uo5fIXh6VZ0iVxrA9hnByBuxASbFKBwiFIodxHmQQy8RKJtYlL1HjIB4M3CEl9aDtwuObhZ6djikvefoI2CL+V5xD2lUw9hgku7QqwnPCSS+VbdCWmAAA4T4q71k6oF3PzFzXKhnj3a+/6gn9xGEgLxYwh02xA897g1azB5DPrK4tKXQsh79UULF9C3ulnwfk9TdDMJgWFXEQgPuwuE8NlTafASJMuyEL+7p/6eqZMKv28tWfmTQFmSUjhDZTgFlQrYp3qXAjhHMy5secN72OuBG0UluHAvl+KIOKgvBg0JffwPBPTnQqi2yzVQYjo+5fTesnVMyYrz2KAQpRuuCv42l4z+lSWcoQAReVFNbH088rQ5CwilCrvn61fWUHB2BZfn1JZiB2sSWlS8Spr86JbPblZF5AZ8KBCtDrhVKGtBdQPX0HGfQ/D+rpymDAt8lvhcSOlIQCbjixLB7x1AV0inDUo0e1aBmCUv/J0/35hp6rs2fy2ShkbJqFe7hI5Rtm00JNvaQfW1GGCYgtPVvhQYkgsHrTD5Yes3+tYak3OEzcEHOQ7oi/zMq5kWPBLsgxhfAKD49biYO1oZEmabiKC0J3VsxP36fuJ23kU0HSCDSxwmYSR0F5eEW9cgI2BMVwMuziX5sVlmwbtC44LKgzqChrqFPMrsBiAvhCu9TM4hFAFzhC1xLVACKsfXn3z6zerJgT/71CDyvJB6daEiL1ppFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace normally opens perf events with
perf_event_open(). That path checks permissions
and validates the event attributes.

A kernel consumer may instead receive numeric
attributes through sysfs and create events in
the kernel. It must not bypass those checks.

Add a per-CPU counter helper that:
- checks open, kernel and CPU profiling permissions
- rejects trace probes and unsupported PMUs
- accepts only a disabled PHYS_ADDR sampler
- allows type, config, period or frequency,
  precise_ip, wakeup_events of at least one,
  exclude_kernel/hv
- passes config1/config2 to the PMU as-is,
  without validating their PMU-specific values
- on the software PMU, accepts page faults only
- resolves hybrid extended types, consults PMU filters,
  and returns -ENOENT when the PMU filter rejects the CPU

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 include/linux/perf_event.h |   4 +
 kernel/events/core.c       | 171 ++++++++++++++++++++++++++++++++++---
 2 files changed, 164 insertions(+), 11 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..5be012358709 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1255,6 +1255,10 @@ perf_event_create_kernel_counter(struct perf_event_attr *attr,
 				 perf_overflow_handler_t callback,
 				 void *context);
 
+extern struct perf_event *
+perf_event_create_kernel_phys_counter(struct perf_event_attr *attr, int cpu,
+				perf_overflow_handler_t callback, void *context);
+
 extern void perf_pmu_migrate_context(struct pmu *pmu,
 				     int src_cpu, int dst_cpu);
 extern int perf_event_read_local(struct perf_event *event, u64 *value,
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 5170f67d8aa3..cc0b0fa35fcc 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11851,20 +11851,16 @@ static void perf_event_free_filter(struct perf_event *event)
 	ftrace_profile_free_filter(event);
 }
 
-/*
- * returns true if the event is a tracepoint, or a kprobe/upprobe created
- * with perf_event_open()
- */
-static inline bool perf_event_is_tracing(struct perf_event *event)
+static inline bool perf_pmu_is_tracing(struct pmu *pmu)
 {
-	if (event->pmu == &perf_tracepoint)
+	if (pmu == &perf_tracepoint)
 		return true;
 #ifdef CONFIG_KPROBE_EVENTS
-	if (event->pmu == &perf_kprobe)
+	if (pmu == &perf_kprobe)
 		return true;
 #endif
 #ifdef CONFIG_UPROBE_EVENTS
-	if (event->pmu == &perf_uprobe)
+	if (pmu == &perf_uprobe)
 		return true;
 #endif
 	return false;
@@ -11879,7 +11875,7 @@ static int __perf_event_set_bpf_prog(struct perf_event *event,
 	if (event->state <= PERF_EVENT_STATE_REVOKED)
 		return -ENODEV;
 
-	if (!perf_event_is_tracing(event))
+	if (!perf_pmu_is_tracing(event->pmu))
 		return perf_event_set_bpf_handler(event, prog, bpf_cookie);
 
 	is_kprobe = event->tp_event->flags & TRACE_EVENT_FL_KPROBE;
@@ -11945,7 +11941,7 @@ void perf_event_free_bpf_prog(struct perf_event *event)
 	if (!event->prog)
 		return;
 
-	if (!perf_event_is_tracing(event)) {
+	if (!perf_pmu_is_tracing(event->pmu)) {
 		perf_event_free_bpf_handler(event);
 		return;
 	}
@@ -12405,7 +12401,7 @@ static int perf_event_set_filter(struct perf_event *event, void __user *arg)
 		return PTR_ERR(filter_str);
 
 #ifdef CONFIG_EVENT_TRACING
-	if (perf_event_is_tracing(event)) {
+	if (perf_pmu_is_tracing(event->pmu)) {
 		ret = perf_allow_kernel();
 		if (!ret) {
 			struct perf_event_context *ctx = event->ctx;
@@ -14616,6 +14612,159 @@ perf_event_create_kernel_counter(struct perf_event_attr *attr, int cpu,
 }
 EXPORT_SYMBOL_GPL(perf_event_create_kernel_counter);
 
+static bool perf_phys_pmu_supported(struct pmu *pmu, u64 config)
+{
+	if (pmu == &perf_swevent &&
+		config != PERF_COUNT_SW_PAGE_FAULTS &&
+		config != PERF_COUNT_SW_PAGE_FAULTS_MIN &&
+		config != PERF_COUNT_SW_PAGE_FAULTS_MAJ)
+		return false;
+	if (pmu->type == PERF_TYPE_BREAKPOINT)
+		return false;
+	/*
+	 * perf_pmu_is_tracing() lives under CONFIG_EVENT_TRACING;
+	 * reject trace probes by type/name so the check also
+	 * holds without it.
+	 */
+	if (pmu->type == PERF_TYPE_TRACEPOINT ||
+	    (pmu->name && (!strcmp(pmu->name, "kprobe") ||
+			   !strcmp(pmu->name, "uprobe"))))
+		return false;
+	return pmu != &perf_cpu_clock && pmu != &perf_task_clock &&
+		!pmu->setup_aux &&
+		!(pmu->capabilities & (PERF_PMU_CAP_NO_INTERRUPT |
+				PERF_PMU_CAP_ITRACE));
+}
+
+/*
+ * Disabled PHYS_ADDR sampler only, wakeup_events >= 1 (zero
+ * can route precise samples to a nonexistent ring), and only
+ * exclude_kernel/hv among exclude flags.  config, config1
+ * and config2 are passed unchecked; reject other fields
+ * perf_event_alloc() would trust.
+ */
+static bool perf_phys_attr_valid(struct perf_event_attr *attr)
+{
+	static_assert(sizeof(*attr) == PERF_ATTR_SIZE_VER10,
+			"update whitelist for new perf_event_attr fields");
+	if (attr->size != sizeof(*attr) || !attr->disabled ||
+		attr->sample_type != PERF_SAMPLE_PHYS_ADDR ||
+		!attr->sample_period || !attr->wakeup_events ||
+		(!attr->freq && (attr->sample_period & (1ULL << 63))))
+		return false;
+	if (attr->freq &&
+		attr->sample_freq > sysctl_perf_event_sample_rate)
+		return false;
+
+	return !attr->read_format && !attr->inherit && !attr->pinned &&
+		!attr->exclusive && !attr->exclude_user &&
+		!attr->exclude_idle && !attr->mmap && !attr->comm &&
+		!attr->inherit_stat && !attr->enable_on_exec &&
+		!attr->task && !attr->watermark && !attr->mmap_data &&
+		!attr->sample_id_all && !attr->exclude_host &&
+		!attr->exclude_guest && !attr->exclude_callchain_kernel &&
+		!attr->exclude_callchain_user && !attr->mmap2 &&
+		!attr->comm_exec && !attr->use_clockid &&
+		!attr->context_switch && !attr->write_backward &&
+		!attr->namespaces && !attr->ksymbol && !attr->bpf_event &&
+		!attr->aux_output && !attr->cgroup && !attr->text_poke &&
+		!attr->build_id && !attr->inherit_thread &&
+		!attr->remove_on_exec && !attr->sigtrap &&
+		!attr->defer_callchain && !attr->defer_output &&
+		!attr->__reserved_1 && !attr->bp_type &&
+		!attr->branch_sample_type && !attr->sample_regs_user &&
+		!attr->sample_stack_user && !attr->clockid &&
+		!attr->sample_regs_intr && !attr->aux_watermark &&
+		!attr->sample_max_stack && !attr->aux_sample_size &&
+		!attr->aux_action && !attr->sig_data && !attr->config3 &&
+		!attr->config4 && !attr->sample_simd_regs_enabled &&
+		!attr->sample_simd_pred_reg_qwords &&
+		!attr->sample_simd_vec_reg_qwords && !attr->__reserved_2 &&
+		!attr->__reserved_4 && !attr->sample_simd_pred_reg_intr &&
+		!attr->sample_simd_pred_reg_user &&
+		!attr->sample_simd_vec_reg_intr &&
+		!attr->sample_simd_vec_reg_user;
+}
+
+/*
+ * Open a disabled per-CPU PHYS_ADDR sampler for userspace;
+ * trace/AUX and non-fault software events are rejected.
+ */
+struct perf_event *
+perf_event_create_kernel_phys_counter(struct perf_event_attr *attr, int cpu,
+				perf_overflow_handler_t callback,
+				void *context)
+{
+	struct perf_event *event;
+	struct pmu *pmu;
+	bool extended_type = false;
+	u32 type;
+	int err;
+
+	if (!attr || !callback || (unsigned int)cpu >= nr_cpu_ids ||
+		!perf_phys_attr_valid(attr))
+		return ERR_PTR(-EINVAL);
+
+	err = security_perf_event_open(PERF_SECURITY_OPEN);
+	if (!err)
+		err = perf_allow_kernel();
+	if (!err)
+		err = perf_allow_cpu();
+	if (err)
+		return ERR_PTR(err);
+
+	type = attr->type;
+	if (type == PERF_TYPE_HARDWARE || type == PERF_TYPE_HW_CACHE) {
+		type = attr->config >> PERF_PMU_TYPE_SHIFT;
+		if (!type)
+			type = PERF_TYPE_RAW;
+		else
+			extended_type = true;
+	}
+
+	guard(srcu)(&pmus_srcu);
+	scoped_guard (rcu)
+		pmu = idr_find(&pmu_idr, type);
+	if ((extended_type || type >= PERF_TYPE_MAX) && !pmu)
+		return ERR_PTR(-ENOENT);
+	if (pmu && !perf_phys_pmu_supported(pmu, attr->config))
+		return ERR_PTR(-EOPNOTSUPP);
+	/*
+	 * An explicitly selected PMU, by type or by the extended type
+	 * encoded in config for a hybrid PMU, must not be armed on a
+	 * CPU its filter rejects: perf would create the event but
+	 * never schedule it there.
+	 */
+	if (pmu && (attr->type == type || extended_type) &&
+		pmu->filter && pmu->filter(pmu, cpu))
+		return ERR_PTR(-ENOENT);
+
+	event = perf_event_create_kernel_counter(attr, cpu, NULL, callback,
+						context);
+	if (IS_ERR(event))
+		return event;
+
+	/*
+	 * Recheck the PMU perf actually attached, which can differ
+	 * from the resolved one after forwarding or fallback.
+	 */
+	if (!perf_phys_pmu_supported(event->pmu, event->attr.config)) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-EOPNOTSUPP);
+	}
+	if (extended_type && event->pmu != pmu) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-ENOENT);
+	}
+	if (event->pmu->filter && event->cpu >= 0 &&
+		event->pmu->filter(event->pmu, event->cpu)) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-ENOENT);
+	}
+
+	return event;
+}
+
 static void __perf_pmu_remove(struct perf_event_context *ctx, struct pmu *pmu,
 			      struct list_head *events)
 {

