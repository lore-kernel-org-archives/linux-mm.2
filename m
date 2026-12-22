Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EB32606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUc5LAQV
Received: by kanga.kvack.org (Postfix)
	id E87B16B05B1; Tue, 22 Dec 2026 05:35:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E39396B05B3; Tue, 22 Dec 2026 05:35:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4E086B05B4; Tue, 22 Dec 2026 05:35:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B75446B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:35:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 270A21217B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:35:17 +0000 (UTC)
X-FDA: 85571261874.15.9D73A6C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 79AC1C0007
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:35:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oUc5LAQV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797935715;
	b=Cz03biHazYFpmioclvQF95EA7RaiVo7nJYHOqYHlBiMraRTA6ZndyFHqexUD1EPGtAX/Du
	HAI7EBmirjsgT54OsnucEFFqmQGphCQoiLSM35IKWZ5QV7PDwCK8JP3hxAcXF6DFYJEdWb
	THCyQGwDViEy0hOhgtQUMeS0bblCVA8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797935715;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FPlw34GDprIZlhinkWX6HaVzFshExORfiV69msB8psk=;
	b=7fffsSfPO+s5JszcK9pgh18hQFEredN8BTnrOx1SU3QQVi1EiJZq7lNAEv0446VQaB+xF8
	4NMyaJaNfjrP+Uon6niqFMENCAvkLbfJB0XH0F5XhypYYtfcIOq9hVhybkXNkvQS0NrhnY
	7wTelbjyJgzeNrBKiRcPe09ayKW83QU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oUc5LAQV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6120F41416;
	Tue, 22 Dec 2026 10:35:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9C701F000D9;
	Tue, 22 Dec 2026 10:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935714;
	bh=FPlw34GDprIZlhinkWX6HaVzFshExORfiV69msB8psk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oUc5LAQVvSZUh4SuCYV32Zs0CSbYB2XCKojgA8U3H4OdBZ4AumlgHsX6yMuaUGKic
	 e6hc0sIwgR/PhriIILMQl53D11BfVNNc0RdF9bqTdunLCdlAapMapd2DbWverV3zm8
	 MZ/7NYULJMeGhjC39blp2qVJ/3DOlZHU8JTQdHlFZauBZI+yKnh/IyZgi5W7vg2W6y
	 lZ8rgfOBwOMIijWB6pryXi34rgepWR0Ubkq3iqChdwtYljAi4jblD/RLqDDzQ+4Wr4
	 g6fxvRLFG38iS0FnO+JRLqkRtObXBif/eoxh8YRb4I8pfRtEFQu5drAY45W8wD1gY5
	 6niODsAE21dZQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-coco@lists.linux.dev, Vasily Gorbik <gor@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian K?nig <christian.koenig@amd.com>,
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
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	x86@kernel.org, dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev, linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 04/37] s390/mm: Clear memory before making it shared
In-Reply-To: <e7605911-0d29-4b57-b265-de3588513178-agordeev@linux.ibm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-5-aneesh.kumar@kernel.org>
 <786914c9-1d5c-499a-91c5-7f77aa97f958@linux.ibm.com>
 <e7605911-0d29-4b57-b265-de3588513178-agordeev@linux.ibm.com>
