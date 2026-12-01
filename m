Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 630B9606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U75j9B1M
Received: by kanga.kvack.org (Postfix)
	id E61236B05C9; Tue,  1 Dec 2026 09:19:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E38976B05CA; Tue,  1 Dec 2026 09:19:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4E816B05CB; Tue,  1 Dec 2026 09:19:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A9E446B05C9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:51 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 309C9120EA8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:51 +0000 (UTC)
X-FDA: 85495622982.27.28B7A06
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0F27340005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:48 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=U75j9B1M;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf17.hostedemail.com: domain of daniel1.byrne@intel.com designates 192.198.163.11 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134789;
	b=x55v9dDk2kj+htphAS2shBeTrJ3wKcmJzSxol+STMV6g29Ju8bJzdtDYrNe8QXdw76Yw5R
	Uajj5PTUErk1NMqzbFylBVs0ui9BWSb39dksctdBBMnnwbYQUvryTWhdEvpf87cPfnCj4p
	HdNBrbsx+JBM/qTBZTgkH/X2zjowu/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134789;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5AudID1HafbZv4NkTtlgfxSWerrM64pheBJC5TpIyyw=;
	b=j6HK/E4FecUWMsWXSekZzm+3K1kltK4uFpcZxnMwhM06ekhDvzKFO72mi9+aXwMlyxs8uT
	Ti398XHq8o/5q51VQChe490WwbYuhtC6Zwt6wqzOp7ytGYKQf7n3gnloTIfsxIXjQVwMXx
	uMmEc6gMj6t/w63hUYgmLbJ+5aTeyR8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=U75j9B1M;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf17.hostedemail.com: domain of daniel1.byrne@intel.com designates 192.198.163.11 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134790; x=1827670790;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5AudID1HafbZv4NkTtlgfxSWerrM64pheBJC5TpIyyw=;
  b=U75j9B1Mt8bD1LQXji6n0e/zrvi4hWjkWnBZ1msrdqjkg49NqSp8Cvp/
   EEt8suaJiXQ0ZJhKmOTavEw1ViAv7SSzop+cdxcaayQ3LakaIauvwPqYN
   L7KhfQeJKKEOp1PU2pBS3UjM7WC56gJ3LeQeo7hNMu7yPG8RYyZUpDqCc
   fcvV15SyLE0FHCloJ+BA9CoMQXMyYD5aQtYFWvj3+pg+WtvA+og3gvDQ9
   OIGqT3sMjoK3YcJl6faQ+vuIIs3SIY057gWHumk49gsca0XWHKG2/dU/H
   iTmWnitEqGjt3Co9iSrkoAOVxGV8Y3C73thihAig4JdXGYPS8QRScf/ZK
   w==;
X-CSE-ConnectionGUID: pJzIAmMmSdyNz8MV2voeGA==
X-CSE-MsgGUID: PvSfo46+QO6lDG+XXwdARg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4924937"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4924937"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:48 -0800
X-CSE-ConnectionGUID: 3xp+c1LJRtKXKMtLmkUblw==
X-CSE-MsgGUID: yht/ybGHSH2JSxdX0fMbCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13819022"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa010.fm.intel.com with ESMTP; 01 Dec 2026 06:19:47 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Shivank Garg <shivankg@amd.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>
Subject: Re: [PATCH RFC v6 4/5] drivers/migrate_offload: add DMA batch copy driver (dcbm)
Date: Tue,  1 Dec 2026 06:13:31 -0800
Message-ID: <20261201141331.2124291-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128225943.66318-1-ravis.opensrc@gmail.com>
References: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com> <20260630-shivank-batch-migrate-offload-v6-4-da95d7e8b8a2@amd.com> <20261128225943.66318-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 0F27340005
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: af7ptz4ty9is8ex3fkd6m9ahh3ihn33d
X-HE-Tag: 1796134788-178990
X-HE-Meta: U2FsdGVkX1/sWX1NhP9uf6nuikX744qAk1+r3XmrA5CGznt5lISZMbu7NBR5GKgeryN+Sqng3rQYkJLaxR1keYakkBwHQ9rcvA9aj6eE/4VhuPV6pXeE5VNmucaKuZrm8s3y36XU+lUqyx5dr/Kwvah/dAvVqzEa+TvoAQ8bBhMzOaOW52ltR0jSb+rLWMDOTx7DsDd8djzbusUu/s/eBQM71cMuy4jxUHO095+rWjFOFpqrMJlpb+/naRZi3GIoeOsbzTQfMBw93hTyPz+xU55rPrHsp6VG/TeaZqStZmplhm6bPssz9hrH3QszQ9ZGnC7deVgPuHE9Akne5MMjjuLqKPErRzXcAO8Q6rmtHXhCKZjhBRjJ1MMHNtMfyVUp7MbgihlB0cz9JEsvoUyUQFdcMBtIy92TUUJnq3eVPE5O1KuE/Ywhs/9sNt91X04awLLYXBR6nzYxJxL0n0WMgASqCEmDy/FUUT25XJrKQL3JBR+KrtDwizrxhNX8zg8dsJcDUqkKTQqu0F9LZULO60pKKwQMnhVsTuYIXkU5S1QaI0NAQge76C/jbT0IVQySqefFRDWPVRvtBv+I4IIwlU1QNseycSCgj9EWsREfc8/EK96csORtwUIvwugxybJp3wHJHaabuOHm1ACo3Vytzoy+PmLfOaRepSh/TyY0cf6ddf6Fdb59knpWN6ChhmINuhMcRV5gzF9Oo/Bs+9nU42C8iS+8XG7Cgu6uRVno9vjneGLV6fafoQj87NQW7F6ECcu+OoRS1BxALOGLb93UpzuR3BvkbtScZz620VlMeZhZiP00dNkZGIEI0oWFYtNT3GnM9NFQ4busEuNEY7ogSbDDdwh0l2ruA6uMel9suYJm5q5VemYK2gP/tFwv2VbVvT1waymfte3MzsIYP8Wc/Lj1XpdpE0mEnopKNQKYSJCyUaFkVJHTxv+bWSygb1wuetB2Q6fyZ5+mrw07+v9
 fy7ILzAh
 FU3xvV8JBF/SwqnTwzyMrbsIsu9C7+7epTkycYmPKuOPowIEa39vm0bnr8Tbf6B6oHseFkGmKHrWKEl8Oo9wbgqan3drrVxgLb/+IDq0/gfve+DPCuWHUsnBA9sMatNLelZHtKwVdZEPpC7aH2NVN40jYQS0NnHGlNVtBJm7zJxM1dcUUs0SQctu4TLwgkHHI1p8yjYhgKBtUm++OZI7Bvd2juWEIbiFVkAqhfDbZ6H+/KDhZJME3vsLMxyTUF9D4tRew/xEc2m6ORM8IaeIL9ynR0Mg9u9a2AJ9vhbMZy1FfCJfKl2KYtpH523B4qXgamKeynIsZ0oMj8nDiObzm+b0IOjWqT6Y3ciFlhrTahuHoqeF8miMDmmHLAW3Gj16C+u5MXxF9AFWJs+i/A/+Ds+RYDGWLN99zqR7/I+eKWdnHyfRpq+QB9h5pS9ieuCcb70nrnuLUJuTWMRmFGJ9Sf/aYZXfhWh7e8ixLQzIkB8DtMLIuUht5vyLNcntWLG5GQn0Gk9lNDrZg9lTs/v2BxlyX/nMKwo/wtt3k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 22:59:43 +0000, Ravi Jonnalagadda wrote:
