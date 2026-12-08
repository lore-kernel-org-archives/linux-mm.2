Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 638B6606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fTRMMJbz
Received: by kanga.kvack.org (Postfix)
	id 8A4566B05B2; Mon,  7 Dec 2026 21:30:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87B656B05B3; Mon,  7 Dec 2026 21:30:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7931D6B05B4; Mon,  7 Dec 2026 21:30:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5C5706B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:30:51 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EA4FBC0B6D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:30:50 +0000 (UTC)
X-FDA: 85519237860.14.505BC17
Received: from mta0.migadu.com (out-236.mta0.migadu.com [91.218.175.236])
	by imf13.hostedemail.com (Postfix) with ESMTP id C1CD320004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:30:48 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fTRMMJbz;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.236 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796697049;
	b=tch0y2PAX5VefRyRZ3WQs8OasUNW3OsN7IKUpz25J3W3QwKrl6OBuNm06zbglxddY1dn34
	zlp2qk3Rn57kfTsRIVmzIAmED2rBkPPMcMfQ7n9rwYt1xCPY4WssCKr++91xXy+9AqmQh2
	/ndtxmOBl0ybFycPENHBsVvqln4J1AM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nYNp0Porsux7HsgIWSpL2U32V3/H5TlKXCpD+SGjmms=;
	b=4TNVgMlJ4qon4k2Pz4hWxwSJXdWKbMg7gKW/Id2kU6j5efvu/A3eWcZMEPGYqEN2qio+Ta
	7RF9PCHqSmjpJWdV+t1DFLB37pMm3o+8eIaPKyQEOV2d/VpOaCHS9HCHVUCH+LLdxx3o13
	9vTsZoQ/wrEYtIjCseAbwU7+Y0Ea9KA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fTRMMJbz;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.236 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=X5j+WIjR5LPuMfnlJwpiUHlUweWZ8S+wL4bxw582bpM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697046; v=1; x=1797301846;
 b=fTRMMJbz7renL8NFbTPR1tbT63ypgBqKloAB8zutk4Hn6Xi6qdIY4HM4LE3tJvHY4ZVfLA6q
 xAV5bx9CldC8R0pkR6BXlSyFjJGQax6Cb3v6piv1iiA/Ml1lbwThVVTIKun73zIJzMRprrc1J85
 tn5HKPQW+fzPCiY2fw8EUSGg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1cce0eecd0494507;
	Tue, 08 Dec 2026 02:30:39 +0000
X-Mizu-Trace-ID: 1cce0eecd0494507
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Mel Gorman <mgorman@suse.de>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Kefeng Wang <wangkefeng.wang@huawei.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA balancing cannot migrate
Date: Mon,  7 Dec 2026 21:30:29 -0500
Message-ID: <20261208023029.3779574-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev> <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com> <179666043235.2841792.13416252302668729373.b4-reply@b4> <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1wy3sju49towwibefqom7734xrfjuiun
X-Rspamd-Queue-Id: C1CD320004
X-HE-Tag: 1796697048-880563
X-HE-Meta: U2FsdGVkX188fIbqLKoQjyRrNVgXkEfbEfOTf+t54TGVpyC7YolgrcB4yD2tNH6D+q3HvwFRcDWvDwpKSv4p7jrvtBDaHeJlcNedRKXlCz2xK30ylxptgFkbfx3WaUCyiVU287Y/oGUTgZYgNOVQSEa8WqyEGDHpGVcZP6u7DppsAqQ37/0AgiGkYSmSvgS/o7GAyBw8/ZHbYuLAY48tpwc5mG0w5bMGCSl5T+CFR0vZTSg1DP+GM2k9poJX+qJ7IkWedfux7TP6drQLXDRvS48V49VIdiSJt7YUZFTFwdzRryveHx1epezVCMjGy5he+hPNuQcPgbo0G2P5+rLyfZvuwFu4yXNmtbWtqQmQvIH9NcUPCqkoCt8d+Zcp6wC3DFTCe7AxZxzMaPOmHtGtYQt8O+nuunjSnupNzYad2w2Zvhbfs9Nu6LzcdZSsDcqH+4A3y6FFfbflHH5SDYp7UOMQ6npm3WUNStpz37d2pXelGbnfddxhG3RRLdpirYcZ2HbwkFG5dqCizCr1UwMOnXsLn6WqDN+Ncd5cdKeMNcjKqtDPm+xy+qM2nl+JtZVSWFLLgM6L6/ZrVhqeSdzT4xX5zqBYi8G7VYLN78hYG+0TQgMNVSzdWNSRCtB6Nx5w7z3YXxkPwDgOX7A1TVKw3LQAK/Bhh00Oylhi9uyO9Cef55fOyODNjL0A3UfOJslbe9OmUsGCsSXVHl7p0cTR0eTY6goaffhYGJVD6NuOf1uc+4Bky9XV6ts4QWBLW8dq9NaUvblgh3zLoGyn7rtUdZWVFFIh0B0//fWdT26cZzqEKG3YtC5iGauLViZfuYgLXfMvBB32fG11pIKM8uoBbml4me4odFouLPtI6DuEPjouz7rlGZeL2ERdaCkmzSfgHuXI1itsKh6jJ83SH4YOn/A6owMzWO31/zUA3oGdUPHaBlNeamc/nCmjZVpA3JOxmH2NiqUH6p62S7FzECm
 SMjWAq4F
 S1dN+VSPTIL9LLGByKBQt1Wp5KH2aPsu7KOYTXG2JpANTlSeLRjzOl/z6yFkgppxiGYbI6JwhRnOjUsMoVO7T+FnKdTal/j0TXZLC8Mjt3Zx3Dh2X1e5gA7uGun/EOQ2+P4ZiU6nYT3LyBi+ucCS5xRHuXwKpEH5lS8/CKUSJQR8LaW3V0ea6EbwojRKYuRaSvH4Q0oHJMEBDkBxJboceLAbDoEG03TDBt3HhxKDWEp15iXM74+2qCS/G0o5zLA+LB2UaasW8/GtufzHR1LNIa+KzIbCVZaguOfVwnaz6E6eHgFtUkPXJoQXPjtJmfoYnpgXyTftgvdS+nkCzqti6IeDIoBeplzwNWOxBy6tK89asQLHqtrioqVCjRW7qLECeAG4k2igZ7mykdOs2e/JypTE7DwJQdkBOfddda7dP1vrRZ6Xo2xaOYhKFhDFpmayY6H68EvElSIetETSkhEV31eXDlSuDppV94z4/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 12:34:14PM -0500, Zi Yan wrote:
