Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFADC606A6A4
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etIM4Vyx
Received: by kanga.kvack.org (Postfix)
	id CD22A6B0611; Fri, 11 Dec 2026 02:06:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5CCD6B0613; Fri, 11 Dec 2026 02:06:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFDD76B0614; Fri, 11 Dec 2026 02:06:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 67CF86B0611
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:07 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E09891C436E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
X-FDA: 85530817932.27.BEB2F08
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id CECFE4000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:04 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=etIM4Vyx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972765;
	b=HyXVetHB7Bc2owYura6wyBppLNcUhNf3YYTry3CXDMcpADoRSbpKQNsTlvdH1S1puvrUNE
	BTshY/ZlLRD2Xy3qXO2DSoBDXxiaShhE5jStukJqC8VPfNN0ZQD8YzMQGzHu659vkL7u/9
	xwKRC/DMfMOYUs5DZq/5EGNp37MBKRA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972765;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iBhiWYW3PyTfKp8sm99GOrv1pen/j6lqiWaITaL6zlM=;
	b=U4ASclt/sVn5ZFf8hjFjzS4Ifo+PkfSBBzpUhw2h2IyTfp+Rm16jvjSgshWIfhVv4eu/Pd
	TMU3ikGe6ZKmFD5hpPy+NyCWsKcpJwtxc/2a8CY619wcO4/o3dN9998FQQYRFAeXSj5Y7k
	obFgJWWtl6SoFLybh42v3P7MmQEsnR8=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=etIM4Vyx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9930445EAD;
	Fri, 11 Dec 2026 07:05:58 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972758;
	b=xUWIQvAIur2NZgoNcfKGbsg7IynG7pBVoo78KAviE6ysJrXQWmF2f+xTYstY+bG4QVJ6
	 Qj0kIakXLiSgg2TJIY3dV4c0Ea3K2zXoYq73TB1qwkbKXyONLbeOfjDuwwpdrlOG9mJde
	 CoFtzOjPgrqRiL+Ur3CJx54SSycf78AU2uVHE2n6pAs81WwL+VeXjAe7qRLk5+X6/UEZg
	 HcKQ1y82QujpIMC9PMGCDrpEboxbM4T0eznUmAnNcrpGNGZ8DFImZ3Kso1twcvCO+yq1U
	 SAliU5q+0GzkJ8KYSR6k6o4LmKxmqr4DF3V/EeiqKTTEvJeE1zB49gNkmPwj5kcSW/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972758;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iBhiWYW3PyTfKp8sm99GOrv1pen/j6lqiWaITaL6zlM=;
	b=sWqfdoR0FCeJeRLJWaYf1bGRx9uh21SN14hilOfi5lvyhBC539pXjOvPghPptgB2ndTk
	 QPKcdQ4ClPRQWih+VNE3kwve4NW0JQ6Qopc4VJNRsrGjvxGGciRgG5PAwQ9Vt9kB7bknI
	 wKg9svexllg3eDt/wQWjEvEMGRvaRfDkAzBCVswt0hIGZgwR/5/oQ+NgiIgAujfctb+HE
	 es2Y4eF+UwPkwaQHfX0Yh1D29hlWJLyl88k9s2SjRXhIX9EuTiKSgChlEEVSs/IdLUJHR
	 67JDVzxEdnaR7Vj+zkDVfF8YLdAHmpMbMwY7I2hFapebq5zalEblqoq/Tj498kQs5tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4197E1F0181A;
	Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972758;
	bh=iBhiWYW3PyTfKp8sm99GOrv1pen/j6lqiWaITaL6zlM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=etIM4VyxO7TuG4NkweJGnJVnSuVXizzqyyF1mqr9QfUg0YKdAEUUzqJzCRKEnLLQA
	 JQviSnBrqMW43Y/8qjBdKqTQ1oqNEgQiJSH9E6lVk7uwkW9rabEh4ALZVit0Rzu3zi
	 OQX/sLCTtEIQjny1klgVQRHnsJlJRgQ4DDHY5NUKTaNssYtXheMe2lUZMWO44aB6DK
	 83UUM9LBelYUC8PnIxfawmNFak+kFzRoyTy/hYxl+AoxjWy5QsuCJbi6+HDdQ0tsAJ
	 Deb1wnce5F2+c9wX1uL2sY06xIq5wz23JdTtUjp7BauFhDcNh3RkQnTaG/pWN3nOg6
	 m7KjCnKouC1ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F27252648;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:15 -0500