> Question: would you include this check in v7 to handle unordered
> providers (Intel DSA) until device_prep_dma_memcpy_sg() lands, while
> keeping a single interrupt per channel list on ordered providers?

Hi Ravi, Shivank,

I run dcbm on DSA as well, on top of v6, and hit the same three things.
Two of them are dmaengine matters that I have series for, so here are
some pointers before v7.

On the check: DMA_COMPLETION_NO_ORDER is going away in my polled-status
series, together with DMA_OUT_OF_ORDER:

https://lore.kernel.org/dmaengine/20261019150632.4026424-1-daniel1.byrne@intel.com/

With that series idxd answers the status of every cookie from the
descriptor's own completion record. A client can wait for each
descriptor of a batch, with an interrupt or by polling. A descriptor
without DMA_PREP_INTERRUPT is retired by the query that sees it end, so
the work queue no longer fills up. v2 of it is in preparation. It gives
a provider a flag that says its status is per descriptor, and a client
like dcbm can test that where it would test DMA_COMPLETION_NO_ORDER
today.

In my copy of dcbm every descriptor has its own completion on every
provider, counted down on a pending counter as in your diff. That needs
no test at all, at the price of an interrupt per descriptor on an
ordered provider.

> Question: since dcbm needs to handle provider removal with either
> channel model, would you and Vinod prefer a DMAengine core callback
> that notifies channel holders before channel unregister / work-queue
> disable, or client-side bus notifiers in dcbm as above?

I hold the channels too, and I have a third variant for this. It is not
posted yet. The core marks a channel that its provider removes under
clients as detached. The channel takes no new work, what is outstanding
on it ends with an error, and its memory stays until the last client
releases it. The client tests dma_chan_detached() where it uses the
channel and lets go of it then. That needs no callback into the client
under the provider's locks, and the client does not have to know the
provider's bus.

It goes on top of the two helpers of this series, which is on the list:

https://lore.kernel.org/r/20261130195203.1901143-1-daniel1.byrne@intel.com

Today idxd warns and then frees the channel under a client that still
holds it when the queue is unbound, which is the warning you saw.

> Question: when failed channels cannot be replaced after a timeout,
> which should dcbm do?

On DSA I ended up never terminating from dcbm. terminate_all acts on the
whole channel, so on a held, shared channel it ends the other batches
too. A device whose completions are overdue takes no new work until
everything out on it has landed, and the CPU copies meanwhile. A halted
DSA device completes what it held with an error, so that ends with the
device's own recovery.

> And should MR_NUMA_MISPLACED stay out of offload until failures are
> detected sooner

I leave NUMA hinting faults out by default, for the reason you give.

For device_prep_dma_memcpy_sg() I have an idxd implementation on DSA
batch descriptors. It is not posted either, in case it helps the
comparison.

I think it would be best to merge my dcbm changes with a v7 and with
yours instead of posting yet another variant. So that you can see my
changes now, I am sending the dcbm part as an RFC on top of v6. It 
applies on v7.4-rc2 and does not need my dmaengine series. The patches
that do need my dmaengine series, the detached channels and the 
idxd memcpy_sg among it, will follow with those series. 

Shivank, you can take from the RFC what fits v7, and 
let me know if you need any changes.

Thanks,
Daniel

