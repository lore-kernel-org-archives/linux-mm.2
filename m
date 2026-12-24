Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14757606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 10:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/zQSwPO
Received: by kanga.kvack.org (Postfix)
	id 2CE406B05B0; Thu, 24 Dec 2026 05:38:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A6216B05B2; Thu, 24 Dec 2026 05:38:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1942B6B05B3; Thu, 24 Dec 2026 05:38:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AB4AC6B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:38:56 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 237E3120A97
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:38:56 +0000 (UTC)
X-FDA: 85578528672.19.D5D3178
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8FABE4000D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:38:54 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="l/zQSwPO";
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798108734;
	b=c5R+Ndit84GMtqa7EzjUpqY5L/d5MnnOBBgINDuOZQn4DpfVzoMy0f7672r8NwECoveVFX
	FoYlNt6teDMAuu8PIovqElCHzaRADp84G4yLYldP5KnpB7zWUuW2l8LSUDjxU71fjG+0Yg
	3jmMUEo1wwCiJrEpEYl2yhBm/xktWBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798108734;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yn2dxzx/8ZUMoNboNjkUlB6RV9N+4n1rD7o9F66tfV8=;
	b=EPg3Kyll+O2J50tQbcgm7wdV/bPBU8j6zNUbGZiyeoWTWgrNSEbDDFrWL5q2iz2yfP792B
	CtUMF+Hnp/izSsn+atgDMPfmaeAqZOgk9duVukVV2Mzcr/styiTMiH9qK13QPNBjt2gvOb
	p8S/jwprvIc+SihcOUNFNhvl0xFy+e0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="l/zQSwPO";
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 293BC60E5B;
	Thu, 24 Dec 2026 10:38:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A63A1F000D9;
	Thu, 24 Dec 2026 10:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108733;
	bh=Yn2dxzx/8ZUMoNboNjkUlB6RV9N+4n1rD7o9F66tfV8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l/zQSwPO9bZkTgI76qVO04IjvyF1YTqaoMTm5n0+X91OA37upMDvbNKNtsMGs86uH
	 Q/S9W+aFYeMgXqhvHvFWUaMEB+01SC+MWD4J3lKelGVPM4FPKjXzChTAxaluM/7Wf5
	 rujorbbmUOUbtwUdDyN6SibFGdUQdD3uXBlOiLODN/acvgLclAj1k8r3Bk/8w0VNzE
	 VEnkyfk015yR6eDF6YYK3Oy9m+JaOxMasb4sVxY8rf8vJ4JfuyD8kejYPy4xRts/gu
	 XPZnKW8S6hm62VHkOGgVrgI7Gj8PAIX3xN2Hau0Nbi8P4VQs+SWA2lFoyrJQH3tM8W
	 VHUZJRc68h40g==
