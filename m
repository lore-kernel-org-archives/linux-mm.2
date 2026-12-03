Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E81B606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKqN/34S
Received: by kanga.kvack.org (Postfix)
	id 854666B05B4; Wed,  2 Dec 2026 20:12:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 804F56B05B5; Wed,  2 Dec 2026 20:12:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F3D86B05B6; Wed,  2 Dec 2026 20:12:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 04C996B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:12:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 83A19160499
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:12:13 +0000 (UTC)
X-FDA: 85500895746.15.CFD586D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 95E3740008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:12:11 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fKqN/34S";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260331;
	b=GCHqnG5pFw9dXAbrSXtDWRNW6u0+KLzy0H5CAvS9kdoqnbM2zyuGFpeHoJjzfKlEZvYR+4
	TGu7Bx/Ns9YdqkLcy4xD4V3kvTCFLGYcIMps2+JBvPi9e84p4l537qJpR7A1zEPIMsyxXA
	R3gZlZDj+NZ7IHtse3sQvOh9GHc6fAc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+nm55+QH0ORL5pF69HrAyGag5vPPf+2ptGmTecH0m9s=;
	b=a4HQknkUONk/2T9AMwggGEiOMpjQpUkCCXZ7ehRIzy/CjwkLDAnC2t+wr/daR7cN6hQh4b
	WhaRnnTv1Wdf+EJ9V2DdlNwiXtipyE0livj+1jdshMhBPmYir5lgrn6SrQzgx5vadhb7Ds
	UkCC/2Z3TqJi9UIchF5Oq3KRsKVMPNc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fKqN/34S";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC1614577B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:12:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2AE71F000C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796260330;
	bh=+nm55+QH0ORL5pF69HrAyGag5vPPf+2ptGmTecH0m9s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fKqN/34SarkfaqGVzd/NgIT/bwKKEx+JpLVZbPF+82rrvTKs4nZWFpQZenGRerY0K
	 ypgRx7og+7aycQEDwdNoE9QgaKJOBEEh79QFGRfdnE06Wy0s4LgBFblpz8OWv8x+CM
	 RqeTvgsPeKwXoF2QSatneLTSz2geSjAcEeosVbaeObmkbZHooFD5oKsk0/aAb3oBr6
	 j6uqjxXr2L/A2rlwp1RL/qUmKWmSsfHx5wPrZ0bvzK1j7eIzhneV03qVj6xkAdCLct
	 KtWWOavmlsaU4Vgc9UcIE+/x6V0fEjFOL/EeOfFm8UBR58Ab/lHpkX0E/GKajykfh2
	 qMQD7HDuKV/lQ==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c523e545e45so185852066b.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:12:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4ARxx3g7pZE4K8fIF3PsUtnKU39gBWKvR8Q05EjWOR9arjSYQa2XSoOkR+fSPIF5wpEtvkjX8uw==@kvack.org
X-Gm-Message-State: APuU4Z+K2yQNjA46FQTWJl2kxX0/p866mBtkqrF3av/BTuybbMnjitGH
	m0wLI9HDFqKbmGFd/oZpDVDJdDCQGc+xKLkliTJcrWJuOlKNBKWGzgjB+faJeQwGGEuRGnEPtm+
	ddaur4X7qxFMXjPKrX2O/09mfaqnf10w=
X-Received: by 2002:a17:906:4750:b0:c3f:dce3:20d5 with SMTP id
 a640c23a62f3a-c513a88a462mr2665207966b.22.1796260329430; Wed, 02 Dec 2026
 17:12:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com> <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
