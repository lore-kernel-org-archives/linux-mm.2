Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCBAD606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oy3uA9qm
Received: by kanga.kvack.org (Postfix)
	id E7BFD6B05C0; Mon, 30 Nov 2026 11:51:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E53F66B05C1; Mon, 30 Nov 2026 11:51:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D904D6B05C2; Mon, 30 Nov 2026 11:51:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B6F776B05C0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:51:13 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5931FA881D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:51:13 +0000 (UTC)
X-FDA: 85492375626.03.8360BCE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id A8DA240002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:51:11 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Oy3uA9qm;
	spf=pass (imf11.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057471;
	b=xDSW+nmySZH1h7LkYXGsE7TF1KPjNruL3FGiMuXZBwHD4j5S9HejQBSvNm2PATlcoo+Vfw
	YFFDXjoyZbhsWSMEfOm3GMjVR2XLEUpowji93PvigJ/aQm8eo7nf9HkLnCzfnM4cvvKl+4
	o7ETsH1BTo1+trQYr0cSf/fSPx8Uge0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057471;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mr0DdCM2+Cn0KEF//ejZjcrsUgv4v+RZVrfBdBlEOwU=;
	b=q/3SD5jQ+otca0+H77eSyOdFQYcyk0q4xXSxX4sqk2BisKzKVSMz7o0qUOJ1mKQmyx+dWq
	xIkgFM+I1oStNF6SMF20U9tyjVDEO/e+iwpfv4IH6XGPX+7p6WRzO9re8PfD9AS7TzxpcD
	w7zxwdX05y182R8prBGD6VIh3JIGRwI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Oy3uA9qm;
	spf=pass (imf11.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F148040A19;
	Mon, 30 Nov 2026 16:51:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5E71F000C1;
	Mon, 30 Nov 2026 16:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057470;
	bh=mr0DdCM2+Cn0KEF//ejZjcrsUgv4v+RZVrfBdBlEOwU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Oy3uA9qmZnmJIU681yN38s5mfPY67FmpTNhC6n3Vwoc2Ax4+SuRWAHdOiVs4dfOmD
	 5crc36k0WdqPIx0P4HPc56l+Sw+R7QJW6IMt1/qqrQx20kJkfLhjPvIHZ79Ac4cQfL
	 5m5/w+Z27uvH9HWHMn7bOIDCCgod1Gzs0BAA06wa0FYPN+2UPtyDxJzMa98sJJxGGm
	 yvm1l93P5UUmUph/wz0u2ii86Yrqoz564QKsuqs7/BjONONVTmSEO/ESvYCF2ALfh2
	 4xYzp4lG91sZGRjiCcnQUN7Fx7hhOxO7o9pfByrE/TXq7DTyupoubiM+NdwdFMoQrK
	 wC6bIM09dvXkw==
Date: Mon, 30 Nov 2026 16:51:03 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zhenwen Liang <zhenwenliang@google.com>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
Message-ID: <aw2panI_2uJs2NqT@gremlin>
References: <20261130125301.211855-1-zhenwenliang@google.com>
 <aw2eTbXIkgot0Q14@gremlin>
 <3914f4ac-6985-4ec2-abe7-1c4d2d4d8c1d@kernel.org>
 <aw2pGNHhf7v0Odps@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2pGNHhf7v0Odps@gremlin>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: A8DA240002
X-Rspam-User:
X-Stat-Signature: bf8ekkzchcsm1f685xya9kie4mxsf4xy
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796057471-656490
X-HE-Meta: U2FsdGVkX19o/QLbN+H9enx8OgmASz5b5wzY4/Ifi90IE8TM5KvLuRfqS3mdjOwjM2pJsck778grCvJkkh0zhC8dOu5WnqGeGUIf9AAi+hzzA5BpZPJiA8Zfh6pV8TKnPk1l7gPhWYRgxj8J82UpjHjqHI8C+vAMPmWYD7BlmSnWeaVhIIBL2x1gllypy8NWlf0+/j1H2g0iwNafD9BkBt0ZhXJG5t+IMkdDNl8+eKqJvyMChNMm9N3BOkJzNcWo9nHOILGcReXpumHQoMQ3Xm2VsxGlkE41aSPXN7cE/yi+4+odjvxzQf0bjA0hD4WuqShqws8Rbm0J4mPcHB/SIOoSdS7v7KOLR0OY7dLBOZ8/1YkGVFz/GkCgP7YimEx+OG+Rlqc6D0OE5eaTVdeSkIrdgztUTJboOUidK4BVxepVvWqXxhuAiWrfnv6W6Ad5jbbbWBF/RPxFZhw+a6SQXdHVqqKZcN1rY6YBgG09ZjlF5QlTdSqvlleSNp89WaAVWZt1Cm0xvPfX8MCjr8+drBFmC3ysxkEWHL5W4measULpv18AHHbR63BW4qIRWyabJJiIveaGhskgKfO0QT7/3TBijUfjSowbanR2Wqv9UFa8jrvwYvjkb8tSb7nBabMdE+XvU3DmywSzHIXGZ9oND86y0rMsriwVwIs4fzaPoJHnn8g5FcHS6Bd1BhyFQ77aHA/82qOTgKnUBW81/niYT3wVFdbwAVAqOOyWetlbPvjFDw1azSa4BS3Vu9JTd0FrjbinJnGOzhOA2Xl6wyc348Cvpu/R7uhk4nTCNA1/E1K+hvFdM30OIDhW5OZpRWzFVVQE2uL3WZGg6C4EFuc9xdwKHWed1LulvdgDT7pLcu2VEzSbpVcqvqrlm8VHQWhcQe+mWCQewCOhDvLtq/Mfr8woRI1FOjnBWhRktYFaoMLtcq1tByYoa2miFw5ANeFs3uDF07sgprCJuURZYuD
 wIyutk1C
 esOGzAMcOT8CTVobcEmgNRxK/YW20YKJJrR0LPwn7gLKklF4BcQwVK13kF4fm9oAxN/+WbvKo05N++bddqZwDG8+8Qf92c/f+yDy6nv0ruo3u/cC3Drzgt0/NniF5PFbgsRy+rgl29kHHwwr00UhEOaEaxW+d7OpwEQr1lHcyRPfiEgB3RuKZPWSQWdcGmZdULblxTtvxjfx3I06ck5QeYoFhRJ57Ls7+C6Vl6gnzY0A7MCYNbATGuEobgOpm4KqgwsGG6MvfTxUpZ286E8cgphZ3/VWkkNvvuz6+CUrPue6qyQhXh8USRXeNF1fhlBEyJQgJTfOymAKZquq611D2u8qk/hZHRbzEeGnM5hKI+X0hki6TjJ7enI914RJqYaSUbDPecCovrOpqDDegmYJPruVn2zr4zcIypVzNx9ojOoDjOkFB8ki5C0KAKulsJBoezKIkglDt8Z4QTBQJwLAEDnPNVop4lrzBdnzn6z2X4hDI2/NvHV4uW3U7WcgAIbvZ0Lo20YHOAWhyZphTsl+vEEpjbiTwih+FJbBophYyNPE0AEDzm0GBhb4HJ2AzBmWAjG4/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:50:14PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 05:48:31PM +0100, David Hildenbrand (Arm) wrote:
> > On 11/30/26 17:06, Lorenzo Stoakes (ARM) wrote:
> > > On Mon, Nov 30, 2026 at 12:53:01PM +0000, Zhenwen Liang wrote:
> > >> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
> > >> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
> > >> huge_zero_folio, ordered only by a control dependency. A reader can see
> > >> the flag set by another thread of the same mm and still load NULL; the
> > >> fault then falls back to a normal page. Add mm_flags_test_acquire() and
> > >> use it for this test; it pairs with the full barrier of
> > >> mm_flags_test_and_set().
> > >>
> > >> Compile-tested only.
> > >>
> > >> The problem was found, and this patch prepared, with the help of a
> > >> formal analysis tool we are developing that uses AI assistance; I have
> > >> reviewed the analysis and the patch.
> > >>
> > >> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
> > >> Cc: Lorenzo Stoakes <ljs@kernel.org>
> > >> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> > >
> > > Little annoyed to have wasted my time replying to v2 only to see there's a v3
> > > already, and also already taken, but anyway.
> >
> > As my length comment in there spells out: this can be yanked every time. I
> > applied it before spotting your comment on v2.
> >
> > So let' please have a v4 if stuff here needs more changes, and I'll apply that
> > one instead.

And v3 is fine just add my tag thanks

>
> Sorry I'm extra-grumpy today... :)
>
> I thought you would be reticent to for stable commit hash reasons? I guess you
> can keep the commit hash but still change things like add tags though? Or no?
>
> --
> Cheers, Lorenzo

--
Cheers, Lorenzo