Date: Thu, 24 Dec 2026 12:38:49 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, pratyush@kernel.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
Message-ID: <ayz2OfFCVnN69LoM@kernel.org>
References: <20261223153030.2289743-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223153030.2289743-1-tatashin@kernel.org>
X-Stat-Signature: prqt7da3cj531bi44gdnwfk5treckxoq
X-Rspam-User:
X-Rspamd-Queue-Id: 8FABE4000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798108734-227543
X-HE-Meta: U2FsdGVkX19d0+idgXL/v649/c1A4vO93aGjjv41coKq2s/gqx93v2kua5+slQDEitoywTbOaeRKKsIcerF6G90KgqIgJCSb8GNS4XLY5Kf0gOZe+gnyS+rqpZDwCg/XA+hoMM5C7ZkJCY/YUBIrfDu1biXj5BTVdS/shVzkehHOH+1wzlVwYAVkrua0fRKSBKLO5iv6ZAEVnpAUMKPwouoJVl/yjzEpP0NlmSdHH1pW+9kBToFvB2otOC901qiOpyFX8oxI2ivtCXOsWf36c0+rIjsnL4S3nMovuD++S09GJyT35kK64MIX1aqq7w5S7PTP+EfMmHvCQHxIdcviIv0RI30q0jjUa1K5d5T2gkR235kJrSFbqJPMbHSzie6aDb6m/GfMHuNu7WAb7scMpvbe8/XDbeRPM2h8dz6CNLONSWPh2Sv5Nv1VHril7CTouRDmWqsQscbLSnGsQmvmJoV9OrUUIr8dpN1BcfVbAB2LGmmoT1QCJMnnk/n0DWs2y1aEHzhaUSNikt3m5060IUGki+OiWhh+pt6poigX5a875q36dO/iRgTqLB0l8/aPL9M9R0Au2DJfkvsgGn+/+wEX+MKyKmInakJ13EfSymGd0fcV0UgWjgrMaHkCmVifvkbQvhCB51TGaF8goBo8ki6bMyV0QHLBjfUcPy2Ij2nZLURY1SXM7FgLT7Uz8ICjwa04N4rpCRpFK58EPHLaIpayslwsu5yxFL2wJXCWZpmAl1ArO/WUDNWT/9a/Hrrz+lNSmKCGhJklIq17sdLWmemjcWyE8gu0zZz610tgjJIMdv0GTJjAd+U39FSo4ajIptIgrUM7prJcs6GwIM7I/Qdl4n4oD6OEpPw6FqcstEz0TbMg1NAkJBofepFtXxLipk8fzfwwZeJmKiQRlBpRzlB8KLvNGs4gkYpsvh08svHKpXfdBXow/sIuNcr6iK1s5Xu8eYBmQfiVFsK3hNF
 6F7nQh7X
 wJeV7l+m4lkT8+fsSetaETMuSMwfdHaS65RtdLz4lSExfGFIqP7r0gY4WeJEWYkPoMAiLTMS4GvMvTF9+bDshZ5X1Jcxn9BL6VJa7oFyi7tzc8z3UdWOHqgdTjj6X+50+/ZwP9IC+huBzzkXaQrMV3PQza3DPZk2TTFYcXA8UwSpOWo/9MSEj5T4gRd7q3f9ssoASSKWDfN9R3ziSVa6hHZ30nccw1tDk5KLXeOk+G069bDmviQf6QfEmwXZvHgL0MRbCHM1VAgP7EM+p3aPjIQhPDJ6ZaEv0HrsCAE8yDLJUTJ1YKpDuoWUXsLaTkeW7OqAxr6GD8jwwOau7acTbHm52gPd9I81x5aZpwT+bluDDovH0MYogb1FHfPedigsZML+BjSVNvUEh/OM8J4q8NxdOsH7MPQ9FmU3liAUVk7w2ru91FBwoQkr++BxxBugoNP4BQXXBvqoRrNp7cZBmkNA+xU79Stz6mFQHvT4tp0mYOwprBHeKI3xMZjpEzN2DXrTtUr0g+S0/8ITShmBrMZqjg247XQmEg3l5xtPEzpQh3U4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

On Wed, Dec 23, 2026 at 10:30:29AM -0500, Pasha Tatashin wrote:
> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
> KCSAN confirmed races with concurrent lseek() in both
> memfd_luo_preserve() and memfd_luo_freeze().
> 
> Drop the redundant snapshot in memfd_luo_preserve(), since
> memfd_luo_freeze() always saves the position before handover.
> 
> Userspace can still access the memfd during freeze. Taking f_pos_lock
> would not exclude all position updates, as sendfile(), splice() and
> copy_file_range() can update f_pos without taking that lock. Waiting
> for the lock could also stall kexec behind an ongoing I/O operation.
> 
> Use data_race(READ_ONCE()) to take a best-effort snapshot without
> blocking or failing the update. Userspace must quiesce operations
> that change the file position before freeze if it needs an exact
> offset.
 
I think it makes sense to add something along the lines of the last
sentence to the docs.

> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  mm/memfd_luo.c | 9 +++------
>  1 file changed, 3 insertions(+), 6 deletions(-)

-- 
Sincerely yours,
Mike.

