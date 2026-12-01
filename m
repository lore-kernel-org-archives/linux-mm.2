Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2617C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8FkKPG2
Received: by kanga.kvack.org (Postfix)
	id 47A0A6B0613; Tue,  1 Dec 2026 11:04:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 432186B0612; Tue,  1 Dec 2026 11:04:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F5B86B0612; Tue,  1 Dec 2026 11:04:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 777A26B0612
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:04:47 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D6A9140F10
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:04:46 +0000 (UTC)
X-FDA: 85495887372.28.768AA11
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id E349F120016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:04:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l8FkKPG2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796141085;
	b=bY4LQ2sf1fw5WJfEhWJ2ZUg0d3rm7NHq7jgISk46CG5H9TOEG7J/lcov5w8UipR9geT5CH
	s7n7JGWoatcmojW5ykSbdTEYVG2COZDXSg2g7pV74aYUpUn56dLUsDaXkkMVh6KRe1qM8o
	JrBwKud3gGhuDkg4czn5P9aiq6xfeVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796141085;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MidEpAiy5lgZFmG3TCwvRMS2/tLPLO/0gpP78lOl/gA=;
	b=mBQ0t/csQQyDNIcmZ6t1v5c2x39+RcP/i1IwGWpIS4a1f1T0SkW/iz+EDHC2br2SjBKRic
	XjvVNiIUAtPlgEZMvo/O4C2GMK+jf0pvllomNEIxnoutIrmsnRqVtCn1pLsDqFKUOixLNh
	7Ac3LR2/ac019pznpd0vU0LObi0fqW8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l8FkKPG2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31A5E416BE;
	Tue,  1 Dec 2026 16:04:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8D71F000C1;
	Tue,  1 Dec 2026 16:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141083;
	bh=MidEpAiy5lgZFmG3TCwvRMS2/tLPLO/0gpP78lOl/gA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=l8FkKPG2i+dzTNxkvpdqt62GSry5VMbB/ndBY+gN3k+yjvcGAOcJVjFsfxraPLmVM
	 lXJCCTv19cJ5xxgZwVph/lEA/71GUS8nOK18N1vAqEieWJOkCSWr0lp5DRD9CQ1WFj
	 7WLKahjBRtEl2BxsNctQBwC8znxU3CONZfus9+uoIixet2E22Gy8S1V8A+fVs7VmcI
	 8R9zkr3XUq689SIm4hoOLhlwuvnwILLGQ/hLw0+rNgQbXbJsjn/EybOyhVaOGVdL/F
	 Yq0wlnbBZ+EFeHNJbqxvQYCl4vVNkT1lLoQ1TLh84ZUbGkbEjMfX54yv1eForTCBq2
	 7YTTVsvRaHdyA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Radu Rendec <radu@rendec.net>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v10 02/13] mm: Zero memory during shared memory transitions
