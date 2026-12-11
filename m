Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20ABD6079BB5
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqYGLbos
Received: by kanga.kvack.org (Postfix)
	id DBC516B05C9; Fri, 11 Dec 2026 02:05:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6C396B05CC; Fri, 11 Dec 2026 02:05:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBF1C6B05CD; Fri, 11 Dec 2026 02:05:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 729806B05C9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:40 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C63B2A09DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:39 +0000 (UTC)
X-FDA: 85530816798.08.3581CAC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id A9C454000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:37 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hqYGLbos;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972737;
	b=7UnygKZD6pjdJMTs6g7wrmv2TEw4lvKWEIovTr+IEZ4qpa6pcNexvnEuUuPz6OsHGoar98
	uD1skJJE4XepQCWQKgek1dnmk3rbzvxYhJVksrWguUoTLJe59IfdcLABWpFG6L3ra6IGQL
	cMB4DsuxytF3Sxp2gQwsg7vmf1QJJ7I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972737;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CW0hN+ALRMUqW5piw1FedCAhXIGVV+9Xke8Y8t3N5mI=;
	b=NYCAuDTsJFdWdu9VGcMF5NaGARv2Zxwqy/+5xLHLlvIEvRU8iaWvKMsca6E86plUY6Oav7
	uA+HgPX04KRsgJ09PZJ+Xi2Rs9jTpClvsDc7k+1ywEpG2J6RkQTGs1FFSSNn+yJdYNTmIM
	3JXli0/5Qck+GBp/Qtzn93WkwMnWGb4=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hqYGLbos;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7E2CD45A8B;
	Fri, 11 Dec 2026 07:05:36 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972736;
	b=UeiknHfceuSOi8fSYoDFbXb3dXANOvNKKoUlzBEwHxadaJQfhyYxZwR43u5KPfIhHYKm
	 GX1xGmwyF+R6r2X/MyA2+5fCFqRewMAvfmZXIKOSMNkds3ckn3Fw2p8lfhjVTooyI5SiC
	 ccMK8TSd5EJzKjm3m1Xwi6WFo6PGEAxgn1wcxYXiycTIRpRzlKlw1eEQCsmAk2LmHM25N
	 xtSVN0MYn8tdqfzok1qBbkvzUfuwtBeUvWb+ht7OKl67AkqhukiUNzMDHu1itYSZ4l02D
	 iE/GekheNgTmpY/sFbJ/4JGwYPz5qksILWs3Ti4DTSJjjPx56jQxENdIjzHVoqZqsfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972736;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CW0hN+ALRMUqW5piw1FedCAhXIGVV+9Xke8Y8t3N5mI=;
	b=0yQIEgzC6WTy93iv2EsIHHWEDg1+K7CruS3TNChdFe7mUhyz8zi57CWZYsoN2WCg7xr9
	 o1JhXW+CXAeGqZicph5J3BT+wb27pmxoUq8KpS3FD/Q5W//I/On0jlurvDMjHLg8w9SZw
	 dOS98gkMfgK48SDXloiX4lnoMQdPRbxiLGKX594vx22GePpLpcYP2flqJsmXx0OtEhb+h
	 akewkb6vDBJ4pDBUZTMkFRJJbrkXL1aNkcHTqkSdf4sfBSJ9p+K8ZtlKgs7srhOBmgmPt
	 bz4bVLJFUaprv80C95hv/cVzCmg7zOjz+WrKF3bPtyEatIR0jZ3QqZ37zkONdqC1KBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44C7E1F00AC9;
	Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972736;
	bh=CW0hN+ALRMUqW5piw1FedCAhXIGVV+9Xke8Y8t3N5mI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hqYGLbosAyItrnkm5y/69cZ6gvJMhAZF/7SQ/nrU615UW222wqbMCTiixgwDouEND
	 WrC8zhCwkhYCygZk/WWci0X0WtBie+LAscxX5xOjG5Q7X8GAtWEtTAXs7Bz4Gnw+lU
	 LOzOcdaaVj4s4X7bhUD45mxvpVw/0mbzDcE/8nAchzaJQkxbvhAky7CxbaBP4daabj
	 9LKZkr7RUqckXydLt42we0XeIWRdwR5frxyfjo9Zl/RX2DE0vFlmN8rdHvj6Y/MRzf
	 5R4LId5iFbai/3CP6Bbd8Sx7Q6I55mvxD70VlQ15OlKhA4pNhq6WyztbT64TEL5c1m
	 PFjJUQ+OiLwNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB8055261E;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:04 -0500
