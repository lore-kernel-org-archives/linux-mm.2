Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53E6C606B58A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaKHQcwJ
Received: by kanga.kvack.org (Postfix)
	id D944B6B05BE; Fri, 11 Dec 2026 02:05:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1E0A6B05C3; Fri, 11 Dec 2026 02:05:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE5CA6B05C5; Fri, 11 Dec 2026 02:05:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6E0CA6B05BE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:34 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5A0F31205F6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
X-FDA: 85530816546.24.A9C056E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 41330A0012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IaKHQcwJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972731;
	b=X48M3EJWbLrDH6Mmt2QkIpoDMZyVXXx2XMaSW1VxdkHNXVX5u+/n5Cr1b5mi+vxaxmGA5b
	4wd8Z0jiC11m4rTWhWjycHIx227b+2NcLLs68qc6EfUgrYKGussS+O4K7pgwWh6gMiy2zy
	j4PcfVkmhwR7va3t+Eln/B9lh6CU+Ko=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972731;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MaSTefAfa9beqMDUzP5ij8033bQJvp2k/KETic08G/A=;
	b=GsLq7JGQz4j7d0R67KASxizuO1v8X5qYCtg8DXCXm8nr3ffrQgAsWnWtC7A09lG+cY3F3V
	ajXhtdIRDwAjlXeWP1fezzNJW9pFzFc0weyH49HujZx6xIsYzo69qeTLkkdEMYVGASk5ft
	D3AYrDkA5me64t+nRF8j5Etelba7d7I=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IaKHQcwJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10D6E457D4;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972730;
	b=VLr18+BCLhv9+kchONRwkb81vIvOKArCoDxDlbu//DEmg8W7ft3SzHFYtf0IwdQP+duY
	 0b9gvparkpLTZ1TWGelCQI6jxcgV7VlqvQAF1FipmfLS9YgsGJIH7PukKn3769UQT5TON
	 g1B7dUG40QI+MJFe0AlmFa7LxHInSp9e6Oq2yMiBS4VZFc4l/HWPV8S3vgbymWX1jk2v9
	 H1DYii1bwf4mGrb/lbLcK1u2rHbdY8ZEWQLxrZj6w+9e5z2cuhffC43fQtGxLtaiJYeMN
	 lPHc7TjFn23cApxZVluwd87Pom8WYaTXWoZmFNYmy2ij12fo/iWMpj9/HmEzeQ90Zyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972730;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MaSTefAfa9beqMDUzP5ij8033bQJvp2k/KETic08G/A=;
	b=g97USf1aCZVN29jNTESoiqb/ZYg7TAngt6ecolpxKhGMhu+S3+MC5L+XuMS+pNwPgDN+
	 l5YBB0+pONVzhzwA3RuOZN57BQfxZXAbGcfpsyVJIkDjRFzn0sPxjcORrLI8bTyl0kP4l
	 YgQ6s45sGLD0zTy2fdEaUZK8dsTLAmz1gkz6qAFnoN4t8E07AQd+4Gz1JaUWW7jeZV7aU
	 cF4J/PjP+nvIvxraX/F1xoHcK3RRKJJXRLAl4VH9zDMSgycJWMCmU2fytoMQkoKhUrYPu
	 wQPNMju9WRJ9bKuZUfUiBCb/EfuJ2TBi9Q6+6LfLD5I3LbRjfU27t510GLpSepwreRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3DF011F00A2E;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972730;
	bh=MaSTefAfa9beqMDUzP5ij8033bQJvp2k/KETic08G/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IaKHQcwJs1L4qHkB/BWzK/DEFSVJ9vf3Cxqx8bSyjUqfohMYl/OVGikM8RKkqdEqX
	 pBis8JMvpbuTWcl/4HZ56fmxVm1mN4dGd9ADZ8WBBFtGLLhzN6BO9YPGAztpzn1Zxh
	 Bw5aE6zuArEVCk/beIxWLUIPA24XaBePS6B8pEYgRH5nZ7iStlnOj1rXGYvrsPyrg5
	 4Qa1SwihCBZ41bTgJrCPJqiN9KteIXxqUKTVA8z84sgya8ARjuCamcbHrhIzsGuRZs
	 b3iRmdtrhc4d4P3Cf17NmpcID3G0NcZafgCMe+yoKRFIDJBwxAH3mav2cmAtMGJ5gT
	 yv9PBr7M4EY4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE4F6525F7;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:54 -0500
