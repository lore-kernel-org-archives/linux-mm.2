Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21936606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdl9vbB
Received: by kanga.kvack.org (Postfix)
	id DAFE96B05C3; Mon,  7 Dec 2026 11:20:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D86E26B05FF; Mon,  7 Dec 2026 11:20:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9C576B0601; Mon,  7 Dec 2026 11:20:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AB3196B05C3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:20:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4189DA87D8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:20:09 +0000 (UTC)
X-FDA: 85517698938.08.AE04FB5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 84A4FA0010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:20:07 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cqdl9vbB;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796660407;
	b=3L4VaK+jwSsdFsseynIkhvXzl3LJvhHSfB5sfM0efJnl2wp92zzvGoiaNfS7sJ5bJwMGO4
	KN5IdsCMFQjAU5FtLySNt/uGQChYL8JfUYJo/90QvoP21mEeZELONAdSFlMzY0JbJ4LzNq
	Js1FPFClkJt0g7n1heclWwJKOgjPtSk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796660407;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xiv3IFU76m2g2YP311kSvAU8+JpJsTzU3zxrt3yruos=;
	b=KPFFeFziNfMK+CGLP3i/61+q+eU5OGiYOKw3KJyKj/QzBAxbFgkP+XZAB9myqiYSDtfqJc
	LPcK+EbFhrSvka2o92bC8f9tsTiYioUilVfwV+DQL91gRqaKSOpeha/CI+vrLuG5szZ79z
	NcCMmQwOeVy078RiUYxSh6c+DkVWVPs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cqdl9vbB;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ACD0541AAC;
	Mon,  7 Dec 2026 16:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B641F00936;
	Mon,  7 Dec 2026 16:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660406;
	bh=Xiv3IFU76m2g2YP311kSvAU8+JpJsTzU3zxrt3yruos=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cqdl9vbBzFSQxPtC35R0a5AGD0rWhNVfCkpVCb70WpwzzOMuyuolW8ifDR5cCIFjT
	 PvUqu8a+6ac4yACDz3EBUA9tapOIsDvCq6XV9LD1q2IGu3vA8hN/Tt1z1I+q37tDzE
	 OgtzdpkVxrKW5w5RkkOvtKvqccQScV2shK1w5JAlsXLbft4EmPqONDu5eV6KD7nIc7
	 9pW5zHvKYwsfJvqAl85EzMSrjv1+u9H37zQdp2e/xL1l+H6EFAkPIiVzzfNhFwDnJt
	 xt7hIp9AUM5zfzcKW9Bd9TZgv3/0jsJl8sAvhjC7ojdqpbQCcu3nhu8kINu5/AvvmS
	 2qt4HV0Avk2VA==
Date: Mon, 7 Dec 2026 18:19:50 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linux-mm@kvack.org,
	Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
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
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
 <20261207154905.27838Ecc-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207154905.27838Ecc-hca@linux.ibm.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 84A4FA0010
X-Rspamd-Server: rspam03
X-Stat-Signature: apdfirt5hiprq6ynwcg7watcoahbx7md
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796660407-681031
X-HE-Meta: U2FsdGVkX19Hlysr2ldxxN/1VMEFbb0tRn4jDtVviO5pZlO5FCKBuEr7eDmlmzNEDa+4hLrxd/ByMjejez0pP1pMwCeHCoCHup38VVVcoGJZq7okdg8YXih8dl5OtPcjW66LtCfIe4pFPcLrImP6tfN3Gwq97ChEMWjtlgXys0bZkT+naMRlO/ebKJPVvqopT1VLQRE8jBw4kgBJFboEJd6az+KkHEFIBiw/2ficGZ9gBbxSYdWMVhuMnZ4dEob1I4/NoqwBTFez4OHxCcJPJTIGZFvNgJnntwjsYkdr89kPXfdKnVO+YnUbuOqG+B6MPk21vmlRPZIRr6M05G8bVdO9QBj6FCWci5yLcL0H7MKZ77EB7fjOwzdixpEYmqVdeN8ub/RXcs2iSEKSnl+em78segmmC2WDzbp6n7UWDCfZDtbke/AZhdFz/qDpAMmD43Gf1Vv8pUJnganietYthMh4ZlGnRvu/yPe3OswGSx1vxwmPp+Mw40uh7fG4WarzNy4/qiLp1PkiIhKsRvmwP0RCqXuQAXd+ywWzsnjuE096d+/d7/pPWInvhK9q5aKM2p/xcu5GhkYOSe6Fch0LtxUtkQiS76vp+jDu3LrSVkF7s/lK/c6rvAC+Fiy35KsNp84+h37UJKpV49HEhOxbQKw/7VW+oxMWEoM0iW6SgVilWmkZhqlMYkIhRJ6AjTnprfGl1Dy5OWlq6HSkPXGafowi/ib1WvtqWs8NGWTuilZQT3gJG3sZCvGoShUiEFBA3Oq21lPcdzwjF/aCbS2xtd2vHH3lrDoLmHFSXQX4rcx6RtvPXWT6cnykHrzTOxSyQ/Wffni4aZMVCRK+VvPoLENgMYridK4bejDPu0SSiUE4hqI+lPxq6c5PbUTAeT5aczVoh1QYd50FxviPs/0klFGxByAzE50Jbw4jWWj3LeyyklYl3GFIzgkCcYzyPj5gbFNXctmxGp1LSWNcbp0
 NdduyfKI
 bRW1Xi22RCvxSuO+8d4MBctCfecBnyAEyqh1jeGRHx7OjQq4ubKjdGZf+uHEoIMprHriamPXFcAdjrFBYSM+4KycnVuen513M8sRGUzZJL1gnN9wg9J+edUd/FWPEn1utze4kvEQ7IpZSXgLUrCrU8BHfRHXNV3wVnuT70zqYppZ0yzQFXL6gl2GiHaLZbdtZiDtpATbDZe/zjsIFCv6V7BSkPfyxcxbyP3rMRymD4kw0yoKYEGR8n5PCANc6rZ1yIquwrfkC8fm59MGD9a+z+gQ4qbPrfV3HzCs0/m9RkNvoS4TF+rqrTomQ85iGSWZ6l9tKuvO8EVsKF73CIK9DKP2Czqm1xxW0xVhALxod/2qU/bDCvBYbMix8cO5V/prXoyTgAeg0jPOk5uLWiBaYiKYSOANiql2icPzXoANUVWC0SpHK/6EVANywSIi+vo1KaQxV3IrkujysQHFA28A+htukv9gjPkmLXhEuijs7+uBhZ4OlRyzM691/wsJKloVCXxRya7QJ0h4vM6hqVBf4xKoyug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:
> > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> > 
> > True, but the essence is the same :)
> > And I like RISCV name better.
> 
> s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> would have been named set_memory_ro_x().

> But maybe it is only me who sees some inconsisteny here :)

It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
single syllable :) 

Do we want to vote? :)

-- 
Sincerely yours,
Mike.

