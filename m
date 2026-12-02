Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 799DA606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO3WNnue
Received: by kanga.kvack.org (Postfix)
	id 860C06B064C; Wed,  2 Dec 2026 11:01:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 811CE6B064F; Wed,  2 Dec 2026 11:01:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 700C86B0654; Wed,  2 Dec 2026 11:01:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4DE756B064C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:01:00 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BB12A403A4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:00:59 +0000 (UTC)
X-FDA: 85499506638.10.FE2CF38
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 03D59140013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:00:57 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TO3WNnue;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796227258;
	b=NOJH5c6LUDueHCBWZclrsl2ofHyqR+t0ygY0IpK5O/PR2lgNsjG5qocvaMHqgveJhydqev
	L8H3gzei4u94hZqdhD6PfF8s+iM9zdjlTk6ye5IWxPN9dTwpl7+qyWfW7ZjNvfglACT1Jc
	8RJaLg6W08op87+8TyJTLYjPWVRuo+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796227258;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+ZFqmf1VF5I59AlWFtjy5thzvMVoy0ntZIz9nTAJus8=;
	b=M43aRKrUsU+OE1dq8sdvypA+DUO0lVKx7Tzzas82Lts2S6C/x47vkFV9kUpjIsBzugEmPN
	C4ftkZb/I0d4pCd9Ip4+Gdxq6nlNACUnIIal9DfCb8p0ERWfc2lECGPYB66H2mf+uPVFCc
	4WgMe07X/V3wdcz30HjCfaERdsY1yKg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TO3WNnue;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7809660D7D;
	Wed,  2 Dec 2026 16:00:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968741F00893;
	Wed,  2 Dec 2026 16:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227257;
	bh=+ZFqmf1VF5I59AlWFtjy5thzvMVoy0ntZIz9nTAJus8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TO3WNnuebQwBjUZTrEwEnYpYr58mcrdLry5GtJe33qvWwFCCv1Wjdpm2ZA4x4El/t
	 O8nd3VTFp+FVjEWJ9ggqrQBvXakOl549HXWP4K3lRpOvaUHrzBYJr+HoXW/ZnMY4Wv
	 5j2+mS2azpbreFHBdf9T9xxp1/PXA/oa9c00lHlGaw6RkCve4XRwC1KQcAuWYkKv3+
	 uswBu+qbtYq1cQXtskXE3hTnTmVSFEx3k3pRgS7DNjnTaCMrhAcxef2WcWZuGlMHjL
	 7jofc7BcdSL1D3T8MOVsrhGfQFREjii9LzSaXhiR2QTo+I+eJUIlBrZwkTz2vQ2SGw
	 aTEm301apEARg==
Date: Wed, 2 Dec 2026 18:00:51 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/secretmem: disable memfd_secret() if secretmem_init()
 fails
Message-ID: <axBAs1J30yJf3zI3@kernel.org>
References: <20261202113847.1412019-1-rppt@kernel.org>
 <c5a883ed-5d8c-4fad-a911-4c09b1a70acb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c5a883ed-5d8c-4fad-a911-4c09b1a70acb@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 03D59140013
X-Stat-Signature: ni88cjsjsdhzozkbck3ui5rkow9bka87
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796227257-878436
X-HE-Meta: U2FsdGVkX18ETRbKX6jTvdpb867BRg+XaLq0R3FQqZs2yeEulpiN9sC0QcItxHi2QAM9phyfFLkLzKnoWWLMy9MDWZZbmaXPYuTM6Nxb0O57b3FMcOTVGrf/04PxuCBIJRzkDGYCu+xc1E4QRwc0JKytnlhzAfaJ4cA8DafFt58YoDTDwVlkYwX70DoTYwnPE6zO04o8CjUHiAL6zM3Ge6N73PLNV1BKPqYAkOMYFWVJ9wlO3UrdsqFsVe08AnMi/TPNXWNbiSoWaPlParuXjpmlWzzhLwHAFIeYFO4GAfhVlRrhUtiSPveiOwg4e1yvsDKFff/2dZxLu7aL/k2Axygth5g8OD9rcbqvldDjnLviPncX2qy06ECvX3yhoajf+/522zPEflFKwOKNbWnpjPiQOrZKgg2jVdpLwUjCpT8rfbmOFWPMlpoIbnXJRtPNEgMlraV2jTAKkv+P6U//yGne2Y2ivrprAYo1iN5EtxDaFa2i54E2MpjuvoRrv+MjMWyqDLblB3/mxXOec/P7jRP2fD+jJiKI5IWHCzAXyM3LaXzCx5gs92N/htMPSYHmdDgDAryy2tJO+6HAhm7dR9yHJsMcVed6H+m/BZTsN42Mrn4fm+ko7IPHSpPBbeQByOTlF4zxOOAV8LbqyLaC0pPP5iAJheyhBRZmN3xy3yYD53fWxuB3bJpvmSoTW3W8g7Iah3LkAJ4qkFwMXYl94VnMLpTQK2ABxTYHjaOwSe5Y20XAkbXizxHtUECQTZZEFQLq56lMRXJS6oaGrdQWUcUhi0JzPgL1S4pV1SPQlPTjlO/DOA1/ZTvRlT0feLxKx/bTkbxRmKnSxaHohrL6J53M7XW3vp/wDgtbHjjf+y36ncKokFzcx4B97V+fve0Nq40e6DxHu89zqV4brn3rgARLcgMNFz7K8c1GDTyJjkkYzTXRV7CmkPdU+zqn5qJN0FWofhvDndZEhKMFgVx
 YBShb3Nh
 ODbjvoIuNYONnM29ShchSRGKVELuh9/J0ZVQBxjKjpd4GbwpC6q5IfmnyoYUr3THJauRY9A5wwNZKctCyc79baiQhHYY4fHOd13+HA+G01/5aCZwb2ayG70Bg5TmPPeydA5142eJJIQ4tzsErXewgqAD6kIdJBtAKLJWhfIYFuAtT/fdhl0Xc0St3L1nw3Qsmx/Me6AJOKNVEhw1gGv338zeeKbLvFeP5fm8YKan7HFV00j+1az8vbczeQLInPSSbTJbuiQ6KsNmAJI8vj8bDfkvH4KEsllIqoqgTK4QuPxUI887j1SswB592VicT66hluUiUf9QZVGP6slSFaSE2fTJw3aqcTEW30+XOhpOk3U6FvYK/KRMChJ50voO7nRx2aOp2GTXB3pSAf9a68taxTzwJJs+6NmaJ1zTd/YMDBhNMSRR+nzE1jrebPlifhGIVSLRTj7esj12aR3E+S0tSirkl0xcY3z2toDerWtjIvAXKy6LBqFOelzfDWB54zXit9sqxXrVbzFEXsE+Acq8GUrulri+mhmOTr5wE0VxB3vXwTXe3RYlzTN3xGLVTrET19qi4Meuyyh3iZeQY+o2k+YERlz/9s0VQDI+V
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:44:34PM +0100, David Hildenbrand (Arm) wrote:
> On 12/2/26 12:38, Mike Rapoport wrote:
> > From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
> > 
> > If kern_mount() fails in secretmem_init(), secretmem_mnt holds an error
> > pointer, but secretmem_enable remains set. A later memfd_secret() call
> > then dereferences secretmem_mnt in secretmem_file_create() and oopses.
> > 
> > At fs_initcall time kern_mount() of a pseudo filesystem realistically
> > fails only when a memory allocation fails, so this is unlikely to happen
> > in practice.
> > 
> > Clear secretmem_enable when kern_mount() fails, so that memfd_secret()
> > returns -ENOSYS as if secretmem was disabled.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/bug/linux-ad411cd2-f343-445a-b61d-9fb3eb712762
> > Fixes: 4eb5bbde3ccb ("mm: fix dereferencing possible ERR_PTR")
> > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > ---
> 
> Unlikely to happen, so I guess no need for stable.

Indeed
 
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> -- 
> Cheers,
> 
> David

-- 
Sincerely yours,
Mike.

