Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B04760A2600
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbwV7mDj
Received: by kanga.kvack.org (Postfix)
	id 723B76B0652; Wed, 16 Dec 2026 15:10:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D44B6B0653; Wed, 16 Dec 2026 15:10:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C3A76B0654; Wed, 16 Dec 2026 15:10:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2AAEC6B0652
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:10:35 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C1D4C80B66
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:10:34 +0000 (UTC)
X-FDA: 85550938788.20.E69D2A0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 028924000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:10:32 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FbwV7mDj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451833;
	b=NY8kLzDckTHtsajDpky/4BiUjF4Ds5CxCqLT1veJM2g7C/jzYGnxuyhB3rphIdqKi3PRkc
	DnDnYmywn5ci9ICnP4ZCua9PhIu+W3EHK+0FNqaoK/XY7dhAWQOTOhYZYGfwoz6uivPlvq
	KPGiML2cM3LdG3Q5j0FOLcqx3O6Yra8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451833;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mSaES+05V4uDuj4GMdJlXEPiLKJ6Ok8FviwxQ/g5vNI=;
	b=USvI2awo24Ox76+RHoEg+UEbWMM/sA3vEikBS8A5MsqhRzAGwYibmS073sBlcA3fpp7l2n
	LIKfsMkYeQYGKV05R94uSe+KAr8Jks4ca/2hNqVRHA25HyInDhWrlhdMaI68s63QUzJ38t
	gO3Kk8EWROvNgXvlzeGqmQdGAphWwbU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FbwV7mDj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78FC261F6C;
	Wed, 16 Dec 2026 20:10:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FF71F00936;
	Wed, 16 Dec 2026 20:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451832;
	bh=mSaES+05V4uDuj4GMdJlXEPiLKJ6Ok8FviwxQ/g5vNI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FbwV7mDjV7JTuVw60jz1G/N58uPQTNG/Kd4RfIDhd+AEiPpq13gtREy+aYKOF/6eU
	 UC9/4fJ4SJUcyZTrwAktG25Zt4U132jGKgajOwsa1Za5Ae2UOJiR+KRK397NtJIpuI
	 uboF/RntH9XYaxSOXAT24k7hsUMCgINQW4npcVY+ddwGWaR6kSvWFTL52kXhdgJJk0
	 3YfDZeqtN1WRdJJFMhUi5WvyGcawIJXOnXzaGgzn8na8Ha8eo4S3s5rEdm8gnuKeI4
	 YdTclIK2d7YDWr0GBukFQKnM5kmnrMgVq0gBMksZDXMjU36cr/txvIotpP9LJ3CT/n
	 BedqV6ooyvpPg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:28 +0100
Subject: [PATCH 28/28] mm/backing-dev: remove debugfs files before shutting
 down wbs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-28-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1678; i=david@kernel.org;
 h=from:subject:message-id; bh=3WIkgxBbEwUjMHzn4ylnjrD65BfcEgbnon35DAZN894=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jW5xRSJ1rWm1L6rV5ctFtt7OSHVXOmMypxzGcmXz
 +nPNZ/eUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwES41zAyrGD72Vd9pOLsgsks
 exi9jJY8/N4bfajg6WHeLyvfXvsuzc/IMDu+i5Up1qB358d+84sbfcLvGubp1mz4lf/njRzX8Zu
 H+AE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 028924000A
