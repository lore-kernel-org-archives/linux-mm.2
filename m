Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0641606A334
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YEsADjM+
Received: by kanga.kvack.org (Postfix)
	id D5BA46B05B5; Mon, 30 Nov 2026 11:09:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0AC36B05BC; Mon, 30 Nov 2026 11:09:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFF2C6B05BE; Mon, 30 Nov 2026 11:09:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 985A76B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:09:11 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1EE801A0A2B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:09:11 +0000 (UTC)
X-FDA: 85492269702.04.7E14EE9
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4D502C0010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:09:09 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YEsADjM+;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3o58NawkKCHgpWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3o58NawkKCHgpWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054949;
	b=WLRfo2RRTfgAdTtyzqSz7tLfRgy7E4MZ9ExAFHdoCX6df49EZOwBO7eFg7xZBfXMfkPgX0
	xJEWSFCsd98xnAw5JLGCQ+B3f+PjDcad89IgOq7VGkWkYHjb+jty311Uyw4Kq7xwxozKl7
	KeWMxCmswKfcL5zzZldO7X4DWPJXjj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054949;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
	b=CtBaXwqSyE02qLqAZ5xBObR4n8dA01zXEjM1jkEYhkZ+cLqG4QxvwM9afuFN/yJ/RHZ7t2
	q2RzU48dm9zdwBISybKNPyhi4vtn/AIAbO+tnEsBvfNTBNKzCBiBT/3mooUiBD1fFoGYVn
	PL2GaqhRH2oRr/8Phzzt0M3f1fgaYT8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YEsADjM+;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3o58NawkKCHgpWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3o58NawkKCHgpWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50b170ec5aso897886166b.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054948; x=1796659748; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=YEsADjM+hvqao7mCJ2n1iq066xyhb01A3U+P8D7AztGHrpZgXmxH9qx+AjtzC5VBCq
         u/5DmyshbOwXORUm4NxBYGy2Jub6j0E5QbmAIl+hYm93+2AgIlxf2EtSk7yYFkE1zqir
         GRXKLKLcZ3T7lKLrUHAGBOrT2ilfn7k0xgFmsjMbvOv/KzisGuUhLkuk0tTEqIcd4p0/
         B9O2X7B02GUlAxVsOH5XRPWRzeM3q5U73o2KQmwSZJ1BfIVZkiiT9yrYovvIuuMYqzrw
         YFrs8zyRxdXMHV7i5HrvyvG5pzlFR5fiRXnpyK91OQkpLOhaouVbJOqTGAYkGSoAoynN
         CBhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054948; x=1796659748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=fCCPDHqhBA6+WjB5gZV//x+RL5vlaIj+h1vQQGOxRb2VSGMgjUQcKrTHMyudEqbIkD
         uwWu7bOBdAJsk72nc4UrEYsQsAz/0D2PJu7rlxJZCW2tV9eGDvBzg0SjRDAXT4QaIGQD
         PPMTITvspxVa8puGb6FmQDpeFBJuOlnttfwbLw7ZMTx0HT1zzn9mLJRf92aFo1+X55cm
         BKoOU3dwjUA01DjbVVyA10ayC9F0nt0S1s7tVxMVswAa2/s9q1AWfaOodKEENmW+IJhR
         JpejJ7UKgE+fLfJQ5/hTyztUUWIYHYRc2q6Em9UgxzLCz5PDzDOfKgGOGEL92/UsuRNV
         4c7A==
X-Forwarded-Encrypted: i=1; AL+hErGknBM4yby5/4DXurFZtaWv0AvItGvMtW7NPmZjxhZxYgDdv4yfQ5EWTmIK5J0L14Q+Rqe/TxiIjw==@kvack.org
X-Gm-Message-State: APuU4Z+VJMrULVWahed2bRNnmXEhViXXnszPKXHvu1ytkoe/Wll25Pjd
	pyNgTstuqj7G7b7XNa1eZh15C6gWca6Dbn305SY2tusqDesKyZG4jC774zQ5c27QTPte0JZmqoR
	Dt+eJORqMir/joUoYjQ==
X-Received: from ejzr19.prod.google.com ([2002:a17:906:c293:b0:c3f:8199:7182])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2165728166b.31.1796054947137;
 Mon, 30 Nov 2026 08:09:07 -0800 (PST)
Date: Mon, 30 Nov 2026 16:09:06 +0000
In-Reply-To: <2vxzh5h3wjv8.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-8-tarunsahu@google.com>
 <2vxzh5h3wjv8.fsf@kernel.org>
