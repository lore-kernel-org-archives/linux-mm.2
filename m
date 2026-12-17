Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 143CE606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D68P1CIj
Received: by kanga.kvack.org (Postfix)
	id 343156B05B2; Thu, 17 Dec 2026 10:46:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F4726B05B3; Thu, 17 Dec 2026 10:46:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E21A6B05B4; Thu, 17 Dec 2026 10:46:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B50ED6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:46:04 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4C4BB140379
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:46:04 +0000 (UTC)
X-FDA: 85553901048.04.EC6532F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 95F5410000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:46:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D68P1CIj;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797522362;
	b=5o4r2d+/YzhJYyN9x2GZbSywME5HGG8UcVTRViGWwCtjQDeOFSM/bPgDT/hOy7BOrkg2kl
	0so4EP7OLhaFnseLNv7kFhT7BlA27UmIbVRerVW/oxANkyjpVS8vYMtARyiq66gJMezDEC
	2BqwFf/8qxlAbYY2N6T2WIVulz5tY6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797522362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=heunJ5Xv6UVzC5guhstnr4glj8rpCgDTKmDU/ZrW6hY=;
	b=V1TC/VHEqOWBVHtoYI/CiY+p7dmmllZszo8ziN8SvajHA2tTyLGuXAypwyTEdZZJWZpRy9
	N8UU/P7eQM+zwVCBTySY09QMYlVnLhwCYi1H0nYMKVP4zTJtoHQpJa5kJoR4aPTFAsgquU
	CiYtwQ6FzTucxv0VxAtVZftr7j8qOFE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D68P1CIj;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE46C4581B;
	Thu, 17 Dec 2026 15:46:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4861F000D9;
	Thu, 17 Dec 2026 15:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522361;
	bh=heunJ5Xv6UVzC5guhstnr4glj8rpCgDTKmDU/ZrW6hY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=D68P1CIjikHHoRqMD55VBriixpjr9W+eMXKaWt1IoSIxBienPYrtWOHGjKN8EaWxd
	 Q8v0Nr4o9TnQS/Siie8gDX+D+o4a0JPf3pPp8JiyvmjYDhpI2nEU9fGjlE1k6wOAko
	 9tVG3ukhN2LPK8knPdUoCzPgflhXTNFQd6ZWy2xDOjuBufUGCTYUN8/tI25ZXohIvU
	 D1FLZqfjBYRuOa9bAJtn+I5vkpAqXHTMJt7/SHBuEXSzjYYnzloBQXUp4wBs0oWNk3
	 3+Ch5ubSEtNqplLpbc7QNfLnPvVuATv8TO0E4sVUKowz9p7LSunuajhkitwxwnomsH
	 zUOBe+W4X/ZAA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
In-Reply-To: <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
Date: Thu, 17 Dec 2026 21:15:45 +0530
Message-ID: <yq5av74rj4gm.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: ba4bw3j8s5q7psugujxxrt7dmdq6s5dr
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 95F5410000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797522362-367966
X-HE-Meta: U2FsdGVkX1+iUaYahs8ThclpSh6MgMz0834G6hGi1haijo1S2THJTvduVPVtrs2kfmBl80V8aW/0ho0uffOnQckODk9DKPxT2qMmIazXv0u3TY0dBH6KnFpo7MRIgb+DsZ60h58ixZWO5UJwA9/IkdYK3yFGnLF6FCMH8t5DHmDppnZZ0KPpy7KRwLRMeIEd0ogK0mT63hidKdeH4dk5IIC2b1Y0CqjkV9RJlgh7hWWUNK6pdyQdSrB/lTUN/jJZRGIVr67PhkP5exPoC+bv7AomMiPW1WnmNPYp/ZitlWUU0oHdKH6/2ozCX5pCVqji6ozmzqjrQ3B/rN1kQ27Ahk161wKFLYl7QEVrYZyZ46rC10NTeDc92j0l8Kd5WvqpL4WoLwXku4zPyqfHUq20u86EOVgn5O2zcdBFRaqExMqmcvSDtWrCwhVtIYuvi+jnjRr7DY0OQuSgUGiw8uORxD+sxpmpm8wGKUkYmOndY3dgSqW0KAbztwT2PM/0m34Zu6DwO/rK3Jm5dRAdnHQffP9kSeeeDAkyxnobNONz2g/zTEKlYDPLuOyeClNFeUpeqxSmwmAytmLz9IqHczeAE435D23FUUxiU29nQ/kQZ9T0Mzkr7F5fKNYn+VbKYQOc1uUX5vkgYx8Y1cQVbDvM/O0g3QeR66SKXJPrswwdLR7jIMDzQfoeocTf/o2fBWtLpODTBFVEybXPaiFyaYVlZILSiO/Mc0RNsGkK9kRbQP2gi8vmH7Z81Qnc3oT+ba5Hsq5dGjjPNTxiVq/hyJJ3akZ173IUxk7bXg4Mop0YSHJpq4ggPvKK2nwv6ahByi1IgrqZUYwnMNK03qQvVUGKOIJ44bBt+oxo5Y1a4yoW1pBY0SyufSocLcKWolicBxKAKRlnyifMmbNMMSHyAmMJcbG29KiukXA5sL9YWNzAgFSMuC4rcS2Vy62hbHoi/K1F4Rl+cbMOoKhBSCeWPxP
 7sNYFh3m
 CtrxDMN0v0AlNzJ7tRG8pF898fVnw4dfaJuT1xiMP7aPJGUi7zgbXFFg9lE++wUVzl9IvwCf8kAoX1UMxgutNnu6g1XCcAhJQRzRhLOfUjONfoypVFBQS3gjJ0c4QmKs8LP+j+BwW+6iwCu5bzJJyEpqnWIVCOFFR3MRuO5yLsHCzdBORhH3FoHTA7msahbxmZy1E8qKMRJV40mZ7ZvicM+VV36doUOgs26nBsF5smZtBC4Xn1kBlOOsvr9R8vQuntHNOBPXWFB4mchRnaO6S+qZjr2skemQ1eqA4giY1kNU4YCNPUpGcRTRngXrhQlm+YDJsR8i1uMnw62qz8gYq9BRyRLXPB1raIA1vIdNLAjCWOPDKibiuJ5BIyNcHmcWKZZ37rhUNalEhMGArZteFXGKdajHWmlgaKFKM9VdbmpsiInVJonUXOFZq6nqwT9EugJkfuat28mqGZq4UrLcM8MvELw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
>> 

 [ ... 300 lines skipped ... ] 

>>  mm/Makefile                                   |   1 +
>>  mm/cc_shared.c                                | 245 ++++++++++++++++++
>
> Looking at the diff ... this feels misplaced in core-mm.
>
> As discussed off-list, it's just a coco-specific wrapper around the basic page
> allocator interface.
>
> Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> not doable, something new in virt/coco ?
>
> Long story short: I don't think core-mm should be involved in this :)
>

How about moving the allocator code to drivers/virt/coco/page_alloc.c?

-aneesh

