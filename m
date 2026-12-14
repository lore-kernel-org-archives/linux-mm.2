Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B91F606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSi31LIY
Received: by kanga.kvack.org (Postfix)
	id 7C5B86B05B8; Mon, 14 Dec 2026 09:29:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79CE66B05B9; Mon, 14 Dec 2026 09:29:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B4016B05BA; Mon, 14 Dec 2026 09:29:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0C64D6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:29:06 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5B106A78BD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:29:05 +0000 (UTC)
X-FDA: 85542820650.05.BF92567
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id B8912C001A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:29:03 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LSi31LIY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797258543;
	b=YYoU/FYlCdFcmTLlDJCVByHBL0c8w1fV1F1U5VIEDaxSy8dDrZOeT6+AYrr+BVZuvea1p0
	o810n5SCvrxuh5VHbNTAeOOj+hLBqyg7dcGWgtvxQcx03DrUTi3l0FDDyMPPOH89PuaAUE
	gDZ9ilxy4iuJrVTCYsmbsn84yaLsoKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797258543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dr73e+60MZOEhOzzXbX+fAr1/5RHpjSaQvawx4epJnE=;
	b=5l0s25XhGY85QJMmLDqo7phUUJpACKqmZXJd0AQbfInBrXCRc0MiQ9ydPenD4a8EAxUD+R
	MVk7xDpxRonLCl6UAZD5nlJfNXDlOc49iIFaM4K2Yh6pZU3xzra+pnlSySSSqCPdli6VRX
	9a84OOrdFeBeYE88RFHUhht3cALFMyU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LSi31LIY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C1B961D39;
	Mon, 14 Dec 2026 14:29:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895F71F01565;
	Mon, 14 Dec 2026 14:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258542;
	bh=Dr73e+60MZOEhOzzXbX+fAr1/5RHpjSaQvawx4epJnE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LSi31LIYlVorxe7ExEx8fiNmETEn3OGgePUcBBFiruO1dvkwDIpTelNbeFYcxA+Au
	 j24w1CsLSMFaCEFoB2pIso6S69JVj1hHaQDdSj26j+Vx2su5Eil5lxbBB6bfp32fvT
	 Anat3166gitcicxnZoYlAQCpQyqDctYpvpIRFoEmW7prop8/y0E/Q6CPN02M0sh0G0
	 e2cwrOweTg4Kl81ODLSao2Q6Q3btqyYTwc0d0z9/RhhYD1lFoj67q5ow+jSY1v3s+T
	 UUCzFHxT/OMrAJS+OZNSpmkzZ7R0xW7u8HRtG5QYnd9K4dv67AMjRfBjXBUQg5Sxhm
	 7YXLuS0ZmvR9w==
From: Christian Brauner <brauner@kernel.org>
To: hch@lst.de, david@kernel.org, axboe@kernel.dk, 
 akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
 Naman Jain <namjain@linux.microsoft.com>
Cc: osalvador@suse.de, logang@deltatee.com, leon@kernel.org, 
 kbusch@kernel.org, ssengar@linux.microsoft.com, linux-block@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261203084315.3776182-1-namjain@linux.microsoft.com>
