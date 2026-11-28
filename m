Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37BCA606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 14:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BxQjefv3
Received: by kanga.kvack.org (Postfix)
	id 553626B05B0; Sat, 28 Nov 2026 09:29:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5049D6B05B1; Sat, 28 Nov 2026 09:29:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F3FF6B05B4; Sat, 28 Nov 2026 09:29:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CBE566B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 09:29:37 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 47B5A806CA
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:29:37 +0000 (UTC)
X-FDA: 85484761194.04.12090D8
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf08.hostedemail.com (Postfix) with ESMTP id 76CFC160003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:29:35 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BxQjefv3;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3TeUKawkKCKIVCTWPUCJWIQQING.EQONKPWZ-OOMXCEM.QTI@flex--tarunsahu.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3TeUKawkKCKIVCTWPUCJWIQQING.EQONKPWZ-OOMXCEM.QTI@flex--tarunsahu.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795876175;
	b=jHrZt4SMtaUH7uYuKZ8kCSGLBUOWBs//UzZhYs080l7epHkPpGp2l8OfKImKoYekGjx8sH
	v93mzYQ44FDakdSpOAXKp6ah0pEIbRrnHtR/MqVLoSTZU2NkQThvfDciZHYbZQRckLuLyu
	p09hgR6rhJ8rFHxksaqT/95VxRV7MdM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795876175;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z0nelkgsttjMzmTd+Yp8eBgqwz9rFIDFjygYtpWYvts=;
	b=c7WLgiCcIbBbi+XNHp+zMxvwurm8bffWCsfbv8bEhEBu+wArSzAjxQ0pSivDpc//jvzj4u
	R7D0m/yUvf+x6nUAFP2agL5ivyKZU6vAGXtRDrsg+QAFiX60Fhbuz9Lr69CVbSl7jbcH2n
	omX1QgHZ6MoJl4kIdnimNdCmG26+zRY=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BxQjefv3;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3TeUKawkKCKIVCTWPUCJWIQQING.EQONKPWZ-OOMXCEM.QTI@flex--tarunsahu.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3TeUKawkKCKIVCTWPUCJWIQQING.EQONKPWZ-OOMXCEM.QTI@flex--tarunsahu.bounces.google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c429d9d05f0so843833466b.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 06:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795876174; x=1796480974; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0nelkgsttjMzmTd+Yp8eBgqwz9rFIDFjygYtpWYvts=;
        b=BxQjefv3zZjUFBbLz2kPKLv1Rmh1b2kTDt14ZhB0fH/T3YAqwCyL10794rjd41siPr
         d5rha0bwFlLc8z767hZf+S0a7Npw3WoIpfwxGHrBjamM8BTxYZNv5HYP2HAJV/Cn85EP
         szD6dvWRRSsPIWBuxVQECJaWhPch6OuIAuVak1n3Jl4cWrV2D1eQF6D8smPp1hZzIrL9
         DK2L+JEpdy5+Rq0Xge5+AucBkH2LT5pimvSRVOM30CX5Rij/SJ142D5wkqvL7Yu8PkOk
         uokAPIuTabrA3b5WD60HJllubCctEZRDnNhunwxNzhmBMhkur+C2S8J337wYHpl3pEIU
         6wyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795876174; x=1796480974;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0nelkgsttjMzmTd+Yp8eBgqwz9rFIDFjygYtpWYvts=;
        b=D8hzyA4og0/uUwaytMfFrnUgfmnCsPBtA7bygQlOrIfoiujOwJXiLexkss8go5Bgnw
         aUgL+984xEOAzO4tAdpi0VfzWu7h3miaVInFd2er7hg/nocLn7PXIJlKWg4Dka4Y/ztr
         Myi2PWEUuHBCCSy4NhZOf7LVr5OO6+4cxB48beHPyQ3W+FLROQbS2TQchKU7ejy/bpqr
         uHrNk7ywv3IuQuUOIq1p2r3dcT5YUT3+BBR6/aAYih1a9HO6CpVMTj3qGPWCDZp52e6e
         nuTBrLaX6O8D83FcXVnvkmvHWCV8TfDQN9K+S+hFqzlqucg0pIhJfx0HZfg9aw5aVLZh
         1Fvw==
