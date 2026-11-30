Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05DE0606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hlbREKQ4
Received: by kanga.kvack.org (Postfix)
	id EB53C6B05B3; Mon, 30 Nov 2026 09:55:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E65F76B05B5; Mon, 30 Nov 2026 09:55:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D55356B05B6; Mon, 30 Nov 2026 09:55:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA00A6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:55:35 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6B71D80AA2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:55:34 +0000 (UTC)
X-FDA: 85492084188.17.6A4772B
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by imf04.hostedemail.com (Postfix) with ESMTP id 902764000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:55:32 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hlbREKQ4;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3Yo4NawkKCBUEvCF8Dv2F19916z.x97638FI-775Gvx5.9C1@flex--tarunsahu.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3Yo4NawkKCBUEvCF8Dv2F19916z.x97638FI-775Gvx5.9C1@flex--tarunsahu.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796050532;
	b=m368wMqeW6YIEN6ev7EdgvEWu9+ByPMN0hGom5SzKMYDbq7vSDXFZX2fQMh4R/dwkMI1xy
	QJBdcHCsKX2S7m5CMtu4tkg7gw9eytNkpqj5aoRHJ+e/stZXPStwJ2CVtCnLKgtGfy/eyE
	qjHeLKHfhSvGk9PsU3KT38gWu7+erfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796050532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
	b=vTucl573nJyA5P41XLYZ2tut9d8LFPQhnqPwtg5wZ+LdHN8+QzV9jbglZA3WdRqB5FVcJj
	ZiTa4WGaMzmGF9LDElZ0onOxBF2OGDz3zEoVnx/KE13PdLh30AoNa98sBQ/3m1QDpMpwiw
	l8mqTWqhg+7wB1AFDf5HQkxhZLJRQok=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hlbREKQ4;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3Yo4NawkKCBUEvCF8Dv2F19916z.x97638FI-775Gvx5.9C1@flex--tarunsahu.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3Yo4NawkKCBUEvCF8Dv2F19916z.x97638FI-775Gvx5.9C1@flex--tarunsahu.bounces.google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50681426b9so86916766b.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796050531; x=1796655331; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
        b=hlbREKQ4Havui5FgoQHj4mK92/iVFy4N/Ac3Bl1qr/vObU3HTixEMvX0Uy4lUdYZ9+
         O12SD7xO6K7+GcVcHa8cmd9KlxGD6l7Vk9FIV6Xnn4/npZzJJ2MYNyyWLwABgGujc0N+
         XPzDIId6DyUF4XaF/miAnhLFntTAJGP8uJpyEvo+mtHT9h/difWe7Aff4OjXSwcN+nAQ
         cOE1mHRMaiuiI0CeXr9y8jl6kZHSTgseub/ZUrLW2lm5uiNvCyLhBUMgY5uaH/xZ8uzu
         Q2CkXOvjo+Jr1omb3xvhNjcP87vezu8/7PjKtE1NfQUc95rTb2TXQh0EVrg97oDzeFD2
         jPoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050531; x=1796655331;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
        b=OyI2Hud0UOfxpRHZbPEDz1fJ2pxu1Ft5jA1ATNE1FAdCLcx+LqPw1pnl29QgJBhakh
         aaZOwyc0bv+Q+MHCWRSF5QiroYPj8+B813iMoOIt9Dbm4OfwDS/x6i/RJsMETGdE7/LX
         kfK56wQ1CdWNHONcLCjrfQQbWI5PEIv6Mlkzlc9RXpb3M5stC1z/VfRr/ezxhfxE2vKG
         WG25YZC8hJPGp0L+kAO2hm21xXwNXN7ZkBWTEt20n/PjeoqN0YWnDEvi5TGWTZvMINwy
         RCCG3uLDx5gqgjdwDPKb4fk15mCkypZFM2RGQ1Q1wHSiky+5AJSkyhAfgU2Dr33/o20W
         730w==
