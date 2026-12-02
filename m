Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 432A3606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTQytvhM
Received: by kanga.kvack.org (Postfix)
	id 212B16B05D2; Wed,  2 Dec 2026 06:16:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C3466B066D; Wed,  2 Dec 2026 06:16:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B2896B064D; Wed,  2 Dec 2026 06:16:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9185A6B066D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:16:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2BBCA40294
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:16:23 +0000 (UTC)
X-FDA: 85498789446.20.DA759FC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id A145BC0003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:16:21 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YTQytvhM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796210181;
	b=mXwsP8UR04rUBrQaGNA4ROEZxX/qf7VEKedWXBzM0uhJq9rtYcoSyEuDkXefWOoI5lSM44
	ZKFgOb8hBzg8fikQEHT146MF9c5u4AjOkRy1m8Mp+EogEeugV8oPBKk9fYZqc1ZYsdsjlI
	chxJJYjtiOLRfK2xQWmV2UvKRoIiYR0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796210181;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6+gJNr9D9bemi4T8aduKkYs2E2llEWwwwx0lGUjagwQ=;
	b=4X6oIjfLiShLTqLXgKWQ8jawZduhZrvYzKdihDngP+gE5FpJO50Xj01lPWTWoHePC20JOJ
	6xet5czFaKZh6EQdEcbvRParLJnu1zPTu2VDRffY5fM68NjoilEqZFL4UEXn0PXsdgyNs7
	FC1mXjd+qaFGX1sieDFrRkOO/QkuzH4=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YTQytvhM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00911605CE;
	Wed,  2 Dec 2026 11:16:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217201F000C1;
	Wed,  2 Dec 2026 11:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210180;
	bh=6+gJNr9D9bemi4T8aduKkYs2E2llEWwwwx0lGUjagwQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YTQytvhMvzJBM0yp8zT8P8OY/Iws70GZljRfAHR0CT1xwkhuTYXbMwmIoWAyKB9WK
	 ZsxNm53laJn4vXT17/324Og5GjaQU+6gbtvB9mVrWPmV3uW+rt4UBgwoqghpn5dtxg
	 FCUMa90CC+SXaFLyqgpFYmxVWpOcrfe+FpRFAccqS5a0i1QVeVazmLevKvwj3AVzSW
	 FT1Pxbqb1Ar3gDr8JzVo0jIoID2MXDSQ1iU864Ii0S76NDeKzhlkrkkyaoiLSiJzBV
	 78A02fTRqPFNH4fGDIdvZoBBRdMkrhi7TNfShncsw+HFaK0tFILibP2FkPkHIDJQ0a
	 Qc8yNctq7/B2A==
Date: Wed, 2 Dec 2026 13:16:14 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Noah Weinberger <NoahWeinberger2003@proton.me>,
	Pedro Falcato <pfalcato@suse.de>, Peter Xu <peterx@redhat.com>,
	Vlastimil Babka <vbabka@kernel.org>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/vma: undo userfaultfd unmap preparation when
 unmapping fails
Message-ID: <aw_9_olDK6cL7Ah1@kernel.org>
References: <20261101-uffd-unmap-abort-v1-1-1588d7a7c61a@kernel.org>
 <aw7cP2X55GmrAO9U@gremlin>
 <aw_E0GrHvFiXj_by@kernel.org>
 <aw_peySwzE_Rixs7@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw_peySwzE_Rixs7@gremlin>