Subject: [PATCH v7 29/65] mm: select memory features per node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-29-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=5302;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=CdrMCzQq24XazPsNWs/ojj7ka7EueAvcYcAl7vN7CPM=;
 b=xPzlUxx04qipwqVj2LG50XpaRrBCSpXSwFziPP4PdmAw1OkRTU31wHnDPxRYgMv3RNshyZ42k
 M5RzA10uqfIDC9iHseFlK4y8C5Ro5wx+MtkblHiA2miQadD8JwQf9bY
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6s53iwc1ahgd5qygqokchejhch5xr1k6
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CECFE4000E
X-HE-Tag: 1796972764-993378
X-HE-Meta: U2FsdGVkX189RcYksjteRagyeIXgFRrjXsfKrZbLHMjCvuqLqG6SL8ozQe6GIKrjIQGmcZpIaBLrJtWiSZAI5pbXKYpmM4by3S/wzdf8c5LO8MGk7ZlGHiu1DGWTnQtD1huSY0RAVlValVQi1cHwepzzK0YQHsnABVE9PDbS+2cZwvCWb7neqfpbyBNFBq7A3kxIEpfd5kyj70eFPJrVYKxcaErHLFlAHAjqQgcfg0srm/zE7IU/6ovR6fJKB+2avrdvl+oZKAhjgI0uj6FRcrw52BNFUV8rSDgsyeb33Lg/NixD16dmW6mQkE1dAuZGaFmznEeW9UrIQHhJ3fspzibFqT1LMz1HyjyIX6X/DH+67wuzL3UTaoQHnehriv1nyne0YcUASIyA6NqTkaRWWbgFQ3NA+ybxorVfW835CctrAj4SRU9BABGhgxFv78Pi7WdmYwso07ewyju3T4fAGXjxZx9qBZz4vOOyU/FzuXTGst09SpxA4fhzD57FXCIFXP6ph94lwRYwgNIIX/yJc2TP/OLeYAuilVvX3o4WcdeyG9AKF1dSgeoFVJlZtOvAtSKqPNAekNA6R8daMTxaWqYuMZawKulMC2ONfOTF7dpYIZ0ZrOkiUPiILzpSDF1u8qwUfVNKFdshyqYFvjeW/LjjJzuA1LemXTsNfFXDI5zbemLdaIlEZBOAkOtyveFDcik7gDnmxgKzeLxCuw4k4c4jg3giz8eKtJ6xe0nwAUMShvViS6aCsSYBUAxxYKf1BYss6TfqGDlL0z3al2SO+B2Au8gVRHGulWQCM9uVW7W3///p7d409VsYwBBgjTC984FqMMSQqlJlmn3kFKYF+grKQavsRGhYSvjhgsFs8SrLSdDMXF0l6RY2r+LmolavezZ0qwhXKeLuePVUx/QisLuTCXgzDhvnR+U4L+8w4FkY4GygXHaNBHMGEEJ8sP2B15WXa2KNxE0evG2CB16
 mh6AmDuX
 kTsOQzLb9TpKLWNw5W5vJs7U79PpKk6EHDnl+bmeCqDfqzNruSyH0BcJ31Us+KG+WtJP2yotTpVegoqJyaN76jfxI4YVEz43ABHTOYQe9GYDIx6ZvaENVdMfunLtsRjXTQ6DVafL02qQZOJdg2M7nuLZOYsWzz++2JCg08WS6qAd58zL4ByRlvT64lbVv7Nm/uc29o0TmDgzPaqOro8Fa6/tNONP66RuYKaCQ9J2FMcn3RCvGSatkGfrhVu9O+EiPkwNepck8v7/PYTYqMyt1ulSI3bp72xyvmrRgXlaTG4awJTF0UjRE0gjvR+t26D7yYDz8tQDHZ8WSCMaQbdZSdMx5zZNnWnZJqfV3zU5Qw6UziNO/DqV7X4WvC7XtBLuSLu8xvLbk1w6C2j7fuCAgWhrBxi4IzzmSPmMWpmsTHJC9L++Y/uhoZkrVlMKxsmSdW6zDq5hd2bVa/B7MClonG7H0w95RpF+8KVml/yyjvft+kR6BYtalMrG60/ogAcgQGuhIjfkZKTR67NCXB5Xq7JPfjrGhmzPP0SzGoCQxp53VC3IiGVaQmAEDv6FBzom7/ynvCoXpzBM4/5oie0S8ZeCC7G3rNAOqVDPGMJPNpWlBy2mvTneJ3DQVRNnBgZ6Kd5YDmnJxWV/vyOs0xlxL7ATilHHlHta0HqL6RqFdMK0xjdYKa/juEvMJ9yVbb6Bll1UNCQaFeIR+C8BnYhWrumCX9VsX27OjQxMJIq5oQUZZVvuZXuJ8sR58IH7ZMbivgJYFUsVjhdtU1aYMnHJUaz28Bk/R55hl/nPi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Whether a node's memory is common or private is a property of the
memory, so record it per node.

Add a per-node memory feature mask (pgdat->memory_features) with a
single bit for common memory. Node states are published from the node's
features at boot and when memory is onlined. A node without the common
bit joins N_MEMORY_PRIVATE.

Ordinary System RAM carries every feature. Without NUMA, node 0 holds
all memory, so a mask without common memory is invalid.

Every node keeps the default mask, so all memory remains common.