X-Forwarded-Encrypted: i=1; AL+hErH/aZCaRnU6Xx3ZM5/wMoLPcZBqK9iLFnQkSCS/2vZWPlARwithztPbhgLNwo7fHqRRs4JxDWMh5w==@kvack.org
X-Gm-Message-State: APuU4Z9LXueNRINr5Pmx1T185EdxQpE/7OvFA72QWj0MlIqDmDtvy/X6
	dpOGK2c81I6rCdtRR8xrtoVb+EzbpyaPqWfYvOn7wSBJyjgdd8ZoLcSkBw3BWyU0Tl6c8H2ISCf
	v9f+pqm5atwRgXYzFjg==
X-Received: from edev9-n2.prod.google.com ([2002:a05:6402:a2c9:20b0:6ba:e512:ca4f])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:d263:b0:c2e:4fa2:f3f7 with SMTP id a640c23a62f3a-c513aacbdc7mr2144767266b.22.1795876173493;
 Sat, 28 Nov 2026 06:29:33 -0800 (PST)
Date: Sat, 28 Nov 2026 14:29:32 +0000
In-Reply-To: <2vxzo6bbwlqv.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org>
Message-ID: <9huzld6dghbn.fsf@tarunix.c.googlers.com>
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
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 76CFC160003
X-Stat-Signature: ppjenbat3pfo7iotkrm348px74kkxayz
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795876175-295145
X-HE-Meta: U2FsdGVkX18y/6pVaLFGc1ZmQEYMy4upuKufJERcrRmScFcaYbbdKwGyeeiqZ12YbUpBsrw7wu8z3PPLtpTH9R3SzAbcBN7FdsL97l424E0UhbFF6sgzefobyUCudz3AGvVHQxzKjV0uAc4ViCoCbpS0phYDDf/oXj8cqBQW0XtEJCj4mS2DTdHGsdvm5VgXxMUBE0Osb4Y5DoVM/+K/qUwYyj0bo/SR4cenJ9uxYYYBY5yPf0DEJg/Ayz2Z6WX6t8/0qGvq1JfP3H1KnlYwHaKg4MiS1mupqshBXmtDnzEx6iHTSIcqLFhUTJqVLqqGelJ05rXnA73v1H61ZzuyJRFcTQdzH+RJ3pOdbWm3fEe5ZsbMs6cSTv9ara21XNV1ubiVgl+ulUJ/Ch/xqswQyDBUilpxjPorBUZw6UQAR0t7wv+Oe+KOfalNgjrwMlPuFuFrLWHYbjGBWu8suEbtbDi6YbAI389ZIwWx4TPGpZpnL4ItC+2u+AVgNxkn54hLP2mMfcfGVG7VxeB0zF4V4nSYs9c1mIb7rQ9f6MPN/j+rpM88DbuRx1haQ+rmkxiS4SpmAhPyUrACQja5BE7dtn220nrMCQYdPmbWLkAzVeMlLnHAwl080BbcMKoNUbN7qY49tUuRjhdGeM7JC2E4QodILvpBN/wuLM5h5a7qT8HRq8fLo5B3Jyb4IoQsEmRzS6vQIjcBfNvxMB/+8e0nleY+ksf4wGxnRjVN4SZfe+y2IztoeLH4KHUQYhebsv8ImR6mX5KC1Vtj8QEiXGkMsO0Cr997HxXuVNaaWn2XvzqA0O5q/tGIAyz1tf4sSZ/Un4ejEswWms/bGzcHFs54+ePsGMuar/ip2D5bkQAEmuNYeNTROaq2gd1nq2DwzPGQGekwwK2SICCvfi8WcMvXA2T+Viw/3PwtCTSQxKT2vzBc8txAkB7LClHS3VzcILyguDX4iiDYffVkTBKaqtR
 galKHd59
 2mSJ2tl44FRunxhVT1XKoqhyYbU6p2OyB4ct5L3FXE2vdg/m96jSUlKg9AmBwVNioEUiKeuFqPs/84r9LTqqK9hu9Jr1kTN6v2iOd/8EQtPeEaVcrVnt9nsa+OPJUE53El1+dbOeu79F96NF8AsnNdmNsnxI3hGkgy23A6i50NMmNIfXrQQwLcuAtSOV9vQdJmHryleD2LjAhnwzr6uSlnUMsqDcr1h+iODkTo3wLTIHStUNatvvQzEUMzCjXAVwSI+J1yOy+23v3Mbx/5l8ZRXkGdu+ZcxHQPNGqOlpnPedJc/ojdWBYXvAMEJxcgOkQLmZ5LrqJusEeKq4M1B6K53S/W/sRSHii6OFkS+eFbfoY335jgKrxurzQK4GW13avQipOGxu3jtX8BmIuQoFY7eNEMOm2S74Xo8JZpyIjhW8f+UnX4CM/j4wRapfj3ORUNKqw+qZ2DcdxuikFU9Lhb8J/WxunPo4c6I0wND4ijY6RXKITNA7cZKAlLJq5hcPdvNy+3mJGYT2SkWNq6VNLtPCChAidgOOJP0beFXJw3MP+UVIrOAmUO1siGkRz/Z+V5yKcREitZzxBFR00zMUzQ7+GTCGEPSl8LM9A5JiDvjMniFlZEi2j/HkXu6PccTRhvsDoQTPcjtjP3C0G9KvBE+Qv+aZYxmqqiblq/gaepLcqZQuGsVupE2fcLCUdsgX2c0xP3TEBSq2M3uGai5n7bUEEOxYqL+mCcpnCBwnCpdACco5XHSK0rttLZMCNEJw3TTBJF1102qjJPqcBH0nsdK2uKh/XPkis6PjRp9uNci3Qy3PJtY6OP6KAVPlC1katfXzmBz4x2VnfRDM=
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

