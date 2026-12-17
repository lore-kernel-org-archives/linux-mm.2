Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71429606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbIeuiDC
Received: by kanga.kvack.org (Postfix)
	id 5803B6B05CF; Thu, 17 Dec 2026 02:15:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 558676B05D1; Thu, 17 Dec 2026 02:15:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 446FF6B05D2; Thu, 17 Dec 2026 02:15:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 22F606B05CF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:15:58 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 41099140236
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:15:57 +0000 (UTC)
X-FDA: 85552615554.10.0637E5E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9442F4000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:15:55 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dbIeuiDC;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491755;
	b=zNeSUS3Pf+Tjlgai+pbCPgOC6o3z0vf8nHNA1HmW5eR3daI1JnDIbyqKS6I06958GBM4c5
	/xBSI0zihVuvpWIvlU94wVNOuvmWkNwmTD9w7UcsXp97CCpdnPvyUbSShIyMrJlhjeiyES
	syZS45oITdGoxf9vjWZy5SezH5OBNRo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ANHDA2bkhqxQeeDpfjojw/r/N1/w/B+W2XYrak6QwDg=;
	b=aDHKykMd2YTWciYwUMwm7Xs/k8wXo0sRNa4lQT+Vp4HeTwwTdyNtAKd6ml8mzkdXUo5CZr
	CiR/bxLhGxz2oCxGuJ9QO9nignVR4vZexHRJi/pwC3wOSLtOPB0c4k1+8nbHRSFkyxjtub
	JLD/gbMLGA1lClQWv0fHqDgh0F2JHJc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dbIeuiDC;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1032B605CE;
	Thu, 17 Dec 2026 07:15:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6BE31F01565;
	Thu, 17 Dec 2026 07:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491754;
	bh=ANHDA2bkhqxQeeDpfjojw/r/N1/w/B+W2XYrak6QwDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dbIeuiDCYoWeW6GZ5oG81UlCYjYSdOReZH5kfRL7Xu/mS0ZDKPYLW/TVk7ZZlJm/k
	 9nxLuAJDxz0M1WhrLA6bGbIOnIYEnBEGEoLCFff8O85ldKml7ApDmre1YHpQEtVhje
	 T60dwWbvp+weZOzgKyI6a0pAV2DMcgDnY9NEXqkVpFaNeeBGpwrHoyuH2HqF0zptUs
	 U2oUDK/HrOckoMX4EXcDpIpGXr2lSWfCsYFliOPhGzIBoW3WnldIHro99WLkvzU7zk
	 RDapIDScQec+9nuapoxLgMq2UpnEhXRUzOeQS2psOkeI0LkCMAHiBpRED423u+dRyJ
	 HxSvuWxC9Qeyg==
Date: Thu, 17 Dec 2026 09:15:45 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
Message-ID: <ayOMIVopPVCpY5jO@kernel.org>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
 <6a2b28a1-3632-4b4e-a4c2-2ca180e00961@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6a2b28a1-3632-4b4e-a4c2-2ca180e00961@arm.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9442F4000B
