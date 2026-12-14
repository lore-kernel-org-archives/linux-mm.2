Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5FF1606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4dRZuHn
Received: by kanga.kvack.org (Postfix)
	id C18A36B05B2; Mon, 14 Dec 2026 10:42:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA1856B05B3; Mon, 14 Dec 2026 10:42:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A91086B05B4; Mon, 14 Dec 2026 10:42:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7D4876B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:42:31 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 248D81A010F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:42:31 +0000 (UTC)
X-FDA: 85543005702.18.DEA9835
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 895E91A001A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:42:29 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k4dRZuHn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797262949;
	b=aGKWTeYtDK4GRLCgYOL/ToV9Tba/3ypaYX2Fr6nQjFjf4ft1JVQkF1eYV1Ernv2joo16MV
	31/UYkfaaWIMmoAQmZph5BgokiXXwfNK7Uq+2LO6BlLpuNf+JXKRdBwmth0rbL6eMvzh77
	0Bc5lRDWBVYKBRPO+lBJ7/b3YG0ZOLw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797262949;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uLcvJHIAJTXxUtM7fTbMY1FoxxWIrRwptmx6J3/7GEg=;
	b=j9wqhrPfMKAX4Z7OxVjO2HFVmdKcNzXvz/IkxHK47RvaXxciBA5ECo4Kmz4cUekv6IWfpq
	LXOVSo/ZV7XiqsVqLzoWNzv0KlfsaOFQLZwgs9srtRhQZaLZ+t4OhcU6TssFy04DtJMKr5
	M0T5vdqqRJr+0Racez2UUWsgtpxCDdc=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k4dRZuHn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4310D62091;
	Mon, 14 Dec 2026 15:42:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1AD01F01564;
	Mon, 14 Dec 2026 15:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262948;
	bh=uLcvJHIAJTXxUtM7fTbMY1FoxxWIrRwptmx6J3/7GEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k4dRZuHnlp0HjPu+/u9iCtyxnJSRSSvcNLYdFpt3eKMkoqee977B1f0NOUHB8jvn+
	 1rgqj/suyN8EvvnluuCzQ1z57MVDTAlCKtD8nYlKorWCHedkg/0g3sDhtiUNAZK4Cb
	 kFZ/kzkC3nVmMqMFbRHLKppE5iJ127Mfln4wBeJzUhZF5z4pLt9XGzioAyQZwKjay6
	 Yn/QnHIkSJdbiGtXggaGnSHdMAS9d215x1DsKZ2y5VeURAoCjWFwdonX30HfLL31/0
	 9GNpZpFi1OOrxMp3FtZR7bx4cjbuL5+zSOQM1TYL582VnGJLTe7tFlX7t8bKq6lkFK
	 MnDMv0QMEv2PA==
Date: Mon, 14 Dec 2026 15:42:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>, 
	Hirotaka Yamagata <hiro@pisnp.net>, akpm@linux-foundation.org, linux-api@vger.kernel.org, 
	chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	cgroups@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, 
	ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