Suggested-by: Dan J Williams <djbw@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mmzone.h   |  1 +
 include/linux/nodemask.h | 12 ++++++++++++
 mm/internal.h            |  2 +-
 mm/memory_hotplug.c      |  2 +-
 mm/mm_init.c             |  7 ++++++-
 mm/page_alloc.c          |  9 +++++++--
 6 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 3ce98bb398da..f64d5ebd582d 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1672,6 +1672,7 @@ typedef struct pglist_data {
 #ifdef CONFIG_MEMORY_FAILURE
 	struct memory_failure_stats mf_stats;
 #endif
+	unsigned long memory_features;	/* NODE_MEMORY_FEAT_* mask */
 } pg_data_t;
 
 #define node_present_pages(nid)	(NODE_DATA(nid)->node_present_pages)
diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
index 5a9722d57701..02908ef23a62 100644
--- a/include/linux/nodemask.h
+++ b/include/linux/nodemask.h
@@ -542,6 +542,18 @@ static __always_inline int node_random(const nodemask_t *maskp)
 #define for_each_online_node(node) for_each_node_state(node, N_ONLINE)
 #define for_each_node_with_cpus(node)	for_each_node_state(node, N_CPU)
 
+/* Private nodes omit NODE_MEMORY_FEAT_COMMON. */
+#define NODE_MEMORY_FEAT_COMMON		BIT(0) /* add to fallback zonelist */
+#define NODE_MEMORY_FEAT_ALL		NODE_MEMORY_FEAT_COMMON
+
+/* Private memory needs NUMA: node 0 holds all memory without it. */
+static inline bool node_memory_features_valid(unsigned long features)
+{
+	if (features & ~NODE_MEMORY_FEAT_ALL)
+		return false;
+	return IS_ENABLED(CONFIG_NUMA) || (features & NODE_MEMORY_FEAT_COMMON);
+}
+
 /*
  * For nodemask scratch area.
  * NODEMASK_ALLOC(type, name) allocates an object with a specified type and
diff --git a/mm/internal.h b/mm/internal.h
index c584651a1115..3113e10f6fc0 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -63,7 +63,7 @@ void folio_deactivate(struct folio *folio);
 void folio_mark_lazyfree(struct folio *folio);
 bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
 
-void node_set_memory_state(int nid);
+void node_set_memory_state(int nid, unsigned long features);
 void node_clear_memory_state(int nid);
 
 /*
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index 6b6873cfbc5a..b4d94021d46e 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1197,7 +1197,7 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 	adjust_present_page_count(pfn_to_page(pfn), group, nr_pages);
 
 	if (node_arg.nid >= 0)
-		node_set_memory_state(nid);
+		node_set_memory_state(nid, NODE_DATA(nid)->memory_features);
 	/*
 	 * Check whether we are adding normal memory to the node for the first
 	 * time.
diff --git a/mm/mm_init.c b/mm/mm_init.c
index ec1d70e59e4d..c253d1675f65 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -1533,6 +1533,9 @@ int __ref free_area_init_core_hotplug(struct pglist_data *pgdat)
 	pgdat->node_start_pfn = 0;
 	pgdat->node_present_pages = 0;
 
+	/* memory is common unless marked private */
+	pgdat->memory_features = NODE_MEMORY_FEAT_ALL;
+
 	/*
 	 * Hot-unplug can leave per-cpu vmstat deltas unfolded (folders skip
 	 * offline nodes) - reconcile this at online. Foreign access to counters
@@ -1691,6 +1694,8 @@ static void __init free_area_init_node(int nid)
 
 	pgdat->node_id = nid;
 	pgdat->node_start_pfn = start_pfn;
+	/* memory is common unless marked private */
+	pgdat->memory_features = NODE_MEMORY_FEAT_ALL;
 
 	if (start_pfn != end_pfn) {
 		pr_info("Initmem setup node %d [mem %#018Lx-%#018Lx]\n", nid,
@@ -1716,7 +1721,7 @@ static void __init check_for_memory(pg_data_t *pgdat)
 {
 	enum zone_type zone_type;
 
-	node_set_memory_state(pgdat->node_id);
+	node_set_memory_state(pgdat->node_id, pgdat->memory_features);
 
 	for (zone_type = 0; zone_type <= ZONE_MOVABLE - 1; zone_type++) {
 		struct zone *zone = &pgdat->node_zones[zone_type];
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 50336eb58edf..3a7c12fec906 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -209,10 +209,15 @@ nodemask_t node_states[NR_NODE_STATES] __read_mostly = {
 };
 EXPORT_SYMBOL(node_states);
 
-void __meminit node_set_memory_state(int nid)
+void __meminit node_set_memory_state(int nid, unsigned long features)
 {
+	WARN_ON_ONCE(!node_memory_features_valid(features));
+
 	node_set_state(nid, N_MEMORY);
-	node_set_state(nid, N_MEMORY_COMMON);
+	if (features & NODE_MEMORY_FEAT_COMMON)
+		node_set_state(nid, N_MEMORY_COMMON);
+	else
+		node_set_state(nid, N_MEMORY_PRIVATE);
 }
 
 void __meminit node_clear_memory_state(int nid)

-- 
2.56.1



