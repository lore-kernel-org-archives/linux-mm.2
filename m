Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8037C606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 12:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/UXCChL
Received: by kanga.kvack.org (Postfix)
	id A301C6B05B1; Mon,  7 Dec 2026 07:53:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E08D6B05B2; Mon,  7 Dec 2026 07:53:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F6556B05B3; Mon,  7 Dec 2026 07:53:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6D4656B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:53:54 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 956D2C02E9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:53:53 +0000 (UTC)
X-FDA: 85517179146.05.976A49F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id E0EF4140002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:53:51 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="T/UXCChL";
	spf=pass (imf23.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796648032;
	b=HdL+ObJR3BhYa5DEElV+6gJdyli1Al4hBRuc56udwDRTRNk5SmvQjhsyR2vxWKD/QrmGOo
	kKP8objEh+wxL0LJQxI9L6zpacKsaR28+xR3xrEAmI2++q3gy4QhG4N6rh8P2b4rZSrUNW
	uB+kRl7HGTxcp561gVMyGS1Vhib8xpY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796648032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N1yvt2XwzLooWXpasoPIiBYS32Rw4BOTmln4ifftet0=;
	b=Gc5G2uFa7exLcyMiQrCwVMN3mzwxuSnPNzVXhN0xjOaXKKIqs3HHwJVf0KZq33SbEsVi5G
	lY89r8ZLuHv/FY+k3Y81Ibl+s9SJ3r1MZyOhMfJHmQNpSkCyBYN36QA6ltBdt4UPxCZ5Oj
	4pVtMdAg2L0Rj1PM1Km15VDv/VgBAYQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="T/UXCChL";
	spf=pass (imf23.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60EEB437E6;
	Mon,  7 Dec 2026 12:53:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB75D1F00936;
	Mon,  7 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648030;
	bh=N1yvt2XwzLooWXpasoPIiBYS32Rw4BOTmln4ifftet0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T/UXCChL4jeahfNgAjnBZ9NMXLGAQ5rhJbD6+Dm7ysVFqnyMEGTw1do5S/8twWCgi
	 Nsb+g9Ese7ilsgcHO5vAU8JBYvtZtjtdxjkOk6QiXHW3SEmLq+YMf69iM29013uPBy
	 nKa7MoXqozFliJji2Tgtx+wpDVwAtNB/w9cs0QtDfFM/xO/l7flOrPFbwlE5Y4gTp+
	 DQlgxVPR+DTPqRBT9L/sWwkwHIet98a3dKQOndDlYkXJ+1B+UeyH1Y7QgypWuufcQk
	 AfzFB55Cq1109MjP+lKxi10sDLf0XZfs6sle3xR51Vtu+487Q9Nc9TBZz9VroqTvhN
	 nI6fKYo4ZbpFg==
Date: Mon, 7 Dec 2026 14:53:36 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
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
Message-ID: <axasUJOknSdOWZfc@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
X-Stat-Signature: ai898fthu3hs3fer3uespfgyqxne9u9w
X-Rspam-User:
X-Rspamd-Queue-Id: E0EF4140002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796648031-631152
X-HE-Meta: U2FsdGVkX1+tGCe5hvcknDNNEbxnwWDNdp3wSGB3Sra/ec2BgWzcdc7k1nal17rpaD7K7y8AVPagBAaKvjY1rG9oMdWBgwEiDJDVbqkZ20c2uo/ahMzqREY5uZ14lHG93pXgpcTTuEwU+l2hPJS40g+8NYCbe3YaZwRsT52aApk1hHWLNHaEzPdgHncD4GXh4Oc5afkxyw9PCp0RogUKNIu+HADJIccgRI5wc45JVRsH1vjxdOtVnUF0ywwSucDWlbv8ltRGfYwTGMS6PixJc4z9XVRuQlkxpANLci1fQiVCDH9Jtw2B+YLbH/oih3LJnlSkUvixPwRWpRmoSGy1VdLE5Gd7Q5BUzPQcaCDTT8ejXxnlYS0uxFVahEw4wdTLdKsgZXJmftYW892zKfloU8ahIOJ++fXxhUIAsScZWWmzL7lK3lF4OICkslLFH0Cuv/a6s+EvaRNUFQ/0fHvLvW5F9SzkfYy7MeuX8TtCmRnbch/SrvSdv97CKiWbIQ1xChG0mxXJyRtMSIoPKgcuzgyJ2Wz+u2kY5AclzB7w3zbbnTeSVs4dybDqGlogS25Y9mSEVGzKrITkJpb/neGrQ5BtAI3fc7mIloU1syAaoT6dYuMT1RGMWGTWeAtkNiyE3rFQ8QdSjF4Ij2sxRLslChPKWeWi8nHwRDSXE7cas2dS1PDlDOiQB6RliEFivaY5jWouppzufKqYCCfOBm/2Cg2sb8E+Y8VL75AtaO0wk2yVGQkjv4R4AXVDQWv2/5htE+qmoXK2gp+jyvv5XRRt2wRwvVeL8TxhdBuOKIZH/ouSoeqJdJ3KXx4TlakZzONKR6bGdCJurxO+O24OCFfkhNTIG2tIBLMre67lXTjd4maWNU1Xxq/y1iKAHwNZTCWOz+3OKalWBuG4OmluW/AYNyoZ1J/V6XteDkgHxSNmlA90zVq6pYvret6kbm4K4OiiSJQxJd0guIuR8oDt8yC
 u1H3d3ak
 iW1Cb9Wq4dxfX82Wy35VZAwhoU/YeW423l7r8Sg4SQwBjS0EiIlUe0SfiNpz4IHoFf0kVR1vNOkMInmKaWel5EOm6r1VdpeZjrLSALJPQ7RXtzIpZtFz21GUdkedVg3pfne0RvBVYPBdOxANNK4VsFnfgmlhwWqyE9CBxz4MlRKsPhH0RhW44XcKaBwwPQ1M/5p8Al5Vv02bIuT7OgK5hUlpskp3nDHrcdTwgHGEmNfz5FvhFBoBLTSlZywY7y5QzbobnsbrV++1BIATK3lPjl7+sVG0FHRNvyZqe72gUsnoq/lOpaX/WeKCcCKgpDzifIIBev8OwAol5j7YbIOLFMIv4Oji9Hxv2OJ2WLW5RuY+VBJ1yJaE+29ZFMjo/tUVZSyhqfJxt4W2Y6OFSg7iIjBPlGzO6pyWKaheiRoExiAF+k/J5oP7sPTnpYckyjZ4583jqHin/KxBL8x5DHb2LVWCQr1tx/TsiuIQDe3WAE85mEEwEFlUK5UaqoU/cnUKip2QQv88JuSSHaF5QB1w0VUsknL3uzTxMqoTPILHUZE46+SpntI5F5sC9LSi3DIZJopgfDeA9vzbd38s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
> > On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
> > > On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
> > > > set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
> > > > inittext section writable").
> > > > 
> > > > Remove it.
> > > > 
> > > > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > > > ---
> > > >   arch/s390/include/asm/set_memory.h | 1 -
> > > >   1 file changed, 1 deletion(-)
> > > 
> > > I'd rather keep it, since it would be useful for execmem_force_rw(), which
> > > is doing set_memory_nx() + set_memory_rw(), which could be replaced with
> > > set_memory_rwnx().
> > > 
> > > set_memory*() calls are quite expensive on s390 (I guess that's true for all
> > > architectures). Collapsing calls doesn't seem to be the worst idea.
> > 
> > I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
> > added on x86 and maybe others as well.
> > 
> > Since the rework is going to be slow, I can take it from here and post
> > a more general patch that updates other architectures too.
> 
> RISCV names it set_memory_rw_nx() not set_memory_rwnx().

True, but the essence is the same :)
And I like RISCV name better.
 
> > > Something like the below maybe?
> 
> Yes would be nice to just do like for set_memory_rox(), with a fallback in
> include/linux/set_memory.h

I'm rather thinking that all architectures that support set_memory should
have one-step set_memory_rox() and set_memory_rw_nx() and the stub in
include/linux/set_memory.h will be empty.
 
> Christophe

-- 
Sincerely yours,
Mike.