In-Reply-To: <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 2 Dec 2026 17:11:56 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
X-Gm-Features: Aa3M54r8y6KpzWJWBCODZ9a0bGb1nEqXbFXPpNIG1qt0cR7cfMv65M1KEK7R-ro
Message-ID: <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Chris Li <chrisl@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 95E3740008
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: su8uuqqnx11pqw7xcnjc5d8b37diyqiw
X-HE-Tag: 1796260331-613387
X-HE-Meta: U2FsdGVkX1/DvMO8Z7f7+9AFZ0nNyWiVOmwROGcawa++5Ib1SVwS95rqBhWUzGb/AcxaLh692tKnIl4aJe6RhhMafVCIeIMImKUFvGyUe6hLTcWakRbp884cfhBEROT3gz0J21ctPFecd2gWmk92tbWRV8RXoGzoRIEIww0lQhXpwAR6wWZELcyaWIn76cy9Tx49ly/+eDj60iRA+WNfWL1hOIa+apuCzBrwCktJ951yz34VDB8+d/1ZDyRAzHNjPIoOYJ1qeW6Qsl2TXY1A4H30C/nItayB63XM4lWNDHm+bQUgyEKr/3JPyRXBzyqsX2evmzl7siljqcKF4Nn90m3LpPEqK8CqVvivH0BqoBBINsexNjtzCPxG9MpZ8e6BLlaiYP1i4jsERZxFYPPFn5s1wSWCidtM5OqeOA/vP78zp3+IBDfGAgtNHaT30IYUZbjWxheXW7fFdiYxkVeOnCOftIKYgysKl1eH+2Uyl86QFf4AXzHG5wVuKlJDQUTh1WoCR5m+vP7LpBNoLrqG1PqYd7oF45g5vhngyRBu6x37JO+UpGFlz4Ut98iRQyBGbcaAVInPoLpxa/glbcrI8/+CZqPX3HMW1mIn3tkgTqUFdsTntAKxbCCBqmSincDKgG5dzqcoSkWFekylzmVdqrR+7oR3Dy+LRzNrxfFtBaAp0fJ+LfN5RmLO08I4KYCBI461ZJBNOzARMz5o1mbTfwsgCbjVlLSTTkbj/QrFmk+rIU7M/+auSRHaBl/7ZB8hCPyJel8LpxFjGyDab5uqxSG0JlWwaQR0YThet2t3rNeUYH/YLVbvOrpMbP9DBnYBT3b0iwe+5c+OgFMFD6G9FK7JT0Hd/cx+YC8VNYIYRB64+NyUhWa5dK48j2n8no5fNdN8AHhIrLt2D7kdIE9+WoIPPEkWWim2kkNBHRSDVCC8m/CGOHxnbxZ85Dx38dGcNhU91hbFcvK9xK20cR3
 O78agNMY
 p8hA4stCepn2gbPA0MX0JBVIyUdQnWLpk4XN1ayO2oNp+msRkPrzFDssrwCbpinsPjnWZLiH3g0yms6Wrn3IpNRcA9iBEvqgZdt7njxa020rTdKfBK3mfysaeIUHdwptTY216L8onNCmVPybfr2XGyOYVOTp5Aj/zUJqJ6g7fpTuYthSqWbGIO1waI02RYzWBEX8JZsYuEA5Jis+dW8zm7YSvpop7UwzO0aC5ZAhE/fbPaD9NnqyfN7aWA3QmcVUPtw/osVaOb49lh7OjaBMch0SCR3WhLqVZTxdvwJlNSLOb9bCWbyUytoyQVHZWGW5EiHHcyYrMM7p6/ljEIVRICFbBq7C7NIh/IIRI+7UEK1tmHfcpIsiBkK2OnphuU7St9JlmGRR7Aill7iQpEneMIaoCovqnawe1PcQF85fw9z9LuHt8kguRLzFEOd3UJDDHN+ah9uTh6d8dHqI9f3bZ0eiXB5TErvF9MhSvryoUyxqVZ8Or4iIbwQUmPKh+2SSAsImCj+bR0sro4d25URdlgdXCoTXKp33JJWQ7g/NR/M1cTPsnIILx0R7dXNNwSkupFUzpGNRCYi6+v6flgTgymxIA1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote:
>
> On Wed, Dec 2, 2026 at 1:57=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.co=
m> wrote:
> >
> > Hi Chris,
> >
> > On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> wro=
te:
> > > > I admittedly did not look at the individual patches yet, but this
> > > > seems to be too invasive. I also wonder how this would interact wit=
h
> > > > incoming vswap and swap tiering work. Seems like it would become a
> > > > generic problem whenever we need to move a page between swap tiers,=
 we
> > > > have to allocate a folio in the swap cache, but we want to keep the
> > > > shadow intact and avoid reactivation.
> > >
> > > I feel it is too invasive as well.
> > >
> > > >
> > > > Seems like both problems can be fixed if we can teach the swap cach=
e
> > > > about a folio being added for paths other than swapin? Patch 1 read=
s
> > >
> > > I am actually thinking the opposite. How about we avoid loading into
> > > the swap cache if it is not a page fault? The swap cache's folio
> > > loading assumes it is for a page fault; there are other counter side
> > > effects as well as shadows. If we keep it that way. During writeback,
> > > let zswap load into a folio, mark the zswap entry as writing back, an=
d
> > > submit it to the block layer. Then when the io completes. There are
> > > two case. If there is no page fault for this entry, free the zswap
> > > entry and you are done. If a page fault occurs, the page fault handle=
r
> > > can notice this zswap entry is writing back. Serve the swap cache
> > > normally by installing a new folio into the swap cache, but don't
> > > delete the zswap entry until the writeback completion callback. The
> > > data on the block device is outdated (useless).
> > > Do I miss any race condition with this approach?
> > >
> > > This fits into my original design where the swap cache is the top
> > > half, tightly coupled to the user page fault. Moving data between
> > > backends is at the bottom half of the swap entry.
> >
> > Nothing seems to prevent your approach: the races we (my llm and I,
> > mostly my llm tbh) found (the slot freed and reused while the write is
> > still in flight, a second write to the same slot after a fault,
> > load/invalidate freeing an entry under writeback,  swapoff waiting for
> > in-flight writes) can all be fixed.
>
> Thanks for checking and raising the swapoff case, that is a good
> point. I am thinking zswap writeback can just add a reference count to
> the swap entry for the writeback and release it when done. That
> ensures the swap entry will not be freed during writeback. Then most
> of the races you mention for swap entry shouldn't need special
> handling.  Swap off is different, draining the page table is not going
> to free those swap count own by the write back. Because swapoff is
> very slow and writeback is very fast in comparison. Mark the swap
> device as not in use then wait for outstanding writes to complete
> before trying to unmap the swap entry, we should be good? Can you
> check on that?
>
> >
> > But wouldn't that defeat the purpose of the swap cache as the
> > synchronization layer? We would have to reimplement that
> > synchronization inside zswap.
>
> Swap cache as a synchronization layer is designed for page fault
> synchronization, which is the tricky case to get right. That is why I
> don't want unnecessary complexity in the swap cache. It still
> synchronizes page faults for the write back case, independently of the
> writeback itself. Zswap, or the swap tier layer needs to manage the
> writeback lifecycle anyway. In your original approach, when writeback
> finishes, it needs to install the previous shadow back.

I think we still need to go through the swapcache to synchronize
incoming page faults on the writeback page, otherwise we could end up
with 2 copies of the page, right?

