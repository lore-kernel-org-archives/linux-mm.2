Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0D2B606A337
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjFcDTgU
Received: by kanga.kvack.org (Postfix)
	id ADEB26B05B4; Thu,  3 Dec 2026 09:19:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8F446B05B6; Thu,  3 Dec 2026 09:19:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 957F86B05BC; Thu,  3 Dec 2026 09:19:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 64E916B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:19:46 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B73FC1A06AD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:19:45 +0000 (UTC)
X-FDA: 85502880330.20.4A5FF64
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 28C4120002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:19:44 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BjFcDTgU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307584;
	b=KaAqUrJkifrFRw9V6WNBq+uz/I8rZF7tgpVFNG05Y/WzIRs0VJlDs+ViFDYYrCdctWMCh3
	ximN0OTsX1flOcdVUQFMPPwQIlSTHCs13OMu3EiL6nKixWxk5OKnmNulzJiMvFLkrj5MMw
	s1wnqbQPFmCxFFmfFf5iKUK6YqJfvM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WCOowS1wmFKSbLweqq2fO+drGE0kByxdV5srNLAUDwg=;
	b=Ii/dsX3CmmKnzahE/BB8fRUQeqkNwl7u1cnmwVprlEdvUJuXO6crTWll/SzYpWO1zgLCj8
	A43/AgcPjgHfNmrEFljSutelD1oJZmdfXyu0W0kiK0+qwBeRU9QvNqnsRBpOb/TK+jHsu5
	EhfPfs8soxBqYbp5AH3o93q1rw/pulU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BjFcDTgU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFCCF61120;
	Thu,  3 Dec 2026 14:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FEFA1F00893;
	Thu,  3 Dec 2026 14:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307583;
	bh=WCOowS1wmFKSbLweqq2fO+drGE0kByxdV5srNLAUDwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BjFcDTgUiNvIVX0YfR3WSQfPyO6CnDEchUdhYBW9I3zxWRqpViSv6DX6BEYY4569M
	 kaBp7wQKtTCfSSDWI3C96r1OyFecyYD3hNkPPU3fN5+lqCrv7WGN+OnvFuG3oD5OhL
	 X1gWrl9w1fIZpvVufW9vrvK6qt0NRJD7O6xEY2co5+ZMlTW0FKIIzQ+giOu7lnASwv
	 pv9NJoDPJMCPLfTrjj6jt+ALR9YgVn+3gu6L6Hl+XagS/YwzitkDZ3yF5SoCSTcAhP
	 sPQ7/YYGocUBQ8aO9rs9JdT35gW7jrmckVgrpmt5k2gzPklsiMf8kfYI98kh1fLvF7
	 qVPj6p8+JtSiQ==