> On 7 Dec 2026, at 11:20, Gregory Price (Meta) wrote:
>> On 2026-12-07 10:13 -0500, Zi Yan wrote:
>>> It is unclear to me how these “counted as faults” accesses can guide NUMA
>>> placement. It sounds to me that these accesses are used to identify
>>> tasks for your NUMA placement policy. Basically, you are trying to
>>> 1) identify which tasks are accessing DMA pinned memory, and
>>> 2) place these tasks based on their preferred node. Am I getting it right?
>>
>> My read of this is that since these pages are ignored, the preferred
>> node becomes the default placement for the task.  If these pages had
>> incurred faults, it would have migrated the tasks because the accesses
>> are highly concentrated there.
>
> OK, it matches my understanding.

Yes, it is about CPU placement only; nothing is migrated.

The samples do both of your steps. Counted into numa_faults[] like
hinting faults, they make task_numa_placement() pick the node of the
pinned, hugetlb or DAX memory as the preferred node, and the existing
preferred-node migration and numa_group code use it unchanged; that is
the reason for counting them as faults. Patches 5-7 then mark the tasks
whose samples mostly hit such memory, and keep NUMA placement and load
balancing from moving them out of the lowest NUMA domain around that
node, since their memory cannot follow.

>> this seems... reasonable.  Though a lot of the sashiko feedback is
>> essentially "this is a highly inefficient way of doing this", which
>> a brief look at the code seems to reinforce.

Agreed, the sampling walk does more per PTE than it needs to, the
mmu_notifier_test_young() call under the PTL in patch 4 above all.

> Maybe we can relax commit 03aa8e4f2732 to still allow faults on these
> DMA pinned memory and use the faults only for task placement.

For pinned anonymous memory that works in principle: drop the
folio_maybe_dma_pinned() check in folio_can_map_prot_numa() and skip
the migration attempt in do_numa_page(). That avoids the wasted
migration cycles 03aa8e4f2732 is about, but every scan period the task
still takes a hinting fault on each scanned page of memory that will
never move. Testing the accessed bits from task_numa_work() gives the
same per-node counts without changing the PTEs or faulting. I have not
measured the fault variant.

It does not extend to the other two cases:

- hugetlb: task_numa_work() skips hugetlb VMAs, and there is no
  prot_numa path for hugetlb, so hugetlb_change_protection() and
  hugetlb_fault() would both need NUMA hinting support.

- DAX: vma_migratable() rejects DAX on purpose, "DAX device mappings
  require predictable access latency, so avoid incurring periodic
  faults."

That is the regression Gregory is worried about as well.

-- 
Qiliang Yuan