X-Rspam-User:
X-Stat-Signature: emyxnqt71qiinqqpmfhexjussjpa8tgd
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797491755-938595
X-HE-Meta: U2FsdGVkX18AuTku6IL9tVR2Eeoat3uEIkml7JGPCkCptRPZjSOFpUGxGofIrSh26onsnwd4kEsLltUsHxM+kIGfojPU0vt9uvaa4SfhEiPWDmrbTcAP9cPehBqs1k+OMaOVJ+6vpkDEycmsMyM5V1n79yiBNz0WgBVbb8o/ad7QAyQ+9Rm1PvyO58eE7W0P/sWl/BJJ3xtuFVPQxE+vJ+psnZBS74Puqssyv3qLApGVwzQ6NpmCGlc46MtzmmX6yEUFoiqonyzLqRIGDSkDN752OyCGmcl5gHtGWwQEZys/zyoz6aVlNCERtSoRLqevR5JD5fPswroKaQL3OfOTqKAnWkFOomJG4B/opppzJXmYGAdbQKbVduwQUAqSxlgCyNu5nBb/0O+f53QcHegVjRXMgSx2YeBFtDgSWoALG5A4KPhZt3tGXvc4EzYXWT+3D+ufpaTpyzOIfM6LIxLG/3BiGk1kAXifkVmGvMxTqD6geRrKwmkZRVwVLhy64adxkfd0JmfHfnLzNRTH7FKDar45jxBo7qCfYZl82CwEt4cG7tPDvFDptilezbVOShfmseLA3bj7I/K0uN0bpSNjVgIzQVh6r5EzZ864TvQH1WoxFQkjqsrcI8KlfaM8LRPlgexqKMqLO3VwiNDsWBmpFqQiG1aHLcERxdqwsaVZDlYIXfkheGchK10riSuazNhj2w7WbavbT6Yj3IM7MnqdfmYeGXAFDX63kylm9vDBQls9H6NUG3OFIyuLCAhvOTxswbWwgVE6e7bp3zCGLqmIgyXNkk8L1LZ7oroAQEyoCP0JJreER0NlD9bWXXdoqalgeGALJ2Hab5uu98EB0ctzs1x8ZqLUudUBdwb9M6hxnFcgXu8PQy5RhzR7CZq6luvegmV3hI07ay6sgQbv7kkhNEyYDQxSdW/cpdcLBPkTzYNIu/+wRImIAJy70Vc8ycx0zZ27DowYAoOS/swuj6o
 qi8kTzN4
 +g1W6AXjwNwx24jJM7xLLiTQ7dyYmAHXzTYYc4Mgf9SGKapRLPUk1NQkA4SclIrt5jJJDix5qXNWUh7rCQYgFjGzXVAEQ6P/9lV1C9eEaWtl/ta4qpzRr7Pc+N3hajuqkNEQA5kYqmUGkOVSIx8BvCdur3CNJRb4Jh8hYJATd+r6RmozEWqVhGfFSYtog1hOnSn+v4qzOd3jbGNmCKKvOG7XNmVuueJMM+LK5x3hEObcaSHur06m+EalY37Hi/On4kbcToJd0FviPJQx5uDslcheT5UNp/RkQm5KX/cDrYZLKuDv84R596Vr/Pu4KTUZpPHgmQISYxH8peQolB9JySZ8oGLUhJ/jzjB+/HrUr1zkVxm3JWHGPVuUzJqnyEX3bjrA97r0awcDv9vJCzTIdBcefHAiLhpw5jlWjaKn5KYDEDY1DRetZYvlTwjhJkvHnygYxWz2l3iHkqH4qtSjBawqtRhhEmtzWel70pxnckWJcQvbSV0xeXe8Fzl4mB8zNMrOz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 08:25:37AM +0000, Ryan Roberts wrote:
> On 14/12/2026 19:51, David Hildenbrand (Arm) wrote:
> > On 12/14/26 18:25, Ryan Roberts wrote:
> >> On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
> >>> On 12/14/26 17:41, Ryan Roberts wrote:
> >>>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
> >>>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
> >>>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
> >>>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
> >>>> zero page. Neither operation needs the old shmem folio's lock, so either
> >>>> can complete before reclaim flushes the old translation.
> >>>>
> >>>> On x86 and arm64, a thread can therefore read the old shmem data even
> >>>> after the ioctl has returned and another thread sees the new contents.
> >>>> On arm64, installing the replacement PTE before the old translation has
> >>>> been invalidated can also violate break-before-make requirements.
> >>>>
> >>>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
> >>>> =======================  =======================  ======================
> >>>>                                                   Cache VA -> A (RO).
> >>>> Clear the PTE for A.
> >>>> Batch the TLB flush.
> >>>> Drop the PTL.
> >>>>                          UFFDIO_COPY takes PTL.
> >>>>                          Find the PTE empty.
> >>>>                          Install VA -> B.
> >>>>                          Drop PTL and return.
> >>>>                                                   Load VA through the
> >>>>                                                   cached mapping to A.
> >>>
> >>> I think I argued somewhere already why we don't really care about it, and why i
> >>> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> >>> that's not how UFFD is used. UFFD users either zap or never fault in in the
> >>> first place.
> >>>
> >>> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> >>>
> >>> So I don't think we have to worry about this in the context of this series.
> >>
> >> Hmm, I think you're saying that if user space does dumb stuff with the API, and
> >> end up losing coherence, when we don't care? Dev has a reproducer that shows the
> >> user definitely can do this.
> >>
> >> I guess on x86 the user is only hurting themself, but on arm64, this also
> > 
> > Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> > different reasons" :)
> > 
> >> violates BBM requirement, so left unfixed, a rogue user could theoretically
> >> force amalgamation in the TLB, which would be a security escape.
> >>
> >> I can look into fixing it only for arm64 if that's preferred?
> > 
> > I guess we can fix this here for all. I was just confused for a second why we
> > should care ...
> > 
> > Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> > get rid of mfill_sync_tlb?
> 
> I have no idea; I was trying to minimise the chances of actually flushing.
> 
> I'm using mfill_sync_tlb() in a later patch as a convenient place to put the
> sync_tlb_flush_for_bbm() call. But I guess we are going to try to figure out a
> cleaner way to do that.
> 
> If we don't care about performance here (or are convinced this won't hurt it),
> I'm happy to change this to unconditional flush_tlb_batched_pending().

Normally UFFDIO_COPY/ZEROPAGE are completion of a page fault reported to
the userspace, which is not exactly a fast path.

It's still worth benchmarking, but I believe there won't be measurable
difference in realistic scenarios.
 
> Thanks,
> Ryan
> 

-- 
Sincerely yours,
Mike.