Date: Thu, 3 Dec 2026 16:19:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axF6cBIo90Xpdbqr@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261203111354.77590C3c-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203111354.77590C3c-hca@linux.ibm.com>
X-Rspam-User:
X-Stat-Signature: h9ypchn7focpsuekc5g86mzienh8c4dr
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 28C4120002
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796307583-350725
X-HE-Meta: U2FsdGVkX1/kEpVylvWV9/tdVE6nNWc8Ug6bWPr1xB9dxClkhORRRIZHkfRHmia0Iv0uD83NoXob6NMLt2OSi1x1kKwiIN3gmc+00AQFbFUN7RRYa9cJ3L+xpN/mGjCXG8faYPzunej5TisUDc+yAGqciOhDtojcsPFjlWSfvTdqrcZLFyQs+mNbmluh1WbTdOtO14m5wiRFS6ISgjYa+kj68drBw2FynhdICD4rtHnbNccqHnvA6Hs50Rx5DmRK+C1CQnCOL4+8kdGHq4jihvcLUnUQR/zwgGK3elSckT42DSkCtTkaJFFcgpJ9AB4QvgfeQh9lT2K8jibtSChGTbk1Cj0kl5lXrsCs0WvtkwhFJq96uYl23Dvy0g42Z6ryJ6acRAkn2JmlJAFFQqDayars0mjRmXG9xkANlAlXKPyWuPD2V2NY1j+xBI3U5tAw3UfqqP6x0r0FqqC+V4L0JLtlle1js3yZ7R8au3lGqnNoVwgTGiqX2MQlxE4ibgoLmEeh3T2LQRKElPIxNvH7KsYo78mxM8hIQcuDnbCg/WoQiSJCjB4T44g4wpgSFxH8AcWq9YMys0+xIScVm7nrr9REYK4KpkNSYCGD4/FViEx9DdJ0Q3385YXnIwH7GZ+pbqwSaTptk1B8zMeXabteky8G4qXoqZTPAYHD+ymQwHHaDwzJwccGoo/9KWxHbCbNIuJ4j5jYJQBHb3QyU16wWO+dl8ityWrlHoP/D9cYObtnngaiP1Wnlwjt5uEUJm4Rs6AI7qbagWyh7ZIbi/+b0B/yvMbQxJ6ofeFm2m/uT8rk0kAthB0U7Uqba4fJzUlO+3kN/GjpcDHaaZghKRZ7kY7hk4YLiy85NJnlzxZzc5+5Ie3LhoXJGsrn56KdIQ74WtCQUGCGGdiRZXtdx3Hig51/BPoFm3IXP6LDJELx0Ow9FKyvVWcKluHAfuuhpen1Zdbz0weW6Q/ilEjHDsu
 7TIb5zft
 u1nGZKIaRdFQedGiNuZvAakGmir7HRl3PKMcB0hkp0o6G1UE2o5tZ1GXiRCV/GdBDIZb2rH4tTDORO1KwuNqLRVHTq0Z2dioQBNOhnyfgZlxvFABDqf1GIRSE7QWOhY5kCCDQ6gsJIG1ovGk7T1cAo4cVuTZ3S+7QfjPrf6Nclcm9w3iGmPFtrGsGbaMBUps9XQ9BkUjWT25iGV0mG+JcBTvIfQ1OWJrwkHTht3z1XJ+Hj0LYXhNgKFIUj9OHTTtGW+NOnk1Ecmuk9b+Uh3z/K0LBA/w3Iz+6PqRsf9XwREPTtedSQtakrKGX0pCKeTbaJ+9bHfiNOdXVMPv2bjhU+z+ooGGPJFwtQTIL/vEXefbIWoszYCjPQKaHTxpK2uqnt0CC9bHHycitnjZJMe/sJqbxyuGdQiyWdkK25CW8C0QXv+h1fOenif9uxXoauoPz5/d+gzOlvCo9kvGbvWkrqwb/cf/En/6ankNk9chV0pqMGkgWRHSXSpQmEuCePo5pHS40+MBr21w8Ol5SIGtTP3De7Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:13:54PM +0100, Heiko Carstens wrote:
> On Thu, Nov 26, 2026 at 01:14:13PM +0200, Mike Rapoport (Microsoft) wrote:
> > With the generic CPA core in place it would be possible to:
> > 
> ...
> > - enable collapse of large mappings on arm64 with BBML3 and on s390 and let
> >   them use EXECMEM_ROX_CACHE
> ...
> 
> I just sent a series, which (hopefully) adds all the missing bits and
> pieces so s390 can use EXECMEM_ROX_CACHE, and enabled that too.
> 
> As I understand it you will start (more or less) from scratch?

I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
towards starting with a fresh core and moving architectures to it one by
one. 
 
> In any case I would pick up the s390 related patches from your series:
> 3, 4, 5, and 45.

Yeah, they are independent and 3-5 actualy fix some corner cases :)

> Depending on your feedback with respect to set_memory_rwnx() maybe 46
> too.

Let's keep set_memory_rwnx() for now. 

-- 
Sincerely yours,
Mike.

