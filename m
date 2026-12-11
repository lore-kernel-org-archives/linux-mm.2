Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52B60606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O87nY5s+
Received: by kanga.kvack.org (Postfix)
	id 5F4256B05D1; Fri, 11 Dec 2026 02:05:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57E5B6B05E4; Fri, 11 Dec 2026 02:05:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D0416B05E5; Fri, 11 Dec 2026 02:05:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 041716B05D1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:53 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7A7D5140922
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:53 +0000 (UTC)
X-FDA: 85530817386.24.53FBBF9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 51A514000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:51 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O87nY5s+;
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972751;
	b=UO7CEKkmlb+rviUJY39u+wDAsr+6HhZcdc4b7ZjIgR6k3Dy9hBjnpdnq0GCnTymFKc9wWy
	1uSUwHZWrUXAmJ8/OeCbPRCXyAwZhjiEbkPE70HVXlZfi8Sdtu8s49zi+tqREq6a6Kf/+x
	gbbPsqfj71K3fQ03q8MEYQKVaX/ya30=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972751;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cVbbXBTY0tHM5mPoytK2B1a6dd6evRxAWJ9bdGLvYhU=;
	b=w/7JvGelQpE+eCZ/KKNJq/aTfxgCWKii7Fo+gU0BxbopNcNTQ8RWak+7uBQ6y2Ivp2G/rQ
	na44BgfNoN/NvXHq92Ujk6fnI915Mg0I+pYTvl1sjXx/mkV5AVOnEHa1XrJgClon1Lamo4
	RLgMD4xX0/F/A0sVq69b2B1Fcyyo8Xk=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O87nY5s+;
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1824A45E47;
	Fri, 11 Dec 2026 07:05:48 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972747;
	b=R3nIgx0h+7S7tvMDElVUyCgOJuLJAXnZnFOmUPuL36OzOsU4+YQ+j6Xd4BUwQZr9enIm
	 LiKr8QPNutxK9gSI9XCUV+nmevJsjyqD6eMoASsP/zJO3elq8vNVFWn2bSqFZGCgIovkZ
	 JaxvZZVU3/YB0bQ7ccEbdACX7MKykwZaout4air1Y9PUStnn0QJBPJcThrMBJMEmAA4sL
	 JSt1pO9l/+TrcGuAMkuZ7/wL9sg80qHm5aA4ZHLlFsRa3niD4ywjMp4tmiXBw1ZESBFEd
	 hiImqqNJOGn4lvniKJ/U8Jl+H+OzhDnyWGzmNAzH1D1NP5C6uxIumj0KssN80kZEGkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972747;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cVbbXBTY0tHM5mPoytK2B1a6dd6evRxAWJ9bdGLvYhU=;
	b=L7Dj/yEOJhUEpgwBriyQ1DqqxPkvdqvykOcFced3gRC+2ljAeWjRznMKRyL9rhZ2+aSJ
	 fJLxrJ7pgiOfyZV4gs+LTZ0XTKybsJcpcz/hSSZ6cv/ZS/rnPh5mIAvtBc5GsadDTK4hN
	 G3jq1FmM2wUqltQuhwmfoRKWun9EG/LvT3xfsUa8L/yZlJ6QYf6Dgy480ln7GXY4NcQRM
	 VzmNLgLI62x8YaNnq6uRti/4C7po/fo3mpfsWSi8No8rt5VYN583aRFLR3fwW5LwWP0H4
	 +q3grb+Xtdx/EwZQMlj990VNpsrTTRPBnEsjc88sARzfL84P3mnNuPpAtYeWtM7SHYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C36011F01D45;
	Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972747;
	bh=cVbbXBTY0tHM5mPoytK2B1a6dd6evRxAWJ9bdGLvYhU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O87nY5s+HpF3IcVr4j0xihmRC9qDWTKN+MqW7cjPLshlDIjSjoeRFPk04cbrXYpS0
	 23eyBvomQtp72oOeIDWZf9bABjHpNnBlSUEG8iVszLgHkf+lGIdAwQGA+We7Lh0Sn9
	 zPMhdwCnnfL9dxqQgUVsLMQMPjKRWZBTCXHXsPxgVbjHew6iBEWg9VrDtkm5it915C
	 NRKhigmoT6pMdewToIRPN/s+jATXgTA9ljfyeH+XJV/XEGBOS7RlphphUrWNxd+Vyz
	 A07VTQBVlfLPMqYcynnmPtjzTdR/bKY6OGEQk0MujC3MN8XQKgFmbsCMYhunwybroJ
	 3mUhhUexhGshA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85FF85263C;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:12 -0500
