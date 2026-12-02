Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33006606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTXFO6ke
Received: by kanga.kvack.org (Postfix)
	id 2C7546B05FB; Wed,  2 Dec 2026 05:00:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2782E6B060A; Wed,  2 Dec 2026 05:00:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 168056B0693; Wed,  2 Dec 2026 05:00:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2EE7F6B05FB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:00:50 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B19F04024A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:49 +0000 (UTC)
X-FDA: 85498599018.18.7720EE9
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf07.hostedemail.com (Postfix) with ESMTP id DDBB240019
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:47 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=qTXFO6ke;
	spf=pass (imf07.hostedemail.com: domain of 3TewPawkKCMQ3k14x2kr4qyyqvo.mywvsx47-wwu5kmu.y1q@flex--tarunsahu.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3TewPawkKCMQ3k14x2kr4qyyqvo.mywvsx47-wwu5kmu.y1q@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205648;
	b=Eea7wMJWozRt6CQwR6g2eAjo9d9wI4GAq9NpZNg4dan71jjJAHSKo7XMkyN7ABu36slmOT
	CazM7w5Vb/LzByOQPoL3JQs3nHwmped0SZFOWQ0/WDcjlLzW+go6MQ/6hgLSomDwGZ2s5j
	D3HvC5I0LWif6jJnG+efHR8llauHV7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
	b=uqTf8Ljx1qs9sr510xmgGplznmwycrI09aInRaEbZJ4PaZ8xyTkTKD3CfQtkHLTLR1kmtF
	3uksWuAmF4YjFY7MGgZAuETfH7qvkQmyMiJUpQ3N70MX7rs8GS43e/x0gAoe+cnk4psll9
	lEjynuGwNIxAdZWJVA8IFcjWKXoADY4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=qTXFO6ke;
	spf=pass (imf07.hostedemail.com: domain of 3TewPawkKCMQ3k14x2kr4qyyqvo.mywvsx47-wwu5kmu.y1q@flex--tarunsahu.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3TewPawkKCMQ3k14x2kr4qyyqvo.mywvsx47-wwu5kmu.y1q@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c505ee61160so1209209066b.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 02:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205646; x=1796810446; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
        b=qTXFO6kepIqS2sglHsdUYytXMt/QZ3kMBEWoMTc+aj8ykECgxMfw1qACtRB57ZoDa9
         WVbxPYcbg6GwmSNflA2lUkxzqr/PQz7+L32nGGDaghXcc0nYkX9mV70OQ8sY1AMcOEzc
         bjsFb+8FrC2K4f0COfgcN95aSFtB+/QkzvF5mS7BdenU6zzvFmQAvnljsbQaRLudOVcA
         11pDUA7Jsyp+cC3X3V27OFnRZWZNKkqWrsWV9dC52sYo/77MCPLBeeQh8OsUGiJakMUr
         1Nb+HNmI2UZSRMJysHFr2YX/2curct9sBRC7BZnJd3ju+QT3XPMMC0pfZ1fxeT//1DqD
         deEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205646; x=1796810446;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
        b=eAHRgyVW7U5WowC0lu4D/PYisv9WFffcy8joGl7W4F1Qu4n2lOFRzdkHyw6srRHl0x
         Kun/Vm1f4q+WpmF4g8iYNZpDlQ++c/KWBXGBvTXCRekzGcKU5hHfOEhDsJEx6k1nA9B0
         f+mVfejAtk+xNwx6mQhxpkKAdYR8fRY+AgRKYPpEUnaDKWBn2XYwFrJnlT6aDnXfHLWn
         Dn+2RvCW0j7usFA5VTjyuzx4JTxygDQW6bPFepnoP+dUk5p+nusfXZvT+VsRFz2wFGon
         0BNCbrgnB8Omj+3ljef6f4Q1BxUCPLnRBQAmX0wuk03UanmZ9jz/zZSizh34HqROJjZq
         +81w==
X-Forwarded-Encrypted: i=1; AL+hErF9VNrl9B1M9hC6uWx64BGlvDRpTQFcezctYXPpmdDzp963iW4Uw7Njl+c+Lik6dI5mb9gjgISNmQ==@kvack.org
X-Gm-Message-State: APuU4Z9hlEsnHczriYsVVUeKfpVsCwXJvGIaRt6MjKev405bJmmBRHjU
	P6u4D+D/X+OXcJZw2hqHEjWeazNp1o3RGfeI2nGTggQHD1vq91oFX8a3Z05eF20hCh7lg1Ku1Un
	n2h/0RWigr2SNfn0+Yg==
X-Received: from ejde23.prod.google.com ([2002:a17:906:817:b0:c3f:cc01:4b71])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2531560266b.31.1796205645960;
 Wed, 02 Dec 2026 02:00:45 -0800 (PST)
Date: Wed, 02 Dec 2026 10:00:45 +0000
In-Reply-To: <2vxz8q2fwhqj.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-19-tarunsahu@google.com>
 <2vxz8q2fwhqj.fsf@kernel.org>
Message-ID: <9huzpkvk3stu.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 18/19] mm: memfd_luo: Add feature header to struct memfd_luo_folio_ser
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
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: DDBB240019
X-Stat-Signature: yhs474yufgb3sf5o5askpcq7qe6zg7jx
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796205647-219135
X-HE-Meta: U2FsdGVkX18DbVkDpL5rBS44+o2yItPCWqd28+HFlNBrd93wKQh/o8g2ZAiwMIa9CW23e7CitL1RqrX/sYMof1afn+1Hfct2euIAqaORMYdh/MJzZXaAr5O2165MbzinWR9nffSpNr9HqqAvuRc4nlzkC2Sk1xwHr0+PKQJ5zmAPvQrwnJHGZKomIp4nLGBxKFxnnqY0+xMi7mypBHLD0C1kGo8GGPHZcv/VP1z7w3xD4xdbeh9aJtGyFAJIKmdlmoDo6t1Hf7lCXzhQ8RY0W0FTC2Iu6tScY89Obh0zxSTHz0LDNT9LNECK9iPKt7IbBtRA21W4ydodMDl7hL1Cd91y4ldHFLPyXpBwnS2xJfBZ90C923TFyIuEbC06Ri96/ltlkZ+maYxK8zBOKwoBS7ZALkfN2xSXNH1rDFKh2yhRrzIQWH1TxPd7jgP9j1yqzjomnQbbdWFe5hHbm+wv+IUWlCZEIjRaLLbwcF7Nbff7VgJxyQ9D/ORUQjwEWnfF2Rgcnovp6TErkHvQYhIsV6xnxgZ10O9FF990t2tOC2H5cEI81rlEGCwuHaRcg3E9vfwzHP/yskwSqocOVH265or9sMlPGUlaZR71/34q4LlGeSEKrLeFe1yM884Z43BAsFT+GwwBvZm9PnnPn1a2XDFImuOW8mMZ8OXc2VdKht8l9XvNRE9OZ86tS9icHae6kWdIjijYaf/+dzzTCbMTgcHyy9BvaF+rYMA7k7GnJ0B5k1Y4sR7u5OK7PM3Wx+zP7yMShMz5S0PyaCRJzhS5soKbFJgMcpuns1kQU7Vc//KKrWuMQfWIFtvWOzNodp9XhGxar4M4BjtClgSvyxp+mQUC7bt72w099pe3WScJX6Gr6Th6wh4Mqf/YE77KMzzdFDXDc1b7Pl8HrYPvTfvPFSWyJWJ1dx9jdhcxDXfYtsRF2P+nQOSVFq0Ps+WNvKNvaWeOIFj8F4DOW5/FvcB
 3AgegLcx
 v1XeVH82YbDbrlOq4sKi2CFLv5l+3eruzIhjsrsCnpru2vsQ+d3Av7k+taa6ExjsCn8UrJPKeLatxaXXe8X6crY6OCgqaGPPGWL0LxrqdhSlKtvfIYopqgtUccMlhZM/DA87f9Py0+47VT4Bck1kzEI6sDiGLfZ+6Ot+p7ZcEKWLXItNlmn+8FlxeQpyb0XxAoJvhM1VrUzVn8iSpp3xuYDXGHr9CAGXytj2MkKWxetKJMiKEGZkG4Pj58n5o9S2uUppmxMgckGSXFCw75vlxxOGChKNn1n5s0jV0Dt9T93CORkVRzki4FY38hTKxgYGKZxHAFtKW4s8zqH0QrQPSqG6Yxu7kRRbLjNhi9xFhSszu4lBXlts3uzsklHXJm708uzdUNU157/FWKW/RZz5Lv9GT6XFImUJ8jfWNMDlU9j3B1kvNh5T4bFvwue3QGJWdc75TzBS8nMfgGRLeA6nW8rIOE/BTCvvgAP1EoeY4MBDhKhh5r6obDYT3PN6bwVevDiuCsRdCiENmn8KSwJ6GLTeStIs25BuD4xehhcMoKn0d41nz9jG9Cmv87oFlvAC4OVEuBl2FmZ3zVY4lHU1Z4VWyhYH1ES4ecZ1HY5F8My05kzjMyIpYIT/7aMpFEcaj/Tnkrs5KcZzwg641U7O5t9YsTt4T4c967ZW5U8eZn80+nB++Z+AqGdfFZVjL1zhdcMn9Gk9iMYN/1jjtajenKHpS0nRTrHVRlTNHgToplUReRhexuu4/uDGdqSM8ioRP/+CrxSRKlLFs7RAEvScIKLuLkSTZkz/xN/eWeMaCTKpyfb8Yzd8aoEcFlFSZ42tNn6M73g6Bu+/K7UmUn1to75GuC/tWI5Z1Yn+j6xE6aK4G39YQNPcZGPv/MVKwXDnTTBk1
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
>> Precede each serialized folio entry in the preserved memfd folio array
>> with struct kho_ser_hdr via DECLARE_KHO_SER so future per-folio memfd
>> features can append fields to struct memfd_luo_folio_ser without breaking
>> compatibility between adjacent kernels.
>>
>> Allocate the preserved folio array using kho_ser_size(memfd_luo_folio_ser)
>> per entry and initialize each entry feature header in
>> memfd_luo_preserve_folios(). On the incoming path in
>> memfd_luo_discard_folios() and memfd_luo_retrieve_folios(), validate each
>> entry feature header with kho_ser_validate() and advance between entries
>> using fhdr->size so entries written with a different feature layout are
>> traversed accurately.
>
> No. The flags in each folio entry is a part of memfd's ABI. These flags
> don't have an ABI of their own. If the layout of memfd_luo_folio_ser
> changes, it goes in the memfd_luo_ser flags.
>
> Doubling the memory needed to preserve a memfd is not acceptable.

Based on recent discussion in hypervisor liveupdate meeting, we decided to omit
the kho_ser_hdr for collection entries and we will handle any changes to
their ABI by their parent structure. So for pci_dev_ser changes will be
handled by pci_ser feature header. and similarly memfd_luo_folio_ser
changes will be handled by memfd_luo_ser which is aligning with your
comment above.

I want to discuss on this approach, same I raised here [1]

collection entry that are allocated by kho_block can easily be
deserialized as kho block layer has entry_size that is also handed over
by previous kernel hence the current kernel can deserialize those
entries based on entry_size. There are no problem in this. (even
rollback is safe as well)

Collection entries that are allocated by kho_vmalloc, are part of an
array which resides inside a folio of order (= # of folios * sizeof(memfd_luo_folio_ser)).
During time of deserialization, kho_restore_vmalloc will just give the
array of pages (a folio) that should be deserialized in array of
collection entry which is memfd_luo_folio_ser, direct type cast with +1
in loop will not work as the size of memfd_luo_folio_ser might differ
across kernel. So, Like I suggested to have collection entry size in the
parent structure (folio_ser_entry_size) is acceptable design here?

struct memfd_luo_ser {

       ...
       <kho_vmalloc ptr>
       u64 folio_ser_entry_size;
}

~Tarun

[1]: https://lore.kernel.org/all/9huzmrrbpb7w.fsf@tarunix.c.googlers.com/

>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav

