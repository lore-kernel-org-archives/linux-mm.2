Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01E1F606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo1K3vON
Received: by kanga.kvack.org (Postfix)
	id BFFF46B00EF; Wed, 16 Dec 2026 05:56:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB0C96B05B1; Wed, 16 Dec 2026 05:56:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC6C76B05B2; Wed, 16 Dec 2026 05:56:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 489BE6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:56:53 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D18A640212
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:56:52 +0000 (UTC)
X-FDA: 85549543464.09.37083AD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2543F1C000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:56:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bo1K3vON;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797418611;
	b=5EWkauTfxL3ya1fuxBlkDyouNORDAnPq8FUJUeLhzbC4S3lbhpOZIXRPxT/wsLXbqKViMX
	I6sPpO//dKzuUTYS+EsMmEwp/g0Ig3eyLp8vNuAGpwhkGg/HTxSocWf9vHdlD7j70rwjCF
	6HeNAurPmJqAjWMPfqMqVGGLWwCyusE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797418611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=drqiowSqkchAMhkQnBYpcz+j024GbNNv9qOSjOOsOco=;
	b=6Z5Q0lUGt2TJWPl8GHO9HA2G/DxA5X+BJrW9s2nRigzVY6MroFuW63EmP15q02qswgOkDV
	1VjvQtRtJjjiMeEnt3BGeBrJz/c4J4+u3GxmUzx8FYn6kx4WSztF6R/5LEDso0MiVKBrkl
	Hu0YQSdkpWwFZe9AZXfbkUOfZXzpcqQ=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bo1K3vON;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 246DC445A9;
	Wed, 16 Dec 2026 10:56:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6452C1F00936;
	Wed, 16 Dec 2026 10:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418610;
	bh=drqiowSqkchAMhkQnBYpcz+j024GbNNv9qOSjOOsOco=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bo1K3vON1TssVWOsVdaZKaX6geNPP7t6VWiWLx443ucFtxTnw1fjjxSBq17w1H5c1
	 /dRrZ2Wm3sr60f7QaGLuSE5TidbnobOd3c34qXBwd9M3J0v34ToKzj7VBDkJBUQDEQ
	 qAJU4NWElQSUM+pbYPqu7A9LSpJ0JUKG8Rfz+KcrG7/GBSdeelCFnL3jeVZ3HwM/Rk
	 +0tKmXuLRiKASzjw3v9a5zZrpXOmU+AtabdeDPRcxjntbNSPpuMtSI5/7J2RqaQ7qG
	 25yv/kb3zyySuMCjIZz0LWzi1uNmfBAFeLYrdNhrHR1WiIjf3p0FDodTS/uYf0IFdX
	 yA5I95FiQMstQ==
Date: Wed, 16 Dec 2026 10:56:44 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Wandun Chen <chenwandun1@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	linux-mm@kvack.org, Wandun Chen <chenwandun@lixiang.com>
Subject: Re: [PATCH] mm/mlock: fix mlock tracking for large folios with mixed
 PTE attributes
Message-ID: <ayJqj1bcFY_qdxIb@gremlin>
References: <20261216-mlock-conpte-issue-v1-1-88ef438f6e0b@lixiang.com>
 <cd0cb914-16dc-4cae-8bf5-4769b447e850@kernel.org>
 <ayJdq71zL-ZT_W6l@PC-Lenovo>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJdq71zL-ZT_W6l@PC-Lenovo>