Message-ID: <9huzpkvmmhct.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 07/19] kho: vmalloc: Add the feature header
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 7wnogn5kmsok8d3x7w7i3unr3t3jhruw
X-Rspamd-Queue-Id: 4D502C0010
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796054949-870356
X-HE-Meta: U2FsdGVkX18imO9OPmRCB1to2mlI6Qt0vbr3Q1/44O9ICIjl9vYLnalFuIaTHklTSPgBTzMklyufRq/WATOL2/x7Ino7vYF6rH3qFwbWOwhxoFxZU9TlGeVDY5P2YddtBAXKRwONh00/SpmQ91PUZfGciGgEu3Z1bVO3NdMyRdvTm728dvcntcB2vlulDeGLkhCkiIR50MSmMvBx0f9YaVjUUIOGaJwACE0pYQZaZ8QJtZwT19LMVudavDUL2SWtKwCNw1v4Dpv83DDXJEb5iruZCR2DA/V5n2HMaKpl36JFNA0lTSIDknhL6EmqQMmu19wWxHFny8TYzk64TTX/Qt5JxN/yqO8QfSjV8zvhL1y+j/+HToyQtQ5QYmYpE2fpNTdOby4F+PrpKL5D6M3RkyvAUaFSk5YWwba0XYPi2c/M30G+7lJzB2DkgFTSDUDD1jfpH8zFLpwUs4IjFjComsHLubjBGsAVfuo2SWVEE2JR9Y3S3lD7377FMSZzqse1H9rWX4jcvEkoVRz8JG1Xx8jx8CLN7tAPSSMUaO1CTGvS6VYdxVXN1bIzZK5xtN/c3xpk6/IWqzop8xb+o0quqCdD+/t+FlAG49pW81Xw4hh6RH1MIYKIpbskwCVfTT7ol1MThiglh8krUlWWyn0jF2n8nc0gGjzvzMePcRmRVpLVrmpF8IN1agouYnIigIE+cZhFbIHg44DLzeb7a/zeh5z8ypzn6VQBLlP5S7AIksF5vJFswFMS1jxcP8QQHivIUwHpcr3vwzAAZj2AFHFq2jFpIX5TGWXLviiY27mZosLFWMXRFl8jA8kLkT1lqmd2b2MDGwOHUgJkJJ2EPuIx2cm2LAGUG04Rqokhw9eJZzQHyV2PbMvw4hhXMWRlio1GQClfGVSYlzW19yzAtg3L2OpJIFhTZcivO7QuPVyVPk2zTAhvxWSVVodXUZ7MqkUl9HF1GIFA8xfxrdHbJtk
 Rmr6D1BY
 Mk+Dw+kXL1Q05qFomd0PKuLn4f8mFAwZ7/U5Xe8sChId/uQx7SY/ft2W/EY4KyEL4b2Uu8Mlk5YUvzANyIKKrvfIKrygYvMUhgwzs7VU8AQWrsIGsaVxEnHTtOyJawlDInNEhTd6ytztvQACOJ0Q7lNVT7rc6Viyeid1pmDGTw6UMSDtzzgwHQ2ijYzwJzC40ZQmmASaLbaXL0x9+DZZ7WwZfuCZwbiYTU+mhZubhvkaZlt3zgG/q5nbjqX9VEwJfOyELCjPttpaHayWY+13nJV7MfblYnnmRqcBsPJmnKaR7uK3CjBdJCkntrg/vNTDgTWv5zFU/TyPhYIF1/y9sFbLUvh3q1BNX8RAyyiK43HRMwZuX32H21Nfb+NHb/sGCmLMrjL3gEs6RSmdBAFRK7/uzrpuKbwhWDMyo2hrbQoFiArOny4F59BBygT06oUnnWmtnCzTb0mTqgPD1JiOzOf2l7bbHjaRWXRvAujddgMmp5fx3bkXGOSzwlBKA92FmeZ5fVsA9zSHNf0jUbRFrr0QalXBQP3QCEbMgpNV/fyqvrJXZ8RICj9gXULLuC0kR5qXT4D8U1nYuM10NwZmcLxfjRkvYvRupUgH+pRMj+7DwDuLaxIGy3evntWas3B8Yq1pqLnb5IqnVdK71n/8q23tyE9/UPe++WnUbjDGLMFnxB73Ew+JqPXFS3PDu7KIsM3pL/KwWVsbt+AMGkbmFWPVEKyqMADPFkwKN4JfcfP4COQEPtd0FDQD05Mca6zUIZXdzjRKXmCYTFhKAlTLO0sYSKKk0P+lSn6fSIyd1sABreco=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pratyush Yadav <pratyush@kernel.org> writes:

> On Tue, Nov 10 2026, Tarun Sahu wrote:
>
>> Register struct kho_vmalloc with the KHO serialization feature header
>> mechanism to allow future additive fields or feature extensions without
>> breaking live update ABI compatibility.
>>
>> Add DECLARE_KHO_SER(kho_vmalloc, 16, 0, 0) to register the 16-byte
>> structure with 0 required and 0 optional features. Update function
>> prototypes in include/linux/kexec_handover.h to take
>> DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr) parameters, documenting which
>> registered structure the feature header belongs to while enforcing
>> compile-time type verification.
>>
>> In kho_preserve_vmalloc(), initialize the feature header with
>> kho_ser_init() and access the payload fields via kho_ser_payload().
>> In kho_restore_vmalloc(), validate incoming required features with
>> kho_ser_validate() and access payload fields via kho_ser_payload().
>> In kho_unpreserve_vmalloc(), access payload fields via kho_ser_payload().
>> The chunk page format and traversal remain unchanged.
>>
>> Update memfd_luo and test_kho to pass typed feature header pointers
>> and use kho_ser_size() for allocation sizing.
>>
>> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> [...]
>> diff --git a/include/linux/kho/abi/memfd.h b/include/linux/kho/abi/memfd.h
>> index 7b49dd6d7e2a..b0597c438973 100644
>> --- a/include/linux/kho/abi/memfd.h
>> +++ b/include/linux/kho/abi/memfd.h
>> @@ -80,9 +80,9 @@ static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>>   * @seals:     The seals present on the memfd. The seals are uABI so it is safe
>>   *             to directly use them in the ABI.
>>   * @flags:     Flags for the file. Unused flag bits must be set to 0.
>> - * @nr_folios: Number of folios in the folios array.
>> - * @folios:    Pointer to KHO vmalloc descriptor for the array of
>> - *             struct memfd_luo_folio_ser.
>> + * @nr_folios:   Number of folios in the folios array.
>> + * @folios_fhdr: Pointer to KHO vmalloc descriptor for the array of
>> + *               struct memfd_luo_folio_ser.
>>   */
>>  struct memfd_luo_ser {
>>  	u64 pos;
>> @@ -90,7 +90,7 @@ struct memfd_luo_ser {
>>  	u32 seals;
>>  	u32 flags;
>>  	u64 nr_folios;
>> -	DECLARE_KHOSER_PTR(folios, struct kho_vmalloc *);
>> +	DECLARE_KHOSER_PTR(folios_fhdr, DECLARE_KHO_SER_HDR(kho_vmalloc, *));
>
> This doesn't _only_ point to the feature header. It points to the
> vmalloc buffer of of folios, conceptually. So it should be called
> "folios". Reading folios_fhdr everywhere is super confusing and hard to
> read. Users of KHO vmalloc should be pointing to the KHO malloc
> serialization structure, not to its headers or so on.
>
> The feature header is an implementation detail of kho_vmalloc (same for
> others). It should not be visible to its callers.


Sounds good to me.
>
>>  };
>>  
>>  static_assert(sizeof(struct memfd_luo_ser) == 40);
>> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
>> index 641a3b4c88fb..6e428df717cc 100644
>> --- a/kernel/liveupdate/kexec_handover.c
>> +++ b/kernel/liveupdate/kexec_handover.c
>> @@ -1378,20 +1378,20 @@ static void kho_vmalloc_unpreserve_chunk(struct kho_vmalloc_chunk *chunk,
>>  /**
>>   * kho_preserve_vmalloc - preserve memory allocated with vmalloc() across kexec
>>   * @ptr: pointer to the area in vmalloc address space
>> - * @preservation: placeholder for preservation metadata
>> + * @fhdr:         placeholder for preservation metadata
>>   *
>>   * Instructs KHO to preserve the area in vmalloc address space at @ptr. The
>>   * physical pages mapped at @ptr will be preserved and on successful return
>> - * @preservation will hold the physical address of a structure that describes
>> - * the preservation.
>> + * @fhdr will hold the preservation metadata.
>>   *
>>   * NOTE: The memory allocated with vmalloc_node() variants cannot be reliably
>>   * restored on the same node
>>   *
>>   * Return: 0 on success, error code on failure
>>   */
>> -int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>> +int kho_preserve_vmalloc(void *ptr, DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr))
>>  {
>> +	struct kho_vmalloc *vmalloc_ser;
>>  	struct kho_vmalloc_chunk *chunk;
>>  	struct vm_struct *vm = find_vm_area(ptr);
>>  	unsigned int order, flags, nr_contig_pages;
>> @@ -1404,13 +1404,18 @@ int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>>  	if (vm->flags & ~KHO_VMALLOC_SUPPORTED_FLAGS)
>>  		return -EOPNOTSUPP;
>>  
>> +	kho_ser_init(fhdr, kho_vmalloc);
>> +
>> +	vmalloc_ser = kho_ser_payload(fhdr, kho_vmalloc);
>> +
>>  	flags = vmalloc_flags_to_kho(vm->flags);
>>  	order = get_vm_area_page_order(vm);
>> +	vmalloc_ser->order = order;
>
> Nit: Why is this moving around? Seems like a stray change.
>
> Also, renaming preservation to vmalloc_ser adds a lot of noise to your
> diff. Perhaps keep it as-is for now?

I tried to make it clear that each structure is serialized individually.
like every *_ser comes with a hdr.

>>  
>>  	chunk = new_vmalloc_chunk(NULL);
>>  	if (!chunk)
>>  		return -ENOMEM;
>> -	KHOSER_STORE_PTR(preservation->first, chunk);
>> +	KHOSER_STORE_PTR(vmalloc_ser->first, chunk);
>>  
>>  	nr_contig_pages = (1 << order);
>>  	for (int i = 0; i < vm->nr_pages; i += nr_contig_pages) {
> [...]
>
> -- 
> Regards,
> Pratyush Yadav

