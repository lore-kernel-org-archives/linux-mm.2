Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBD4C606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRWTHD23
Received: by kanga.kvack.org (Postfix)
	id 4B5D56B05BD; Mon, 30 Nov 2026 11:50:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 466476B05BE; Mon, 30 Nov 2026 11:50:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A3F76B05BF; Mon, 30 Nov 2026 11:50:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C57496B05BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:50:24 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 48AEBA0AF8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:50:24 +0000 (UTC)
X-FDA: 85492373568.29.B897288
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id A981340004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:50:22 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LRWTHD23;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057422;
	b=M0rO7pZG00qrBldfI2nOMEHqHpiUNvqYLMadrIpXNnZ/hPyHK7rEsdWZXdbEbwZsLo1HHH
	FU7AHbsA7iK5aG/434JdaJ6H3oX6j6i+S4hlw8jkHl43K91ZOQOlLU2ZjaOAr29jjp7y+N
	fJxrd9TiPNRha0ufuBZeiwQvXJ/7R2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=To8CGwoGAOUvApsh9xYq+t6s018d59kmSxmVUFs4IeA=;
	b=e678Lt8SMwIn+02O9MESloYXYqFb4TyK5CPkdXd4semVDKrkbgDOZPgNMra5JEa9dcoE+b
	/INlD67Jy92A2Qty3jh2MzszN8HERaqkv930IqHzYmSjOJA/lImPOPq2Zlodv8rt0KwG7r
	evuMaRbPyX/xkcCdANrl5HuozwDwT8o=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LRWTHD23;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B36F611E6;
	Mon, 30 Nov 2026 16:50:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D131F0089B;
	Mon, 30 Nov 2026 16:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057421;
	bh=To8CGwoGAOUvApsh9xYq+t6s018d59kmSxmVUFs4IeA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LRWTHD23VHSmzreXFXQYvmsDU6HAjuoiy7kbwrHbnyDOU8It3boO7tzFO7CDuNKBp
	 LRYf3NZvzPlWvM6z1tleTQYSvqGbwv+W6Io+2Ketc9MbM3Yn3rD4rlbpuTt6gPjeWq
	 NZcKGh9KVWdCJT6rLCYYkGk6+dkfv36w78sBsJ9qGlSu0lPOgnBuvHirU2H22GIvVu
	 nIdm4zQFF7ksgVYvsnP+iQ1vCaCicE1NZGeQ38c6vPK20sQkIwtaRe9/8s4cqEQ4BU
	 xahzqAF8r4zfckOXC4d1E4clXFSE9xV8ifZimYsmPb5nX6cTGJ2f6Jnr6Yd2kDHIW3
	 KFpLWTLQXgHvQ==
Date: Mon, 30 Nov 2026 16:50:14 +0000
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
Message-ID: <aw2pGNHhf7v0Odps@gremlin>
References: <20261130125301.211855-1-zhenwenliang@google.com>
 <aw2eTbXIkgot0Q14@gremlin>
 <3914f4ac-6985-4ec2-abe7-1c4d2d4d8c1d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3914f4ac-6985-4ec2-abe7-1c4d2d4d8c1d@kernel.org>
