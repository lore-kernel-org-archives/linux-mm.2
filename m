Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 016FA606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:59:51 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 96ADE6B05B2; Wed, 30 Dec 2026 04:59:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F56F6B05B3; Wed, 30 Dec 2026 04:59:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BB2A6B05B4; Wed, 30 Dec 2026 04:59:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4DC866B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:59:43 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D9056A0B0C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:59:42 +0000 (UTC)
X-FDA: 85600202604.27.0F26977
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf14.hostedemail.com (Postfix) with ESMTP id D930D100007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:59:40 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf14.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798624781;
	b=tjv+JYL6nB3pCDuvxDECLfunBp4nDOAS/b4Z7CfMJeFOpzIfMb1fW258l9z5oHcWKhpSaI
	+8fegtLcySJiXkVLcdFxosejsnAvic0YM9OzWX05Chr6tQQNBijyUIDVB5uHB14HpimaiJ
	2mjv75Pchgo7+i24MNCIJWgpaW2siCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798624781;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9YIkhJCqzOqUCthf/G0Jd+SncYQ1TlZZ1LqrafrtctM=;
	b=h6e5zLmRhTy+KxGSMcLqxpuMowzMPoOEz+rOXL4B4nz17B/hZ4f8z/Xgi6JEq7XQauYi5O
	YQIvjbeMeBzA5Nrwfcj494wPDqrXPr338fN0YBMmUB5EH7FaFeANrIsp3az3OMPi3ZpnGF
	FwaxrVCF6s/107EsEu+PrNyuzhpVMOg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf14.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso43446535e9.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:59:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624779; x=1799229579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9YIkhJCqzOqUCthf/G0Jd+SncYQ1TlZZ1LqrafrtctM=;
        b=JriNpIVviTw+wdZ6krgdhG+H3+jnu7fZ724Cdjq0iqa/ZU+TlRYPTC461FVQ33SwbG
         CnKiTTQZO3t7kgK0K+SvJFa9NcLrNOCiduveV7W01nhB3DlCQAQZxQ67B034WjNO/nJt
         VvXmVK8VaAe5UbOpWgvViYlxMyHmxZtcuPv31E/1KYhlGX4/3TwIbeIHzEEUAyUFMsDw
         mghK9REzbuF/z1jQNO6F2VPczLpxC1NSfL4f2QooJKF9v+gqra+O4ZWCdm5kjGSLO0x/
         dys9ypuhs7rLDbaf7P1Y3vEe07tblabiF0wcTQmb3WDb3Y3y2fy/7bWd/K72KMIRnlnY
         m7LA==
X-Gm-Message-State: AB4q+uHlSsdqtyyT7YSA/5pXvs1GxKwiurVJjNy+P+KryUszZeTMWuAw
	S+5a6CAr5Ij2rsSSoxVIkte9ynu3tyYOiIVyTyC2bQEAzKgZG0K7M1sdmwrWdg==
X-Gm-Gg: AZFdTZfvjbWQgw4oMp1c09EHZgWLPjFoJ4JNHTlJ4AQGHBA1zhz71iWJGi384pb+8We
	01Jyr/RvgFjKM7ygezq38HeaNgqXXz8XdqDBfDI0whdt2ZBrTbtlIMI3iqce+z7+Y3TRS6nrJt0
	JkHLCPAQsI/26RbSuRiLTKPqicnrYkOaEs1jdPkhgGlT60+5WMQaAjIIy3R5Bs5l3jGue8m+bci
	K4xVSTpaYI+EXwLeWEfceyk7kOWHI2ozKCB8BxCi9q1KR1L+1c7nc7z+BmEUWkoukUSVX645+mJ
	eZKLwvqNUvGaWqAhkctx20Kx6FGQw9Pfvq/nnEvgnDNlfmylyymwszcDn4knXuouOmB4tWMaR5K
	H3fLWLzMYEfh4o2oWxr/jfqRYJhTPs7xYzP9XxUmNnTHrDmnxVfYjum21bA29MyoE5K9AQmciUd
	HiceWMLc/Fq2S9raEbSeVE+fINHAU/xL0PKfyoSpDzbNNDwhpSu8PLeCgscMBjK1oSdLapijBon
	hwJwWh1tlSm018Qqd3NC9hGMtsCf6tG+Bq85yVNFgR6it6cfGvKWO4TSLKoHYZpMScG8zl6hLzh
	UiJkTmAyApqiB9PK1VOqsdf9uxEe3uVxrb7vVwWFuUvbVuALtvrbhh2E7GqLsZut
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr417947115e9.26.1798624779514;
        Wed, 30 Dec 2026 01:59:39 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:39 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: <linux-mm@kvack.org>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 3/3] memcg: do not skip draining completely on contention
