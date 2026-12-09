Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA857606A329
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nhC/4E6u
Received: by kanga.kvack.org (Postfix)
	id 7B2696B05B3; Wed,  9 Dec 2026 16:45:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 763296B05BC; Wed,  9 Dec 2026 16:45:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6522C6B05BD; Wed,  9 Dec 2026 16:45:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A29F86B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:45:05 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D68E7C05A3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:45:04 +0000 (UTC)
X-FDA: 85525775328.06.C3E8130
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	by imf21.hostedemail.com (Postfix) with ESMTP id 80FD81C0003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:45:01 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="nhC/4E6u";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf21.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.15 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796852703;
	b=hQEvL/K5iFNGfCQYph3GbRMdVbwQY7JjUlHnRSdVTzYTrOH+YaIduyb95JkDXkKux8EctX
	TT66gUj47jP6F/t4EwQGHsfBONcT/2M36n0XwiCggY39Zp59aAOV2TawDVY8ZjMzfwvSZe
	dX4L0IGeXICn5WTT7crVxVmQVleMXhw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796852703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2wpwxcTHAnihXueCM4b2B92NvC93VNjabl64UObQKlo=;
	b=a2y1R61guKAMWzgYOJp2vQDjjlJwp+IJ+Le1JbrF7lbxGvKS9l8W9BkWUYWREclglvHuUW
	1WjmlA2dcBnWpMKuJHZT5P62gUk3OHMoGKN7NOfOaSKiChhw0Nw+9roBsXtbLhGpRizHl7
	9XSAAirdQnu6kOIeOLtI82ZAoTNgqSI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="nhC/4E6u";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf21.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.15 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796852702; x=1828388702;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2wpwxcTHAnihXueCM4b2B92NvC93VNjabl64UObQKlo=;
  b=nhC/4E6udtSWqOKDkUNLhwWbaMW2jBWpNb8wMSH8WftcAU1MQhQ2sHtT
   WCb7yzczQWtiPFh3tnXiwIlCHYJ0DuTKVuTftlDsuwz/w8rAVOD3xhhtb
   IInwfVZAFh4fnIMcFZ3nNPLrPe25seVUvYXat4YDOFgc4XzsX3vZVmZgG
   rwKZUcwObGQNTe8pNaSyZChi149hSDHfgO9Uz8O0xKDWQVUM9uMIER3YV
   jB2T3jGYh5918zrjkyW0BbQYHLQsgHRWkxHTXegRal6lJh9+nnsITFHiv
   CxCBqA6bPqGa5MBcj5rkv+1AaTsOrZrx0RGukNtvzuoKk8jWedNiIyCX7
   A==;
X-CSE-ConnectionGUID: Iz0Asjt9RE+DjB68mhfnQQ==
X-CSE-MsgGUID: cXh6g2t/RdKi0BMJZzKfag==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5852363"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5852363"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:45:00 -0800
X-CSE-ConnectionGUID: OigPEBuTSvq/nl6zvj5sXQ==
X-CSE-MsgGUID: kuTXujpKQMi6NJgHmKlkPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15179102"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa008.jf.intel.com with ESMTP; 09 Dec 2026 13:45:00 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Karim Manaouil <kmanaouil.dev@gmail.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Shivank Garg <shivankg@amd.com>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy driver (dcbm)
Date: Wed,  9 Dec 2026 13:38:55 -0800
Message-ID: <20261209213855.246931-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com> <20261201141259.2124188-5-daniel1.byrne@intel.com> <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 80FD81C0003
X-Stat-Signature: 8umkbzttmcsp7g48zy658b59kpedjczy
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796852701-417046
X-HE-Meta: U2FsdGVkX182aMNyiZSUCzUucqUCRzc7bHjfpOlOM7plTJzmf/oDC3bnIo0IhYkNg3XGfKy+dbC4CACNdZ56ccMdDJ3lq6Qpd+19pdKPZysk22s640SSvpOD26J+d2ECT5MnZYvw1rbu1LUPacONxYHq9zXeCknNr2PiCo6lo5uOkJFUKIPFanLMcKqKR83ucUnAemNP2moWIX/LvcZKxmpgr4OZ/jk5oVSNokOPI6PJcC+E6CI1NtFbeF3GOiS/bLSw1URgPh/ZV53Gu3pBVJE1IMbMaCEI5rLWa8Oc6kWXQefTyf4KisYQ5HHWPEHAfamb5voYP7nT5fsTkj2upU4vFsk9KtQPgkWs/8HteLP51Y504LviTBDzbcFIW9RDqz7lux/cJeusnZDfyTEIXpkE/4nBbC+Y6jgP/WnfPZAbBQD28Or8tZhAXM+X1OFyWJj24WFSV1agcMtpbJwIkk9YBhfEChp7en9wzZet09okUAxoJVFG3VtYPnGIUZqfXEIDptHk5T9zOeTuSJc8OT6Vib1ArH4QHkRLY6x0qjh+KIFy6hpDFvQmuf8ou7qXRQwcnhD6dWgmOJwWLcAVboFbTT1o7AQqdYOg/MIhg+O5BPJO+Yee2Ro5WBYopDVIpopIUwnJYFxiLU8dwjByorqh6PeZ8GYIeKlUMBdOc39haMyxSncHYQW3i1xllEpybjJA6u5EZjNGbERXGnMTuX5uqV4A3NVMu6ERROZxbzqPkdi4XfZFnl/auymXLsA5vvO2mNAGBCeA28V7J9VEr8lg+5l5m9vXbcq9wwv9VGFmeUCa6utc30RrOWCsCJjMCvOE/W0Mu0Ni615+gZbYEiohihJLRxpT1uN4cuiQLR3uJ8vmgRdHYbltCIWhtnlu2drHmop2MgidJMrJD6KMpeJ00EGDCdFkJBJW/psohR/YuhfNDU92KgMBOxb9ZsOWcgOYwxkgFjATGkbKPpf
 oiXYvtI9
 brsejfn9uJh3LWrVcMS9OXO8FNbDs4UtQ9N5mosB83iVd8GawBa8VWawYoG3CFVNyWiFvBYIG+wISG6dfO15mEcPZUiBYaLl7ZY8M4W2cV03WR8rCW50wVrsz6EpUEbgZAJZ2DlssImQqW1/g77rkQEkujgtvC8vOuV56GrJ9xXcqLj+jZ3KDh6dmvM5VitJBHc9ZieozWkP2AmNDUd1rUXJxNmUw52MhQAYNRG1JJJZ6+7nuBsrnJNIdIgVGIaybvVwHihuBc7oSOFnJAYjAMYJ/tjLp1fpBUyGqm840ckjPR9IW6q1UZS3WXwjc/e5lIFL8ebdg99Zh4Dp2tJZO0my8l9Ohk3b3WRHiKtPRqK9tFsLuxMhXJu1BUIdufgSTzhx4AgXo+xrwDLrIUevpCLtGNIQKFglGHLovBgwCjF/Kb182f4kCFM0wk13ZKB/5S0ylgB8fjkL8UPAo2eZYmonXG0umeeDrGVTkEGggDftb6StzMUD4zoA9e2SgwcazegSFwg0jFTODIWN2MGJdAIusQcq4yyJE32S6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(cc trimmed.)

