Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3EB6606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 13:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS2fqUgu
Received: by kanga.kvack.org (Postfix)
	id 82E106B00EF; Sun, 13 Dec 2026 08:42:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B7E16B05B1; Sun, 13 Dec 2026 08:42:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67EBF6B05B2; Sun, 13 Dec 2026 08:42:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 42EDF6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:42:34 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B1DB3160DBB
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:42:33 +0000 (UTC)
X-FDA: 85539074586.25.F6F0C9F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 077D240007
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:42:31 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CS2fqUgu;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797169352;
	b=WvbnaTedaQU2SkId+Wbqmzt93snTOHUiphPkaX5uj2PgzNEnk+cDJR2Ri+AKqDiSTsobJ3
	HTWsaQyUDPZhnxudxjk5e5WvswUHJ283yUHb6bl49jY+8yZRz8VpGvXw+cpDGleHfAh/Iq
	0V/RyViTcYwgOPWyb8IDeCfgG3DYmds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797169352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2H+rIj2F71kPDVnRe+e4wkAmMk6zTPqcyuBer1zxTGw=;
	b=C2gON06QoOCt9JY9W8w1ktgBEG0XDqNjeNoaeNWF+ZaciqLZ3LceSl31PdGNUTmuzNMSUL
	CflGLWTxGu2a0jKoAcC4/Y7A4fB1mMOdzFy+3PYQXQh1JamfBcyZuxYgTMLTaSs1or+r+P
	r/SIE5EBfePkXRIN9gCDC2O4/7TEcpA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CS2fqUgu;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EBA9B42DF0;
	Sun, 13 Dec 2026 13:42:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA47E1F01562;
	Sun, 13 Dec 2026 13:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169350;
	bh=2H+rIj2F71kPDVnRe+e4wkAmMk6zTPqcyuBer1zxTGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CS2fqUgueTRf8RDo4W1wjB6aOxycQ9d3aMOZz9aNNggK43w61Dtp0v3Lseh0bHXiw
	 4Hi+5M6vHTOjUMIv1gC2RkaalDf7zhUwd4y2NU+wmpZb1TA+WcgAwNkTzFzqPZCK2j
	 U2tfnk65pQxf/NOZTfYS2znZhOhXrghH885f0ZSAj9eXnW4sIfBsbzbcrioO8S5V0F
	 vZBKMe0x8I9UfjD8gq4NON0mSw/FsPJ4AQMACjCcp0euXfmnrm6A6iIQy2BjVzOPjK
	 cP44haWOH4urBmwsk3w7/Cj3PwX1mLrlTdpbH+L1ZRD01WUJOkaCakjO1r+EfCcSBF
	 PP74xl1Rzt1Zg==
Date: Sun, 13 Dec 2026 15:42:22 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Frank van der Linden <fvdl@google.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
Message-ID: <ax6gvorystz9ohV6@kernel.org>
References: <cover.1796764025.git.chris@chrisdown.name>
 <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
 <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
 <axmdfizO_6qL_Hgy@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axmdfizO_6qL_Hgy@chrisdown.name>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 077D240007