References: <20261203084315.3776182-1-namjain@linux.microsoft.com>
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
Message-Id: <20261214-altglas-stock-erzfeind-2ceb222d4c2e@brauner>
Date: Mon, 14 Dec 2026 15:28:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8rqmg6pxb3c7o5zd54pe946qawtcyb4i
X-Rspamd-Queue-Id: B8912C001A
X-HE-Tag: 1797258543-809635
X-HE-Meta: U2FsdGVkX19FAVzPb0NQjeY1jpb0uLfAa0IBXH1460lFwN2K9zl+wUBmzoVHQj2UK70HnPKguFuM8kAdrSYsP2BP2vfLe0J/r3AlAOSYj98neJd/rJ1QEmtjoYk8Lcx13cGurwvstnRWPCygdXSXFbu8Do8c9DINXCH6pA8999reSbxvWwHExI5gWPyHzmRyp1f4jvKIaYYDcmYgF6XApnnrhYXdsV0mut0tp88nYMZpvYKUqYoVur4huVLieSXqX1znRctSbpJT4ueiBXDrlYuZ3UEnKKBHZawMbZ6VDOs14MjcExa08fDr4FFg6Xojf80bzlVqf2fEHRkYDp2CP5u8EpMKy5QSOf5PnsjaJHGkfhEKYZYvKVO2aEtEzCRYiHMrIPyvbDF4yswRwM9HmPjR6VwC3UnDSKtMtwJLmH0ALjTpzDAtZGFaN8x0uK8sfEvXi84gm3qJVEriGlOJOf9nlIdl7u7PdxcIpmsWt2Ssm0aTg6jcamdu64N03LvuDBmCTAK4fV622CP2Z90/IJEHN7fM9QdwmHD3qv2F+W2dy86XmII4dcZ2WO+As78SSPm8EI2mKkWBlNN/mYJq/OJ9oKIsAb0gj1620dU/gczuE1D9uSfZ7RBy1zvgj0QY5NO8DwsHPNgYoPPW2DzZkCpbKWpLxePSJwigN5cMc9wVJ1uQXsaoqVuDL2tYKa2XZGg0U3otG7IXZ3PgtrPc3VSvLbTKqTZq9agpoEU7Yp9w41Qnm9ytquV49oK6vCkrp0Cub4lP0irssfz54OxobPbGuxMsa3Kon0jROkBrW701qMRXd7soG85JjaExD1U9rKGUSivv/UtrHmFUKDyi0w2wbDPgQH5S67U3Gnn1fcAvZRJ586Ckah0ZaEGThg4D+DokoD3vMllE4WF34l71PbE8g1EjG6bcvABnWYMn6JV+EOez/sCVnIg4O3qyPM+Qaa6rxCMnBX6pXJj/Ql6
 XSDkTNx6
 DGcn6yG0LqUHUypiOa6efCgQnGZhDLC8FYZqnlSVdDf1zJlbAK4fB9BKMwQcVqm4c3JpKs9CpDxaT+CgWn6pyZrYh2s8LbVfObllw4T15WY9ZnUcrlQgYrRIN3vSOAMQwgwirlZ2h1DK+SYdllPqSUQqdTuyJyl8CWtOxplpaK4T6dWj6Iz3X1Lv28FRBJvJr2dKq+9LlcUOCrprfwXKGKf0YOgK2gMsEiqBxP675VFr3MKS31NyIhqMkL4OpK9rlGvjNd+Ollo1vg7zWlpX89tJFbEU5ip0Sq297LIWB73O2KtYJlRpdJh1duz0jZ2YxSIA+NoxawVqH5EOGvIsrJyWLLIaIrOkBIo264C3/XYJcA73jBpXaOcAB6q3ft9FCaHMdJZgW9KT+vVR1X/zZ48lQnSuL9u3e6HKMJbBbkBk/bCjVffsP+LePGF8kqCfbAGcXrgxk48a4BSW6RMDCe/JANMUzJJiwphaREl/C+A3JMjUiDuvOrEc7XcL0w1ghQBk2xhqkhrFF7PQzn7c5CdVNg1zkO8/HJ7BTymElUT890BaXa7CGHucT2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 08:43:15 +0000, Naman Jain wrote:
> Commit 38446014648c ("block: don't merge different kinds of P2P transfers
> in a single bio") made bio_add_page() reject pages from different
> dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
> with compatible DMA mapping requirements.
> 
> Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
> compatible zone device pages") allows these pages in separate bvecs.
> Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
> prevents physically contiguous bvecs from different pgmaps from being
> merged into one segment.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] iov_iter: Allow DMA-compatible device pages in bvec extraction
      https://git.kernel.org/vfs/vfs/c/f66bc2d09e4f


