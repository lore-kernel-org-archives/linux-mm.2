Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8713A606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr06h3p+
Received: by kanga.kvack.org (Postfix)
	id A72BA6B05B4; Mon,  7 Dec 2026 08:06:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FC9A6B05B5; Mon,  7 Dec 2026 08:06:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EB4B6B05B7; Mon,  7 Dec 2026 08:06:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6BF1D6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:06:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F1923160993
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:06:07 +0000 (UTC)
X-FDA: 85517209974.28.43D0D8F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 44938A001A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:06:06 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xr06h3p+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796648766;
	b=ZBewEA+p7+PS59uOGZ0u2cw7YQuXpBvS8NZOSr8OPNmWT4BSlSeMeDbW59u0g+IEo/P8Rf
	MCrXQzq3X04+xQ5tsS2bXrv6WFMc6mrHXEr4gD8t2I+x+AHrF174wTeuAVmgBvOqNGtG4M
	f6tx+nN6nImVsXixr9NRKRBwLo/wTqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796648766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=;
	b=sjAtMm8jccHR5/cktPFfFof27UtK3hIvLVmDkdmtFqQTr+H4L5jSbAGNBYIxMVVdcnYlvi
	l1Fu1TfljwutWUj7idzkzJGaXq0YlDND8kSEKACBjwCrWHvpnUiW6EMiTlx4HKhUEhtu8v
	NaEdvpTSwDUhLMikhAsAqycruLuosN8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xr06h3p+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75D2E42A3B;
	Mon,  7 Dec 2026 13:06:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2200C1F00936;
	Mon,  7 Dec 2026 13:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648765;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xr06h3p+IUaqeEgKfHvgZOzLg5N0g0552IRIzBL1UrOjt3o7btqSLsO10nVdrG+MW
	 rzut/fnwHmFYUoOiGr9/4eqrbGNxCRuRsOmoPrTjY9lTyqf2ZB/Xk2+vpAM2QOdmHS
	 ZfurNVe0hm5dIK9vpBiC2ll44CaLLjhDuPFAXKkr4GlOWRPUYVUZl76AO9ERZUhPdV
	 matZnpReHVtmWypua3U31bzYqpbRazBoqP5+h3USErS5YlPdeO33b+nMgk2X6F9cQ/
	 7RtGsgAVIR7NahzrPuLs87tI1IN8CGllQHul7UQxNLrmwJooQbswHjSVY0ovJh2J2U
	 H0IKWuLljKWrw==
Date: Mon, 7 Dec 2026 15:05:51 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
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
	Heiko Carstens <hca@linux.ibm.com>,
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
Message-ID: <axavL84eu2wEA5t1@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
X-Stat-Signature: 1snskh7c9aiwp5fuf75kpioaobsf8ta1
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 44938A001A
X-Rspamd-Server: rspam07
X-HE-Tag: 1796648766-498088
X-HE-Meta: U2FsdGVkX1+DWBenVA7xsIkbw6NaUYK6/iLncZHPLaYqE9wedjH2aR+3XCocWY9e4aGX8kHr3nmPDFG0M3h35YdS8anmDdAXKLUNWqSXJArKgsN16R7NmdS9xsMgTishun5yDW7B5oAoihrLw18dwZibY7rB7vIZYSxa43RDmR8rLHex7301bgO81GEJlHT3huod5j2vnn71KaexidVX+3I/eeEHrYbEBZ7n910lhEF6hn8Bny2Lldb5R49nqxXM5nwMlo0McebuGBReJqquitjWxe8C/yjYcnunR7oxzw8QkQ3ScBLbIcEGqR1BXPHI5fp9rvDwFjWwxDaoc6VbycP5zaPYXeIzcTl821TYOr55v90WbDDnXIZt3F6zBfR39l90FUdWoRY3bI3UaqNzII/yxNwyb4OJhEteX6vPkGs1yukp6+RWfs36h8wncvhs60Mff0s4TVu5+sIL23NMGsD4kCmshWggo8iUyLbY7pMvCXQd/iJfttBhCBA4nYnx5UHAhSVjbbrhjlR0V5YQFdxqfkNvnmpIluwuf9F3fKQinRz0nD4zGqUnmAtDYXrFQ9ab1GO46MgYXbInZx0f9qTXUumYx2GFfjXD32QQvSEr+sA+Hz9F3PtaQd+ECnNSGQKa0+p6EtKOLRq/asSd780x4viUSnS+DUTjJAytxioTviPJ/uMfMh+SUKs++BSksi/8nIqZtpbMC52vnfUFUdbq1e8gjwcVwa+J/soRct1zy/LmH5Sen6GEvUBgZk8jPgrQrJWx4n67BCoX2tHL12+sosdb8mrR6v0i07G70SEigam5cmzt/TB6NT1/PiSaCaIKYRyjskZkLHdo7zz2zhvgHUIMg2d+B/P3PfmZ0hCrWpEAGIe6UaUYGJiNCYXdNdk9QnFnTWAFrSuh9216ezkPEv3m9YNt+YRCF4dse9Am50XAdNJgu9qqD/8w4mdkbeoNaGPnFlIL1vEqSaY
 69KQP8ty
 oYHH0z2TIkAMqJHNQAmhpTRNHOdUzaEcbQyU/wNaSOfOGa8QDr68d7nBtos8z5WX1ZN0rBVoZxBOfDlc3oqGJXfuaWu08ubc8vXnr4JL74sC+cvdyqoFytDEFC6jfepYEm6a/LxclPvvqy8/A4yCNaLnIFTZlVpszPk0Gl4aT/6qYH+MI5w4i6DuM9bz5lGlruIrR/WllA3vm1IpgDNO0wxeeW01oKKYlwS034tmVq9Vf6BfMt3fJ3iCQYxhcBI4iyK72vpLWIBdQsmH1hUkTiPj5aJSyMh3sCd3112HeA0SkK06pBnPnvJ9ewBa/hbW1sPmoSCieHonmQBVgWK6TNWHcX4B4ZkBCsGf0Zbyn1kTBAN67niqMXv4BVE5wHHKcrYLCld3TavAHqjGVPw3YdqULvWzOO29TSwqlY+CROa0DXs434NdGs5oUsPKErUv7zq5OFBTvlfwg86JpVuOhlHHw87aaEm6GdEidWIhctzhZBpVToA+jg73wuh3GUMbq+wM6GbwsApz/4apAfr2D8uM5DwaAXr/JAyHHcmz2ZLbUVRwfN4NlbKPJwkae6vM2y7XMZ+httdMcRak=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:09:55PM -0800, Dave Hansen wrote:
> On 11/26/26 03:14, Mike Rapoport (Microsoft) wrote:
> > x86's implementation is the most versatile and most battle tested and as
> > such it is the best base for the generic implementation: it preserves large
> > mappings when it can, it splits when it must, it handles the direct map
> > alias, it serializes against itself and it sanity checks the result. The
> > others are catching up one bug at a time 😉
> 
> This is so sad. It's such a mess. :)
> 
> To be honest, I wonder if we should just start fresh. Use the x86
> implementation to build a nice set of comprehensive tests and then try
> to build a new, generic set_memory from scratch.

Regardless of how we do the generic core, the cleanups set I sent earlier

https://lore.kernel.org/lkml/20261112-fixes-x86-v1-0-791adb8d6670@kernel.org/

and patches 6-14 in this set have value on their own. 

-- 
Sincerely yours,
Mike.