Date: Tue, 22 Dec 2026 16:04:58 +0530
Message-ID: <yq5azetxk3hp.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rwtkgffwkkuuorm5mwxcsnxw8mynjikr
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 79AC1C0007
X-HE-Tag: 1797935715-86796
X-HE-Meta: U2FsdGVkX1/ZPyv8NJEF4T+ai8sTkJ69Lec1I869yCwy5FraHC2TEZmkP7DNFar2gSZBJA+hG4HejVu7libV2IO5Ydofp5u1WOk38gqyESTyTdKsh1NnJNnxEPUqV2R9xVbmlK7ZufteAJezFLTkU11ezeuP41//+ovEWnug+ccBCtb2H+pLM+HnY3d0pvTXtWz45v4hFoLuzYhdWyHOoDawjNyeS/M925zbiJKqRdMrenjNvrDnZdMsHHD1ihRZ5ntwEEupmkz/Ei3WZIFonZqRVpHmhgic0p4ukuJ+s/m+CqmSXgbwJAX5Y04Smqw9P4nS4ACBNJOqn/JcT5sCDXNxjZwdtqWS8e3DNRCCpsR4bD979D+VT4fxVTfHf01IkCrlCioGM433H41jDhatoQqdbNLMGOgFMyXa09Ij6ySGVHYmjSeaogbE5/addR4qIJJnmDrNB8AhRcc0a0cZKHadkw8NYlh4KZeGQTws7sfVvP5o6BP9pvfR9uvfKBL/gieCs9/102naY5uKta0jG/5Ewjfcpy7ZjPwVu4crw/KNF5EfsHzxoh3jHS24RKAqVHxHJxg9jdIWIIqTN4NcJ64jg8+4z9pbCPmjcATQN31kH8uy1Dc3UfIFjBrzsRPsW1HgR+D1o/tlJiQZ+47IE3Wdb9l38ZGAA6vq9OMgJL8yZEk74+/Apo0rL/1Pbwh030SGJ287/+WLM1xwPv23ILVuYQ2niMXSU2jUIXPw0tOPSPYcmAFpfwGUj71H+XrYSerQy9IuPTs5tBr/USpZKuSimamzem6Cb92g766s0RULh6XTtxpFkVXomrCNxEEQEYRyYzvjqRLlursZ5grg+nic2yEqxFQONIJtQztQhkVJDNdfbTl4Bek6LoR1GrvU/I60MAgiIVP1OFY4m4DRfaOW+ljoK5XF6OKzg0g0xAG74N90F88k1inEW/8Yah2oyPnUzURWuQ8Tj5pkobm
 2LukUC7l
 4x9JbmBqDGOU15wfdlkr0GbEivGko/ksl7xl2dHoiTl4jlDPYBQ4X1mIRwRnRaAXv52otnXD1/DlZ1jg47aKE1uYiGLusbAHOTJjqVNmJ18Ejhhf4KeiYlPgc9dh/d+9m6ggCpFSdFrGbWomruNO56WyZNbFm9eWKE7ykrU14tB+Vdv9x6ZcFKFeXwJ4RehNEP/CAT/sFmXGIsmx8Bg15cXoQb3etEYe/a2ihkybj5COQs4wk58YrJW9ID7irXBy17eh63RLLwgMbpnGwriiZ8AbVB9spuGy64CWOznBeaDu0/6w637Eo4vptzSUO4twiChholRqShog3euzTkLin4YaGJBJipl/AEhtx808qvBogf7EJbOxLDdlQ2d3hPtF8EO2gM3AtPzSz5KXr65hr8yF0z5gd+0zmBgRXdTBl6RHuf8+HIhs7I0Kc6FJcrBjvMKwrdUXyiDcnYvgNZQ2VeVCnEdYS5hwuTwnRxOnEO0U+1sw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexander Gordeev <agordeev@linux.ibm.com> writes:

> On Mon, Dec 21, 2026 at 08:17:40AM +0100, Christian Borntraeger wrote:
>> Alexander, Heiko, Vasily,
>> 
>> can you take this via the s390 tree standalone?
>> Catalin is right that we should memset before sharing.
>> Can you add
>> 
>> Fixes: 64e1f0c531d1 ("s390/mm: force swiotlb for protected virtualization")
>> Cc: stable@vger.kernel.org
>
> Added the tags and applied.
>
>> Am 16.12.26 um 06:37 schrieb Aneesh Kumar K.V (Arm):
>> > The comment in share() warns that sharing operates on whole pages and
>> > can expose unintended data to the hypervisor. Memory whose previous
>> > contents must remain private therefore needs to be cleared before
>> > uv_set_shared() makes it accessible to the host.
>> > 
>> > The common CoCo allocator masks __GFP_ZERO because a private-to-shared
>> > transition may modify memory contents, and currently clears the
>> > allocation after sharing. On s390, that ordering could expose previous
>> > contents before the clear.
>> > 
>> > Clear the range in set_memory_decrypted() before calling
>> > uv_set_shared(). This also establishes the zeroing guarantee that
>> > subsequent patches will use to remove redundant caller-side clears.
>
> The commit message does not entirely pass for a stand-along fix tough.
> Whether e.g. this wording holds?
>
> uv_set_shared() makes a page accessible to the hypervisor with its
> current contents. dma_direct_alloc() and the dynamic SWIOTLB pools
> clear the pages only after set_memory_decrypted(), and the atomic DMA 
> pools do not clear them at all, so the host can read stale guest data.
> Clear the range in set_memory_decrypted() before sharing it. 
>
> @Aneesh?
>

Looks good. One small nit: allocations from atomic DMA pools are cleared in
__dma_alloc_from_pool(). This may not be directly relevant to this change, but
the proposed commit message suggests that atomic DMA pool allocations are not
cleared at all.

-aneesh

