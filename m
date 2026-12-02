Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CE7B606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iibytONu
Received: by kanga.kvack.org (Postfix)
	id E192F6B0666; Wed,  2 Dec 2026 06:30:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF1326B0667; Wed,  2 Dec 2026 06:30:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2E336B0668; Wed,  2 Dec 2026 06:30:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6E51A6B0666
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:30:22 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E88FC402B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:30:21 +0000 (UTC)
X-FDA: 85498824642.23.CB519F7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 30B224000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:30:20 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iibytONu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796211020;
	b=MhLpWfdVsK/XPI4U2OZj3eyOmHqYNPDMBCzu+uPa3Ic9B02PvK+wAOflJuaWVmUqMwXBYD
	i0PpcjSHlsV+ZBZXIzukI87enGv8Nt1JnKCcLeC80F/oxDGnuiT+8o+gBKA8LITu3TsbqU
	VpnK4WkG8SWIZ9X7LVEvMBjNvVCHzDE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796211020;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V+FqVW89saVuc58kFcBHkOWxVgAUpozhPMkpHITF5Mw=;
	b=7A7VLbutfF8tm5tr9cWToVBWVyuKcZIMXP496tAISq2Vkbte+kyUwCDDTmehnyqxEa4NEb
	Rx9e7f0i1MYJ8/4vpExm+7VP+kNysyYjXaOVZU/aECblfoclMoYgdGNxZKpiMpvaLtTwu9
	BZcQpyAKyq5fz9ALVqQEAwVYKd42IH0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iibytONu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 54AFA42465;
	Wed,  2 Dec 2026 11:30:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37DD1F00893;
	Wed,  2 Dec 2026 11:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211018;
	bh=V+FqVW89saVuc58kFcBHkOWxVgAUpozhPMkpHITF5Mw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=iibytONuqkcWi1MH99GPwnkAzSgXmGtJ91h6Qq8HbRmYM6XNlPlwoMn6/Tuj6/bj7
	 w1ZGxDW+kpXolC3uc7gX7hLuApjh35UPZebgsz2L1DVYG8wTYhBM2f0wHTQWtP3Eca
	 dQ4RIw8vvgcENHqoiQSSDW+T8u1szJ9RWjjBiSNkR71zxmAr2s9bB+kF9kXg8xShYj
	 m5Tk8KXeTnEgpqYVcut6fWBMkJmmCyqXEKN0pLA7wHSHzahY5E3SPc9mKd1I6QmzVd
	 h5iXJU/pt6qMc0olHDDasg4oBKUSPHDUAr7i978XE4J4T814YcYv8xlyzamJRJbnw1
	 H6kT+c6cISVXw==
From: Pratyush Yadav <pratyush@kernel.org>
To: tarunsahu@google.com
Cc: Pratyush Yadav <pratyush@kernel.org>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Mike Rapoport <rppt@kernel.org>,
  robin.murphy@arm.com,  maz@kernel.org,  will@kernel.org,  David Matlack
 <dmatlack@google.com>,  Alexander Graf <graf@amazon.com>,
  seanjc@google.com,  jgg@nvidia.com,  loganodell@google.com,
  arnd@arndb.de,  dwmw2@infradead.org,  baolu.lu@linux.intel.com,  Bjorn
 Helgaas <bhelgaas@google.com>,  oupton@kernel.org,  alex@shazbot.org,
  gle.com@google.com,  pbonzini@redhat.com,  Andrew Morton
 <akpm@linux-foundation.org>,  kevin.tian@intel.com,  joro@8bytes.org,
  kvmarm@lists.linux.dev,  linux-pci@vger.kernel.org,
  kexec@lists.infradead.org,  kvm@vger.kernel.org,  iommu@lists.linux.dev,
  linux-arm-kernel@lists.infradead.org,  skhawaja@google.com,
  sagis@google.com,  linux-arch@vger.kernel.org,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 18/19] mm: memfd_luo: Add feature header to struct
 memfd_luo_folio_ser
In-Reply-To: <9huzpkvk3stu.fsf@tarunix.c.googlers.com> (tarunsahu@google.com's
	message of "Wed, 02 Dec 2026 10:00:45 +0000")
References: <20261110050202.529473-1-tarunsahu@google.com>
	<20261110050202.529473-19-tarunsahu@google.com>
	<2vxz8q2fwhqj.fsf@kernel.org> <9huzpkvk3stu.fsf@tarunix.c.googlers.com>
