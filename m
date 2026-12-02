Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A858F606A693
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dc0SecX+
Received: by kanga.kvack.org (Postfix)
	id 7A63C6B061B; Wed,  2 Dec 2026 03:32:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77D326B061C; Wed,  2 Dec 2026 03:32:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 693E56B061D; Wed,  2 Dec 2026 03:32:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 443B06B061B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:32:56 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9FDFE14021A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:32:54 +0000 (UTC)
X-FDA: 85498377468.14.EDEA7B9
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	by imf07.hostedemail.com (Postfix) with ESMTP id E197C40005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:32:52 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dc0SecX+;
	spf=pass (imf07.hostedemail.com: domain of 3stcPawkKCAEubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3stcPawkKCAEubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796200373;
	b=Dlnc9HdbdG4szPdXi4vMCVSlIU6BI1QmfYTsnMaf6DfoXxwQaLH/+2OiY698sTLPY6XK4F
	bn4EKmb+cnQ2iMZDXZoTNJiJTniA4QLoH+lKAfLzyrm3vm5GxfPwgAsC2QRUy8JJTI81Ia
	wxcG4hQkCRPhBSVk9par1xT3Ihp3ahI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796200373;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
	b=z1/Y6CI3go1TWxQrImv45nNZZ1iZVAwdmxipM8KUZfsnvkP04DnnJHjJJRE1J/bVaqDGW/
	e60oNWb70w+nFUGEF+9MqUz6ge9s9hWjhpkar+Qsc5DYfEikj8LHGjssy7C3+j4QsxzzyP
	M2Gjg3LLS4L+XqVdq+yZSgO43ZJOy8E=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dc0SecX+;
	spf=pass (imf07.hostedemail.com: domain of 3stcPawkKCAEubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3stcPawkKCAEubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50715e8328so923684966b.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 00:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796200371; x=1796805171; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=dc0SecX+omJWaduOSF77kzpLH2tWcd64+GR8K/MX7Jh8fiR9AUyafQH0AEE+0Bgzyf
         Si62DFT0mHFhjlhwUUn9bTOiD4rm2SB6vceN+80o7Au1A25rx+z2TnoV8TOncQToX3uH
         Y/XO3RYRq3f6+xzzlgx5yjUTcX5XkEIKCRsP4sk+silTfhPz8eX61Jf1rd8/OCq+P6Gj
         JPegzWOYyPWekLb8UrbzFOWnsj2bzsm+Sr7tebpYQ1nvWLNMzMnY3ZcaRgs5stUe+/37
         sEhrPpDtDa+++gAfD4e64iStR+fEUDthlx1r8ht4FE5zLQUGl8AwjoDxF8seM+FsFvsw
         Ooug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200371; x=1796805171;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=GL8M++4l4nKCD85BEi+4rC/TfCi5UlvjQa9BOFu57plPiBsvyxnqaCcRfF1nv4L46g
         KQ9FLgyZHSbPVyGzMJ7MpiPhZN6nYmzeEz0iRKjEdP+j91/qSyxrvOdd1hQlm92Wt442
         6M6Mn0uUCp5C8bRYZzbugLB8cuwH4Y1DsXqJS27qafc6VyAquFQvLix2TzHK88+j/sUa
         xKsH643zqcajZkQTVFZS+qjFhavDvc4U0SvFf/5t4WC/lE061RDsO1EqZ2lq0gB2KBgN
         pxgg1byIDMjvkcWJIZ2HeYLyvVrCt7ChKYmdR1pozYLfZGYWAeTFkOuFRuExgKPuFTXK
         SNbw==
X-Forwarded-Encrypted: i=1; AL+hErH4obsxuHDzvWVRKeSQTL1AqSZ/Qhzfeqd1PZg83p2vptK9mj15eMCjwhqJvgqHHYRlgqkiguYABA==@kvack.org
X-Gm-Message-State: APuU4Z8zrgxEXpRLPoz8MhIHuIu2G4Gm2yJWK44wKq2IFOCS8JBsY5+A
	0e8BTU2BS76XZiy6mHYr7sUD+TH1cyUz67vcbcKOGrNbyJmE8sGNYlZIxNZ9GCd2EXs2mIFXjsS
	5sLJdCvpgpBlJZ+QxKA==
X-Received: from ejq13-n2.prod.google.com ([2002:a17:906:418d:20b0:c50:db6d:bc64])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:6ea8:b0:c51:3bde:bfd0 with SMTP id a640c23a62f3a-c513bdec070mr3323425266b.47.1796200370925;
 Wed, 02 Dec 2026 00:32:50 -0800 (PST)
Date: Wed, 02 Dec 2026 08:32:50 +0000
In-Reply-To: <2vxzcxrrwjsv.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-9-tarunsahu@google.com>
 <DMRP21FATCC0.ARAURXWV85JP@google.com> <9huzse13pxhq.fsf@tarunix.c.googlers.com>
 <2vxzcxrrwjsv.fsf@kernel.org>
Message-ID: <9huzse0g3wwd.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 08/19] kho: block: Add the feature header to blocks
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: David Matlack <dmatlack@google.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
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
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E197C40005
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 4wixtqh3qp98wsog589wyoxhz5ek13ue
X-HE-Tag: 1796200372-852351
X-HE-Meta: U2FsdGVkX18eORBgo12JsB8GEGuaD5G8BBhieCW2Qucnos+FGTo8BDCG741ZiUjuWciXhSOcT2PBfxVB9SPaoS+RHDNW8aopkfpHXlPdIet1BbfBLEXCHDM1OgvlSjgyf8gC0HuWi3oo+PxBuDlPmh6e9rqlJoVA7rYdYu+g23GbOn+k9w1QWpV5Cvr6OwuhoxgQa42oBWL0YTPVzvUOXf0Ffgr7Mza6teDIjjtjtS/6UdfES3L2Wu1sqhYFwFIeSgAQ1Ih2gl3EUX5RvFKPD6xZT6D7D07p+fxxkYTLjmPpmljfHEhCo4lcHULNvPmeZUa6Bx84Y89QJcwXG4i9sX/vE2Ji/mqYxgvow/WeWoGBf5VzGVJHDnuZXxoOdbOPmclD0zcL5+zsXRqBYpiCxlNEv5WTLiOg09P0OC+pecNpTFyQW9amdNKGLIWPMvldQJ69BUX8etoIbOZ7ItZ8q+1VC1A15YSbEeKk+tTc9mqqruSmJvh2dgOFD92wIYPKCiHh5CDI6tchBVX/PG+FYSXikYRDSW8IHtNZzc47naMRmNRlYcvpvfAuNsjV5sRcs3uNObK5rN9L6Gcskaq/Hb4zG1ZQr2KovIp5j0BwO7yD7/Fuyx8HQGTlb5u5g/W5hQbi9utVXR2yXBqcgVDTryneLR8mFWm6ZbKFB+VAzo+4MX8/C8ozrVZRUQSn/10ujElTkwoVOycEB7CvBsEz3KnHvKjTPdr7BQINuR/9gK6gBGbcNZMEwzjayemGV5AMhExGhMjfkA/iKgRo+oOUKBhNpI2mumydTRIkH5Mq54fAFyY4tEwJSm1zYSnHknBfDFjlGDb1GOUDE6tZbk31pE2E2RNPCP69QcTfCk37nh3iMOexuJ0ByuPckRJ/IhcRx7ItFlnWNg8b/zvlcAVq6f+B07+w2bQQAsETOaMpkc10R10hE4gq0xVZ5LK9mN+y1vfuQ0ZQIzS9Wr8lVn4
 y2YTlWjS
 PLn53O9++JSjnfQhjGY7oBoFWgN4Z9oxQGBPCjKFHJQdf16/hUSGhytDhJYB3kgtb8p9YADm7zusiyVHO8+pLW6hg3VKZ2EMYjcDLXBudmch3tJTZMfqSO730en/mEQKp5RCbONYliA7EDtNIA2MDYGGD2mmGf3xCD2A5B2JDkjDtcr5W2HVKLddiQSWkReILnyOKqh5jQSVYywCBoFoCfdmkKxoo8VGQvEdLYOYFPhTtsuPBlhNNXXJxgzPeWW1UAZqOSE+ECLxYn519huMzQVML6xNpoqvbFQHLV+go6b0OW12h79VFNeowXWc8qGV9XISBm0G+AVFZZvsv3iquuPaCbDE+S09wU+5/GCKH/M0GKz7te+u2wXrwyOIegsYCJKYy1idKBrOapbQ7ost3ojPy62ydRp8LpyumfEtdpyfh2XuuUrQCFQPP0SZ5VkLhi1UndoANDEI5Gt7SgmAwvDR+bVbIKiKsABKH4lsEp5iBJ/p+j+AbdZpvvCvOMDkZRCJg9IoNHbMPa1KrsGkWxUKu695Gv/duvA9p2hnRXL0emUqWY2L3uiOJ8daAGyzP1dREAwt8VMfanRJmahTaEJmAiqGQbqVaEHk6wvttwOwBWDXjSN/yvQ9RamYpIfsduNb71H3wrGaYSoCGeJu2vYA+Vhq8+i8pWbVkd9r0ThZFAwKWouePy6nnXGne1rdfWBGQiJB0s9LUo6Jzc8fwznJzU2BThXEByufSi4Y5rrS+GKvowZESrsuPfPgGcBriHYuW4tMRJ7naOjEb40GpRytE0Buf8qIF/rsnZZFQqv8ejgc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pratyush Yadav <pratyush@kernel.org> writes:

> On Sat, Nov 14 2026, tarunsahu@google.com wrote:
>
>> "David Matlack" <dmatlack@google.com> writes:
>>
>>> On Tue Nov 10, 2026 at 5:01 AM UTC, Tarun Sahu wrote:
>>>> Precede struct kho_block_header_ser with struct kho_ser_hdr using
>>>> DECLARE_KHO_SER. Each block in a block set starts with struct
>>>> kho_ser_hdr followed by struct kho_block_header_ser. Serialized entries
>>>> start immediately after the header payload at offset fhdr->size.
>>>
>>> This adds a feature header to every block in the set, but the layout it
>>> describes is a property of the whole set: all blocks are written by the
>>> same kernel with the same header.
>>>
>>> Blocks are only ever added and removed at the tail, so the head block
>>> is stable for the lifetime of the set. I'd put a single set-wide
>>> header in the first block only, e.g. a struct kho_block_set_ser with
>>> its own feature header, and keep the per-block header to next and
>>> count.
>>>
>>> entry_size (added in patch 2) is another set-wide property that belongs
>>> there. All blocks in a set have the same entry size, so recording it in
>>> every block is redundant, and restore has to check that the copies
>>> agree.
>>>
>>
>> Yes, adding a ser_hdr to each block_header is unnecessary and also cause
>> 8 bytes to get added to every block. This can be solved like you said by
>> adding it only to the first block. But this will make number of entries
>> in block[0] to be less than blocks 1..N. I am not sure if that is
>> acceptable but if it can be then we can avoid adding ser_hdr to each
>> block. Same for entry_size which can be moved to the first block only
>> like you suggested part of struct kho_block_set_ser.
>
> I think it is simpler to do as kho_vmalloc does and just have a separate
> out-of-band structure to hold all the metadata.


Right, I will implement this in v5. Thanks
>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav

