Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8086B606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BVPqBrJM
Received: by kanga.kvack.org (Postfix)
	id 9C89B6B05B8; Mon, 30 Nov 2026 11:02:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99F8F6B05B9; Mon, 30 Nov 2026 11:02:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 867656B05BA; Mon, 30 Nov 2026 11:02:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 614FE6B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:02:18 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C32C5C0B21
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:02:17 +0000 (UTC)
X-FDA: 85492252314.08.2302C95
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by imf10.hostedemail.com (Postfix) with ESMTP id DFB62C0017
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:02:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BVPqBrJM;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3BZ4NawkKCNYL2JMFK29M8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--tarunsahu.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3BZ4NawkKCNYL2JMFK29M8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--tarunsahu.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054536;
	b=LaZ9bLA+HhVFSq2nCSnipZJqDvBKjeBvu5+lnXtfIlxmPhwSf4JiRxpdg74XQZ7wwU9rO8
	oJSpJtbL84XLoVJpzLTqVkJqQIRryIq+m8DR4FUY4s4FeTwgnra6TxHlZyRsFyqgGj4PcZ
	IAW4nIRCKH+HWta5tPPn8W24+Pt0Wm4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e6DVE/kl3ZO4rETH4bf9D1CwTexOPpZY5jEP3xbOXkw=;
	b=ftyGp6e1wmYkIj+bdF/6Zfvht/b5lxN2aMlHcXAlcLoqZDCeyavwCUTZsoyYFh7QCpD2FH
	A8IVTEmOK6iH7AZB9qm1fCubEJuIHDoPISmp34wf08jGvP1zNDOmoNILQoPjrZ3ZvdEK87
	Kd7M36PELY06LbCzx8DksW375Rz4aaA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BVPqBrJM;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3BZ4NawkKCNYL2JMFK29M8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--tarunsahu.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3BZ4NawkKCNYL2JMFK29M8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--tarunsahu.bounces.google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c516a1935e3so235036966b.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054534; x=1796659334; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6DVE/kl3ZO4rETH4bf9D1CwTexOPpZY5jEP3xbOXkw=;
        b=BVPqBrJMRBksM0R2YN/oCgYdeCKyeJb/K+TZMKqsD3vSpxcxcXgNgO5w8nrw2yF4B5
         uabRF5Gg+3xB5iB3aCxbWdVUycmos23KcANZw5jeWlw1FyqJz1zu4m0OmikwTdTtCmo+
         Tk7e8gIcOuYE0mppDx/yy2Th4qUqfn3K6b4fdeNN0ZHN0wlXAIYPPe0xC/CA6mSFXL3s
         CDHCJ7wO4SsleEO0Hf55zak3Y3rNMbJdiG1MQiHxs7vbTiBxLn9dGfyMetVpNnQQGOek
         cxaot797R9827366xXqcC7h/TqR8K47YpfedmZEAmPuFEwEIa5bBmjmIKPhDtUM2KTj6
         gAmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054534; x=1796659334;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6DVE/kl3ZO4rETH4bf9D1CwTexOPpZY5jEP3xbOXkw=;
        b=HxGw1s+Ypjz6km2DcCpy1Soim9jzEJwZiE/5etk3+9Ja3zxTVYyFWPphTWHfh24D6C
         GkZVK5VXJbqRy0TeXVNSeaBvO/XTDZbdvsDYbhjyVvxABiIN2qDPw/uk1HoWhN2RYCvU
         z+s4+3QE0Z86GsRRMSTOqkGXuGeNikGDMhKMixM8qVMRQXby5axVTOSj/GAeHqXV3RTG
         XkAr9O2Zhk/KAQ6463s6cCcWbCnuSQduxZ+oQyNj25iP8NaFVxZuDlRQgYdJcECVrxd0
         U2S3AZcWMg7aC+D9Xl/+/saCKVma/6r4WjVpwe6qI55svwJrTF9QEj0Ni3fPg0jRYDNK
         rBYw==
X-Forwarded-Encrypted: i=1; AL+hErGdtBNV3rdEAzi92lW7hbYtsOzWghCEB7+bNu6eporaGUAUG2fbsXO4QlpsM+KqzcjswpmHwDx/9g==@kvack.org
X-Gm-Message-State: APuU4Z+BRP5TzGWSGt5J6csWWk2v4x9/SW+JXQYJRsdd/ulsBXASFm/V
	kDxdNxI2zxGmqTZ4AgHWHVkbDxFs5yMcBg5tdtxpjgMocFmFJdhIPcbhACMrcmeLWDPeSZXnWvl
	5IXDxDlFbxPub/mYA4A==
X-Received: from ejdf22.prod.google.com ([2002:a17:906:856:b0:c3f:75a:4837])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:c491:b0:c25:91bc:ff55 with SMTP id a640c23a62f3a-c513ab0c6b4mr2651944366b.23.1796054533462;
 Mon, 30 Nov 2026 08:02:13 -0800 (PST)
Date: Mon, 30 Nov 2026 16:02:12 +0000
In-Reply-To: <2vxzo6bbwlqv.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org>
Message-ID: <9huzse0imhob.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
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
X-Stat-Signature: o5cuqtkzbragnft1n799h18qu3jnzcax
X-Rspamd-Queue-Id: DFB62C0017
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796054535-920657
X-HE-Meta: U2FsdGVkX1877Dtch5d0KCpfBr2i1CMTa0Z0H6TbcQHXrodayiW/jHxDiSteiGx7ManNjAqrUkukYmDJDTiXbq1xbVFH4EjrCRJrTwHFhJpMlR8VmfRvD3WOMy65jQsUT3csofU3JU9e+ngCXz6ORs+GliQrSjTZ989YSTL1SSATtxAanC+ZRDbvm3uVnoTHN1FDbwBt0QXUQWNT3/15wJr5iK6WWI9KwOUUIe3l6JMIg74U1KjJ1Fe2cmhzuZjwhOM5pA8s1bueyvLw5VpB0/HuKiw4RO8oAYJPspIkkHxNMu9z+8pZ00plNxTbzRoJ1BU6m49dfZnnHP1jl5BogcesJJeOMieerdDg+RGAmMtCXuuarLkv+jX9r53zCDx8VxzqbgmaxymaAjtnqP38KF3JozBjoU9I11SiKFuvBQL8uRGRPrUX6fEtrxF1ZcrmTXHqt3QYsk66Ugwa7CgfTkck6CZg2Sve/+zjoVjTcGi7VVgfHO6/2YPYzsIOj/p5Jcyd8DHys05DDU7gIceqfeAYfNNfPUzjxjVGhI1kvwPmd1bomgBMasGdafMhSTV5SxlrNpk+9zJtlyHrOc06sWqHknk6ucqKpxBVg/lA0u/wmYeMgbZ4E1+dsp132Ggas+r4ScjAOMuTnZA7nG8KEUu4GKgzsKhD8xJ9nzrixU5oTQHAQCPPy6luTxCRgxlBBq8jlUEFJiCEihN+tGLbGW5rOmKSTwYI+rHTWPeoOLqCK9q/Q3NbPOo8aYxi5wh8D5OT2Qa0i8Ibw4NHZmkXmnsYAcB/Nx0hECdn9t91xCf3npAn08a3viDevdquoJjLBuWNzGLbydl8O6wRY7uLfTGL/+YTTQxLwAO996TiIkg2e0hu7GeAR8V1R4UoC8BfLG+TCOP+ceKmp+Alaf0FwHk7puFmnyvaAjl27n+qZ4EhFggCgMdT7jz8v1DvpVIRFFTKOS+1aiIhgCKCwCS
 AT2onrbr
 WI2+8Yibbo9FLCcdKwCktBI6tFD2yp45zI2/FdXML3NMqVOPFbGgSwa23q/LmpMGgp/XGUzLl0B258v5N6grql4WPnR/LjyXt5v6kLxTcJg0OShYu5iDDKfecV/vlvqXjefQpLE0WBnU9oOZfVrVu/a0xZTPwHxUR9Wg2BRVPc0NHwy8hN1mnxrHlDhXnRxtxG0LDo//x5o2JP830s0X6NQ+84xxTekvCbUYXQKFgtmfqwssnEBG2bqMT8sEb6Zz6wUnYFVUDYQMEWfA+V6UT2bhWWNlQYydOvp9m+wf1reAP6p62/32Qq+fcYvMJFitCtytPzZefMdSm+FW4g05uSoEHpAU/Vlc7+PwtJYGz1qMrPx8n8/1J8j7hwjL428b5/ZUrA6xxkz+WjfwhiRtdqbBK9kjZ5ec7wruJXRI7pmQv+iY9NENzDMt+j1XG0UHP9Nc8EDlwCGB+9Q7ZgNVZICFjgmWFdudAmkwOK94BQx7JyVJCUAZavwxVKEs1tHPWb6I1m0Q8i/oScgDDRpMTEkDzynODgbsFq46cj3WqHa5c5YPlHdMBwnLotWJ3SIipcADiCh6RMyKITf2hMC+eWOlUEAHawpD5RgOPiNEz0DncSJacU5QTwfUVCqgw+PBlmcMhrrkvC4OcTHg7PeKrrDkJlt7aEBe8ka6ezv1cmaAu/lcuVmkQ7W26tEsPBim6nX1dfnWwAfR4bgOdRPtQI079EjIMjG1iZCy87uu6WDe0y7SxYDoGtXNc2NLC0IrucT31VvrGkop/XMJKJLoomODbuUumMVkNdUWqi2fhdEeId0sKoTrojN00EPZVt3oOSvmQhbOKQ803rhE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pratyush Yadav <pratyush@kernel.org> writes:

> Hi,
>
> Other than the general discussion around how we should lay out the bits,
> here's some quick code review.
>
> On Tue, Nov 10 2026, Tarun Sahu wrote:
> [...]
>> ---
>>  include/linux/kho/abi/feature.h | 372 ++++++++++++++++++++++++++++++++
>>  1 file changed, 372 insertions(+)
>>  create mode 100644 include/linux/kho/abi/feature.h
>>
>> diff --git a/include/linux/kho/abi/feature.h b/include/linux/kho/abi/feature.h
>> new file mode 100644
>> index 000000000000..55ff1b9e9b73
>> --- /dev/null
>> +++ b/include/linux/kho/abi/feature.h
>> @@ -0,0 +1,372 @@
>> +/* SPDX-License-Identifier: GPL-2.0 */
>> +
>> +/**
>> + * DOC: KHO Serialization Feature Header ABI
>> + *
>> + * Generic feature header for serialized binary data structures preserved
>> + * across kexec via KHO or Live Update Orchestrator (LUO).
>> + *
>> + * Serialized structures start with an 8-byte base header (struct kho_ser_hdr)
>> + * containing the total structure size (size, including header, flags, and
>> + * payload) in bytes, the number of required features (nr_required), and the
>> + * number of optional features (nr_optional). Following the header is a
>> + * flexible array of 64-bit flags entries (flags[]) containing one bit per
>> + * feature.
>> + *
>> + * Feature bits:
>> + *   - Required feature N is at bit N of flags[].
>> + *   - Optional feature N is at bit (nr_required + N) of flags[].
>> + *   - The number of __u64 entries in flags[] is
>> + *     DIV_ROUND_UP(nr_required + nr_optional, 64).
>> + *   - When nr_required == 0 and nr_optional == 0, flags[] has zero entries
>> + *     and the header is exactly 8 bytes.
>> + *
>> + * A set bit indicates that the feature is present in the payload.
>> + *
>> + * Deserialization truth table:
>> + *
>> + *   Source bit       Target            Action
>> + *   ----------       ------            ------
>> + *   Not set          -                 Accept: feature absent
>> + *   Optional set     unknown or known  Accept: ignore or use the data
>> + *   Required set     known             Accept: use the feature data
>> + *   Required set     unknown           Reject: -EOPNOTSUPP
>> + *
>> + * Validation trusts the incoming header: only set required feature bits at or
>> + * beyond the target's known required feature count are rejected (-EOPNOTSUPP).
>> + * Optional feature bits are never validated.
>
> I don't understand what this paragraph is supposed to mean.
>
>> + *
>> + * Defining features:
>> + *
>> + * A serialized structure defines its features using enums and registers with
>> + * DECLARE_KHO_SER()::
>> + *
>> + *   enum foo_ser_required {
>> + *           FOO_SER_REQ_BAR,
>> + *           __FOO_SER_NR_REQUIRED,
>> + *   };
>> + *
>> + *   enum foo_ser_optional {
>> + *           FOO_SER_OPT_BAZ,
>> + *           __FOO_SER_NR_OPTIONAL,
>> + *   };
>> + *
>> + *   struct foo_ser {
>> + *           __u64 base;     // base fields, always present
>> + *           __u64 bar;      // FOO_SER_REQ_BAR
>> + *           __u64 baz;      // FOO_SER_OPT_BAZ
>> + *   };
>> + *
>> + *   DECLARE_KHO_SER(foo_ser, 24,
>> + *                   __FOO_SER_NR_REQUIRED, __FOO_SER_NR_OPTIONAL);
>> + *
>> + *   // Serialize
>> + *   kho_ser_init(fhdr, foo_ser);
>> + *   ser = kho_ser_payload(fhdr, foo_ser);
>> + *   ser->bar = ...;
>> + *   kho_ser_set_required(fhdr, FOO_SER_REQ_BAR);
>> + *   ser->baz = ...;
>> + *   kho_ser_set_optional(fhdr, FOO_SER_OPT_BAZ);
>> + *
>> + *   // Restore
>> + *   err = kho_ser_validate(fhdr, foo_ser);
>> + *   ser = kho_ser_payload(fhdr, foo_ser);
>> + *   if (kho_ser_has_required(fhdr, FOO_SER_REQ_BAR))
>> + *           use ser->bar;
>> + *   if (kho_ser_has_optional(fhdr, FOO_SER_OPT_BAZ))
>> + *           use ser->baz;
>> + *
>> + * Rules:
>> + *   - Required and optional features each have their own enum, numbered
>> + *     independently from 0.
>> + *   - New features are only appended at the end of their enum, never
>> + *     reordered or reused.
>> + *   - The last entry of each enum (e.g. __FOO_SER_NR_REQUIRED) is the
>> + *     feature count passed to DECLARE_KHO_SER and stays last.
>
> Why are these rules? They read more like design patterns to me. Is there
> a reason for only using enums, and only using them in this form?
>
>> + *   - The fields of a new feature are appended at the end of the payload.
>> + *   - A reader accesses the fields of a feature only when its bit is set in
>> + *     the incoming header (kho_ser_has_required() or
>> + *     kho_ser_has_optional()), because an older source kernel does not
>> + *     serialize them.
>
> Nit: newer source kernel might also not serialize them. No point in
> saying that. It is enough to say that the field should not be used.

Right, Will update it. Thanks

>
>> + *   - Use required for data the target must understand to restore
>> + *     correctly, and optional for data it can safely ignore.
>> + *   - Variable length data that follows the payload, such as an array of
>> + *     entries, starts at fhdr->size, the size recorded by the source kernel,
>> + *     so it stays correct when a later feature appends fields to the
>> + *     payload.
>
> I don't understand this line.

This is for the fields in the serialized structure like kho_vmalloc in
memfd_luo_ser which also has feature header, So its length is variable.
Hence it should be added as a pointer and should be allocated in the
same area just after the parent ser structure which will be of
fhdr->size size and this size is preserved across kexec which will be
used during deserialization.



>
>> + *
>> + * Writing and reading:
>> + *
>> + * kho_ser_size(), kho_ser_init(), kho_ser_set_required() and
>> + * kho_ser_set_optional() (and the clear variants) use the values this
>> + * kernel registered with DECLARE_KHO_SER(), so they describe this
>> + * kernel's layout and are used when serializing.
>> + *
>> + * A reader of handed-over data uses only the incoming header:
>> + * kho_ser_validate(), kho_ser_hdr_size(), kho_ser_payload(),
>> + * kho_ser_has_required(), kho_ser_has_optional() and fhdr->size, so
>> + * it follows the layout of the kernel that wrote the data. On data
>> + * this kernel serialized, these give the same result.
>> + *
>> + * Use DECLARE_KHO_SER_HDR(name, *fhdr) (or const
>> + * DECLARE_KHO_SER_HDR(name, *fhdr)) to document which registered
>> + * structure a feature header pointer belongs to while verifying at
>> + * compile time that the structure is registered with DECLARE_KHO_SER().
>> + */
>> +
>> +#ifndef _LINUX_KHO_ABI_FEATURE_H
>> +#define _LINUX_KHO_ABI_FEATURE_H
>> +
>> +#include <linux/build_bug.h>
>> +#include <linux/err.h>
>> +#include <linux/errno.h>
>> +#include <linux/math.h>
>> +#include <linux/string.h>
>> +#include <linux/types.h>
>> +
>> +/**
>> + * struct kho_ser_hdr - Header for serialized data structures in KHO.
>> + * @size:        Total size in bytes (header + flags + payload).
>> + * @nr_required: Number of required features known to the source kernel.
>> + * @nr_optional: Number of optional features known to the source kernel.
>> + * @flags:       Bitmask of present features (required, then optional).
>> + */
>> +struct kho_ser_hdr {
>> +	__u32 size;
>> +	__u16 nr_required;
>> +	__u16 nr_optional;
>> +	__aligned_u64 flags[];
>> +};
>
> Nit: why __u32 and so on? This isn't a uAPI header.

Yes, Received the same feedback by Pasha. I will update it. Thanks

>
>> +
>> +static_assert(sizeof(struct kho_ser_hdr) == 8);
>> +static_assert(__alignof__(struct kho_ser_hdr) == 8);
>> +
>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>
> That's not number of flags, that the number of bits in the bitmap.
> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
> + nr_optional.

I could think three name

KHO_SER_FLAGS_SIZE
KHO_SER_FLAGS_LEN
KHO_SER_FLAGS_WORDS

which one is more clearer?

>
>> +
>> +/**
>> + * kho_ser_hdr_size - Calculate header size in bytes including flags.
>> + * @fhdr: Pointer to the serialization header.
>> + *
>> + * Return: Size of the header and flags array in bytes.
>> + */
>> +static inline size_t kho_ser_hdr_size(const struct kho_ser_hdr *fhdr)
>> +{
>> +	return sizeof(*fhdr) + sizeof(__u64) *
>> +		KHO_SER_NR_FLAGS(fhdr->nr_required, fhdr->nr_optional);
>> +}
>> +
>> +/**
>> + * kho_ser_set_required - Mark a required feature present in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Required feature index to set.
>> + */
>> +static inline void kho_ser_set_required(struct kho_ser_hdr *fhdr, unsigned int feat)
>> +{
>> +	if (feat < fhdr->nr_required)
>> +		fhdr->flags[feat / 64] |= 1ULL << (feat % 64);
>
> fhdr->flags[BIT_ULL_WORD(bit)] |= BIT_ULL_MASK(bit);
>
> Is way more readable.
>
> Also,
>
> using the below avoids repeating this incantation multiple times.
>
> static inline void __kho_ser_set_bit(struct kho_ser_hdr *fhdr, unsigned int bit)
> {
> 	fhdr->flags[BIT_ULL_WORD(bit)] |= BIT_ULL_MASK(bit);
> }
>
> static inline bool __kho_ser_test_bit(const struct kho_ser_hdr *fhdr, unsigned int bit)
> {
> 	return fhdr->flags[BIT_ULL_WORD(bit)] & BIT_ULL_MASK(bit);
> }
>

Yes it is more clean, Will update it thanks.

>> +}
>> +
>> +/**
>> + * kho_ser_clear_required - Clear a required feature in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Required feature index to clear.
>> + */
>> +static inline void kho_ser_clear_required(struct kho_ser_hdr *fhdr, unsigned int feat)
>> +{
>> +	if (feat < fhdr->nr_required)
>> +		fhdr->flags[feat / 64] &= ~(1ULL << (feat % 64));
>> +}
>> +
>> +/**
>> + * kho_ser_set_optional - Mark an optional feature present in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Optional feature index to set.
>> + */
>> +static inline void kho_ser_set_optional(struct kho_ser_hdr *fhdr, unsigned int feat)
>> +{
>> +	if (feat < fhdr->nr_optional) {
>> +		unsigned int bit = (unsigned int)fhdr->nr_required + feat;
>> +
>> +		fhdr->flags[bit / 64] |= 1ULL << (bit % 64);
>> +	}
>> +}
>> +
>> +/**
>> + * kho_ser_clear_optional - Clear an optional feature in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Optional feature index to clear.
>> + */
>> +static inline void kho_ser_clear_optional(struct kho_ser_hdr *fhdr, unsigned int feat)
>> +{
>> +	if (feat < fhdr->nr_optional) {
>> +		unsigned int bit = (unsigned int)fhdr->nr_required + feat;
>> +
>> +		fhdr->flags[bit / 64] &= ~(1ULL << (bit % 64));
>> +	}
>> +}
>> +
>> +/**
>> + * kho_ser_has_required - Check if a required feature is present in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Required feature index to check.
>> + *
>> + * Return: True if the feature is present, false otherwise or if the index
>> + *         exceeds the header's known required feature count.
>> + */
>> +static inline bool kho_ser_has_required(const struct kho_ser_hdr *fhdr,
>> +					unsigned int feat)
>> +{
>> +	if (feat >= fhdr->nr_required)
>> +		return false;
>> +	return !!(fhdr->flags[feat / 64] & (1ULL << (feat % 64)));
>> +}
>> +
>> +/**
>> + * kho_ser_has_optional - Check if an optional feature is present in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Optional feature index to check.
>> + *
>> + * Return: True if the feature is present, false otherwise or if the index
>> + *         exceeds the header's known optional feature count.
>> + */
>> +static inline bool kho_ser_has_optional(const struct kho_ser_hdr *fhdr,
>> +					unsigned int feat)
>> +{
>> +	unsigned int bit;
>> +
>> +	if (feat >= fhdr->nr_optional)
>> +		return false;
>> +	bit = (unsigned int)fhdr->nr_required + feat;
>> +	return !!(fhdr->flags[bit / 64] & (1ULL << (bit % 64)));
>> +}
>> +
>> +/**
>> + * __kho_ser_init - Initialize a serialization header and flags.
>> + * @fhdr:          Pointer to the memory for the serialization header.
>> + * @payload_size: Size of the payload structure in bytes.
>> + * @nr_required:  Number of required features known by the caller.
>> + * @nr_optional:  Number of optional features known by the caller.
>> + */
>> +static inline void __kho_ser_init(struct kho_ser_hdr *fhdr, __u32 payload_size,
>> +				  __u16 nr_required, __u16 nr_optional)
>
> I really dislike all the __u32, __u16 and so on. This isn't uAPI code,
> so should use plain u32, u16 and so on.

Agreed and will update it.

>
>> +{
>> +	__u32 nr_flags = KHO_SER_NR_FLAGS(nr_required, nr_optional);
>
> flags_size or something like that. nr_flags reads like number of
> _actual_ flags.

Yes, as mentioned above, I could think of flags_size, flags_len or
flags_words.

which one looks more clear?

>
>> +
>> +	fhdr->size = sizeof(*fhdr) + sizeof(__u64) * nr_flags + payload_size;
>> +	fhdr->nr_required = nr_required;
>> +	fhdr->nr_optional = nr_optional;
>> +	memset(fhdr->flags, 0, sizeof(__u64) * nr_flags);
>> +}
>> +
>> +/**
>> + * __kho_ser_payload - Return pointer to the payload following the header.
>> + * @fhdr: Pointer to the serialization header.
>> + *
>> + * Return: Pointer to payload memory immediately after the flags array.
>> + */
>> +static inline void *__kho_ser_payload(const struct kho_ser_hdr *fhdr)
>> +{
>> +	return (void *)((const char *)fhdr + kho_ser_hdr_size(fhdr));
>
> return (void *)fhdr + kho_ser_hdr_size();
>
> does the same thing and is simpler.
Yeah, Will update it.

>
>> +}
>> +
>> +/**
>> + * __kho_ser_validate - Validate an incoming header against target capabilities.
>> + * @fhdr:                Pointer to the serialization header.
>> + * @target_nr_required: Number of required features supported by the target.
>> + *
>> + * Checks that the source did not set any required feature bits that the target
>> + * kernel does not support (index >= @target_nr_required).
>> + *
>> + * Return: 0 if all required features are supported, or -EOPNOTSUPP on failure.
>> + */
>> +static inline int __kho_ser_validate(const struct kho_ser_hdr *fhdr,
>> +				     __u16 target_nr_required)
>> +{
>> +	unsigned int i;
>> +
>> +	for (i = target_nr_required; i < fhdr->nr_required; i++) {
>> +		if (fhdr->flags[i / 64] & (1ULL << (i % 64)))
>
> Same here, this incantation should go away.

Yes, Agreed above. Thanks

>
>> +			return -EOPNOTSUPP;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +/**
>> + * DECLARE_KHO_SER - Register a serialized payload structure with KHO.
>> + * @name:         Structure tag name (e.g. luo_ser).
>> + * @payload_size: Compile-time expected size of struct @name in bytes.
>> + * @nr_required:  Total number of defined required features.
>> + * @nr_optional:  Total number of defined optional features.
>> + *
>> + * Size and 8-byte alignment are asserted under CONFIG_64BIT: KHO and LUO are
>> + * 64-bit only, while !CONFIG_KEXEC_HANDOVER stubs pull ABI headers into
>> + * 32-bit builds where u64 has 4-byte or 2-byte alignment.
>> + */
>> +#define DECLARE_KHO_SER(name, payload_size, nr_required, nr_optional)	\
>> +	static_assert(!IS_ENABLED(CONFIG_64BIT) ||			\
>> +		      sizeof(struct name) == (payload_size),		\
>> +		      "struct " #name " size mismatch");		\
>> +	static_assert(!IS_ENABLED(CONFIG_64BIT) ||			\
>> +		      __alignof__(struct name) == 8,			\
>> +		      "struct " #name " must be 8-byte aligned");	\
>> +	extern struct kho_ser_hdr __kho_ser_hdr_##name;			\
>> +	enum {								\
>> +		__KHO_SER_SIZE_##name = (payload_size),			\
>> +		__KHO_SER_NR_REQUIRED_##name = (nr_required),		\
>> +		__KHO_SER_NR_OPTIONAL_##name = (nr_optional),		\
>> +	}
>
> Yeah, I agree with Pasha and Chris. Plain types are much better.
>
Yes, agreed. Will remove it and use a proper variable name with a
comment instead.


Thanks for reviewing it.
~Tarun

> [...]
>
> -- 
> Regards,
> Pratyush Yadav