Date: Wed, 30 Dec 2026 10:59:27 +0100
Message-ID: <20261230095927.237372-3-mhocko@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: wmdf586arufmo7117f71tkxy3d6ze1g8
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D930D100007
X-Rspam: Yes
X-HE-Tag: 1798624780-470786
X-HE-Meta: U2FsdGVkX18pkFyyPt2pAMGC5y8Q6yFz9ozj66LUlvXhI7WwuJrLTlTHu0bbYOYnQF/GzB4QxNPS4WerCwPHnI+EK8eOsuxddj5E5ckV2/C8nq42xp0L2PiUMKEcP4dTvIFm93gO/wX+5gMmjuJzw3bT9WapRoeKfhF/kQbwdjyx8enHBEz8omTWnhvUg4O9q2YsGEF8rOrQ+KuzRDVxHzVkFlhA4njsWhdKE9TME3v+KpGwklCzs21pyFXGYPG1hhiF4i2II7pH/6dqOfeLxkj0llFjLwGDPj0iu8M9S7Wc9j56tT8O0K9TNoxKZJ3uzVUO7teIvJHmITTGj6KMV7I6LB+vl/c2RsMSlSMjSwjPv8kXhxcm4U6vDw+8Qh90gDVTE2sr5o3vWQE91nGT37kFquFiPIOSN/e0FlDJcpcSZsInvO+uGP7ZTxFy38gFxsqcNI68STg64J2Vau0YWA260CR9L+yf24LzS8xBu5Fubjgq+2JkW5qpb/QBUceSYZuceWGQFertVgqkC7HF+QOYP2lIj4Ctiq+62tCavkhEEKnKECLpWx6+CvOG9GRnTlD6W0R/sfffNeeHR6CY8ntgTpLGGd8UVDJzS0RPwGhHRdRbNx4mhN20gdcQC7fkP1mh6xrntwLQRC1Ghnp9HNAeP8av2L0wZ0ZZgdm5NdOk8DaoNIn1FJ8apgobJIfmtV76MIOCwqb73h0el8zz/ORfRYX2w/0IDV3JkVwvXiMEWbKPeSQH1N5qJ8W+FGEbZ53kazwJnNjkLX971fJ0zhJz0JwJlz9MA4OvnF01qezgySKEBwNDZGAPWrMWTr+TX0qcA1smmOUvnMTtPSxKyhX7szAu62Im3sHhxtC18tCWpaTuF2d5oF0ieF47S03yxkyOkrd8hHQ9AXK7kVL7k0qF6ScLNArgHWkKhpBW5ridUkgbrnDwRMelp3m57gQMXua+1QT0JQ9dOz5cbzj
 psibvD04
 MhW6BO0XfCeUDWGpZu2oYxfeERPY2H3ymoIpobpoqyTqwDiIyYR7OLJEyquwM98TaPpoVpiGPncAP+HPPwA09g1dPcMY88aa/PRDBa9xHvnqw8CLh5fPro6B+MO2Nx6s/BpTYXT7TjwoabpU8EFRYa/afywycWjWb2d6c5YyGJPUU9vY+PO9CYHg0pOkxoFsSsiBAuVcLXcSVte6E4B5O8Z4lL5TJoCLwKphxDG7PhO5Rs3l21HBRajFMAKb7a2kaHTGXPl2qoI8u53+yTOh+pn+xEFasNXYtBYzSxG9CdtMBL/EynFTVsTxqtnQ4tZOAdfMMJYkWq4GJkYmKY/6a2Kv4uTjrbf7s4aPoXn50vcuYiXw+RYKb6b3k+zhviX8aabpKNTB5H1EJowHsz2OSiaPd8oKr2f/EsU82ollS0NbjoN6CzU/1OjlSZaWhypinBmT2hBOgOawFyVr5imcjuknlLDoEE1zavzKvQ+DgrMkR5o9mNIWHLCPXY0ZSXMbZ0QBrfnPcSQIJm2PL/wqiI/8wmh+toGLPcSjK3YTCXfYjVJ1HvKbDxxRbfVLIzyYieaNLck1fBjH92NJb5OLgqTA2TKhxnoOCihSP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

since 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining
code") drain_all_stock bails out if there is other caller trying to do
the same. try_charge_memcg and other callers will not try to drain more
than once. If the initial run bailed early while contending caller
ran under an unrelated hierarchy we end up reclaiming or even OOMing
while there are pcp cached charges still lingering.

Fix this by returing early returin from drain_all_stock so that callers
can decide to retry later on.

Reported-by: Andrew Morton <akpm@linux-foundation.org>
Fixes: 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol-v1.c |  3 +--
 mm/memcontrol-v1.h |  2 +-
 mm/memcontrol.c    | 16 ++++++++--------
 3 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..332b3ea6c99f 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1457,8 +1457,7 @@ static int mem_cgroup_resize_max(struct mem_cgroup *memcg,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
diff --git a/mm/memcontrol-v1.h b/mm/memcontrol-v1.h
index 820139657184..98ad73ed298e 100644
--- a/mm/memcontrol-v1.h
+++ b/mm/memcontrol-v1.h
@@ -18,7 +18,7 @@
 	     iter != NULL;				\
 	     iter = mem_cgroup_iter(root, iter, NULL))
 
-void drain_all_stock(struct mem_cgroup *root_memcg);
+bool drain_all_stock(struct mem_cgroup *root_memcg);
 
 int memory_stat_show(struct seq_file *m, void *v);
 
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 9b568475fc9c..51f6aed05df0 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2408,14 +2408,15 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
+ * Returns false if bailed out due to contention.
  */
-void drain_all_stock(struct mem_cgroup *root_memcg)
+bool drain_all_stock(struct mem_cgroup *root_memcg)
 {
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
 	if (!mutex_trylock(&percpu_charge_mutex))
-		return;
+		return false;
 	/*
 	 * Notify other cpus that system-wide "drain" is running
 	 * We do not care about races with the cpu hotplug because cpu down
@@ -2452,6 +2453,8 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	}
 	migrate_enable();
 	mutex_unlock(&percpu_charge_mutex);
+
+	return true;
 }
 
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
@@ -2906,8 +2909,7 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (mem_cgroup_margin(mem_over_limit) >= nr_pages)
 		goto retry;
 
-	if (!drained) {
-		drain_all_stock(mem_over_limit);
+	if (!drained && drain_all_stock(mem_over_limit)) {
 		drained = true;
 		goto retry;
 	}
@@ -5056,8 +5058,7 @@ static ssize_t memory_high_write(struct kernfs_open_file *of,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
@@ -5114,8 +5115,7 @@ static ssize_t memory_max_write(struct kernfs_open_file *of,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
-- 
2.98.0