X-Stat-Signature: mkn9aq9zw6k95x5pnodmiu5ayb1dohmb
X-Rspamd-Queue-Id: A145BC0003
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796210181-254857
X-HE-Meta: U2FsdGVkX1/gkAkHIf+b86+UAiUdFd010L7oghiv17dzPF1AG/GwaXdBGzZERCzjA0wj8wD9MFAbI1pRekDd2mQX462l8VA5v0lNTerXQDDS2a9tTgjK8tLVGG1VzEoJRFpKDvRLdonzDrC9cqXbHDH60nwSq7JXfW3DRy90YB4QLuyhGK32BxORFZw6x5gUfv71RUyus5Sl5haeeD2BINYWPPIif9Xtkx/T++oLODtxUON02PaXyFWMHH9I036W66t/qjikhp9i186LsWWoRfOHGFI20QHh0JJYDkYO5Fu+M6bF6Nii5Yfd1S/avNShhItnboIpM86OidpJCHXH6sSwbaQD3foxuYxD0CLJ0qCu7G+HjBttB/jBaSlNdyRB+QyvouI4vtt8PmomOPYh3OGD2LFidPUcpG2qdLKHvByEW8jpFnaszBYxUzKjcM1SIYh2BWs/QQ5IekpjOJ8XwUPJ56+7YZhb5YdQc5GbWi+MQDgFtkBSpfwSmvZZdTaLxOUEx3OAL5A2rUn3WHaV5is1imNTKxmQx/W1KF4K8LrVw6OeshsSDFllB5qbCP4vINkzVnyMoHWpy+Ww+vNQCSV7LMVhPUVxiToH0Wi63Qm9IAK5hPQu96esC3AUWsKo9y8qlZVLj2bxtisKBMjjJuhI1TpWbxIniysLhlExuuBPP6ac4DmYVoYX8SKjNXi4v6UwlRugavkt9aZ2D8M+XYAxVBfdI6hKnNDnhmdgeQoEp2Pcl1v3WutG0WQ0RH6xuKpGBLvSMl/FwyFKkRxM2Fz2cskDK0QWoMDZdbhZrlx8jL2HtRChqOc4C8zKJMrlhtqeSPOKnqQzrcIA8pPeolxvwMiV5NcRZTDR6vEYDkudCzIMdJo2uD3GyWndRjW8zhryCsS7QYKaBCrFJK7YCvXdXbNj9GG5XC78mCA95Ia5s/GtLHsh3YXGQidPLZ7sanhIyGKdfN+muoXdUUK
 ZfTf8ucE
 /rSV5Fv8cZqjjwftsePC2d8I6ClFWiizKTOgaXx6QQc3RtSE6DVGgutqamTqeQGzb/Xi00+xtmoK2cdog7shwwZIHQHoLkXpA+y9wo4DHE9L1oXsktrJCGfecGsa5IMLDtuCzB6FgYBPf1rKmTPxtWjyWG0f4zmpNMy1ytRbjcNhZFoNANHmxSUU1YzvRRDlmrADH5eY0QWSQX9CU5qr8cgvqpL18TieyyiozVu9qqced9ZNIiH8sScLZwJxQqKAKxfBVoy1hyG1YDgWRBZ6xrbJrM7IgzJJZbiSC/yVsqGL5PmcVu8q/UochybykO7RFl5rI+yQvfp4hhCUS42vtH0Wg9Dg5J0KntDoqkKkUzfa/sP3KCIAklUmudakVjh+n/4zOEa16XJog+59v0o2Qi4Q2ZJst4mDIonqQLEdL9C+Ke861Gs/vGGri8Pppf+BqtShrWayIDcvJ/bm/5QB8owrP0OvDy3mR82eV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 09:50:55AM +0000, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 02, 2026 at 09:12:16AM +0200, Mike Rapoport wrote:
> > On Tue, Dec 01, 2026 at 02:56:49PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > Ahem. I see this got merged already without any input from VMA people :)
> > >
> > > The AI slop wave is making the workload nearly unmanageable, so it's easy
> > > to miss stuff, you are welcome to nag though.
> > >
> > > This gets fixed next cycle when the VMA tree becomes independent, but let's
> > > try to avoid this for the remainder of the cycle please!
> > >
> > > I wonder if we could have avoided propagating this terrible linked list
> > > stuff here. But ah well, too late.
> >
> > Believe me, I tried :)
> 
> Yeah I'm sure, sorry this grumble wasn't aimed at you :) this llist stuff is
> inherited crap and the AI fixes put pressure on getting known issues fixed.
> 
> >
> > > Maybe not possible for a backport but would have been good to explore at
> > > least!
> >
> > Maybe with vm_uffd_state in VMA, but that's a long shot.
> 
> Yeah, I maybe took some fields in vm_area_struct that impacted that haha ;)
> sorry about that...

I'll revisit this when AI fixes madness calms down.
 
> --
> Cheers, Lorenzo

-- 
Sincerely yours,
Mike.

