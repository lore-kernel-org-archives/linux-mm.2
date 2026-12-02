Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C5B4606A33F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcwOiD/u
Received: by kanga.kvack.org (Postfix)
	id 5DA076B05F3; Wed,  2 Dec 2026 02:26:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 564E96B05FA; Wed,  2 Dec 2026 02:26:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 452E26B061B; Wed,  2 Dec 2026 02:26:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 235AD6B05F3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:26:52 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9CA351201EE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:26:51 +0000 (UTC)
X-FDA: 85498211022.28.DF8FC5A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id E629540006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:26:49 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="OcwOiD/u";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796196410;
	b=00JBFdaHVLwPUPm93+b+DlIXFIKNUdyj0IDr3ZcrD5Y8tnBDcZ47NQBuVoy4Sc4qV7mWxR
	EIkMGjVsJCtO2kSWok2j8pH3q/NqWs7ZW2MTHD1lF+e3BhKtoQ2yOjiefJojSC3qqyZ/wx
	3Jm4q1WLDo6u0IjJXwArStOZaZfRYM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796196410;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=giQ2/CIzZrWkAXSnq7RtoKJUh24ugGTMdfD/pmXnEBQ=;
	b=GAeiy1ycbYM7yI7MsxvgqlKysxRzIs/CAsgmg7oFsNCVz4GGoDVX4vx4ntSz5Dg4A4LmFH
	9YPBeFpoyc96olUGS0RMZs3wiGa/GpliC8lbSeasmMBMqVumhPpggtZAkli9qynSEofiRi
	x+x5pHmpyg//sjV9mYQ2uzwPkKoUEmY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="OcwOiD/u";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 237B940EAE;
	Wed,  2 Dec 2026 07:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF201F000C1;
	Wed,  2 Dec 2026 07:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196409;
	bh=giQ2/CIzZrWkAXSnq7RtoKJUh24ugGTMdfD/pmXnEBQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OcwOiD/ub5MzaTRSolKWSptoQ91kQ4MDFcIKo4RCFyYnj63QJS7NhvLaoTN94opEq
	 rW/PWP12iR8Ops7OHok5woUfq4ZaWQ1/c6wI/IEaLvrJ3Xkr1T359oAGem1yxu519o
	 eSAtTUk/DY3ObAIijV6g1dRRHFPGB5SES3veEMvSViiTPth16QBrN6Xa9VYHKTcKWL
	 UhRIYXzFCaAd58PDKkSRZDSuWp/9V1LTAzFaxIqheZjb+r9q64P+UeiYsy0xldgGSB
	 TBMuzB9TI1mf0PBR0Dtg+yG8Emb6iQB8zFc/WCbSdQ74Rv/aUE3iFAvyufq+/WuWgz
	 FFB7qNPUYRhsQ==
Date: Wed, 2 Dec 2026 09:26:34 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Yang Shi <shy828301@gmail.com>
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
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
Message-ID: <aw_IKkVwJwFIc5gv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
 <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
