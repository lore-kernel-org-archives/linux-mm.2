Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A375606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmtGUmHs
Received: by kanga.kvack.org (Postfix)
	id 9ADCD6B05B3; Wed, 16 Dec 2026 11:59:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 985E16B05B6; Wed, 16 Dec 2026 11:59:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C2756B05B7; Wed, 16 Dec 2026 11:59:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7176D6B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:59:07 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 17FC71A0A3E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:59:07 +0000 (UTC)
X-FDA: 85550456334.16.D1FE784
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 7D104A001A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:59:05 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fmtGUmHs;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797440345;
	b=TdkwQG5tOFymyrErGqr8rN+XRanIeJWykQ7L99fVNQuujEUuo+e03I8caKJFtmkgmA6YTj
	gdxVBTsFDVjcW+fCxLnrFQS51yRbTg1BEbKrcf2+K3EzurhF1S3psPWl60/TOau0e1De9O
	crLtnfIaDtnicIswFIgxwyrGpXhb2iU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797440345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oxp3JXPQTV9GonnGJvTsadeFitThb0Z3lBD4HmiJtg8=;
	b=CPjCkab/kjC07b1RDMpo8z6LyV3QXhuQOGx7nBYxgqEkfwxgi3R0giJtOXQ3EWUaZsbA2l
	ouwr7bgB2fUXTLx/rQKnvyVJiRRbIQNkJlBiIqYHk8HUO6ikAmp/U7Q5Jm1SnmkW53FiPJ
	NbkSgzqGdd9/YJLxNzIFVabbUBCCp4o=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fmtGUmHs;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A6CE4448EA;
	Wed, 16 Dec 2026 16:59:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B1F1F00936;
	Wed, 16 Dec 2026 16:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440344;
	bh=oxp3JXPQTV9GonnGJvTsadeFitThb0Z3lBD4HmiJtg8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fmtGUmHsD1FmpiJP9MXiAo2yVmPN4hwsz9rSI7VZ/LkIkuFnjaD4PW4smLZyvcxx8
	 Gy4J57E/V+EuC/sV6Cq03G0z5zeAlp3twUPT8Y1jHacc4fpv5F7jR53kDVsVQGNNRH
	 1mmCjFWQ7ADRurAtMAt5AvrCklRth+43Xsk5fXA0ezgLfCL+j3/IWzaAYnro1KLNP1
	 lk2VFye3Gdke5RJb8mioDdZcTpIMOsdCuN+qw8veFOlFZehylZRnb133lrT2fD4lid
	 juF1h8jgB1omlUhkVrPngTkuR3ySBk4FmJMbV/HdLQnrVT3E6OWZaxxxPyJq0fOd8t
	 9GZt4V+o54gHw==
Date: Wed, 16 Dec 2026 16:58:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-ID: <ayLDEevvqDxODwgw@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
 <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
 <ayKqwb6grRyYb9O2@gremlin>
 <0faaeae9-8d48-4953-9807-5c38a51f909f@kernel.org>
 <ayK77pNp1yj5vukG@gremlin>
 <5eea7de9-9765-415b-b0c1-27476aa85b9b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5eea7de9-9765-415b-b0c1-27476aa85b9b@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7D104A001A
X-Stat-Signature: jdkkx1on7rchtktyb6tnuxemaqheiy6h
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797440345-634164
X-HE-Meta: U2FsdGVkX19TBH7U4u7aZDPI2z7MF0j2EXU41/hrBh9PTm2oRq18zdyL3X8RrnV5ESRjUKGgFoi+6hIQtlJ0rBmLlxPld72G6y5axdiTZDQ8GERaMQk2ec1smsIaBX+Vj+AyzGKyl2KPUlPDVIqEudTPMHuOCcujihU3Ku8rPhNEihw+eImukPwY2RCTzgZsYErzk2CQZ6MFXGAls6iGPX0aB15FzsktjTAB6YkEtnnmdfdJfGiIePT2BoPk7NDgTEAYXz0KxtI34oDHPKzs4ywDKEi/n6kO+FNqB+EtIj/gXSUNuYphX5Sde59V2GiriX8vgHXbWWkXnFrLYFhIGwmXDceXqzSCBo4Rq8pkhlqlsiIxMsVjTzX5NY1NK5/CnGSsNTfBGsL0Fa/C+5N++XFqaSyCjZHVZIHRXsx1UBA3rysDVtBWh3wSzLkv70CBE92A1XKGpNDs6w1ARrQCFp2rgTeeIl96Y1rWiYohGNNcvP8EJXh1NjfP5kP3w9ZcXtUmGGAiVTvNuySU7gwnsepos41F0GLNTKe5CSeE/s1c1xUAgqfSzIUPwteMQIHI7Z2fyNSEsUY/99QePqJdoIkL9zRtoHSUmlixXBR8Iulypfj6avUvjZ38S3ONIS0Tb8cZ/ZeTjYujeJQc6Hu0j5fjZmv7xt915UpmyBbDNXOdixkXKTtezNQYVKqTMaAnwa97sWbIfVK70a6iv3enKH/jvusbkVxXCuwt1U9B3svB1oyABobZScTArmt3mmOJ4hu+G3Iq5nQCSfYa5NTsfXOyKWuED8PbvY59TK2S+IishLsBN5QU15yDxXp89QER7894lplmr8W4K0htrgG0++wprmbTZdVlOJn83D4SIZw03mY2ypfS0a4jsAjdHUWBy4jo0h153OxiUamCpAQB4rOHjegX4HMc71po0rU60AV/aJqceceSEcDgiLx+A96y6WdMqXV5tnIrfb1NX0l
 O4dSllKr
 gyewQmzJzOls+ozvUwQ0lgcLP9b4BtwBXK4S49sq/rCjZIaU859c+MMgW0lXmYtL43n/V3Rcw8x1FzqvgIOmePULuYTlIUOhI3Um2RTd13w2sAWdPAcJErghGzQr0Xn5KKhYyzx4T2pSkW7yT6D/+97E5EFsBfW2slVi/h4GCGhTubINt+FmkCW+SVdUxlmTGv1BxPh1cesfrrU+qZZJUwsGu52ZN9h5JMRjT3L4rcXI+54SfSClrRV+Ojv+qzoBCRfMDepXpSVgFkhLWEEMMspvtbO1lT44VjNtpXRGqk6+dJl8UmW5Fjz8AGP5vx7XHcpyxAeqLQsg1G1aPPTbtQlYigS3XmmyWrh/QfQzF+emeORfrwwiNC2VAnpthdn+/uU5uIISPGWjNDMAaHugprV41VjewcT0rcPOg5gE7AbezeeROL28/ohoKwXH9/fEv4P4T1pfHNAymLoY9wsQaABfRei+gaXGTzR1R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:55:36PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 17:28, Lorenzo Stoakes (ARM) wrote:
> > On Wed, Dec 16, 2026 at 05:22:25PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/16/26 16:14, Lorenzo Stoakes (ARM) wrote:
> >>>
> >>> Ack, no problem!
> >>
> >> Essentially: not trying to make Linus angry by sneaking stuff with unstable
> >> commit ids in before the PR on Sunday :)
> >
> > The only Linus I care about has fur! :P
> >
> > In fact, I seem to remember you asking human-Linus to pay his respects to
> > furry-Linus yourself?
>
> You mean we should let furry-Linus send the PR ? :D

Yes, are you questioning furry-Linus's intellect?? Because I can tell you,
he managed to jump on the table after only 3 attempts earlier today!

--
Cheers, Lorenzo