In-Reply-To: <20261116091137.94252-3-aneesh.kumar@kernel.org>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-3-aneesh.kumar@kernel.org>
Date: Tue, 01 Dec 2026 21:34:20 +0530
Message-ID: <yq5a33sh56nv.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: b7mxpx5n8onzepgdmrg6pwhhwgd9qprk
X-Rspamd-Queue-Id: E349F120016
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796141084-411327
X-HE-Meta: U2FsdGVkX18vzJA8ucf89VnYUnSZwOLm4s0VZBXAoeSzYkcdvahOfDalTnV6nZsppnSJGS43szbQJlmHhDXe1AZycDR1y822O1MFOGZ49a4n/UBCWihxzs4OFIbLSA3b27pm4m1kIioLQOGzToTpaKT8tBADYbF6/y0zaXliAhOe4Ux6KERoiFQoknG+r/Oiywk1x3PZSUFyfXnAyUq3nhX4Yf3KpaDKWgW7Xg/cuNXnSYnwEaXelNDUys4kRRLcQR/fSaT6eum2idodRCEdf9CUE4jC65CjnfgSEbHG6X71HObwtuPWem2t369lDKDK+86AFlOj8mQcjtRkFDYRin7EwUOxu39WdnQT2XZl9mmxY0VxKyq4eo75x3v5/0gYkfxUofYvOk+jOkaCQ/01zsKn39plM/qZa5ABsjRWXcP6u1HhXt4tobBR1Zw5G5IsRNQKdO846EUlLQ6bnkqiSs9CwEq7ZgOl6/0JMwi+94FLaQuVG+Ge56dI7POs2VjnaObX00/36Mx8ZuJbk4B+90sqTY0lKFZgzfQB1bFeaH13EqlFTHUCEmbkl+5VKe7S5YHrlchquQFYVPCG+VUgDgmyS60qMOoUuyZK8x0UQQO8IMiavUStIabdJW2aIqPCMBlBlD9QDSlMLxZLJn4Bu+LoPLhiKceE1sBkksAvM2j1itmfJSKOymgDv9PulgtT5z/AYvLgPXhZc3p2gimEkAPbqkVqIJ9tCwkAg2Ls1A8X0LYOeoBiivvkRFtbVpWGdoFgte0gSgjUuLrsObNeqJBnQuhoBaPB7SEkyq7mEFP9N5bHDBXTRAYV4OzN6q9jArDiCclCFXfUv2dxHmfjg+VweQyreVOlGzbqLVQGnhNDHiZUvDEvSTS9r0SyQcCdeRdL4rMNj/IcUG1GtnKxOHXMMgDSRC3kg9wsHxuCXFu0goQYU4mJAR18VTdvQ0uC/N3StVMLII92fa7MvPp
 pnaau57e
 spu2RH61Odl+IP4ef+a7nQZ/UJeL8nX1PT7EisgRU+M64YD6xRrb8DELvRJt1OXs9GhjeOYsg2yxh8WTE2sVncEhMRy7+XJFrtDz1yInv9YiyIUloJcx7dF6vcIHZgE2MdKXE4V+r64RmFse/tlcXvkcKIfAT2/GTuu+oowTKryP5nkrV+lzbPMv9Ylg4S+xwpYK5hHnqWDzRCJwAPWOGCiQI6B5kfje5VubYgT5FMPf0rJWcsaeqQ36cKvYH7seYkhisVXjvflOWWG34K8SEN0d6WQGOQddHeF85aXK2QVKbLW/VkGDl9RxmFBW0pA/DHcBfUR2OYmGrHWUiaz8nNRnUjrPi3miVtTb0rtHUXdrAvAQ27meQJeNcrk0lEykQZ5cqO8xgckU9FgihDeu/jdlPoFUact0irNhlMgOU8y9sWNrOkWanbEcqIlFW+EbSMftZqf4u2LlfLccE8prKvV9q3vIQQRCKn3YkbvKVch6aDO/7Fy5oy4D2MWvnqyIkyyOxq5NgEwwk8/lvJHhA4InnRLxAy+oUwCujEhzgXzdR65ChIh5nDmFs+6d8N3Z4qKw1Y44meXBLkayITUi3lsxgo/zUrNaMEBv0GVmjjbMcJa0u6/OtIoGX04KyKSNndKixQQ6pH7eW151pj+q4nuNuUYkFlEQS1BaMrozdZD4k7e5BJO/pCe8x1MGvCX7QXsMg2FAF5mvJVtb0wYhkOgtp3i2Ijdi6AQmfMkmtxMPr2uF0Obk4OUUzxn1zpK1p+NusRJm16SnC6PmKhkRFR9FEsr/SZsHs2ZwrP/WOHDtyJOT1KoKuK2Xcm7SZJeoV3Zz7WI8MOu4oXedD1UNY8MuKnT/mkqvkiZCMn5M722sOFNGvORp7JwrnPWJ1Tig1hd3m46ltRSfvFEOaahDnB5GxJ3q9LSiKWG0+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org> writes:

> Architectures need to zero memory at different points in a private-to-shared
> transition. For example, pKVM must clear memory before sharing it, while Arm
> CCA can only clear it after the RSI transition has completed.
>
> Make zeroing an implicit property of set_memory_decrypted(). Each architecture
> or platform performs the clear at the safe point in its transition. TDX
> clears memory after the private-to-shared conversion succeeds in the finish
> callback. AMD clears memory in its finish callback after the page-table
> update, TLB flush, and hypervisor notification, including for SEV-SNP. This
> zeros the final shared mapping without adding a flag to
> set_memory_decrypted() or threading it through architecture-specific callbacks.
>
> Keep allocations on platforms without memory encryption on the ordinary page
> allocator path so the original GFP constraints, including __GFP_ZERO, remain
> intact. Remove post-transition memset() calls that are now redundant and
> explicitly clear allocations on paths where no transition occurs.
>
> This intentionally makes every private-to-shared transition destructive;
> callers can no longer use set_memory_decrypted() to preserve existing contents.
>

Could the x86 and s390 maintainers please review this change?

>
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Mark Rutland <mark.rutland@arm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
> Cc: Alexander Gordeev <agordeev@linux.ibm.com>
> Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Cc: Heiko Carstens <hca@linux.ibm.com>
> Cc: Vasily Gorbik <gor@linux.ibm.com>
> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
> Cc: Sven Schnelle <svens@linux.ibm.com>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: x86@kernel.org
> Cc: H. Peter Anvin <hpa@zytor.com>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Cc: K. Y. Srinivasan <kys@microsoft.com>
> Cc: Haiyang Zhang <haiyangz@microsoft.com>
> Cc: Wei Liu <wei.liu@kernel.org>
> Cc: Dexuan Cui <decui@microsoft.com>
> Cc: Long Li <longli@microsoft.com>
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Vitaly Kuznetsov <vkuznets@redhat.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Marek Szyprowski <m.szyprowski@samsung.com>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

 [ ... 506 lines skipped ... ] 


