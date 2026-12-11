Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03502606A685
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WG6155c4
Received: by kanga.kvack.org (Postfix)
	id 706EA6B05D0; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68F496B05DD; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41DAB6B05DE; Fri, 11 Dec 2026 02:05:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 046C36B05D3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:42 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 51904804DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:42 +0000 (UTC)
X-FDA: 85530816924.29.1CC16E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 48B641C0010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WG6155c4;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf21.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972740;
	b=S+FVpaFdJLBFSIuvTwbuwE1ibVorB2kdvEvEoxxNjrSRcAMD3M+E3pNKXmk4x7Y/TU8j7S
	BnOfG/bIxkrkHV1AXfpNynMUxFVezBg8uAcNlS/2D9AtPd6SzBoBORWPW8ADEcZ1z4Zc3f
	Urq+ygXo2eEsKlFT0aWuLV5LbbzrgCo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972740;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LejErj0TtoVHHM/Z8BqHQMkp6mNgJ3ElaHbWT2yURhw=;
	b=051g80Qli8/jKygniISDOeN6vnZAr36Od/d8WkwnTnZCb8YkMjDgMT2x541+GFU6yjv2Q+
	Tu4xHNr3uHncH9J0P59b9PFqEa47baiun3oy4jrb2b45o23udTMTjyuE5l3OHQmsA0HZre
	SL1RYXddmMh07BgsUNvJDnImGCmKsow=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WG6155c4;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf21.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC11661B16;
	Fri, 11 Dec 2026 07:05:39 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972739;
	b=JWmwNonae/2oEnzV1Z0stdyAuCvbNuli7TvSdg4uv5TFR9KvIN/MXI5h32aXjR2A3k/h
	 hL/Rk7E3gQj2ssFB3DvjlQh2NlvT7IhGRgfDDCDWBNIwlblidRQbxY92uhs4BkxsnX1B5
	 JMi0I21fytF0uUDFTCzvJqJ9pKu4xQb0+R0Tm9oE8cGU93qaVRj2Z8h59k2sF0PBSvC9w
	 BNlYntVh81CI2n6VCt5dJtfDbidXCtaUgB6Bv3zmWYwgtdEq68qN152uQNGuKrWLmFm2G
	 Rr+is1S8ZILju6Irj+GKriEWL6nPi1BESbCLHOQxeURTeC+6vvsAP3c1cmVtynRlM3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972739;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LejErj0TtoVHHM/Z8BqHQMkp6mNgJ3ElaHbWT2yURhw=;
	b=vyd3MMCHIVqgvrOlHcU62xU6fSyj/8b4gR9i96ixnZC36AP/HLZ/52wnuDYf+bR4j0oa
	 XGYrpf/Zuk/nIUAXkY6tb3DXDr8/wXHkkbMLHTuPjx/AuPTA9QMfrfy9By3LQphyrer3+
	 4xY1WYaRpE5Ekl7tUnZck8wajahtkBM2dIzox3VeFz2p0BqjkxcPfjtfYZ21cR9te/Dub
	 +B8gOzPpIR+AQpeEv7YfN8WTXLJPTsE7rv695o5k5C1xJy9R/1NiHEH8Hvf/EBY9mgWkY
	 gVvWlEExipQ9TTV2LWoBW/PUAgv/pWf+BGguxHrSQS95VmP4PY8ywoFsuGMWdFBsTqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC8971F01817;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972739;
	bh=LejErj0TtoVHHM/Z8BqHQMkp6mNgJ3ElaHbWT2yURhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WG6155c4GZ0NnwjC5Ldp3N5nqGcpO4tkRtDhAnzRqAgbMvSoP9r39YW3cHuCS/hBx
	 xnbshHHqVUKG5JVLn+JdSnq3hgFaD8VnRiS6fzTyp3y8TfnR32x7n2b40v9YW4S/Xn
	 LovbhZsfyPc7Nu5RC5FqPRepBSaImctc5Gye3qvUllQzofG5IQlMMQxaxvVovai+Zr
	 Kx+KNgMxRi5KIRZDLvrv2TBc3JTJ9jWryCJcxH2r9cq7hAbnOIA8/vb/64CAf1oHnP
	 n8oaoqwZBg5i8yhnFvs6MQSm9GAoXSyG/FYyFzxkqQAA94TDIMy4DgLY50t9GPjBY0
	 abhgDpWyh7kWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F84E52613;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:01 -0500