X-Rspam-User:
X-Stat-Signature: jf6ajisa77mbz7wp48yijftjw7yaaqrz
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797169351-596060
X-HE-Meta: U2FsdGVkX1/Ec8LcwhjQWtrA6RFuR1IK8ID9Fb+IfhckNGDil/Pdf9Lq1qp+YS1GKH6ZZ3J3OfTaCuTRFYKXaf3XHjsrmDc/P2cmA3oRoJYuo6pvPKqUMvnmIHwpHz8u3fqs5aO1gX3Y3Zi61OHPeZk1p3tRIOLuc/WHYBHSWNii1a3Mg9JTe9xZasDCJK3P7N/QoiGKTYW3/Cs0Qc1oOgdkYFRIDOZcl/BS1H5VMA7xu0A0uj5rX+21iABUwB+uimxWbjvXUTQmM6ZqhLN1IKyWaOBKJdt4kjI7he1Z5VsksRiFcaS+bJbBOvfya/l4PrnT/8m7n2CE2mrjEAUIg2WLTFXGCel7ig0nLFQa4p1f9oF+Wxin2urVn7WtnH/jPqHK5eJMBGVuzmzj2O8dtmig3BOXMk/gxBIU1f7XnhdoeAJlp8OiDpGnzTsvgWk9OaLl7uM44q0Qm/8gqLpcHMSuvReqVuJXkwQgQtGC9yCCsDrxxGvMH8vih2dc1/I/sQ32xxEymXG9g5iQHKLeHxruOEJ4PBuZFeXeVZKxCSpLroYuxg8Ojf2XNNB2BoLXf+7Qtaj4MhUIyGu7hUXse37EBtyn5yREqAr34L0HG1yqYmgNLjOVD6Jn/F9RlTVAluTti9aqCjJiBapSFtcp+N1/hu+mALuM6k1ZJNIBuIDO7pZiXfIiD8gNtdRP63jCHw8eEdHiEV198zotne29msNfy1MVl6mMVaapZcnqHO2P5J3Ho9juPAKKEXSoqRpi3PMZxCfyfBbi0+MQtI7JhCuu+0YRTIpe+6NP5tmQqRLxnqFIz7cyjgnAsih4WBjUPHJouo+z9IxKapWHkCE+X6OhOVEWrKCMGfzBusJ5U7Lo1wUDC9yo54z80o9j4t9oeawFK2Jytbs1+cJyXe3QD/2lI8sZ/u2/5DBXYhEFg3ExX3R54519GElSW+U/AF824nP7qNjLwRDkB2hSv3S
 NIAtUvn4
 gswosgG1BARYdQHgFWyjNFD9YlSzGeww397WmImU7Juf7dnT7NfKZqv+0XHz8l7bj/4ClmiUe/Jkwb8hgfOYs2R+V21zaORFMMLuer4V0/aKV1Shv0X10EZ0ZgQ0MPh+Mw8RfXvVWHLVKKUU/5b0P2AjGMFK95ouoVovorv4k+v8H9xzLb92aV4QLftp//FMyl3kCCDXN1QyMkJyjN+2aTGeL3UPIbG6ysKAQ9fMxNnRYcEgyv8mm65DQnaxOci09Nqt2hRKo13Weka9DzCGTa8lWCu2Cnq2miBzwHNJhQgenkTE4TagJt/BuB+fK2+dKNp+tn+9R8tp5pdIzlDK179CaWekE2p0br5RzsIpUpuGzWQXSORXuE9QsXaCA4qoZjaQyZNQ1kd/egwogt9zbg8vp1sso8ZTnja1u7pyyjrPrSx5jxQOnWwE4HwtPBAlrvVx+Cctxh6s6LpU8nKPjEfTNtU2SMDv9t6GnwLAJGC0fXXSxhn7OC/ipxCPJJsYzDz5k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Wed, Dec 09, 2026 at 01:27:10PM -0500, Chris Down wrote:
> Hi David,
> 
> David Hildenbrand (Arm) writes:
> >It's absolutely disgusting to leak these KHO details all over the place.
> 
> I think that's fair enough. I have also been having similar thoughts when
> working on the other issue with memtest= [0].
> 
> As an experiment I made for_each_free_mem_range() have the same logic as
> memblock wrt what it will and won't allocate. I think that would fix both
> this and the issue in the other patch I posted (although
> calc_nr_kernel_pages() still wants to count everything, so it would need a
> way to ask for that).

A side note: calc_nr_kernel_pages() has unclear semantics, gives really
crude estimate of the free memory and completely misses ZONE_MOVABLE so I
think it should go. But since it means changing memory estimates for large
fs and net caches it won't happen fast :/
 
> Mike, would you be open to something like that?

I think the idea is fine, can't say I liked how it came out in the patch
you sent:

https://lore.kernel.org/all/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name

Particularly memblock_free_range_flags() in memblock.h :-)
 
> For 2/3 and 3/3 I'd like to keep cma.c out of it too. hugetlb_cma could
> allocate its area with the HugeTLB memblock allocator and hand it to CMA as
> an already reserved area, which I think is what Mike had in mind in [1].
> Does that sound reasonable?

Yes, that's pretty much so. cma_declare_contiguous_multi() is a hack
unrelated to KHO, CMA should not care about how to allocate memory for
hugetlb.

I think that hugetlb_cma should use memblock to allocate the memory and
than pass that area(s) for CMA to manage.

Than KHO awareness stays in memblock as was intended from the beginning.

> Thanks!
> Chris
> 
> [0]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name
> [1]: https://lore.kernel.org/r/ahyAhyVGzXdrigIw@kernel.org
> [2]: https://lore.kernel.org/r/agmS5yZRflzN1M8U@kernel.org

-- 
Sincerely yours,
Mike.