X-Stat-Signature: we43xh1bn91pwh7artbnqokjqtizkttx
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451832-228340
X-HE-Meta: U2FsdGVkX1+kWZbW4t2VZEvSZBBOFR3/zgnMEy/2STtFLP4WvMaj9HFF6ng4kxTiSVsAyucjocDEt+oa3xNqHpDYZsy7TepIaaGqVYf03C2aS46m14GdQc5fQatGX5UfzYvs7oDNFjxjUTxwXR7vkWS3iejCgIk0cPzjmuvrdkqNTUURprPsQt8xOKYtnvt7AvgZ6V7vm+wYRulZuh97iE/MUOVrFenduc/EydzrwOVLx4cRD04tZZsPCGExZ9ho2a/gtuK/UgC13U7UMtwfoCYMCrSJNx28fr1MLepUPIGCBr+miv9FL084vydaUTiBUBXmP9Y3HAnU+79Zz9H45PW/Y8pMWl/C6OLbe4r9/Y9x3XNVi4eIbmgAUu626xOhL+kqcbb+vPLLNZ+NlOmzJgLjt8F1MNJOSDkCTpOOGmvqsOOy6I+zyIQeayHTgLUv6DGIRGX5h0yyP26RvTuZFVHYSW4GhTFcCps3Roamc2RNAz5NmL9g9ZtNss+DjgzJty94DEvenhCEWMjiHU+RvDLVx5RRX58M7zVSFi/rkEMgijjLVmlsq8cSgsBtpx0FDl0D8DRMED4TY19uja7pM13n/SI8aPybJ4UZrFkbk8oq5KuBjfFRydmsbMrGL+9kMWgbHTUtMolMT4Xm1kBVarWF5LIp0Q+cFtHPj7Vj+1mDDiVJNyGxpuJ0Zw9n+eRNuOqDXe+aMjx6eIiGvL5psZO2u22ma8yQ4eKyM/70XzHxqVutiEv33Yr4Mgx9j6l8mBeRh3FRHZItitFo44OU/WS24pTy+BHAynQGtadwoldG/iNLkddR/KeG2UvdxmzStL32OiHBB4lje0LQ5xQdM5Bbrq1BiraY7FnC0aHOdN2KHUE0t3jyKmsfqRszXMUYFq/azSrg3TAzaykzrc3M9qYII+3FvShqUm8rXYcqM2yqw79yXUYfhnjwnk1rYSl+30nzOaMNtg3iNKi/5E7
 q31ZuT13
 mGNpx7gD4Ja5p7R9e84RyKDkLlwCollK8Jd9rn5nGn08XsZXKEnvpdkRrJAZg7Ec3pXBePD92ZFxwKNTF/daKrydCxsOZn5gbHBIb84EnJAyxNSR3pfUcEsWfRp3KeUOGbUGqtfxjVMhjHwEvaL8vmf2wRT2U8W4/DCjeCUE78jrlz6i6RC8xJyzSHTH1ri8/apx1qR/3nma+m8PxwaxGEthpEWz/vp77Qf92iXQFh/199YekFgrBmk69I7qD20JA1xS2dBamlmrMZy6Tv51vkc6odmLXD372pwlE3an24fvV213XW0FugL3MM7JL/a+yOJnLmZFkXinXeXptGDAQyKP/t3QwuhZHYXSvy+NwbanhIMU4XzxM1gJVLbeRsbxoVNSX3cfrrqv6hRmy6kgG8GqBahKC5lyugniWcSfhfNsfCbb2bHJzxhGgaXeuQCT5rUYOSDuc8w7LOmBdLsUHFIaCOFmAz6R7yCxAnoA63CQ57JD+XfsCPMNM5g0gmCpEJoz+xi4rC55XXqGAtZOJYktJaK6QDnS+POIK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgwb_debug_stats_show() drops the RCU read lock while iterating
bdi->wb_list, relying on a reference to keep the current wb on the list.

However, cgwb_bdi_unregister() removes all wbs from the list before
bdi_unregister() removes the debugfs files. Consequently, the next wb can
get freed while the reader dropped the RCU read lock, and the reader
continues with that freed wb: it modifies its reference count and reads
its stats, which can corrupt memory or crash.

Let's fix it by removing the debugfs files first, which waits for running
readers and blocks new ones.

This has low urgency, as it requires root reading the debugfs wb_stats
file with cgroup writeback while the bdi gets unregistered. Still CC
stable, as it is a use-after-free.

Fixes: 4b5bbc39d7a6 ("writeback: support retrieving per group debug writeback stats of bdi")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/backing-dev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b200..1a9c9b815fdc9 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -1159,11 +1159,13 @@ void bdi_unregister(struct backing_dev_info *bdi)
 {
 	/* make sure nobody finds us on the bdi_list anymore */
 	bdi_remove_from_list(bdi);
+	/* debugfs readers expect all wbs to stay on the wb_list */
+	if (bdi->dev)
+		bdi_debug_unregister(bdi);
 	wb_shutdown(&bdi->wb);
 	cgwb_bdi_unregister(bdi);
 
 	if (bdi->dev) {
-		bdi_debug_unregister(bdi);
 		device_unregister(bdi->dev);
 		bdi->dev = NULL;
 	}

-- 
2.56.1