Subject: [PATCH v7 15/65] mm/page_alloc: count common memory nodes for
 kswapd recovery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-15-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=954;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=508jWqEtFm4UPYcxGZ+CM5djYyhMVmH+swrW9lt7XqI=;
 b=KiZxabbCBlLbIaYpQq02AwA4LTiN7iU3tWfHyqWOkjLiKpqNT01Bbo8hTXnT7Nju1/IXQbLSW
 FtdiyEcuQd9Dj7ezAezlmucJgZiDpurKmW/K+uLAnR0rfyQYxyLWtah
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 48B641C0010
X-Rspamd-Server: rspam03
X-Stat-Signature: ne4jpck6yamyp8xx6tpihg96m9afgdqx
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972740-175515
X-HE-Meta: U2FsdGVkX1+jwfDhhc7Tk65k52htp0+Tk8U49/Vor1gILFoAcxbHmSmoppJ8VL/lrVnApI0PzD9ECc+nwLPOSQnwcpvWnpXRiNFhTAEsIs6o6FloRyW4NQzRXb8404kPGV91jsKyRzWysNB2Vjyd5fUS2kbbwEFYskIP0En7y6wO7Bgr8Kex/dH5TgCqlskxrR7kxXnjzTEqfBk8hOvwXtzMwbBq5nx4MnmAYo3Ctz20Jz6eBuE8yIBj/fLOajw/j+hhxRgtqDb2W8h/AkHUI5dG/48dtGHErePBohz0Fu58ZSQj/gETCPRrnsDYjoKPuhplWXBADoc30vK5Q5O0yx3ipYrTofcxZuOVSMJdoiY7ms/gOApW2p5oHKhV9xZwCW2a5vTHlNS0VEeroc01T+5quyCArd1yUdu1FyFdw36RSs6wZVdqBILJS/SUS+Qjm3m3++JEFPZRLzqoh8ihpuQNzPBWOUcE6X8O2I8WlPXpZWG+tU1zoZSvcgqp6XGLYFsEaCv3+1MDcyx1jD1xyFpqW9aLPomHcez4XvvA3UA1B9aKPFBtVPx7sVFLY/dZ/QTWr8Ob0UgvwawittVXNlU9ATSKx/1zHkCKs36hZN+Bg9Wg1Vam2tYHD4XPTgJIOQRyT03eF5SNYsuDDKW/7tgtu7qcpRXmI5ib85QCD5TKfIOBWP3pYEMYljBE93cPpQmoU4M3ZTkJF5k9wDfR+zjK6h0S5D6SslGfPiwSqeuz8ra9/1YsJ/GUHPbtirimRUnRsk6mpTUi9J9kZb9OMkeDcNK0CaixHcqdSBHfLj264WNeGlRo9u5nZ8sbleR4NcbkHV2YUF8aY0/EwUZUtpEljx9jA2ZE0Od1CkBJ4b17H9oVajeRtL0PfK/XCyfQ7T5Lt189L1kQMwhY4WHZ1DKlek7nXf6fIJOGFXgdaE71dYADG5H+zk8tSwqjMaEBgI8RtIi97mhqeAC/Onp
 T5mL1c5u
 GAHKJ/E9TgSRlIplgULsKuqfjs/AdaiHrmuy0Wz9+s5IrT53ZxnWi1zze6oEpbSUGlc/ENEHyk5vej9X5AoAnEXqpQwdbKICFDK88LftoKgcOja9oVQn+m37kveJgYlsPuXSM8xBKp6IakjSnrqostwnX6wiPmc8RbX4uT6CBjXt66a92khDY3Phzf6rv67z0txVQ4kUP9rDaJVEyJ5MEp2H/z0sO7vU2HEIZJSMci6X3WTJZXYok44WZLKLSjJFx/LRmBSF/fd713TP+xdGD5lsoUVDfg0qc9BO2vW23fH1k8cpZ4ONaN7WW1QcZqrqrdrAJwcFz5r2wfaejQE8EE2XtNKCinsEQDpAGN0H6KKjHOjFVEVXEnB4Aj82ci1o4h+eixqE6A3GZx06u0UwhZUe6ZrGWzgF9+Ot6UEFGRmEmF8SeJrKBiPWI4O5JrCah8YAwhE8NjBza/0nTr7VuveS+OSbJ/3Bwkofy+sqokLlbc9ACYI9wdJGctDToaIrJm6eCOJOg1+eE7MQ/yE0m6H/xH5CR3lKXOwlSGiyB7rNWZpv2JG2O2qOEJqkCgF+Ks3JexMVLwRzWy9tZTe17iQKsNzGqIeJQGsr9HgXaK0+vXi5I2416sHo0JMs9Pl3Zt6L14TEW0DvWjoRhaI0d9mb1pcuebZZ55EE/B8OTjXGefo/Mhi8XR04GmZi/Hf07+i+zXZv5FGSh1mRY0t0ouJc+wvfJB1mTGTZbUM+f+w9nsOYG5oMl9BhtrcD9aGBrPFWiXI1J3QiIxoaRTtxD6OKGA1+R7IF37Iabu+Q2flef9qBuz3fwriiEdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

When a zone recovers above its high watermark, free_frozen_page_commit()
clears a hopeless kswapd state if more than one memory node exists,
since allocations could then have fallen back to another node without
triggering direct reclaim here.

Only common nodes provide allocation fallbacks, so count those nodes.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 0448d04e048a..1ec7d8000792 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2958,7 +2958,7 @@ static bool free_frozen_page_commit(struct zone *zone,
 		 * kswapd work again by resetting kswapd_failures.
 		 */
 		if (kswapd_test_hopeless(pgdat) &&
-		    num_node_state(N_MEMORY) > 1)
+		    num_node_state(N_MEMORY_COMMON) > 1)
 			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
 	}
 	return ret;

-- 
2.56.1