X-Stat-Signature: mr94muh8as4zs6rrr6htreqtrzk6fxsh
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E629540006
X-HE-Tag: 1796196409-159385
X-HE-Meta: U2FsdGVkX18BPawbHfmH8ka2BdttWoKK0SHC8H75kDah86Oi0tpLxJBHvIW+yunHoVDbYykA/QW4gUEBtNsqrPSSyENqWMc8MiaJCLKj6B0A3z9eec8yMoX82GoehQ3zrP4NhNnY5t43U9q9Wo9YPgpvfUN+SMe/nsZJ46lB0At4pthHJiwwLSf0afFHNmAwWQXZpcVC/LVdOL1WVjgT5W+n+ApiWdY70COyHtDPcgK14JwOBQUKV3Aem7BbgFGk3B3+CSw/uly9VV3y9Qq6fA8B5Bw9MgTn7/z1gXADRyI5lPIKlCUndyz4V5yE4o0Y83nz1ZpQ0Df6wHxEmfSbDKSjkhidPhcX0xYHzHZllUXyH8lB42Da7gLQrmoADjnHA9hvVd/YqCRLXiHMHP9rNLy6X20uEO5YnsZbRWVlhdinGowaxLV5/Ir0ENOblk+PG2hYHHb5PsY1roScIeCh/s5NAOY7YKtanLomqILgxTEebpiQKQzFTESCdLfMxqlf6gu9boWB9WuD+J0KwZTbmfeV6qrUtMZuMlzd4ttKNzlbwPcC/GHHVfsgmXEjEKT2Er7iOEMgtUTfcvvukHFKxwyP+IGrbZZobnlYPk3IaJr85o535V+Q1bg+C42Q4bdHmdjEMsvL3f1Y2QJoqTIKFzq/UbEGEFdytfU8vRocI26LyX+FAXFG91D1w7qbN3aj4vwmHUTWNm7bizQ/o2Vv3JZ9VekJDDumrMiMeuibqZCL5eFZ9wImU5Cr642JBedKEJf0NJG5UAyJHMMX6y+5nh8NEYQXhkzS8BqdjFXsHLyMgSwpqD1gAMq0r22IGmVBrFdrSFZPhqqlyc65tdn4FNvph/0l8e5IUTCRMYP7qU3g+v95m23HX7iGGjA41t17zwXXiYRQAN1cs2MMflue74sV6R0UIBiiHeY9gL5Z60ER1MBLz7RGZak8dFDMFD3jF4/8EeHuEKn7e5ZrtHT
 cw0rU1Yq
 F9NYV8a2o/EOhNK8aKHx5325UQjU5Li6VjNAw9PBLQ9wRy3te7nBO86yHls861xKramlfr9zxvjF+FAyoMqss6OjkiAwXELqUmTlw8DPcsJ5F9mK/QENVAtN9ymgpBqcNHMjuyjZBWCJXit741AqRTYOuE3jmMU3kj6ZzrroW+1bb3oFG2PrnFgh3C7sZQVl/Cu9zrI8wRjHtVm5OjgZK7/wBUlGH2SmieZnCt4hfrQqnF40HmUoTGf4jYQPkAP2lakw8d7HSn3B5UTqJkAk4DW0M7ijZj+YFWAIViagGlgtfQJbH+w5bJVrfjyzHYiDFk7/m6rQ+CCV1QeZS4mlkdg4fvorai/GQIOU3VVWecW+Hzbjzm41lbhOyi287+d9LUQBFMOOTzQNht/sztdy5GHsi1sNktassE6qOPp0u08gITRW1TQoJ6PRKl6PYhnsKl7e1d2a2xIMjQYBgkwmngHkpJU9lUS/VJr1nRmWOh42oT+n9dzb6ePJ9EVjWXEwxgu8Q00Fz2P4GgxtB852SPdIDizSNetqnf2/yAfH9T/jXO5GbGDcgTrkesnbmrcrUoU9+OmIPhEW4NInCBU/eOBB9sw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yang,

On Tue, Dec 01, 2026 at 12:43:44PM -0800, Yang Shi wrote:
> On Thu, Nov 26, 2026 at 3:23 AM Mike Rapoport (Microsoft)
> <rppt@kernel.org> wrote:
> >
> > The core keeps a counter of the direct map entries at every page table
> > level. A split moves an entry to the level below and counts a
> > direct_map_level2_splits or direct_map_level3_splits event in /proc/vmstat.
> > The counters start from what the architecture mapped.
> >
> > arm64 never counts its linear map, so the core finds no large pages to take
> > a split from, and the split events stay at zero.
> >
> > Count the linear map when it is created at boot and on memory hotplug, and
> > when memory is removed. map_mem() maps the kernel alias and the KFENCE pool
> > before it maps all of memory over them, so only the entries that were empty
> > count. The split of the linear map at boot, when not all CPUs support
> > BBML3, bypasses the core, so count its splits as well.
> >
> > Report the counters in /proc/meminfo.
> 
> Hi Mike,
> 
> I had been working on this a couple of months ago. Please refer to
> this patch: https://lore.kernel.org/linux-arm-kernel/20260609214205.1260279-1-yang@os.amperecomputing.com/
> 
> There are three tricky things for ARM64 if I remember correctly (my
> memory is a little vague):
> 1. ARM64 supports CONT_PTE/CONT_PMD, we do prefer show the counters
> for them too.

Yeah, makes sense.

> 2. Memory hotunplug. The current memory hotunplug code doesn't handle
> CONT_PTE/CONT_PMD because it is unnecessary if we don't need to count
> the direct mapping entries.

I'll take a look at memory hotplug for the next version. 

> 3. Locking. IIRC, x86 protects the counters update with pgd_lock.
> IIUC, ARM64 should need such a lock too.

It doesn't after patch 13 in this series :)
The counters are atomic, like in s390 today.
 
> Anyway I don't think I'm going to have time to work on this. So please
> feel free to take the patch.

Thanks!
 
> Thanks,
> Yang

-- 
Sincerely yours,
Mike.