Message-ID: <ayAK8nY1eVuuVirb@gremlin>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
 <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
 <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
 <xqkqu3f5bmi3y22qmeoa3skp276qume5xv2tyjgtf6idoii5fe@ygzofdf7f4uz>
 <fdfc40cc-236b-480c-83bd-6696e7447e58@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fdfc40cc-236b-480c-83bd-6696e7447e58@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: aopp97ur4yhiki44kk3sd9sbxkcnjjca
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 895E91A001A
X-HE-Tag: 1797262949-55911
X-HE-Meta: U2FsdGVkX1+PbCWVMGhqkOrAOPJZIr1P7rmK6h58TYspxEri264UUwRnnrMVUFHt7HN36Y3vZkX+qecV8bk4M7eaAOxBvEb8ucBjVDe92TYo0gGv6BQ2KQEC0tHkeeFIDz+9R8bBiQ6w63VYoOeVU5Bwk5BZNwpghgwCuIoodYv0QC5gxHSWjCqteLKFnpQnQ9ChHz0193+kXwsaA9VyCEa3GaCoLHkKExU/Ihai1/MzPGePJJwNBjS4gnnEi8C3j++jK8ZPwjRENRB0xBOkmaSJW3xA42AIlvpDhYVvA/w43X8RZtA4MOHSZxO784kasn4G48OtJ2AbCGefZUbvlbIc3ujrY5Pt9Oh2T8ns4BNPDcI4sepUFyMTowSz4mHhOzRhtInUyJOkxgJMo+FrX1ac5z6hoDm8FX7OxAZUJmJmSvvzLelJESG6ad0IOn4mam+4qLfmfM5yCYo4rLp96GzXdZCyzx0X/UZ9m6bnHrKvYbBVOZwIgZ36kBgGhXrzT2WkHdZo8JvGc9cTKxHU5h1rW6x9QY249v2gkwzdYfUX0896qO2vccs+jAMsdWxL+65V4RTEIzS2D6kgXUMAjPji6oZ5kyVziYuF41b09nMwaWaiAGmqr8k/3WSjrsRiLnxdx8KjxQJ4W1RNm/DoFOIHj5wzOkrdqeKyu4Pl9Y18H7VM+8RDrlhqPCOYWYBGNGBh4mO5cLwAqGBvqxUgNwVfLcDxRl127nZ3EoX5UpYImTcJnRAeYaMDhc2Vr0f2Q6dPgYRSpYF/ZLgdnbOrHazjzGX1ZDn9UNfRsKfeNeFEgdkw/+ZNZChvIZmHHTjv2npQNVIvmDz0tyNbNHHohdeh1fSMyHKs3yH21Gih4//k9ZaYEl+JRkxJoasYHF8I1z1Nb0TAdGjjpWAf7v8Zinth9wRpy/k3Ev7FQGIMrpnrs0MV099o406OfN3YJqoLp3w/yNIundHfTyuf3Oh
 tcI/07MN
 XHEWcPt7cgtKvzNOwcjdjIfQbwoIEt/IHBZSuksqaXr/YeuwJD2dZHE6hQ5jS+OXzOnYsayFrX+Wg41mmJviIghrAgqG9FxfjBSjv+BbarACltpuQP/RNdKWCaOleJt4s6eEgfNp7wGfSjuYJ+G14oCXVsyaZ8lB5vaF2SLHIrGcdqcZ8Sp3CiRGXbOiOR3eATJp1s+Kp0/q4XGZYKCa/ApHFuvJvdvS9+J+dEXMsurQKZqU1S3rfLVB4e6oxthAjwOXhLtO1Plvxu2AYb3D1mzheP1AuqrH3EnpENqCtko6PHL22xFvGZtvwr42S5IWF0uoYCPWEV7HBOHKFTa+vPi1ozV7yyv+AV2n7HAN0ZB1wRzBWCEvCQlCNEM3r7ZNe7NJdMc1IDFgCon/FpsZHjQu3iP/6jJhDWGYEdXxQcNKLBTIN7+GV96isSIHTUrZXrKOuMlSaN1XhihwAcWqT2AzsIrCFIJbokRS+ddGGqVUmTEIix+3perLG2dyAFZ3Gl7SQflpySXk0MAP1W5lcWQFIww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 04:55:20PM +0100, David Hildenbrand (Arm) wrote:
> On 12/11/26 21:10, Liam R. Howlett (Google) wrote:
> > On 26/12/10 05:58PM, David Hildenbrand (Arm) wrote:
> >> On 12/10/26 15:38, Liam R. Howlett (Google) wrote:
> >>>
> >>> It is, sometimes, but not with threads.  As ASCII tables are awesome, I
> >>> will now use one.
> >>>
> >>>                                pte dirty   folio dirty   folio dirty
> >>>                                                           + patch 5
> >>>     64K                              922           683           490
> >>>     1M                              2902          6493          4089
> >>>     16M                            38996        102127         62346
> >>>     64K, 3 other threads           10303          1377          1003
> >>>     1M,  3 other threads           12191         11341          7440
> >>>     16M, 3 other threads           65322        139170         87777
> >>>
> >>>
> >>>
> >>> The pte is cheaper for a large buffer in a single threaded task, but it
> >>> costs a TLB flush on the next MADV_FREE.
> >>
> >> You'd assume that if you unfree that you actually want to use it and write to it? :)
> >
> > I guess if you want to use it instead of make better numbers for ASCII
> > tables.. ;)
>
> ;)

Yeah I think this is best overall, both ways get the lazyfree'd range to be
not-freed, but khugepaged will collapse a pte_dirty()'d range (not dirty folio
range if pte clean), and NUMA balancing will also not skip if pte_dirty().

So get some 'bonus' properties too that way.

And yeah, the flush might be pricey but obviously as David says you would expect
somebody to be wanting to write to that range afterwards.

I guess there's also a bit of a philosophical problem here  - if I may (sorry
:P) - presumably MADV_UNFREE has no way or rather doesn't at least see value in
failing if it encounters already-freed parts of the range.

So what does it mean if a tree fal... err, a range is 'un' freed having been
freed?

I guess as long as you manage expectations - if there's stuff still there it
saves it from lazyfree, if it was already freed tough luck right?

But the invariant being that after you've done it, nothing more in that range
will be lazyfreed.

Actually, how does it work in terms of ranges that are currently non-present,
e.g. undergoing migration?

Because if it skips those, then that invariant doesn't hold, so I think the
series really should be clear about establishing that invariant.

For me I'd find it very confusing if I marked a range as 'unfreed' only to find
that some of it got migrated, retaining lazyfree, then got freed later.

I think that would have to definitely be locked down right?

--
Cheers, Lorenzo

