Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03A66606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HK035/Jm
Received: by kanga.kvack.org (Postfix)
	id B7BF86B00EF; Mon,  7 Dec 2026 08:02:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B069A6B05B0; Mon,  7 Dec 2026 08:02:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CDCA6B05B1; Mon,  7 Dec 2026 08:02:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 36D3B6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:02:30 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id ABEEAA0998
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:02:29 +0000 (UTC)
X-FDA: 85517200818.18.F3CBF54
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 14AA24001E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:02:27 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HK035/Jm";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796648548;
	b=5WbRfrVYhn98y9SR91v4mFKWnzcq8dXeH0DpOWkyO0kzv4fJk+PkH4rO1srtMXdy7xvkdA
	vDnQ4NIdtFOjlH6sottwU7FCLU1rNPBaqgJgsMyGDC6AXU/iVL/Ety1y/Tgs3DgdaGxvNd
	HvS1LreyQ+RDkB1h32oG/pmaz6nVqOg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796648548;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yD8++utmCY7bkuwQCF7dEDOqt+V2qeuxOuXuBQGIrhA=;
	b=CECM8n192V94O6afC8KyZj4dVbE+hXF/SC+0/1oGVQgcJJsfWtX1bx5NmbtGstmLb6Rbj1
	1mXjmgQ4jO7mzWb4Lt5whh+Ujl8b8Cj0CZ7KOstV/jqAZ9/SM1vggBLj5bhghyeWZ/CJS0
	CsaQcmbEOsONjVXw7BB4eXr89HY2LAg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HK035/Jm";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56801600E4;
	Mon,  7 Dec 2026 13:02:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B02A1F00936;
	Mon,  7 Dec 2026 13:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648547;
	bh=yD8++utmCY7bkuwQCF7dEDOqt+V2qeuxOuXuBQGIrhA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HK035/Jm9kHw1uprNyr4qsUD4vfbpLUghQ4/pk1p6Kq78yZ6w8z1EUZnhJW6kLYhS
	 cb3rry2tX90m4pLV1kKVdk6U+O4rWHanb3M8BwGN38J7WcCTP4qJB1M+fyBBhAPiav
	 7gtn2kMomqx0BztlwwTjKtADEvm1J8hh1Cr1nTV8i9APaA3A6re6Knc10L10A5fROO
	 aFuw8dmP0wM7A/O18DaqRUPriH7zkYa4XQenZ6hvcEcUxkQvXmm87H6DCzQ8tz+u+M
	 pNOF3jvG1XexO93mrfSBk1LYL/TNU0JGG/qDp4XcutlAKhXydiJOGPNE+uLtwsbJfv
	 MPVpDVax2aKeA==
Date: Mon, 7 Dec 2026 15:02:13 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axauVQWMGjyCcgAb@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261203111354.77590C3c-hca@linux.ibm.com>
 <axF6cBIo90Xpdbqr@kernel.org>
 <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ud6yhy3kjgijs9h3wbf33m81y7x65ujb
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 14AA24001E
X-HE-Tag: 1796648547-401228
X-HE-Meta: U2FsdGVkX18xc47HiQFuv9Dkjnbl/3G8o/+hETMgHS43itE1f+lpoGjRe8QlmP88Wb9NzSbKFWZ/TowC04j/BH4D6r1+QwquLlD8r3G8+CNTvrapoWtijXjfmClpSllw0n2ZtrKtKjFYxbzBxu20V2LaYsnEirM2m5GL4CNPdXaA+oDm24zY+4OR+UMMt1V4VWBJpLFKh5JKsyXHLF7AE82I00pvgZbP0W0mYQ96GMnORYITcSmjQlxk85kPcdiXdE5msZxNIyXtyC3r/jVS5uaPoTT7iPJYZYKW/obKpph74wVnNLV64HX4Zg3joHnCM3l/bPIFzB7pXwNVQdz1lG38kmGOJypXqcaNR31qDoGllCqSGiCrjqgC8stfgShIuED9f1zwQLxsfQRX673pTpJr47tcQbHQmujjPUyqc7ReXXpOw+YU3TTJJpMBbaHtU8+Pdm/mDKpgFwJhRPMS4iJckeT2EE0V2B/kEeHfRaWVar140/ksKXP18Z3kWDPE98TGfE4eYviD2dSheyXDc8JboYUzHlsge/bky4NpZtPxCjN0wJyIqK+/zhHoZhkRgcsIvo/xp2DagNHDRjnn0u12qv/eIwxGbx1EN/lcnwGsWrNqS2td8Bnq+W+1ZRf/1LshK6FBhywE+5dI4frwZhTkTXvxBH11b2is/79pmZwNTpCmBQAomgkP4gKJlBbZVyGYhKfjiTOwumvsyVY65/G4rUn1UqUBNkG6pfROzPceVLfIxseO31uBGn2bmviFzyQxcBMWd9+3Kydo08Ssn+4KRzLtAOvqsVcU01hpQNOzBH4b8aogBEkWdZrz5hgXfyEFQy++GBSjdrbJOt8lT/4OsH2UnQHw7KAXnE2C7tuXHvvkTWepGU8vETbDDEthiw5/xZ+ve7xehEw3q8+fuzjUbvZ8BIzS76HSp2AvWs2U8IcTSH8ZvsbNekni6T1OF6VQQ5r3T8NSXeAPjY0
 BPsMn/zJ
 bY0P8haj9ePLcEd/DJYajfHVHPrb5v1tDYmJJGbJwvq5ZB5EWrDc3AUfpunEdYZbe6jAgAHIDydWgqlUicJwhxKMW/vI0WNBHFszbZ5cPQBm3dPKimqChRV5oszGw6FBuBm9LCBgAqw9YNXQapnaMOByzX4MYSLN5SIAkuYbnHe2FnM81fH2W6xbEmU+PAT9Ujom0tiVVAfeDFd3qzM4pduHk349HAvPUecwtaciat27YelN9BY1sbxAxA8kMt5FZUTNJhN8QxoYQCGlQAgCfp4X2Gni+zppU1n6QGLP7qTAdVpRTCTN03UujMQjwZ7BHzBYpGPQig4gDE+mB8sN/nl+xhVEeLSIzgbSNITyR7xrreDgRGQSeagL8bXpng8C2nmdNxJPVnHyO6jEC1IQ7Yis7h5WbFiB8VKx2jeKeaGOdQS2oZGfNR2LnzLXlztOW+koBO+uThEzDIsGje/OrUfdCyidzxJzwzEh44RMnbimYy5+/lB8Dg0h3QCSYq40hlphph6oHbSzzMnrMEe7+exKLLw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 06:58:04AM -0800, Dave Hansen wrote:
> On 12/3/26 06:19, Mike Rapoport wrote:
> > I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
> > towards starting with a fresh core and moving architectures to it one by
> > one. 
> 
> I know people <cough>Linus<cough> hate flag days where everything gets
> moved over at once. That's my main hesitation about doing something fresh.
> 
> But, maybe a nice set of unit tests *and* the x86 code as a reference
> implementation will make that viable.

There was a precedent with the generic entry that's based on x86
implementation but still was done from scratch, so We can try with
set_memory too :)

I'll experiment with a fresh core in the next few weeks to see if it's
cleaner/nicer than adopting x86 implementation.

-- 
Sincerely yours,
Mike.