X-Rspam-User:
X-Rspamd-Queue-Id: 2543F1C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: mewtnm4688tsoasztfsbbkxbym4upmsq
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797418610-844800
X-HE-Meta: U2FsdGVkX1+CRt5AfEqPlVQLvCpr8lA+99dpgq2qeF0GNSNJbc+sCG9d3ATAZBlVyKDiKnSpZJIDiowZYrw9GUbVxMdffa4tJa7fhSU2aNfB8W+mpPm7BwWuQZGcoXNCWF5QZ6h8ymTHD/WOhrwhBEZmbYPI5ugk3HhPT9ojZtLFUsKBfAp8hNEILEMfwzpe6etHFm9VyO7Q8avKv8yDnWWTFLuB/+rCXBbgwURAL8X443tsq4AMVapbkZV5YBpkl+LoI99bwHiljgw7svDE669t05/mamN//YdLqVCjpN2YbfppU3WO1gmOHet+zU3Pf3fKoLa2Pnmn1PHC1Px2sRR2qPCiB4eJxwQfjHnO85u0l9Ybp2kG7+lBKi81ScDBYrkVTlYrEWlKeae+ktVugMvFqXZkaZSQU0l1GVuQpfwywVN2t/gkdATuq7DTf3U7E/nvKKWfUn8DDT853QAm7BwUAdlxyb6WFoq5L7PbwDw2+O5HDzKoN7xSLhJjvhLWMDTaD3Z/deRbLWWTstoyYEo9yE6pYir97qa1OFSEfWYtPwqbdfw5igzyIyBDor1WJNB3hVqB8bvIsGebY5uhZUtfv8BSb3hVLGZwqNU7xUcVa0IgiAA0VtkWf8RcvsbMGwMEPtvkpP0dbsP3AjfDCA0vglyP/66iPom52bBHgaRVGj1eVOGQrhAb9U9UCPH6DHLPXXi1AtytS4l7mfJXdO7nr/XCciZGoufKdlXnnMj7SrLIif2jbwuzDVU5aOBIFAdiLU2NCMwBFfex6peLH1ZGIrwj19PFbpsFclSbCUYQz0sdUp4OH45mEUCmZJ+o+TJptTZ2NUtiEUlU8gNhyqZcrzDdpy4JPtf9K64Tmlh5XdEyAK5XXmqh4hDY8OtdJEvyDFdzd2MW2X+NrACc026FVJ/AhqAqnYcZomHet98EOns9CL+ivM2HsU6Y4QVrNeJHcPNY/SOQTYLBvqZ
 MKBttfiD
 vaRKjFF7HbkbmYfcQpvVPqQpqTo9M3s++15T1y673MVYvzgPHMarIRc31KFFsO2hznrTUESCPvJkbOVTrUPF4Nzqysc6NfHint6HSqt/x2mfG9UUmAl5zuLy2vVIpmAaV1LVpFuLMwTKpoMoZrTNRXGxibuJdkS2m/9myH44aT+iEjUsx+/4aWiblyDnZphwAOyKSa6XvgJnG8aIeRsFTQ3U2+vwGDlUfdoK9RFYavf0FKbnuJfuTzRmmhI2u0pVP/38mD5o3f575UtgW9CJ2XFH0vK2ry2jVHABy3hX9T1eMNfcD1r4dfoTGz+eLETPU7SA572T7Cwl15GDhRa6oO9zXRJGsjz/n5+wf9KmNyhFA6QIFyPFQ8C/GmE3QKRrUSo/So3mkNkvB+kTD6h/CfYqZ19RofzVHOyuGxBaTDal1vuIeoXeKbG+Ya/BtOR/CnTzbeoZqtsq8pCL2TLImKOFLfrPVdrQR8XHeVg6PP4Pya5RVWCv2cVgtpj1ews7lterdMxWes5JcHTs9ATasJ6OtZCxrt74AUqfRXyZ2zhcqRPuHx3lD6WiGJvuQdp2osoBLz+ogN7Lrd5g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:45:48PM +0800, Wandun Chen wrote:
> On Wed, Dec 16, 2026 at 10:06:46AM +0100, David Hildenbrand (Arm) wrote:
> > Why do we care about these corner cases?
>
> My main concern here is latency for real-time workloads in RT kernels.

Really :) Such a concern that you didn't mention it anywhere in the commit
message or the original email at all?

And in fact only mentioned... Mlocked undercounting in /proc/meminfo... which is
something we allow _by design_ already?

>
> Without this patch, a folio that should have been mlocked can remain
> on the evictable LRU and be migrated by compaction even with
> compact_unevictable_allowed=0 (the default in RT kernels).

This sounds scary until you realise that's _true of all large folios_. It's not
like you're avoiding compaction in RT, it's just about the _timing_ of mlock
here.

>
> When a high-priority task faults on a migration entry, it may have
> to wait for migration to complete without priority inheritance,
> resulting in latency spikes.

It's one migration per folio, then never again, since remove_migration_pte() so
it can't be picked again.

So yeah I'm doubting this explanation.

>
> Alexander Krabler previously reported latency spikes of up to 1.1 ms
> during compaction on PREEMPT_RT [1]. I came across this issue while
> working on a fix for these migration stalls [2].

OK and your evidence that it's caused by this is?...

You are also neatly evading the question as to _your_ motivation here. This is
starting to sound like a post-hoc explanation for AI slop and I'm annoyed I
spent time on this.

>
> [1] https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/
> [2] https://lore.kernel.org/linux-mm/20261216041725.3378564-1-chenwandun1@gmail.com/

The code is horrible, it looks like an LLM copy/pasted some stuff from other
bits of the code which are getting open-coded here. Not upstreamable.

And - in general - you _haven't_ answered David's question here. What ACTUAL
WORKLOAD that you have encountered yourself does this impact?

Or at least what THEORETICAL issue that MATTERS are you working around? (What
you've already said above doesn't wash, sorry.)

AFAIC this patch is unjustified atm and again I've spent far too much time on
this already haven't I?

Oh 2026, what have you done to my lovely kernel... (I need my holiday, and David
said we all got one now so :P [0])

[0]: https://lore.kernel.org/linux-mm/78c81b25-b867-4825-babe-329090390415@kernel.org/

--
Cheers, Lorenzo