X-Stat-Signature: i1rsttcoc5zdrwdmuikr38kuzcqp94yk
X-Rspamd-Queue-Id: A981340004
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796057422-949788
X-HE-Meta: U2FsdGVkX18qDhKKTsT9mQD6Xv9jwuMZjbvPz1ts6v69ijRcAuIDtc5lAP/9rJWRVCT1u/8zjasRE0hIkXkrIwG9sfPgv5RirJg0xK361FnVdlQ3KxlJ3y4tFcdutNLQYRS0IcUS1uXZcRng2PMbZoMNGPoSBNiJMnOHGgcPGLBzlkOVMnBWRxQ4vcfNruCFBrnrfBrk6XDn/jAPlvFh9aXz/rvhH1bs4v2LojIE3tJmQ0CDqiX22bgvh23d6v8dljH00Kirh+RX6fpAtdUEWXuyVxeCioh9mmm/rY5S3aC3vpXZsQ8uFSoHzy21viwAk+n6K/LRtqol10N/GzbeSjfTLqoPZJCZmB02L1pKkvuDKuN7Sanafo/tpLmhwo9Otf7ReIaZJfHSJc5gqX938f8uriZr8tTQc2VQuRhErFPCDizy648IKWOIAn8Nm2guQeF5zo5l8W+7LD2OBc9Rat7PPhVQNYd6Vo+1JY8RCq4PbaB5ABPiUjzoNcXpDmrztY2BDpxem2vIaiV19k4IVxVcuPTBCZmwZEmK5itBxp3RBhyrmORSMB3TLINZypCQ++K1B7AU0I+G95mmtDGguWhscZvvfUlyg9DIixxN6VB+HelJhK9kEj1yMDslEGuUsMpV+jxPVUuRDTu7mLpMmJFoyVW6spahNJRjYy3k/PBpbZMqQwzqq6XDzboOdzYHs72iJFkjQx61Y2/tEZOgd646QvkTi2UES+ix1EjbG+LoY6Cp6SZhwV+Hku0KFW9jZigAyyuViNJruBWDzpORBrNn7ixhHbU60qnOOwcu3H2/EHACm7nM+bAoYnJ66owbt05jBq3E64ObggP5nl09Nn7wXNwpX6MkUtyCXo4TlpLQk29x0gCGaU85O/aGLf0zizdwCjFAh72+4nI2E2Aa6uW1HiTPwPktpq4IRakDUhBaUdLiX5ZJ6bziAH4RWv5mdvsgytsYozPipR3gcm3
 +MdIhVD7
 EYRwFhcv0jAocZ5vFL9IlF2XAFjirGuC4UTLGC1gwowwzTk+rpxv3qsQnydWL4XJo2ilWLkpVn31M8hzuTL4mH6ihbDNaJhkkjaCcLKjjgb7OhztQF9dJ7tAGFmZ2mxRVhwPy6sv9LEG/Q4Feetdwfv8w8K5mUtYnxfM12JYJ0oAJfS/sFBjdY57JbyZewp1qRfaMN1ARGjfu+Mca/YLNy+RZvj6wxDJwd43GMSjkJkjX+y+mHd+FANNrsxPPcg3f+xZ2t+lRZETRuFPi6rHurc5w4z5aEYI6nBLkq69PjSngBwCIvHDyw5zi7VxHMT1YuTdzCQq7ojK13gVvvipcXt3rZMs0xjj1rOEahp2Z5PEcY2ABivZcLGBItxUB5sbu428kmmrUsJYcyVZBx0WB0uwM2sJZ9GvH+xgOg4e+JLrTb1uoxkp4llwCZFQBJuPvuwQA4Eq2TJW9LpJuEAGezjpVPAbnMpppj3HCz13rfuWX93Wgnq0aekiMSOfbjs99xqL1A7DrDoxBfehRBNCsh4d4pXGn2Go49M079tFK2+krSDvM4auVlQWeLZv31aaj3V7l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 05:48:31PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 17:06, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Nov 30, 2026 at 12:53:01PM +0000, Zhenwen Liang wrote:
> >> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
> >> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
> >> huge_zero_folio, ordered only by a control dependency. A reader can see
> >> the flag set by another thread of the same mm and still load NULL; the
> >> fault then falls back to a normal page. Add mm_flags_test_acquire() and
> >> use it for this test; it pairs with the full barrier of
> >> mm_flags_test_and_set().
> >>
> >> Compile-tested only.
> >>
> >> The problem was found, and this patch prepared, with the help of a
> >> formal analysis tool we are developing that uses AI assistance; I have
> >> reviewed the analysis and the patch.
> >>
> >> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
> >> Cc: Lorenzo Stoakes <ljs@kernel.org>
> >> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> >
> > Little annoyed to have wasted my time replying to v2 only to see there's a v3
> > already, and also already taken, but anyway.
>
> As my length comment in there spells out: this can be yanked every time. I
> applied it before spotting your comment on v2.
>
> So let' please have a v4 if stuff here needs more changes, and I'll apply that
> one instead.

Sorry I'm extra-grumpy today... :)

I thought you would be reticent to for stable commit hash reasons? I guess you
can keep the commit hash but still change things like add tags though? Or no?

--
Cheers, Lorenzo