X-Forwarded-Encrypted: i=1; AL+hErHxxsIndFw1GAtqQHZDm9Z3we0pmOkBXEW3nL5WKOum3+PYRthJq9CymXr/4TR4hrdeDvbVdMKaaQ==@kvack.org
X-Gm-Message-State: APuU4Z9ol3KJFcQeZFKzHsE/L+/mGqjLIyS2ssVMnszpv1GrP410EMP+
	8LBFk0KSxHx/MbI+Pd1is2guTk0jYEqREv49JQBI6RHxxK0Vn915rFtWakc1Q+dSxh9AvACCAAa
	4NuDW+nT8u+W5LzYKpg==
X-Received: from ejbca20.prod.google.com ([2002:a17:906:a3d4:b0:c33:12e4:e7d0])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:1b1a:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c513a99a675mr2654892966b.16.1796050530840;
 Mon, 30 Nov 2026 06:55:30 -0800 (PST)
Date: Mon, 30 Nov 2026 14:55:30 +0000
In-Reply-To: <avntYdLF2xvDh47A@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-3-tarunsahu@google.com>
 <DMRK0PU0VCN3.15F59WLOQ05P4@soleen.com> <avntYdLF2xvDh47A@kernel.org>
Message-ID: <9huzv75emkrh.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 02/19] kho: block: Record the entry size in the block header
From: tarunsahu@google.com
To: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 902764000D
X-Stat-Signature: ja9c14een7rmfzztbwips4ew7i6pdttp
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796050532-619534
X-HE-Meta: U2FsdGVkX195hdFrONLE1hSUX32ZG/dAQvEaM569c7BRWDL0qNF6QELxtRvX0y3OWuacbgD9auz1TIpmRkwdo2dlfz1kF8CTp88tpfiJK+GVkFMI8enQrWb8h9BQ9aek4n1s/boKLfQFbOzXiGBOFMJJAxqjUSkVU3SGluW6wfKKAer48cBO+Uv2SRZRrvafigHA0y3OSnPOpeHiNRlPcEevmjB6YIyp23gQQbSZm6hENBbRm2t6BDY7L0JHgiArYHsLfzMWtwyj/dQBRxHQzcxtQv8/mJKP1IbhBdZ/rva5ZT/M88RSyF73Eb/Gf8OfV2sWT89w6V89F2NFoKdfcv+eIbhR/N1Mq1/IiXw8SA6nNaCtWtioSObnwUu6iTrfQ6+2tCEoES4bkO/vHNbBfhqXQUHzYxGU6/9Va2fbtTy2bNcSJDZsFJ+9eeoid5Z2fOo/Ujoo7DEHx9jN0NFv6HmExU2d1u6KF54a7CvbQPz4h6Uh1Kx842R60FWBgjnjvMr6TgcofWF43nBijrKROw6kVocdoPR8D9ZcEtMr2x6qpjkyiXmCiImYyn020UinEOzIA7ZPRZTXuGrfnGDAPJ29Ppnv6kRoJEmCv4F1fzeml+hXrIuevp51qlbLhSRP0Yga/qgnhGzKxsixOaamxktVQp16x1gCKudbFMW6KdmoFq4BJ8CL6C9NokmnqnhnbqwulYRdhLZhubn8Cg3nZjh6qpKRjeUcb+XKimphNcVQ/l2TSOdUBSY5NlRorhJ8JYaxQ7PERYwL3c88XIvt/dlZt8kI6Y81j4OXL6SMyPufYkPVk8khdTOlT6pdo/ELTa1sFy+200C1ohIxHAAkKfH7d9TsLgVymRAT3mdBPPBvELaAsPCyU4oVfBjBLXbIaXL6D6P2q02qBqYOPljCxS+YjQCxLlGF5VP1OK6O0LeWXP3lV88mzhMgXgOV2x+5rFVJkJ7fik74tyE59r0
 ttfuOpKK
 K2sCH5fsp57NTIN4I5X/eQl+EhMe3qCdpTjgRT1BOPzM6Gv9jZU5TWQG9eNLvTokT/cUAvmlzOa2nJGO3GbSP+Ikzwz52M/0XRkNeqYndM72A0O135hmK+uvkdprxi4W5iiPDD+Pk2afe3vPNVwhGKm8TcwrQhV4C+B+Mlz62YEERPai6e3k4ao12g6OvJM9TBrbcUv3pveP1pYj8Dv527MSJCUASQZMrYafJzoWSTH01rAmNkbaho8zcNfrB/4IezToQ7WnbPiZ/kIBYy1V++Sij1ZSQwCZWFCAYBouPkkJcDXOEqkLM8rT7aYCFSM9JnkH9bLerpFxUfI/PeKhO8Pc287Ytg0fqNG2ZRu3ghkj+CghasUrDh/R1AtleFzwQpp2vPdeorJh2+ZSKJQ4M/uPLZJb3jh4G61jGoSP5UmUIomX6G9y5wRJU1RH3afV80+0uxoKefsADn62GVzN6kNomJyNC79wTNOaQP0k2SDcdiW/69bNZVYhWgVj1yHA3ulxVoXWdM3AG8P+xsOf4JDG5Obcjpgb5RlzhxB40M4hQfh3sWDl7AlT1mYfljyOOd2pRW7l7j7G4BgfIbdzSA3AXIQZFdIIL4nXs9BVrnlzHcVDcTjYSGTC/CaEh3xoj+OcnentZmuJEUbGhhBrcfB/mJ2Qjvy00PzB2fqiD+xNNEAf8p0Ql8M43PSxp8LXpvpOHUDvNfQ9NqtJnh+hzwsVZqCMqckGKdHEdbSaMGDIwEEuE6uqvbZjxMOauX9O7RHAmc2j/AWVpfcTTXYQlBHieLgLE5W1hrHT5rX7QJOD3Acc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mike Rapoport <rppt@kernel.org> writes:

