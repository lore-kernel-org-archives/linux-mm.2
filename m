Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F5E5606A68A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8sB/4z0
Received: by kanga.kvack.org (Postfix)
	id B4C666B062D; Fri, 11 Dec 2026 02:06:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFDA26B0631; Fri, 11 Dec 2026 02:06:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99E4A6B0632; Fri, 11 Dec 2026 02:06:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5CFF86B062D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:20 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C53631205F6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:19 +0000 (UTC)
X-FDA: 85530818478.15.A005B94
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id C688240009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:17 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="D8sB/4z0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972777;
	b=jQ6XJ98CadONSJsT4P8oq8Yka7z4AT/Ywu5s/CcIAk42++N0LXuAPrt9fS7Br/82lT/zxP
	UXDyrboNGhRo83Z2EGCD25OOvDGnIDi3kb8WWlaVXfuc+Y1ZVhqEncCLqaApcpwymQ+lkz
	66HjN0D9SGwgBxjjWy+NLOgWjbzMf6s=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972777;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g0yX3H3YP6tVnzgPPMrd/wvj9YMomJdujbGUevkr68Q=;
	b=y7NAh/RjgMCTTNe2LlXw8KBGWMnlg28aNRvHnsKYlkhx7mdAVY+hvQfh32omwyLY7RQCKg
	zueAOn6tslDb4eAeWPOnT/kxbO7j3TQMkGmV0r3sbpnlLQp3fCGtPQhODv1OMGstnq5xru
	Pc3J1UQJgA+ktVIA/TfcVcIgDsHM2oE=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="D8sB/4z0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 71EAB621FF;
	Fri, 11 Dec 2026 07:06:17 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972777;
	b=erfyEyeYW0zLcCcELm4CizaMAKZxRJaPI7pJdTrkAauDOpHkTRBU2BEq/8Qgtt38x/v1
	 BG1McTGamazo6bo1KzdXTRJj1ZojKjhjjDxuM9S8Nuopg5mttZr6EMvib7RLxjQt5vx9c
	 oiodKubkJqnSJbRHc0nqdHZMOh8XeD8XcLwyXm5QxvVt7EEpr8bcn+XetMyLr1t+cfwK6
	 du0COLwgoi8C5p8oUze0bvM9Ld9ba+3BfvXonPkgL76dRIzLtq46t8+9h1bjPm3OSok/S
	 P7F4Zh/1vpuu659/2WAlpRsrBsAAG/RsNUET1MDBebXnqI2+z/2K/vfSNYrRzqjEOPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972777;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g0yX3H3YP6tVnzgPPMrd/wvj9YMomJdujbGUevkr68Q=;
	b=JT+JcYfVYHG+8zIrgcmBRYf1JbW3cOawQHdhcnaQ+NLGRICMwP+vyjrCb6UJKjB7xoJ5
	 kzijNgvdwWa0XMBzJUslR1xQ13NPYQT9BNALkxW+bxMakquP2FiTJI31SY8DGZIwd6S0d
	 3vkdT6IkIFMf8+1rJ4/iKIDl5Hr2dKCMv9J3BflyPdcIzB4Sb5DAMF/py8go7V1pEeZTh
	 EXxrj8M8XDntYrx4ITI3B2kb2MFTIkTRZLp0pbIOVXKRvZsntfGmxU7pt7pa9UhDq3ZS5
	 wt2NvmLaifGmYNUvhBEFp2fuFqnTHQlYDWaJIop4ZZeDM81Fc9R2VBjQzT59GzTmL9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D9BAE1F00A18;
	Fri, 11 Dec 2026 07:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972777;
	bh=g0yX3H3YP6tVnzgPPMrd/wvj9YMomJdujbGUevkr68Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D8sB/4z0BBp+E5uXIOTTWdpWdujGWjyreMAfln9g17WIVafYOveWw6hDLXSy62W3S
	 dUSFiscrw6WKEi37S3dazRueMUDxtmgbM+IUUB1JSmtrllkqqfZpBAvmbMdYrIvS+8
	 ck2dcqM+c4BfQpPvCnaQnrmKRnky08vt8c7rYel8kIvKZL859Z3g9+j1obuGlIcXzu
	 Y/pTwSkQ0nOltc0zbgjre57whW5LJEkJ4Y0pXb4aTmH8ZX7XHVGAW5bCIvS8Q+2jsd
	 YOTykbhbHVOqt6I3lOcs7R6yP9A9NXpO71U6jhg9XXMOiGTMpBoU0WPotPvTvFA1LY
	 4ibCGTYEX29Uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE8E85269B;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:37 -0500