Tursting the header means, it trust the nr_optiopnal, nr_required,
fhdr->size. Based on their values it parse feature flags to validate
them.

Required features are validated to check if the incoming features that
are marked required are supported by current kernel or not.

Optional features are the features that are set in the incoming header
by the previous kernel, but current kernel does not need to worry about
even if it does not support them.

I will reword it to make it clear.

If your question is about the whether we should have optional feature at
all, then lets keep the discussion to the exisitng thread for the same
discussion.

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

Feature flags is new mechanism to handle compatibility. It will be
complex to understand for any new person wants to utilize this
for their patches in a subsystem. For future new addition of features
should be clear how it should be done. I tried to document it for the
purpose: Currently no system defines any flags, and by mentioning these
rules, I intend on documenting how it should be used in future. I agree
that third rule is redundant and second rule expliclty enforce the
ordering that is decided in design discussion.

As Pasha mentioned, I am going to reduce this documentation to not list
something that is obvious.

>> + *   - The fields of a new feature are appended at the end of the payload.
>> + *   - A reader accesses the fields of a feature only when its bit is set in
>> + *     the incoming header (kho_ser_has_required() or
>> + *     kho_ser_has_optional()), because an older source kernel does not
>> + *     serialize them.
>
> Nit: newer source kernel might also not serialize them. No point in
> saying that. It is enough to say that the field should not be used.
>
>> + *   - Use required for data the target must understand to restore
>> + *     correctly, and optional for data it can safely ignore.
>> + *   - Variable length data that follows the payload, such as an array of
>> + *     entries, starts at fhdr->size, the size recorded by the source kernel,
>> + *     so it stays correct when a later feature appends fields to the
>> + *     payload.
>
> I don't understand this line.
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
>
>> +{
>> +	__u32 nr_flags = KHO_SER_NR_FLAGS(nr_required, nr_optional);
>
> flags_size or something like that. nr_flags reads like number of
> _actual_ flags.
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
> [...]
>
> -- 
> Regards,
> Pratyush Yadav