Subject: [PATCH v7 08/65] mm/migrate: reject move_pages() destinations
 outside common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-8-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=835;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=E+KRxITMP11YU6aPQJok1XxR1BqgGqBbouN9K44ngIY=;
 b=tgj1a601qeQpUwvSzADzZWGmN9laDVcTM12gYKb4qmkIalowifpUlUquDeDK7pM5LEF2m+1Hn
 7likQ+M7AP8CUOMeJrKiHzm0MsO+5xzpQqJ9bxVeXeWx6VnSfq5Qz8d
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nkfkio1r4hc517dewbdm8yunkbys43n5
X-Rspamd-Queue-Id: 41330A0012
X-HE-Tag: 1796972731-619277
X-HE-Meta: U2FsdGVkX1/aLpYOtd90cXs85XB3L6lvEUHe8W9FaAS6X7zR75mmhpULEX0AbHDkJAVF+/gTbWu1Z/lu/w+gitknlOQjGT3AVMUl07ahy5jF58RN2kZzdYIHFDHV9erT9Hhsxb69NPKBxhgB30pkume5W4NqURnisQtlsCxuza4eu8Vc5Y1rQ4tAx8c6uT4PnFugQacj0xSZS+JCj6GwuhrFCV7HROcAg+AWYITyWXIi77wU27NtcCPaR/3kphcICSbp6Hl6SDUvaGyS8BeqqA0QbADXI1BBzV1JpNrQlF+y9JcVAtuI404xxjDCY2y+62QwOSm2zFWAhLUbNoVHnb3CzxrY186W9zwMuJU7AyKbT1zMr6XTnco2oBDOxbkhX8+Jq+F45VIIZEtqhwvWt7TZSP3pDI/DUzL02hGnNHwmLnZT1OSlrk6wP9kmZ1vuiGXP3zSAh5RAJ6aO8klz2Qv8vn2Sb252cAjT/5xh6lga667v4m2LkfvYVmOcSdmB0j88Dirmkr8vsYrtAVIs2hoZOogKNrJ3yp+n6uNCwJQ1cRuk3D1j4NerkbhoqL0f1Tqy9pEgJw0VhO4H9kAjaTuxVmROZvT8cTYOj9Ka7JL2bKMcJps92fonPFzFAXlZOVaUrkn3nxGYzbvBRKaSLLA36n+oANDl007fS0BSB2phrOtYeLUwaQbnOcD4n08pq+wA1p0m2RvV9VGMeImm9w6hfNmvO5boWzFUBm99dLVVTt0rokEvfUc+VgYp8pdEnVoGdTaV5o2K8vn2kzmGpMz5V0uaJ7YJxi7//VVfq/2VK4UDa3crWJMaqlqDi6Wy5RAeftWNgspsmPVe+a1XaFlcWMN8ZZoSEgPAsejs33k+fQ+lBz+SDD6/+V44HroHlgwBm/WnOKM5+1PCZq6oa8iAzOKyhcvUTDmfZLbaSRs1KqkNkkusAxxS/afbCY7KTyW9LnYLUqk0vkM/LUT
 /HdMhI6O
 nsCczbvWLeECixcqwmsGNVjuOGEF2c0jLX8/sFg1GiInlEbhR1LjXtZwi3YxO5LHsxEVAioAr4UxenvRcWRIMWHIv+DXI5cTAzMByDyv3bOj84Q0FPNbJsYKHsFXPg09wsE5LfdYYR3eiExus48nWzgdwDzIUjinlqOXGUwBSmAR7QeCvM92f4BtcjDkebdlxdYrWOUK3CvSuLrrggwNgPwXGPwWNT5s3Kmtp8/5eq7nLfmCQh2x1GsxnitruBSbgBNB+yXGR1oyQl75eLJqxuIN64BMjQg3v8EncBs9JBOC/WxL7B+nNFWEK+6DNhvXHhJ4CJ3lpqbC7NnUA6G7AOQcy8xfwLHEfwgSlt2sB+1F3/IXqU+oUNZ0iQKhjqGGOf/szhHpnNblAQnqrQd7TtH2Cg2Z61I9dqj8YZ3r++NMPDBSvMHVtyv9cN66pbt1vxELowCqqb/lok6gQOBCNHr+dUy0Kmr22TTUlSi1lqPW7Foo91Lien59LZJ1Ul8G+h1Ck22FBzdiZUbcZuSfWc0AzMod5XpBA4BQaBixDwU2tawQdZRG2KDjkpiSr1sCh2IFScByd7iOrsasYeSCdJw4WtqC9uzyEGQCcWXMX8lo7ihx8tVC+1oI6OS8EuGpHyR3AYNfobAsZpf7dTn8QT3E/PA5lEgW5nU0n3OwXV/is1g9ussXLdKyT+T/41NWJunbf0Dr8mJHDg+KxGQ05uKRlm8Z277mI3tjZtTpMd1nRs+neROH4VnRFE+eV/I0wlSirRoLt7SHygnGP34N2dmmiyalS5clWW04gVYjMwvsCn4WERRssqWA4Z7SLqmINTXlQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

move_pages(2) places user memory on a node the caller picks. As with
memory policies, the destination should be general purpose memory.

Reject a destination outside N_MEMORY_COMMON with -ENODEV, exactly
the same as a node without memory is rejected today.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/migrate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index d033f149d696..ed628f3dcd61 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2477,7 +2477,7 @@ static int do_pages_move(struct mm_struct *mm, nodemask_t task_nodes,
 		err = -ENODEV;
 		if (node < 0 || node >= MAX_NUMNODES)
 			goto out_flush;
-		if (!node_state(node, N_MEMORY))
+		if (!node_state(node, N_MEMORY_COMMON))
 			goto out_flush;
 
 		err = -EACCES;

-- 
2.56.1