Subject: [PATCH v7 18/65] mm/khugepaged: base the recommended
 min_free_kbytes on common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-18-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=820;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=ZK88Rca63fW6Rz78dnK3rngTD73HUqCnKHeuoYtTHPE=;
 b=5voEvzyK5n6zRMUYFcjUdvdacpR1ZCKR6Mb013KiCu7jNPZX9eq0G8Lv9HvhFLN/ykhfPhXrk
 W2CkCLEyO5PCfcfOcp9nWV7i3wHBojziqeFKKTBTwNLNDk2CJ8pSZbh
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A9C454000E
X-Stat-Signature: bbzkhncpq84jcn9q5w8tcwd8w7dgunmu
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972737-984564
X-HE-Meta: U2FsdGVkX18tdna9Hu/X64fF7k52mI97/eCG6g8VCS0CmH39eJYnkWOhqblUb2nHbj/qCkLs6OGixAMNbL16hYDQH1NQGuEmeM982LhYBL5+/84XSUkNRJlsiKvAL56mQoTL392H1ixR+iERwODUNs8g2NFcqFR7+zubiUtQQetD89d/GoRdsgVsoDUcXkFv/QF32UqQyJvyi5f4FUPAPAeiBGi70QHu3jpwgPS0p2s1CB05T/TM6UOyknLcSja5OwBF/qHTvShaRuG+Q9EC4hBWAzXrFL2EJnzSTEEOCQsw5FBb/DReUPdRNUNU2+aNlF0iQSTxJ7NrNf/F8Qlg+LOJRoKpsOds5Y4HWnxf6uoMLp7P+ko2ahcFXS03iR4KxVutUyjxkcx+1JfSlGH2pDHzIQsSRqbUar6rxkQcZYO5fO18X0/Yg7rGOKtysRwK+zHFOeHjmfCiL25/VrT60r89CYNfSGp2RtzI4q0+PzziYM2ts5YTOtNNE8hmfnqkI4NWQuQnDLiy2XuYRz0HH/xMmOK1OgiCJGk2hCc5oLtw56FSRbRL+FVNN7vlJ5CxwoJexfcwh/4Aa7zyG00k/TMlbyQMcVBI3yMhxDfWE4R4nczpy047SQeJ9zNUO0YVf4o0tULk+GGwoYLnR07qCNwQVjFOv0YNFOTNs4iNWG7WyavRIrqwkIy6ecFXtj6npDxgMUwDKyZwRg6xZfwGATl7TARBFauZDHx03kW+MUlOZgsaY4KwDQ4yr/o/ssQ421be/JxMLCvfyh4B0EBhM/tudEMVDAJ7d45T7tiqySj1qkGRzy+DOxBeiR5VFs36p4o+4kIQlv9ygzxAWedcAZDMS1vajTgV3ti6k1IFpLQP2HMrLnnmMgj3uypVMBsf3m8gpJMYYu1GIFvDgyjoRjO2jKSXsKUTDkPjWmmTYt15j3bp491AW0hVpDmquFvb5CxQ/3AXSdz135aDBQC
 rJcbIFnp
 8Ea23Ryc8YFkMqUoYnNi5qVpDH03M58WXwxG7qpqKY7BB4bjpUhSGcPNb7sUZpK2ROg8fMKrfkQvsNAZPRw2bqj5PKbrSvcrhkQKia93I3+Xs3T/7nnWSZynp0E33AzKvZVtUWVrFI6DimarQzTWVnQ08nen5AE27i/tZb6DsL36dknq0JE+BhewK9fTGEerHrXtExGTcxWUuLDN7168xqo3AGz5qbZZSdlprRQkL2ez5etsOWuA9ecnk/7eEY2xNBUfwAQ1biQunrOts0w5T+tQUHtXgeNX67N7uJRfvchvmRz8vrztsK1zGc2LhzmSPQsxc+6mS07tjKy3HpY4gm30P8qPIke5G7KPXtzyHN4xx81gs275yHyqEdSsuejkp9nTyO+8gxlhfEZELpcccXgaXHHWLRb/+LV/YlZESmClGtLZlIhCCksjraWlQB+OC7xVT8hihARjdwIQK5aQ3lnNkJY/R9akE4GvPOwLxcW02kkTHeXsidsW9urWa7qHZq7WcLLgHw2ahAiaLvaux7+HlFIGne3J1Y+ExybMDcbngV/AKkdya4zizfzMhLcOQU1QD8fQzybbWjSMfRQ8ziwFCl3EJC14c5vnwZ9M3cRjZo1J9pFzWaFH0nB9aBgmauhxFFXMBWzvLi2CNkt/AfsM+Y5XedCwz6oc5gYp8mA2drV670j1WTLhWfdMqFtBhnhbLnqv8RVGhw1T98Hd4MCoLzAxVTVs2BvT4J1C7iZRTqQGZAltiXDsjpiX+8/iio1rtVbFrS219208vCWaG/RhNsT8clLX/fPyh5sKzai3kIZrZOtE+2qYPPJ/aXv2aep2bhUDAdiQLHOjv4IB8dlOjBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

set_recommended_min_free_kbytes() reserves two pageblocks per populated
zone to help THP allocations avoid fragmentation. The reserve serves
ordinary allocations, which use only common memory, so count only the
zones on N_MEMORY_COMMON nodes.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/khugepaged.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 9826d5c8de84..cad9cb7b39ad 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -3151,6 +3151,9 @@ void set_recommended_min_free_kbytes(void)
 	}
 
 	for_each_populated_zone(zone) {
+		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+			continue;
+
 		/*
 		 * We don't need to worry about fragmentation of
 		 * ZONE_MOVABLE since it only has movable pages.

-- 
2.56.1