On Sun, 6 Dec 2026 22:29:01 +0000, Karim Manaouil wrote:
> Do you have some numbers with these patches? Preferably with a
> breakdown.

Hi Karim,

Thanks for taking a look at this and for sharing your patch.

I ran some tests for this. The test is move_pages() with one thread
between two NUMA nodes with DSA, with both 4 KiB folios and 2 MiB
folios. With copy on the CPU as the baseline I get:

                                    4 KiB    2 MiB
  dcbm (in this RFC)                1.0x     7.1x

So for 4 KiB folios the RFC only matches the CPU right now. For a
breakdown, I added some timers to see where the time is spent for a
4 KiB folio. The copy time is about the same as the CPU copy would
take, and it is split like this:

  DMA mapping                         6%
  prep and submit                    34%
  asleep, waiting for completions    39%
  waiting for the last completions    3%
  unmapping and cleanup              18%

On top of that there is a bit more than one interrupt for every two
folios, and the interrupt threads use about half of that time again on
another core.

> 1) There are several allocations here which adds up to the latency.
> The sgtables and the descriptors, including dmaengine_prep_dma_memcpy()
> which allocates the struct dma_async_tx_descriptors and the submit which
> allocates the IDXD hardware descriptors.

I didn't see the allocations show up in the timers. Patch 10 removes
the sg tables of patch 4 and maps the folios one by one, and idxd takes
its descriptors from a pool that is set up when the work queue is
enabled. But every folio still gets a descriptor of its own, and the
prep and submit for each one is about a third of the time.

> 2) Completion is really inefficient as there are potentially several
> context switches involved.

Yes, I think this is the largest part. The thread goes to sleep about
once every 30 folios to wait for room on the channel, and every
descriptor asks for an interrupt.

> I have attached my patch to this email. Please check the code and let
> me know what you think of this direction. Also Shivank could comment on that.

I tried your patch in the same test. It didn't build for me on
v7.4-rc2 as it is. I think it needs some other changes of yours (the
descriptor arrays with their DMA addresses, idxd_prep_batch_desc() and
linux/latency.h), and it is written for an earlier version of Shivank's
interface. So I (using an LLM) ported the path that runs today, which
is one descriptor per folio written straight to a dedicated work queue
and then polled, since the batch path is behind the BUG_ON(). In the
port the folios always go through dma_map_page(), the destinations get
the copied marker that v6 asks for, and the BUG()s are error returns. I
can send you the port if you would like to check that I didn't change
anything that matters.

For your patch I got the numbers:

                                    4 KiB    2 MiB
  your patch (ported)               1.8x     9.3x
  your patch + IOMMU in pt mode     2.4x    10.1x

The copy of a 4 KiB folio takes a bit more than a third of the time it
takes in the RFC, and more than half of what is left is the DMA mapping
and unmapping, which is why passthrough mode helps so much.

Most of the difference probably comes from the RFC having one
descriptor and one interrupt per folio, and not so much from going
through dmaengine. Patch 8 brings back DMA_MEMCPY_SG so that a provider
can take many folios as one transaction. The idxd side of that is what
I mentioned to Frank on patch 8. It sends such a transaction as one DSA
batch descriptor, and it isn't posted yet because it depends on some
idxd fixes that have not quite yet been posted. With the fixes and batch
support, my same test gives:

                                    4 KiB    2 MiB
  dcbm w/idxd batch support         1.8x     7.5x
  same + IOMMU in pt mode           2.4x     9.0x

So for small folios the two end up at about the same rate, with one
interrupt for every 32 folios. On four channels the 2 MiB numbers
increase to 8.4x and 12.5x.

Where your patch is still ahead is the 2 MiB folios on a single queue,
and I think that is the polling. The cost is that the CPU is busy for
the whole copy, where the thread in the RFC is asleep for about 80% of
it. I have a series that lets a dmaengine client poll for a descriptor
[1], so the client could spin for a short time before it sleeps. I
think that could be a good middle ground here. I think it's best to
stay with dmaengine to keep it generic.

Thanks,
Daniel

[1] https://lore.kernel.org/dmaengine/20261019150632.4026424-1-daniel1.byrne@intel.com/