> On Tue, Nov 10, 2026 at 08:10:32AM -0500, Pasha Tatashin wrote:
>> On Tue Nov 10, 2026 at 12:01 AM EST, Tarun Sahu wrote:
>> > Subsystems using the KHO Serialization Blocks framework currently do
>> > not record the serialized entry size in the block header. The entry size
>> > is only known to individual callers, which must track and store it in an
>> > owning serialized data structure. If a newer source kernel adds fields
>> > to an entry, the changed entry size breaks the stride when an older
>> > target kernel iterates over blocks.
>> >
>> > Add an entry_size field to struct kho_block_header_ser. On the outgoing
>> > side, record bs->entry_size into every block header during allocation.
>> > During restoration, derive the entry stride directly from the block
>> > header instead of relying on caller-supplied dimensions. The
>> > kho_block_set_init() interface remains unchanged. A zero entry size,
>> > or one that differs between blocks of a set, is rejected during
>> > restoration.
>> >
>> > This change modifies the serialized layout of struct kho_block_header_ser
>> > and shifts the offset of serialized entries within preserved blocks.
>> > Bump KHO_FDT_COMPATIBLE from kho-v4 to kho-v5 so that pre-v5 and post-v5
>> > kernels cleanly reject mismatched handover state during boot. Also
>> > update the stale compatible string example in the documentation.
>> >
>> > Suggested-by: Pratyush Yadav <pratyush@kernel.org>
>> > Signed-off-by: Tarun Sahu <tarunsahu@google.com>
>> > ---
>> >  include/linux/kho/abi/block.h          | 10 ++++----
>> >  include/linux/kho/abi/kexec_handover.h |  6 ++---
>> >  kernel/liveupdate/kho_block.c          | 32 +++++++++++++++++++++++---
>> >  3 files changed, 38 insertions(+), 10 deletions(-)
>> >
>> > diff --git a/include/linux/kho/abi/block.h b/include/linux/kho/abi/block.h
>> > index 36bdbaf9b3b8..a40b0906c821 100644
>> > --- a/include/linux/kho/abi/block.h
>> > +++ b/include/linux/kho/abi/block.h
>> > @@ -40,9 +40,10 @@
>> >  
>> >  /**
>> >   * struct kho_block_header_ser - Header for the serialized data block.
>> > - * @next:  Physical address of the next struct kho_block_header_ser.
>> > - * @count: The number of entries that immediately follow this header in the
>> > - *         memory block.
>> > + * @next:       Physical address of the next struct kho_block_header_ser.
>> > + * @count:      The number of entries that immediately follow this header in the
>> > + *              memory block.
>> > + * @entry_size: The size in bytes of each serialized entry in the block.
>> >   *
>> >   * This structure is located at the beginning of a block of physical memory
>> >   * preserved across a kexec. It provides the necessary metadata to interpret
>> > @@ -51,9 +52,10 @@
>> >  struct kho_block_header_ser {
>> >  	u64 next;
>> >  	u64 count;
>> > +	u64 entry_size;
>> >  };
>> >  
>> > -static_assert(sizeof(struct kho_block_header_ser) == 16);
>> > +static_assert(sizeof(struct kho_block_header_ser) == 24);
>> >  static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>> >  	      __alignof__(struct kho_block_header_ser) == 8);
>> 
>> The above change goes away once my comment on the previous patch 
>> is addressed.
>> 
>> >  
>> > diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
>> > index 2f4fb9c63942..6f12f5037ea5 100644
>> > --- a/include/linux/kho/abi/kexec_handover.h
>> > +++ b/include/linux/kho/abi/kexec_handover.h
>> > @@ -41,7 +41,7 @@
>> >   *   restore the preserved data.::
>> >   *
>> >   *     / {
>> > - *         compatible = "kho-v3";
>> > + *         compatible = "kho-v5";
>> >   *
>> >   *         preserved-memory-map = <0x...>;
>> >   *
>> > @@ -62,7 +62,7 @@
>> >   *     };
>> >   *
>> >   *   Root KHO Node (/):
>> > - *     - compatible: "kho-v3"
>> > + *     - compatible: "kho-v5"
>> 
>> These are just examples, don't update them.
>> 
>> >   *
>> >   *       Identifies the overall KHO ABI version.
>> >   *
>> > @@ -90,7 +90,7 @@
>> >   */
>> >  
>> >  /* The compatible string for the KHO FDT root node. */
>> > -#define KHO_FDT_COMPATIBLE "kho-v4"
>> > +#define KHO_FDT_COMPATIBLE "kho-v5"
>> >  
>> >  /* The FDT property for the preserved memory map. */
>> >  #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
>> > diff --git a/kernel/liveupdate/kho_block.c b/kernel/liveupdate/kho_block.c
>> > index 0d2a342ef422..9b148009085e 100644
>> > --- a/kernel/liveupdate/kho_block.c
>> > +++ b/kernel/liveupdate/kho_block.c
>> > @@ -16,6 +16,12 @@
>> >   * array of serialized entries. Multiple blocks are linked together via a
>> >   * physical pointer in the header, forming a linked list that can be easily
>> >   * traversed in both the current and the next kernel.
>> > + *
>> > + * Each block header also records the size of its entries. A newer kernel may
>> 
>> "newer kernel" does not make sense in the documentation comment, as any 
>> kernel can do that. I would suggest "outgoing kernel." 
>
> My understanding that here "newer" kernel refers to a newer kernel version
> rather than incoming or outgoing. So the docs should say something like
> "different kernel versions may have different size of the entry"

Yes, Mike, this suggestion is more clear. Ack.

~Tarun


>
>> By the way, in this series you use the terms "source" and "destination"
>> kernel, whereas traditionally we have used "outgoing" and "incoming."
>> While both conventions work, it would be preferable to maintain
>> consistency.
>
> -- 
> Sincerely yours,
> Mike.

