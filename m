Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B8AD606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNsVCOS/
Received: by kanga.kvack.org (Postfix)
	id AA8166B060E; Wed,  2 Dec 2026 02:52:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A59166B0616; Wed,  2 Dec 2026 02:52:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9208C6B061B; Wed,  2 Dec 2026 02:52:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 66ADF6B060E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:52:44 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 030D3A020E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:52:42 +0000 (UTC)
X-FDA: 85498276206.21.F0092AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3EA031A000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:52:41 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ZNsVCOS/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796197961;
	b=kTLiLPudgPmPo9Om2bvdPtH6pz+z1M1ZjSFbMUUnrxHp8i8JuNZkgxIEUKf3EW5gmHdHmp
	xi2KkilVu9vG6pW6nlpRF/6b6uGIa6kSAvjtZymZNbxJXxPumAIDdV4c9hzcSbTgSeq4mK
	MrqTcPqvMsXPyHECA4HE325T4SvP4/Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796197961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J2Xjt9ceGbc1Gx9SgRmd4yunzXMlFEgBnlK+s6GL9h4=;
	b=aGDlQYSYXEGvk1Iaj0Z/vZE8eSQp3f4rOipf3seZEE4Uqc71rBAZjagYhBqfqx6r0pAcWb
	OUuEffJsEQpLLA/iogMsjrrJgVGPPTXhNxFW0ht9jBRv9lHsVwBQ87NkIq27Td+S73IZ5v
	pPNLASUX8NrzTYgVIzANOetKOSeW1mA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ZNsVCOS/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F845442DD;
	Wed,  2 Dec 2026 07:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143241F00893;
	Wed,  2 Dec 2026 07:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796197960;
	bh=J2Xjt9ceGbc1Gx9SgRmd4yunzXMlFEgBnlK+s6GL9h4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZNsVCOS/fMX6btbb7jdhV0ZkaVCiLg2zoaysohkKblSFMSO+O7yam334PwUX5K9pN
	 2Lb97kroOrCA1mMIqJnZdQZZubeCkHNEmtQdVeC1+3mfabjTrHzhN/pbDHVM95Dk7t
	 Pv1X/7q3ptX4NZp7o9js1tYp3sUmMN+2OhnKQa9DhPkZKWZzkAKxu2a7mTc0KlZERf
	 YBipdY/60wdQqBvzHnDzXKgNfUbdiyk/hmrwD7T04tKevgxCwfJrRRqcFutCV+KRc6
	 FSN7cgrzu0FX1q5HjZAW3RuQw/hvcspBF4qZS++5pvpKJ3H6zMN0n2AAdEJfePFk/o
	 saR7hPeSFKQdw==
Date: Wed, 2 Dec 2026 09:52:25 +0200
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
Message-ID: <aw_OOQY-VhmbsC1n@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
X-Stat-Signature: 4j7bcappks3s5ncym91y1t5s8sp3f7or
X-Rspam-User:
X-Rspamd-Queue-Id: 3EA031A000D
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796197961-91118
X-HE-Meta: U2FsdGVkX1+L4dfGC7p9STeSd/v3glsCzaeqOg5WBnrBf3ReTp/DmfMWkPH7s7DdgztBYlILTyFKdRj7k1nA21+oO/qGHUDREFpnT2Bkj/d0IgH7nSLMzTEVrs221Zwl0GBxRAj9HzJtIlYT3Px34SwCji4g42rLoS8Wl9kEjfC/S0gw7HHTGVcIu8esJChigQFao/xOQD+7tH7vBUtnF6yqKznxxv+qz6X4uwkprR/OZao9PqLxOoLzoi/GuNBvkP7hnTEG3JjqS5EPKXAA78uC6nuuJsXtVuwHJh2b1RGYqfO6iJnW3C1CuWg+dL7q1f1dWkEPrCPlwuKT+nhTboRJwhPpj1sLoNciO5O2lcDUoShp11wKcn3vNBAvEjPcV2DdZXsItmPpf04xY2uyBKm0wwOL5CLQesLO7+YSpkWOASAkMvDHZWUYFoLRIu0DV2o7I5+0E7GII84AQrPVgNfEeTt8OzCgaFEN8jmKgo5MPRUNN0W0E1Iqy7fxU1X0xpaXsK9KK5TLRx3ocQa2HsrkqwWnigjGX9Rr5U6hhvciMHjqmthMfMAYRqVgjVIkwrp7fWoj8a4/NVwskNLmrW8RGZ2ZDw6gPj8qEdAhr/sX4N5I5MrEyP7pV+5wA6NWXj4zPwHunhqy8wP9gq/O7GlI7EvdklXehjRXQFMhF39Ki8Pt56D3JlhCaObGrMn66IOSRC1qi7XTYEPn1A5tDf8HellD36Yo8osLV04aPT++8+i44O5A1TdNDnvQq/mZFCIJkTRwbZwycqTHVwXFvzflKtbbzMoR8FxKnO9MoGRM6JHtc7zLEwe5SDGP+EyJhMZZNPXqmN0gk4zNg5ty1EWqvQo/ZEoKFpGNN1VpWK+xEOEUWxKoq+n7QOLAuBPg7c8m14VYZHgh4Em3Ba14sHGThUSABNPJYLxqNrihqADqms/5YWn8jMF6YtcZAASTj2du3MlARqbU0yM+AlR
 usX8TG3y
 fWMNHrER6x5doXZGZgLGi1IAI0fSBUxC778pDaCIO2bpbLbN83SgYS8I4E0QONxHKJ8g1GLQNiWIcaXb9rI5aaHXGX+lOZ2KLBtErvEam0ZOqTdeUl9LlWdkF/mpjAl/qlJxlcA35Y9m9L71TAyGeBpBk+MAXqrKCdWVSA1yNRPn5WEI9l22pOOwZfoJS0sUpUUZyWCsRAR0ywE4Fs+jzZK5zJCLHq7LV/87aKOn6LUXsR2hXssb++QKihIaKYpuBqRVe6BAc2mPY42KPaHnOLPeOU5tSvl1jZX0x3i4QUEWlkTWpemfAkM0hemqg+wpnZixVSlN0aQ7nhZgL+qRTxppGBjCzlxGXxOGrgxFZJuOFz6+SiO0/Yj2oufvCZm7M97JKxyDA0sSmnq9TsrIpTrTXF9S4S8BT9VAaJwiKPiiiqzOA2MQHMMIog8GEY69WXwwcxmzHhUixz+La5d57bReo7PDzf5/bTEjE3404p7pfnAg69k+N0roGCauIm35Khbo2a2wfqJocWCKy2IMr3QPJcIw+RC1QaRUGpYR1WnJPtb4=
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
 
I hesitated a lot about it.

I went with pulling x86 implementation into the core, as rfc v1 did it and
it was easier to continue from there :)

This way we start from something we know already works and in about 40
small(ish) steps make it into the generic core. 

Also it reduces amount of churn, at least in x86, and makes it easier to
review for the most picky x86 maintainers ;-P

OTOH, there still gaps from where we want set_memory to be, the most
important is that a set_memory call leaves a range with mixed protections
if it fails midway. With a fresh core we can deal with it from day 1.

Starting fresh sounds good to me and I surely can make the next version
that way.

-- 
Sincerely yours,
Mike.

