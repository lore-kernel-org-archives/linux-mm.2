Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 826D5606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpYeU7of
Received: by kanga.kvack.org (Postfix)
	id 7FAAE6B05D6; Wed, 30 Dec 2026 14:46:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 784FC6B05D7; Wed, 30 Dec 2026 14:46:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 624ED6B05D8; Wed, 30 Dec 2026 14:46:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 33D126B05D6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:46:34 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A5F6B80170
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:33 +0000 (UTC)
X-FDA: 85601681466.05.8A5F23D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id F2408C0007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:31 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bpYeU7of;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659992;
	b=7gNWC0MKkwvjjBtogsgvizhkK3S1g/rTAHRRFnmhXusQlakH7PCLRf5WNKiSm6pvd15KU4
	M1GQRXuN7uLimkm/MdY/w5WkiFzPF49cKGOr347o67D5HpymyTKbDOXkIriLT627eN4/Ma
	kGUFFYuHIv5AdqBEZRm9SIQuiKKpbdU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659992;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=phktM2jQ/vzLn5lokyUobhxTs+7Vv/KzNjroFoB+wdw=;
	b=MxHMClRIW5IJp78scKrMLgP9yERyO4sCcw8K+ct/KPB2B+eQoU89tNNXuUo++7ie/vZhEM
	1yn09OBcO75iPwN7KSvR30HnBnLmttgPWzJlMg9HcJU48enP52P5cT+hpgATeLcBUcpv2i
	9wQB7cwQ40vHCMyZ/D7JxOi2SGIecV0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bpYeU7of;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 30F7541085;
	Wed, 30 Dec 2026 19:46:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526871F000DB;
	Wed, 30 Dec 2026 19:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659991;
	bh=phktM2jQ/vzLn5lokyUobhxTs+7Vv/KzNjroFoB+wdw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bpYeU7of4XmN28QMb4yXZ9cAJVTB8il8lJbuC2WH0bXXGqhr+Y38peQinf9cfQN40
	 0mbtWUF/RENpt+5yd3UjLCKzap1MHQhj/4fB5qqQgkIbFvG+jQZ69QUeGvXV0xXx/G
	 FT1rnlL5umOEVcfNvxP+lNieGnSn1pK+7fE67Mls4rfoC2I8EO8ReVDHX9ZoEVjP9p
	 T8Ln0exWVaPdHW5spfhuhbnJzfh8D2PHkn68QtkgG/WQAs+UIWvYI70eZjF0IvmHtS
	 6IloATPBOWDYyGwy+9HOPlvFw6VMldjEraGHb3FBAWR7fPYT07RgsdU0Bp+s/8Iol2
	 gRzQFN0RUCenw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:36 +0200
Subject: [PATCH 22/39] mm/memcontrol: don't export get_mem_cgroup_from_mm()
 to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-22-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: k9soyzc1yhpai7tuqsyiw8b7u7fohk6p
X-Rspam-User:
X-Rspamd-Queue-Id: F2408C0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659991-19661
X-HE-Meta: U2FsdGVkX19ksQeEHKM9qkcjPiBhGcBHAJvl6Xfz2ruNR1zulCU1tFdQtAeL9pYlMgnArCY9DGdH0XuOse6Rvrlqb817nkKT6IpylIXN9krMOuDtpc8gIjStRJovi7vKg9fRPD5OcA3FPMa0AukURMK5xG2Q8CUXLs/v9RlV7DK9CSMJ+7Qio587gJTLP8+3HUg2TMYlbvx5e/tB/FwegAaGK07AfX6WEFajKTN4YvYrN24ESsHZPRVvIwyZ/kHVBbbLIJl/S1kfgpErYM99IA7VWqeCpGJDL1I9poDhlXD7a61FgC0SrOR/1XGP2jm2RikgQ1FGgNs2Gy4BAaZKdVIXffaTqo0I+qdndo0pTCPw3Eg3+BBxhXlhdE1Emcyanolr/MwefzBvPu9jCmGcQQC2K6k5xJV0hIU8kncMRIKQN0+hP/1nj4kyORO+cE3pwKlfWz4TU8hpbJMfK91PsYYxKgYoKDLyfORSsQm3dY6Aymz3W5Fg+Huknh/nFggr2KnvZS4a1XZdEUX7e/6Oua8N/roWo9JQGQ1j+AZmRDORZSo7s4YxpqroMK90TBKS4FpqSSwifhh5UGECZQss20YR2NV/qYiuqqyPb07a5JA/z2RpEavEqsbxY/gDYDTLx7AyzVcntAUBscbiGEVurvg1Bz61ZI6PRPnNdHseyurkikG47vA7rCgbCYhCTGIFz22K9mYYUHPZicMrc1gqDih1gK2XGzyR1GOsrKPPBODJirDS1Oh61JwaYmMX4SnMViDsbzz2mEaROGPST3SLcm/TvK8BXaD+Y/IeBoqyOXeyGQGnMW7J9j5KFuVvqX19cJNP2HpKyVL6B1zeW8IilgR4+dgqWS35jZ+szc4O858/lpyhQD0Mwb+hYjP47PIzQRgwiNAbELwkWHcX/cpCA5RemULsPeZBWAeWbFf/tq2d3Rpdkkyv/vATZP61sIeV2PmOo6Pc1sSgxOO/EWE
 iVLiy7e5
 3PLINnztGVgUCnEKJvefAwgxMXA0GHmuix0GRJDdJ/q1pLtFXBaZhfarX9ECNXt96vNJmEx9f1/QELMa66RSDWyqrAjovfG3Cf+jumqfJMXJ92T5r7Qrlt1i5rDn8VPo5NgMQsM2POfpwTa9wI5y94X+GRH+k/0NMZTXOnmAVW5GQwArBT5keCbqQWD2G3cnfv49v1RuFM4hxTzgs1/kl7VN8pADOcqdgy5JLUqDVse+LhmSFcPCt4b8Ywf15uwwpw8/CDfgC9ywHm80u4XwaedjAwNnfXhTv6g/1C1zd/peVEFZWRHNal4rD7LQdZIZXsHXYXk4SP/EXIylKplKiWx8selkXhsXr5qjB5YHDfSjR6Gbw+JnORioDFyS7YYEurxlnl68/LwCgcT9066n5T1J3jOJDHshCqfMfCDRz3O4vmM8c34cShfA7INdPR2+0FRFDpNBDPep7wvnGuVey89nfq8MXg3/Hj5ToY4Y607MkX8zgfYubvI135rICwqEfXGpHhV/oNswJQAwEqpLCZ4SDMSiWoB4tlNNqjIGxnzcAeM+Z2hfFISOnj1gvY0vDOLTwD0SzKtwb9mAVCj171mmIJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used get_mem_cgroup_from_mm().

Remove EXPORT_SYMBOL(get_mem_cgroup_from_mm).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/memcontrol.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c5614..f03941b67e7d3 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -1243,7 +1243,6 @@ struct mem_cgroup *get_mem_cgroup_from_mm(struct mm_struct *mm)
 	rcu_read_unlock();
 	return memcg;
 }
-EXPORT_SYMBOL(get_mem_cgroup_from_mm);
 
 /**
  * get_mem_cgroup_from_current - Obtain a reference on current task's memcg.

-- 
2.53.0