Subject: [PATCH v7 26/65] mm/migrate: leave pages outside common memory in
 move_pages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-26-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=847;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=rGgOh5Q8qRvrZDnj5+D5cMMaSxu08bQYVKM0GCaEwgE=;
 b=fyt4PJkrhgRoNklk3koarFM10VBhSIyqpq1QEvPdVnZn9jyxXHPtoteDpPCmotALcVPjafr77
 sSDN8eaVe7eCVihEtiZs2DqgcDxa2rGY2d71bfQazH6Drq1Np4IJHIu
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 51A514000A
X-Stat-Signature: fn3jcszrhz957yg8sfmhh1ryggt981rw
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972751-723933
X-HE-Meta: U2FsdGVkX1+Y+y6vQFbKlrawuPbrvbdEmqGsaefAIYLw1JuI28Qok0+Cg4V2hbEtQj/V6o099TsXTseXsCAep80j7r/QY5QNLBQTuQI9yrU7cQrZ/uvvH3Ezo/drELHm3EPFxyEhj5kcb1b4gGFKBRPbKU78qg/a5/61GDHe0ImtO0c4//+RR+ai8kBJedSFAUEpNcfW3FKLuMRxtwuvhafrdWHrpf6MVm7nK0so0Ew8OVNxjL38MGekni8a6H+zKwoAxkLEV8ZIhgtJvOis9ft7myau0oXIGV7j+o0FCSXpgKtk2xL2BBFNBPV9jhOX/ECZLfC8p5pDriWOKNhyXfTKEXHFSJ40YCkYcAxuxyEBKU25ckFNLSgeP06pptz6Uq4ajmL/U1dmCq10NbK56ibnf5390VyuA9E+6jN8SqDtk9XEvS3I0/Sm+vlN6GOtXzqZloHIGPhxijtJE3OCkZaFRfUGaqrXfT+dW61Gc0ERrX85ZHoL2xJEgEPM17i0Q7H98G1skXX+waqejAVypIOlgStwdAOpd9c7xNBf/aYx3pf5Ip0tDnq2+vHyKfsjFeLaCugugAYmMoijF2veR+fdXFpb/Tu1ZOEMcH7sj8q+vdLwThR8FfNOa3/7PufYE9NPtUiutdcSossZFFcCY5G3KUGeJNvBaxaq4DaHIwkOItSYC9XcNZ2/kLNG9felprQr+R1MEuC2RbuhhbmFt2JXPcYnQPnTN+SgndkFlBFlRgH9QlxpGva+4L7wo3XpqkoS/3Kbwl5EHMxf5ncTWuI+PiCTHjar7ea5jriXCeVzKPp5eIsYFeXGkwym5bofA0vkkqkwG9Nq1EcWa2f7Qn3PdqtsSBXyMwhxCQc8DZRRYgefpl6fgIlP3yoT1IlwAikZ/PYhw+KtGZZRDBoMauktVeApVOVBM8OM1FJnBGqWuQkzZ6cGS4t25kSYEBfUNS0usexpC0fp8U3Fnae
 BdcLehD3
 mFkza0v+HBeJDAM17UBP3oBpHWUKF7Dei1AXErUgkAoVvc2sRpc5fX8sgJTqIJxKWrVwyAFys4WrhsfjkosiZzt+JOMdXbX6THDvpcnKyn/8y2LRKo9hjeFE45owkTVrYNLmgn/lxhlqD+/0hJcOZPLNBWHU3vga0cQGttKr92xJ9uLAo/w9g5zc7StIZIsjXyeFq16LD/ElG+S+ZDUhSK+RpS8KrElKX5ahEFXdxm8/frMeY+RVBSDxuE3kWWLoQNTPKp0+khBNcs9Oip4Ezw5PKY0kFTui232Tr9o5nBP331SyEkYz3BYabj0Kyc+ArzQUlBKZ2v62CmoQyddu+DpkXszz3VCFraPLwApp9TeA5yI6mw00Rea6GaKjusl2T8qvvzDyS6iz42C01cQuZ93IaJf/+MYYBOyynSMjlXe8QHQ0o+Yse7x96qURqOkGSyaTRTQeiFlEZOo0z21/h+o8kIgrpryAMClv10AoXSig6XVKurnY6eOXP+q6vWbPygsAGSr0/MBlRgnYLIXSOOuNQJTlwQcFb9mOIcUK3ABaB3d1zTa1JYS4KPZnBzzDof63C36XOcY+zy+JZj4JunOOpp3BrGiBOo8E2a4TKbsF4QqVgG4sKROl2X9nrdXUFGhdfWA7hNs6RfEnhdtrw9vScyedkUCvO27BOFOXg/FZc6QM70XZag92GYzcZcS+8377U3zi/h4OQgf75yxCIPtv8WSKvcyu2KrZoUo0WSP8ePOcDA3qKuFHwuho2vhuA1Q61JGv/LPNKWlAJgjDCfZeg21tQXn8oroXxEIHvVWM5WF+L+HI7m0G3oB2jEFtwpM9oSZfR2kgKEiQhqqK0zLRskXOjbLuYnVJw5U4nWi2neHA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

move_pages(2) moves the pages a caller names, and reports the node of
each page in status queries.

Leave pages outside common memory where they are: refuse to move them,
similar to ZONE_DEVICE pages. Status queries move nothing, so they
still report the node of each page.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/migrate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index ed628f3dcd61..f7177cf024de 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2347,7 +2347,7 @@ static int __add_folio_for_migration(struct folio *folio,
 	if (is_zero_folio(folio) || is_huge_zero_folio(folio))
 		return -EFAULT;
 
-	if (folio_is_zone_device(folio))
+	if (!folio_is_common_memory(folio))
 		return -ENOENT;
 
 	if (folio_nid(folio) == node)

-- 
2.56.1