Date: Wed, 02 Dec 2026 11:30:11 +0000
Message-ID: <2vxzbj73vs1o.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: dk8afc4uzrdy6rywcd8xgdhyu5u47qur
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 30B224000F
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796211020-489139
X-HE-Meta: U2FsdGVkX19wv9VHvEfowK6JBRVwDLsl17cp+JkUO427apGv3AsYbc/jCwOKrt5oPF5JXODVGzTw2s32KMAZEwhExrM0rwZdFVuOTu/vO26vrfuSjE4TuP0l1sk2YYeCXQEMG+Kmmm0nXpHYPPdfiiFfyGh7JZ41gYxCBg9Jghl6DiQ8uA9VIpXxIvIrZSYoOSc0HNEYMQPN6Dg1i53VVODL0DL01q9UQ8j97J5TC1gkrTDKmCZ9COiJ5SHm4oitWAa6vrBLC+GbwtYNbRD2QlSBPYwGxO0jQAjK3Ku18F8m7rONySW+1fc3Rvg/fOW3tApHJRTKVomzcwGb9AwWZiCa26MTkXeA/QTRzKdFNv0+gh79GlOXXKT/p40T3Jxzc8AkI5XVjUuosXpITsfloEaMl5xka3kZH5Afd1HVlnH267dd5AxVhCK6peXPohx7IFFmbl3CgdHPQyISOYWWegUs9iQ/5ZQ1OcfiRkCRBA3zNOEDNhXlLhvknPamHTmfRnoD8w7/vnft7zoWkbFkYRY+LBGY8b2HUZyPj4sCer5PqZ7czADF4oT4OuwZs2FeYMVzTtrPLf/xcQJm2xSagQ1rXevnN+VEhgZZ6Rpg9YNswkZ75CT8ywQPVBzNytFknZP02oxD2Lu5E8uF/S6LvlVx943rYAXIgSFMFK+CL3gbiAUpmYXGNxImadRBTQ/0IHFgCcutMjGOYDkIR5g5W8uMSZUhyr6q9XuB92mn05/8eebj3oSbe6L9ifAfjH08lnpCbFfDORUWo6+r7CYBa3koUzBaYmcc5sRlBifDtm1zCmqjBcIh6uP/XTpMrximndSEv0uWMvtQ34dx6mL60EC6BSYiw2fSADAJYia+jglIaHaXGFXwobdVz6dfq76layM2YOWwRR/7+HiprOo9YiiIkWNujGsme/+Y/pGF/Q/6559MyxfmdACBUnJfGvbBTS2Qixb36je45fSer1u
 etflScQp
 eHCxh69nrzEM1ttlCYupTfYRypSfjbjekB+2s8/uTGffkGh/k+7wPHYXuWgsyZs79v+vAW1EL07knB5OE8ZUBGVWGJ0MS5oMmAwNeDiXOI9+IjtvMEmmdfxgnBP5Ng4dXjyf+MXY1h6QVK92PBn6Mj0y5Xew1P+bdPesU/eS3VoOum6KBxnJjM6NoWTiGlxKYO7ifWh3FWDLvskKBAYMX/ithJy9oIXvD8s65EuU9DpKwZzCyhmaVhh+3bYgHLyeIKKty1RwYw/taTAc/UIx8AjbMZauVlDmRHv1KWTTpPqbdq2Wap3FgjR38QkCkTNCFTs5jU43ztEtpIw/uZd1ilR7gFajCmOUOoDV3C7Ilx4J8Iv6yd+aI/jCxQiIGCGXDh0LDcCACOgnAmRd9I30ZUnc98rGnuRRN5euzNRUEefE3BdGCF+g/dk207EqXgIOTUCyPR/U/QHHVe7f5XO1ZveAD0rTsivdCdGeKvDnEzqCFeeu1DON7UFny6lNRSSrnZU1nOIOYvqg0NWf+FxKRvQw6sw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02 2026, tarunsahu@google.com wrote:

> Pratyush Yadav <pratyush@kernel.org> writes:
>
>> On Tue, Nov 10 2026, Tarun Sahu wrote:
>>
>>> Precede each serialized folio entry in the preserved memfd folio array
>>> with struct kho_ser_hdr via DECLARE_KHO_SER so future per-folio memfd
>>> features can append fields to struct memfd_luo_folio_ser without breaking
>>> compatibility between adjacent kernels.
>>>
>>> Allocate the preserved folio array using kho_ser_size(memfd_luo_folio_ser)
>>> per entry and initialize each entry feature header in
>>> memfd_luo_preserve_folios(). On the incoming path in
>>> memfd_luo_discard_folios() and memfd_luo_retrieve_folios(), validate each
>>> entry feature header with kho_ser_validate() and advance between entries
>>> using fhdr->size so entries written with a different feature layout are
>>> traversed accurately.
>>
>> No. The flags in each folio entry is a part of memfd's ABI. These flags
>> don't have an ABI of their own. If the layout of memfd_luo_folio_ser
>> changes, it goes in the memfd_luo_ser flags.
>>
>> Doubling the memory needed to preserve a memfd is not acceptable.
>
> Based on recent discussion in hypervisor liveupdate meeting, we decided to omit
> the kho_ser_hdr for collection entries and we will handle any changes to
> their ABI by their parent structure. So for pci_dev_ser changes will be
> handled by pci_ser feature header. and similarly memfd_luo_folio_ser
> changes will be handled by memfd_luo_ser which is aligning with your
> comment above.
>
> I want to discuss on this approach, same I raised here [1]
>
> collection entry that are allocated by kho_block can easily be
> deserialized as kho block layer has entry_size that is also handed over
> by previous kernel hence the current kernel can deserialize those
> entries based on entry_size. There are no problem in this. (even
> rollback is safe as well)
>
> Collection entries that are allocated by kho_vmalloc, are part of an
> array which resides inside a folio of order (= # of folios * sizeof(memfd_luo_folio_ser)).
> During time of deserialization, kho_restore_vmalloc will just give the
> array of pages (a folio) that should be deserialized in array of
> collection entry which is memfd_luo_folio_ser, direct type cast with +1
> in loop will not work as the size of memfd_luo_folio_ser might differ
> across kernel. So, Like I suggested to have collection entry size in the
> parent structure (folio_ser_entry_size) is acceptable design here?

ABI contract should be to _not_ change the size of memfd_luo_folio_ser
at all. It is always 16 bytes, and if you need more, you need to make a
breaking ABI change (that is, a required flag).

>
> struct memfd_luo_ser {
>
>        ...
>        <kho_vmalloc ptr>
>        u64 folio_ser_entry_size;

No, I'd much rather we do a feature flag as a follow up if we need this.
All this is going to go away with KHO map [0] anyway, so not really a
problem worth solving right now.

[0] https://lore.kernel.org/kexec/20261116134013.1636689-6-pratyush@kernel.org/

-- 
Regards,
Pratyush Yadav