Subject: [PATCH v7 51/65] mm/vmscan: run kswapd on N_MEMORY_RECLAIM nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-51-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1500;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=RqDhLPjf8fiHehmv/b5Y6oR/MuP0NE871nNlCHyi4Kk=;
 b=w4nL82RFJk8EbphesU/kzbL837VNYa4ND2yzk4TV+dYKUC44r7KODNVyh0evgBeY0RphIs0QX
 vRfCQsyDqeyCo+ovwWtwMyejOZr4UkATT9JiS9QlHs5lAKxROjZoKx+
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: szkrzj175muuubj4fphsp14khqbdqjc1
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C688240009
X-HE-Tag: 1796972777-158015
X-HE-Meta: U2FsdGVkX1+7TBXZQFpmQjLNg8A1lxeKqEQNbHkE1znH4yoTqju+IZDXOwDnoyJUyjE2ejjzxMFjMPis6zA+SRA74vm5Z6NdJlr46Ze/x9TDfNuGmSuVsmQjrUdf5fUrNS34WMlL777+pbV0QJbB5Eak/N/OEDcrfNq0I8mC1aQCgB0zd+umtlBBR60ALP91j8wZZ5BNvhZgocq4i2D8joUFbbGoncTPcQebfrjfr4ulNBuHyL7OwH4pY/6a8lhtGfHdMLgRg0fEJ/SZ8dgroGyA9bxePCSQvZJqPOTFAayx/Go9P/GFFmp8ZhGJpwmzQSCFL7oYd7tbHgn67yrHpymxitg7vIl2+pe7bh/4oly+x8EJO87lCWxqTFzTTM3p4EMdvgPBZpMsIyQy0PxdIEd1wuaH3joB/KBjOd4TOc4DOsBMQ5q+O0YqUvnJdDgpSkLCv5Ia+z90BZrw9XWdAQyPzeg7btmLmDHDoBi8Q4P1nEUkZbhDYhOlvB1OKw5HvRXLeepKuKrvksAWXk2p6kVGatT5ePtSB74c8bilKOTZ/Zqscu10AOLrwoOQWzGsb0BBT/XvtEmaHZ0eP6pnW37hq3KyK917Mvj5hqGsGf0Cp7zDz+1H7Uk1p1kvIGFhGB/aPDoIXR4gKxwsAHmEwrC/TQ1PYnq7vn9PKePcAJhINytaTIregdzqhWorTjxWdvlZGkESwQP66X5/FdI4HsipKIp+aK1V21u6SIOUtar7WK+/7e57sRRyS02Lc/JPbHcioYLcKl+wgF3uhdcgOLvJE0thE9w/2QjTiS/2H11Uzg2tWoBIcuddVL3Ey8XkkYTuEtBIErq0olfPYsQZYTL+fJxh+vCAbsVVjaME7RQI9xKlk4v0KXA4Kr3xjujcSSDelszg+GzfYNfQFqEP8cFuTaqstxGehMbFkXJyjypCWuOWb8NuIO1o0vYsdbCRafgCK2NVvoBbZNfx6Mh
 FtvtUlW/
 739acYvThEgoGPLiveZxrW7LTHp9wULBJHNjSqXojLI3x4gjcpi7r6IbClRwcgaVnHqnHjsI3nWiJCgA0tOtQ2LemA5xk3YuGGgSouDnjZON/T4pXXhUEnp3JtCg6ZMM0EQizLeAoJcwyuDwShm4HWcmJhjUMx/yYI9Eqb2xih1ZoU6lZdIW679iPYaPkNNzYqPrFMbVuy6BOU1CEVb7hS9+7YK9KgtgdcqWDI8TWJBTE17O1GqF6S1XzhujgqFxtTH2BgY0f+YUE+ZHLJ4omj02jGhgbaw2BLtgnCbWdNsrqDxWbzsGvMwZYyIKSNZpMx1jxNPM5nNtKlNQNeSdGRBVJcjod4gWRCAEKfMKvbB4lbimmpcZjt4KH4OSQuvinXp/uSUEG3cU3/4Zp/UM6gG+m1KazMaTBveL1nnUgFBjY9yuQiayjKXwTVKL6bzwFXnDf2+XvAQSo21eGazQ4Iq4M26Afoyp8WsEXX2gmRPjEWco+AZkUBCUP05RpXlMMlMC2fzDuGvQM5zTHx3EaGKHZcXYiWTNm4NJ4FWssNTVCmCKgVnbGVrRwkgNYEOEfCkUdBkfzZj4oLnT6Z7DzuIeUvXIMEZ0SoAgurTz+/GDNfxVF4pJYY2g0DkwQT4mWaGlcAMv4kTCBTb+SPwaJhtNSa2JTJtfigbe/s7M3hvPLruUQmkQMZ1BEL17tfvzK6SymzTAV8GuSIS7Lf76nTv+JMcERd/6ncW4jmQPOm2fmthGGQFfNljQrIbZquD3iJIiP/D/DHGWWk23gUw/XVvtw81gDfWfwYJKc49pxh1zVmQZ/cGd3wf9QSw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

kswapd serves only common memory. A private node that opts into reclaim
should get one too, so start kswapd on N_MEMORY_RECLAIM nodes, at boot
and when memory is onlined.

A private node's zones carry no watermarks yet, so its kswapd finds the
node balanced and sleeps.

Which zones direct reclaim visits is unchanged: an allocation reclaims
the zones on its zonelist, and a private node's zones are only on its
private zonelist.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory_hotplug.c | 2 +-
 mm/vmscan.c         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b21b8aa9a3ec..3bed04b5f1de 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1235,7 +1235,7 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 	/* reinitialise watermarks and update pcp limits */
 	init_per_zone_wmark_min();
 
-	if (node_state(nid, N_MEMORY_COMMON))
+	if (node_state(nid, N_MEMORY_RECLAIM))
 		kswapd_run(nid);
 	if (node_state(nid, N_MEMORY_COMPACTION))
 		kcompactd_run(nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 86c9589fa08f..857d6a66a5d1 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -8282,7 +8282,7 @@ static int __init kswapd_init(void)
 {
 	int nid;
 
-	for_each_node_state(nid, N_MEMORY_COMMON)
+	for_each_node_state(nid, N_MEMORY_RECLAIM)
  		kswapd_run(nid);
 	register_sysctl_init("vm", vmscan_sysctl_table);
 	return 0;

-- 
2.56.1



