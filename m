Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DFFF606A6A7
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=fOkDOm8n
Received: by kanga.kvack.org (Postfix)
	id 4163A6B05B4; Fri, 11 Dec 2026 09:55:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C65F6B05B6; Fri, 11 Dec 2026 09:55:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 266C06B05B5; Fri, 11 Dec 2026 09:55:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DE8BB6B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:55:55 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5C758A0AE6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:55:55 +0000 (UTC)
X-FDA: 85532001870.27.292E1FD
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8FC82A001C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:55:53 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=fOkDOm8n;
	spf=pass (imf15.hostedemail.com: domain of khorenko@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797000953;
	b=l5c6aYRXWypkvpvFqdZ2az39X7tYasJgGoSo9v2wHNpgcfCMY5oTQSQbVqTze4rB1aAe5P
	ktyY/svMKkp1ibYNJk8TwoN3WvH1b5mWAayoxQwbSb0+YpUK//CvUMSfq4dpQQ9PIwJHCE
	yqaNKRntmpFKmIgbTvD/zy8bk42LP4Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797000953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q+uRO7Ije5w3jMEN95XWIwau0snWqtoRZwocNdH7yQo=;
	b=owOKEkc/StjdrJ5s/2q+VfHWXPvnbKHUEPcXeXKY/gR+7C1zK9LmGJGcvHV5OYZjYhqLcv
	YbQA8Q4N09AdqxBwrRHBJ6TUXPEB9GPy4xRgHVA/KANhRJSQKR+GNffF1xzlBfha4OPBf+
	VBcBWPoOi1EE/G4JRY8kQ7vYDMiThWU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=fOkDOm8n;
	spf=pass (imf15.hostedemail.com: domain of khorenko@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Message-Id:Content-Type:MIME-Version:Subject:Date
	:From; bh=q+uRO7Ije5w3jMEN95XWIwau0snWqtoRZwocNdH7yQo=; b=fOkDOm8nQJ3WF+uXgYM
	oCmXVAMBofsYTf/Jg7bvnS2bQT9gm9sfN8n8ZE3+yafLkcEuITuFsmD2TwUerVv254cFFOXMvdrNJ
	7ayC/TyZSRhaCj1Wicpds/T3Y0jIH1ZQU3ciI/N2iW/HMGwZYnrfwVKZ3/Ok++dO3RgQRjwDvxAvy
	sCxxyqusqOyqUqRJhW2TbMAO/O/YwqNpg8wInrFylv2NIAUtW2gKs+Xq91nYdOrfhWNMf1SjmHAJa
	VRsEjNaaKT1xQJgBwrcvCdZjnQ8woMXyJULyRCAJrWioXctsR8X/MAiNBGCzoqIyNCbarz7GvlGx8
	KpHuNI7XeCgAcvA==;
Received: from ch-demo-asa.virtuozzo.com ([130.117.225.8] helo=f0.sw.ru)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <khorenko@virtuozzo.com>)
	id 1xc21a-00Guy7-0V;
	Fri, 11 Dec 2026 15:55:37 +0100
From: Konstantin Khorenko <khorenko@virtuozzo.com>
Date: Fri, 11 Dec 2026 15:55:38 +0100
Subject: [PATCH v3 4/4] mm/shrinker: charge the XArray nodes of the
 per-memcg shrinker units
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-4-3681ba9901b2@virtuozzo.com>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Dave Chinner <david@fromorbit.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Harry Yoo <harry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2000;
 i=khorenko@virtuozzo.com; h=from:subject:message-id;
 bh=iQhFQD+Zybv2TVRG3Wjh+tuq+rdDzQXnB6zEIGwSDTU=;
 b=owEBbQKS/ZANAwAKAVGWCkf5YVwqAcsmYgBrHA7rT+zkLaPpejPKZLVtfIS6W7kq/+dmhY7Ds
 jY4fuYICUSJAjMEAAEKAB0WIQRWD23IPcXT0GO9CCxRlgpH+WFcKgUCaxwO6wAKCRBRlgpH+WFc
 KkxPEACb2jJQcYe6jtuBVXbFh6A8z1RFe8ndxK5cezEpz3zhJ0On74GukEvdS8+b29BYScXIu4o
 RdXml1r/LqGfGimazhPmtTtmZScUyk/obDEi72gxxNOIkgzE83uvLVUcdXQleb8RYCiG8gCWWso
 Skue8nMIAIaSckfmUAudD/m8+AfFcLzmNuOhw1TMdCgYHT3Eul94e3c99E0vhQy0QuEVXQ0Ib1Y
 zqo54Va+nEXixC2PQQwGcEmjJCQ1x7c3QMXJoGo47BGPk3EoHYNlWAp0QHarf6IDpXnk+qAiNeO
 1oSQfTF8CgH3nSejQyZFSiBatOAnSsyv100JoKxAjmVGqFqnCouBS8hdysO8XNXOwNEdd3OmxVG
 dug3DoKdOtwhT7NvvVuQUHnxV9K5WwiP8qRwgPTaqbRZ49JyeR88KtuKpImtFhFRYq6gtsn4rGh
 lL96Am5fa/CIfHSbtNeTChN53U9CpOuHbszKoEPxMrt2wi7eNULWddhPQAnnuVNAU6/Nlae+hmF
 fJyH7WcvKLJRk/4ev6AbuGqFhyg6396ALTaXWDPVsetCZGLFJm5ZfYeRMV5hGEDA9KkRj7nac2p
 q0+NQzeqzCzGRiU9ruIv7s+2cVwC4/KdA1UhN29z1Fy7fGyq+8SGfqvxGGsInaqITPnYGW58vwq
 hhqRHRUDzKvqSVQ==
X-Developer-Key: i=khorenko@virtuozzo.com; a=openpgp;
 fpr=560F6DC83DC5D3D063BD082C51960A47F9615C2A
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8FC82A001C
X-Stat-Signature: dwmpyu3dpahd3y8gnh9gru98fpsbkcci
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797000953-890951
X-HE-Meta: U2FsdGVkX1/qTZFp0dMEUgmEy7PHTT2xtD0POppyi298T6iwCM42LTJtbwqMLUqJrj+CoBvsqWxlH0JOpT0oxNPbUxDzuVUUniYZKjq+iys55gX4y+zhA2wNUXxHKHi58m5wN/G56pX6NUy5XD4Ftg6XurK/LdVCXiOWsLEya8ZsiOD4/yoec3u+SVDpRbzUhBjRailPJd9Vv13Ym3XFhxU03w8+hvbb4HtinRJ+p7xE7yBBJkzpk1nJMsbD6efjL0iu4kwBR9CsdtuY8MKpy89A6kMSUWU3LmQ18XxSJVq/RWtBY60qMnpMc0eU/gNEBljyR4Ob+L7KVXhe60+OxuEPJVtmIhZNHORJAlOUToNUwMOGy9ebeWdyHISQ4UzSn0OQVKKP22oUhrENMyFemzZJLGznnKdmtn4tLGjLNS457GwmNfPQp3buLWgTRKyGJG/z/eFMhyvpfppkTWZTqCaL1IoBCf7nHGggJ5Slo/zHTdLPCZnZ79XSorwFBQXXHfne85ptaQuZKJd3iuk0Zu2qx3fT+FmKO3CxAjPTcg5TJGmcRU3tyYRfalCp9WI3YPv2Xk5KRQY73wgTI4bT6PHcsZFlSRrZKt9asVohpjQf1t89gA8dJmxJ12slHVCzRS6EJgwQbqq+3HyhMZwDTAISvXNhrEusrNl5c3vo3KuZ0B62Tyn6lanz4F9JhD++M5RhCPF+SlqVnd32xauH5Iuecsh4yX8raCwbCLRXikbO866oloSCkTfLReWUKcIWgtxh+1tV6kZe3x2tZehtxfD+HoXZIExcNDOeLylJahbNJsGCa3tYxbKCMS/7xzqRjvcP2K5rVSsdY6CKq0E5/gaM8aT/zNaQlsw7W1CuV65djhE2AKShuafz1EcZnySXtP/k5sHGGXScpTny3MU+5gd3waHNuahvDn7s231T0R+5PFWPwzK1tNVZQhuHKDsBFLaOC7Z9cI/RS3015KN
 ylyWgG48
 wmPVHxT1XYhIEu9o+QgR72WgqOBIa5KbvfZj5QB6FnRqCDN8hOOzG1Niz0395kJRXBteKVyI55NdEufQchVp0v5Su3hdLjLi97wjQn8vHINtfg7jsX4Gb+v/nEH2yyRSHQgJrInxwtRDDM0bL09rMRybAnGMcxSJLdL2YKZZ/zlrEm1/YPeTCzFh5iVzqx7yy/cOZcuezSxbgLlZzG89EXEzOJn6kumb0jA2v43a0QFK7cBx4YJbrkt/gFVArQ1ZVK7xJEyS49leDYSVOVDyeOC+qQviUDfy7pVs7mQfIZuvyqYjhNTLxbg2jOtssK7miq0ZMkUV2/TZhQh1tPEjBH8V3mJtT/Ji1JBNPd5Z/1TSdbCcqlaTvV/iPNjXwhOCeXaPxOD5/QF2HUpSiAErKZhElnDK77xKJzxTSkC/1GKpfiRrh5lQlRhF7GitNDsJjh58OB2Ub87AvfGCR1Q0d0oMMYRjpPGX3/p0yHnw4OPBKzzmpO9Wf1Mt0cYwGCY8Iu0IeEJ0ckAZyoKbiz0/n0we72fdJIbLgMLGjbHyTpENt6iTn9V+Ch8SWLPBdXRRmXNjEmamW5g2NNYg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The per-memcg shrinker units are charged, but most XArray nodes that
hold them are not. shrinker_units has no XA_FLAGS_ACCOUNT, so a node
allocated under the XArray lock gets no __GFP_ACCOUNT, and it lives
as long as the memcg.

Set XA_FLAGS_ACCOUNT for non-root memcgs, as "mm: list_lru: charge
per-memcg lists and XArray nodes" [1] does for lru->xa.

The root memcg stays uncharged: whatever task allocates a shrinker
installs the root's units, and would pay for the root's nodes.

Link: https://patch.msgid.link/20261204173929.2355221-2-hannes@cmpxchg.org [1]
Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
---
 mm/memcontrol.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index e3bb4dfb304fa..1fbc7a746576f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4240,7 +4240,8 @@ static void free_mem_cgroup_per_node_info(struct mem_cgroup_per_node *pn)
 	kfree(pn);
 }
 
-static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
+static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node,
+					   bool root)
 {
 	struct mem_cgroup_per_node *pn;
 
@@ -4262,7 +4263,9 @@ static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
 	INIT_LIST_HEAD(&pn->objcg_list);
 
 	lruvec_init(&pn->lruvec);
-	xa_init_flags(&pn->shrinker_units, XA_FLAGS_LOCK_IRQ);
+	/* Any task allocating a shrinker installs root's units: no charge. */
+	xa_init_flags(&pn->shrinker_units, root ? XA_FLAGS_LOCK_IRQ :
+		      XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);
 	pn->memcg = memcg;
 
 	memcg->nodeinfo[node] = pn;
@@ -4340,7 +4343,7 @@ static struct mem_cgroup *mem_cgroup_alloc(struct mem_cgroup *parent)
 	}
 
 	for_each_node(node)
-		if (!alloc_mem_cgroup_per_node_info(memcg, node))
+		if (!alloc_mem_cgroup_per_node_info(memcg, node, !parent))
 			goto fail;
 
 	if (memcg_wb_domain_init(memcg, GFP_KERNEL))

-- 
2.43.0


