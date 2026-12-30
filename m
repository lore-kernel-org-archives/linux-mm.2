Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 565E9606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 11:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsuiLPDq
Received: by kanga.kvack.org (Postfix)
	id F06486B05B2; Wed, 30 Dec 2026 06:23:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDD656B05B3; Wed, 30 Dec 2026 06:23:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA5B36B05B4; Wed, 30 Dec 2026 06:23:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A50336B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:23:13 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 040761C3C96
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:23:12 +0000 (UTC)
X-FDA: 85600413066.10.7A01280
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	by imf29.hostedemail.com (Postfix) with ESMTP id EE863120012
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:23:10 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hsuiLPDq;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf29.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798629791;
	b=KlyNYnnQce71XWQ0jvIl5i3RmuqqmB77fpCFz2ZGODGQIjKBAPa7V5YLjJRNeBdrnAZNud
	ETD2e5VBuaFC5I+KBOq0/r7LaXahdMs0REQ1elHFK2ZhBsZAC/mv6aK5TXS4RElrzUckwI
	yvuvFP0QobHu4mOlvK7tfipHVMHWTQE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798629791;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nBnePsvoWzSxOstbOmGY/Hhup8iEF7H2zVjPugiXvNs=;
	b=SzEMX6I3SLMpFXK8UJKF7yfCdn254+e+bAq2lETKlD1N/M9a8vAQEqTF7i4LEFZ6zYArfX
	Y9+ZysaSARVFsF38wuipAFvGiYZ9CnIkSp5P25C3JR3s4/WWHmkqn52SwSF8UoDN1G063R
	oFvwdAD8q3ZrmHS//yfuHiA1HD1Tifk=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hsuiLPDq;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf29.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86649c37069so4861545a34.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:23:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798629790; cv=none;
        d=google.com; s=arc-20260327;
        b=pKFgSqEmJLE0Q+QHGA7mVJCfY4h1ktWxZQChH/Vx1QzrBpS+aDfaGh+/ojH2SxP3Xx
         rS+dWudVvEBibl4nC2O1B9RGsV+42lx+JfjKdyDwZBjmfSGjXUon96HNaOSUGJuvw3xq
         sGYm7lG6US6XAHg6R7Fa8qS2tMUZNwECiH49fFVuoCIS3zJh2sOtcrx4hyq6OkkDLVbm
         eDGiGNCHMaUuUgaLcjoSwit2Zf/OT/FPCOVjG0FVQUXwmNdvrudLBffyC5RxOiL3lBTL
         5tCLZ+Ymzao2tbz0AjOGKF9hZBuPriaVrHrWnySZmTqR0IMfGRjPhp24qIOnBaPeVEHQ
         Qjnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=nBnePsvoWzSxOstbOmGY/Hhup8iEF7H2zVjPugiXvNs=;
        fh=AVGUNO/DOgbh8buog5XGOlTeTgJQ6lVhfef+NvwzvFE=;
        b=EXJ97fdfGIHC9XVvI9nA0ooIIPUXd2Z7WBaT6xxNwFiZOJp9OZLpLTLh3tlG5bzjyJ
         ZEgObiQF7Oua8aPIaDnWiRqFVlCbz3KXvkztZV3hpk+mkiqs26ANP1Nj9jgHRXbN4Ap+
         UIV5/Fz6C00lmwEu2MOhQSo/5gbURL260rjSOWEswpbgD5Bo3LYxnXGPXGA6nQQ5tMK3
         CwwFP11nyYNODpPB0Oi2lLXiiAwXUICSXwQviCHmQ1Qsg+ZginoHg0BdvTj5kJQonz1i
         YuBOY3a9YQqdRZdRWdozMQ+U0Wn9udyKdx4Bepeua1920+atb1y2U1qyLzcA6Cdy9PiT
         Dysg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629790; x=1799234590; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBnePsvoWzSxOstbOmGY/Hhup8iEF7H2zVjPugiXvNs=;
        b=hsuiLPDqOA723HvxCcRGp18TavmATitlUW20EYzA4D532f6aSpGwE38KyO3Hqk1r3m
         KeaD1nJwAafMsthJeYdKSRlpKP/CPlJiImnwOYXJb8PN8Y151RSFLMdncQl2LjTZpm0z
         Ac8kYqwe0G3sTURCHwPm80xtLuKEYFaeEz43hlOcSzapP2SyOFIYKE/mCgLjdc/3bLyc
         0x16O0DVhKwv1AU33/wONmxDP8/TdkpzXeBqURhQehFybJVlGaz2gYYcFzg8U/xJu+H+
         aAzGyMwA+KrVBSQwsD7iW+ecWXmRQf1OA2t0JYN5Lty2JPa3mnj6f30CMY9YSb5Pk19P
         u+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629790; x=1799234590;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nBnePsvoWzSxOstbOmGY/Hhup8iEF7H2zVjPugiXvNs=;
        b=ZepMWOgTkrCbP7E7nfaziei0+tF30BQGrczylxHHi6z0+NSsuCucLItlj5aLwBTC9w
         8ras6Auz7r3LSDkxW7XIO2VjXEC3SPf7DKZtJ7UJpeFwSA3al8hpcD/qD5HGqTXCfhum
         WpA5G4d+hIwOQB/vI9JlmkXEjYW6gJogKLxpZBpvJIdJdBoAFZzyDGq2jPMzqQ2iL5Uu
         alfUKWG7HNFienk5GS8Eoik0reTSCoRlqnHf4dYBeyg+sT2LBQV9dCEUHbM1VHHDktP8
         XfV/thxf7DkMuwZ6N5bicU/n8oKDvEc3BV/hw5noV+AbONLrVCrLOkGEdqpJA3GymFqS
         gtpQ==
X-Forwarded-Encrypted: i=1; AL+hErEQdXXEDiBegmahui6hZlOgqF1zCJ/D3AdxuoZwGhjfRGlr78QagwW+DzOJ9noUEHXPttnwPoIwGA==@kvack.org
X-Gm-Message-State: AB4q+uEBVoCBsmgv+bfSWi8F70vS4EZnm1MR0Y/gzQZCDVlGWxMqJSFj
	O56QNgHd4BPIuIJaLoKka1Vs+4dvf7qubpc4cH6bq1n9xJsB3tJVPi8WOcvW48OQp95JymTFMqt
	Amo79SRH/Qpmhbn+4654ubxnV1cZS1Pk=
X-Gm-Gg: AZFdTZd4fhx6ClD3y1BY15tMwUemyWo3P6u1rBJw0uHtK/o+TNy9JxuzoQFH09RtrT1
	SGibC/zwD/ytK/THNQjp5ESm0yQmh7lUaVaZgVowzUQevZdJJeRd/ktIZQ1V1ZP3h1SWjt3tk1C
	4VW/PBLJYw/6CbVrEWMdSOLWsEPB5ERJNBi5ZxV3XUFxRy4HR17mucf8BCH+tki0gZ5+pndaSfX
	2oKJtoxBhO6uXugyRW9hX7MVXFRE6frgMmGaHbnwOIA37SKSkI5k7IXWPhdCpi4wWMGmO/27vLZ
	7HFpmdZO9St61/idsQUwe9lcWlTMaT9edH6fmq13qoKEMK4fYIjAWscsjRXWo7dt+FWsjMSIHig
	RpxnL65727LGCWxPg13AhssNkc2MvaefgTKJ3G8ShNsbHmJcWZPyfIjdRvQr+RaC8jfjFrrfcm1
	gguHz9sak5j5Vz4rYxvzEcEwj0bsqPdOGyvAI1lKxZzmR4RH/f7Pj7/P54AGbNMzj1pXLVY2mzd
	iuVI1kk8uXhx9gVsA==
X-Received: by 2002:a05:6830:6415:b0:868:8857:7652 with SMTP id
 46e09a7af769-86888577679mr73470a34.29.1798629789812; Wed, 30 Dec 2026
 03:23:09 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 11:23:09 +0000
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 11:23:08 +0000
From: =?UTF-8?Q?Matthias_G=C3=B6rgens?= <matthias.goergens@gmail.com>
In-Reply-To: <20261229234723.39064743b9881aa292e14176@linux-foundation.org>
References: <20261229234723.39064743b9881aa292e14176@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 11:23:09 +0000
X-Gm-Features: Aa3M54qmhMhzYK9bD7M26S0aJ03BpJ5G68TO_rZP4DFy0zigjippamreq26twTI
Message-ID: <CA+X7ob8+hhVaKpeLejmvas-4tJrMx5sYSKua7CSEBm5RbGCCdA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: akpm@linux-foundation.org
Cc: liuxiang.277@bytedance.com, ridong.chen@linux.dev, hannes@cmpxchg.org, 
	mhocko@kernel.org, baohua@kernel.org, baolin.wang@linux.alibaba.com, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, david@kernel.org, ljs@kernel.org, 
	kasong@tencent.com, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baoquan.he@linux.dev, lianux.mm@gmail.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000b44b8f0663d8217b"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EE863120012
X-Rspam-User:
X-Stat-Signature: 75n3hbdw7guoe8cj5fbrt6pyd5mj9jd7
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798629790-520699
X-HE-Meta: U2FsdGVkX18HJotEP3CMiIOhDSwbxWHsSL4HvRSMMcAKIPgiZQOqZu5573bo9mzVXMQZFzCJcnC89FJg0vJiq4VAcq4ly5mYm3t5mh7KL/S3pUDO51TINEeb8+wRLPZywGxYPA+K9bhktF4v6cvHu9UndPIOSB5wCgPCOfZ9NqH7Q5hOdqe0G6K4pMjoVAbus4aEEbGT4Ie3OZG7j92M6/po/WkTFjpwgYZ9oz/ibMlI9MDMZbDmsLB3T/75+N58rhnNujtgziW9jUWCPx5tQn86U+fZKZ167raMXTih6ixYpq4Kz11VZYGOBL2Xw1we3iomhFMd3g/MK0Cb0jUTakZMTSyJSKBqf2llncgL6qOwsYhnvQpYuZnazNdVuEod9fw9x94U/2IcIviw8z6bF2V3Au+kS3bTmR/N+z/4h5El1aowacVtW+5fFhSIwkIFNK3Q1Sw7KzQvvmkT3IhBf3E0IRWLA4A0COS1vPmeSULok4ll5HdT9j7mN6tlERrRZz7HJoce4ZUP9Qu7QrOkh+uya+pWR3rdDlrZ+UIVhpw4wnCqzaE5/7MOeEFTAVFNMgntSi5W1AX+rAJDC34XLuCW9w7tkPTPpNqiQ3m8c/dEoc1Ix4hjNpEjaKsnNQZqkw82Gd+zHtd9/1GPberUFI5CZTI9gQRS4jL2KqnX10eFjDlG23h9JGmOIrAAq6FmB8Ss4Xl/1sC0zUvt1qg7+X9qf8xJ5hU1rMz9KGBfoyA4a94+mzec1Jr0I8wBsW/mTMDTtt//Pl/Akn0w/2wsSaVE0AJttlcFW1uOWdJxsHxG4AZiHQekrZRZWgpRFpfRBH/+dsT8nNA3yWqToarN29r7dNIRKqhgFrNiq2O6gvDjshOg8xYFONezQYxKyFk4EUUWWEqlXb/IT7izhpeVdWu27eXET9aDZl4lh8hEV7OGRQhnRXE5xWzdpLefl9uwLsO0eNCzvRoEMf8Mb1B
 7es6Wvjt
 7S1Tfolb19AP7ajvVnxDMpLGZZPKhoW48fB7WJpKfWG9WfXyEbIiYdWd68apkjLCGJjoeTfx++/Kesq9B4C2/I9aUlOQCPFidjDEX/ojHPWrzDNz63NBdq5NgRfv1IZEefDRxBkO/6ad3idAPy5Eyx18BCgbJJxXr0DPA73ZBbZKGbvU1feOT7EllfM4JN2M/7jURo1BqGuxtxb6lNME49GdjnOsWyZUvh9rKXM2oBcYLp+49Y3uKOhVwK0yNmF+2onN4RgcUrEp2BVp/f/d7fbv/Do6jsY3AbCcAzurtomN4gum3BHpqX64aH+POVZ3deMAfEc6b96lF/ujDx7QCPDr19oXUVBL3VSAkDCbYxJEVcPUamL3HLLEPoJdkh4/1F3i5RX7WGMXeAEqLQ3w0LROu7tETY2QW551m6CuMHLD69zxxfY8/vCQUDSUb6F4lFnTvrulOhYcaWjstKO/lH2OMVngpd9JvuHpLopqU+DtBMicbF40SjeJ6saLpGfPh9ROvDxHHodnXOH4GKL7E3DFrnhhMu5MyFZAsx3OAurELBVL4nvrKpvjbI6TBpyvizo2pbgnP1Vf6xU37Iuia0GyDPn+1brqaXM2aaMD6xElH3A9Vc3vLA9p+7XcnGnm4JhBJDLKM5/KRkmU9Fq9nqYPEu8NzTXzF+qR1AA1U4YjUIJo0gUlI1LRgN4tErcJbe7ffz6g/QKcmGlKy7YwvBJkZsQR3Ok2+IMMx+8LAFDtkEN4iGs9nZ0tl2ECisuj3L9tvdbeHsZOGHCm0cybac0K/uFLrZCWIXEBz+PHoCbCKUwvSJS4rqD/lg8CO+Zg1lsglXFfpdAy4cJgKqOhnVTXogWnEY6RJFY9PargV+gBgt2WbghXMlfIAqjqyUXZXQP+WFrHirlYfr91LVdKwORhWkgbx+p86GDECs3C73PmgGteAv+RPlYFyYDU3ChbBr5xYxWCn4kyv07Vj6ucUHsQ+uCpS
 6SwxJWkT
 gRRVlXUYXQcPIrCgrdBpp8Dl9++HhqfaMhfE4vlqUKH9u65pWWrn5C4B6G1PRkses+8hQ3i+rh/4sKGk/jvxSMSPdXlQua4ypOSIgAm8eIdRQxK44Hfk5NJT+IgNeaJnC7SIY1qfIyDbBTx4EW3CtcmVQceEVpG2IuNF/u3Og/3pyDVn4B+NmwQIXGoGRarl4ZCjR/2NqXOz7XTRRewL5EWPKr2aFWzX3qJFzgHBJiofFwskzFyfQTFk296Wle7W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b44b8f0663d8217b
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

On Wed, 30 Dec 2026, Andrew Morton wrote:
> It's ambitious but I'm thinking that what we could do here is to not
> put readahead pages onto the LRU at all - don't add them until the
> read-IO completion interrupt.

I had a crack at this. Adding them late works, but putting them at the tail
makes things worse, so I don't think it's worth a patch for speed.

Disk reads compared to mainline with Xiang's patch, in emulated guests (QEMU
without KVM), with a small memcg, 8 shuffled blocks each (95% confidence
intervals):

late, head late, tail unless
someone waits
16 sequential readers 1.00 (1.00-1.01) 3.00 (2.93-3.08)
1 MB files, all of it 1.00 (0.98-1.02) 1.17 (1.14-1.21)
1 MB files, first 16 kB 1.00 (1.00-1.00) 0.67 (0.67-0.67)

That's the classic LRU, and MGLRU looks much the same.

Your rationale holds when the speculation is wrong, but I only see the gain
when the rest just about fits. With 4 MB more memory there's no difference.
With the 16 readers, nobody was waiting for 99% of the pages when their read
ended. At the tail they get reclaimed before the reader gets there, and that
happened at every memcg size I tried (48 to 160 MB).

I also tried the tail only for the part of a file's first readahead window
that
nobody asked for. That fixes the sequential readers and keeps the gain for
the
first 16 kB (0.66), but reading whole 64 kB files took 2 to 6% more disk
reads.

Others have run into the same problem. Lei Liu's RFC with a separate
readahead
LRU [1] about doubled the file refaults. Ehab Ababneh reported that moving
mmap
readahead to an older MGLRU generation (6cbdd9726fb5) cost a Cassandra
benchmark
about 20% of its throughput [2].

The filesystems turned out not to be a problem. They all end a read with
folio_end_read() or folio_unlock(), so I mark the folio when it's added,
and the
first unlock puts it on the LRU. It's about 110 lines, all in mm/.

What late adding does change is running out of memory. Reclaim can't see the
folios any more, so I had to make the allocator wait for reads before it
calls
the OOM killer. With 56 MB of a 64 MB memcg being read from a disk that
takes 2
seconds, OOM kills were:

classic LRU MGLRU
mainline with Xiang's patch 16 of 20 1 of 20
late, without waiting 20 of 20 20 of 20
late, with waiting 0 of 20 0 of 20

That MGLRU figure depends on timing. In an earlier run it was 5 of 6.

That's a contrived test, though. Have you seen this happen for real? If so,
I
can clean it up and test it on KVM. Otherwise I'd leave it at Xiang's patch.
That one is needed either way. Without it, late adding does fix my slow disk
reproducer (0 of 16 guests ran out of memory, instead of 16 of 16), but it
doesn't cover khugepaged, because that isn't a read.

The test patch, the loads and the raw results are in [3].

Matthias

[1]
https://www.google.com/url?q=https://lore.kernel.org/linux-mm/20250916072226.220426-1-liulei.rjpt@vivo.com/&source=gmail&ust=1798716188833000&sa=E
[2]
https://www.google.com/url?q=https://ratatoskr.run/linux-mm/2026/09/17493463/t&source=gmail&ust=1798716188833000&sa=E
[3]
https://www.google.com/url?q=https://github.com/matthiasgoergens/readahead-lru-experiments/tree/v1&source=gmail&ust=1798716188833000&sa=E

On Wed, Dec 30, 2026 03:47 PM, Andrew Morton <akpm@linux-foundation.org>
wrote:

> On Wed, 30 Dec 2026 15:22:51 +0800 "Xiang Liu" <liuxiang.277@bytedance.com>
> wrote:
>
> > > Tested-by: Matthias Goergens <matthias.goergens@gmail.com>
> > > Reviewed-by: Matthias Goergens <matthias.goergens@gmail.com>
> >
> > Sure, I will add Cc: stable@vger.kernel.org # 7.4, fold a brief summary
> > of your OOM and khugepaged results into the changelog, and include your
> > Reviewed-by and Tested-by tags in v2 once Andrew is happy with the
> > direction.
>
> Yes, please proceed that way.
>
> Funny, I wrote this stuff back in, umm, 2002.  Since then a few people
> made a few alterations, not all of them beneficial, but really nothing
> much has changed.  And I could swear on a stack of bibles that at one
> point I had fresh readahead pages starting at the tail of the inactive
> list.  Rationale:
>
> - if the speculation was wrong, the page gets reclaimed promptly
>
> - if the speculation was right, a read's mark_page_accessed moves the
>   page to the head.
>
> But it seems I never upstreamed this.  I forget why, Perhaps I had a
> local version and tossed it due to the reasons which people have
> described in this thread (thanks).
>
>
> It's ambitious but I'm thinking that what we could do here is to not
> put readahead pages onto the LRU at all - don't add them until the
> read-IO completion interrupt.  In there, prior to unlocking and after
> inspecting the page state (is someone sitting in lock_page?) place the
> page onto the appropriate end of the appropriate LRU.
>
> Unfortunately reads don't really have an analog of
> folio_end_writeback() (and some reads complete synchronously!) and
> doing this would involve poking around in the internals of many
> filesystems.
>
>

--000000000000b44b8f0663d8217b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Andrew,<br><br>On Wed, 30 Dec 2026, Andrew=
 Morton wrote:<br>&gt; It&#39;s ambitious but I&#39;m thinking that what we=
 could do here is to not<br>&gt; put readahead pages onto the LRU at all - =
don&#39;t add them until the<br>&gt; read-IO completion interrupt.<br><br>I=
 had a crack at this. Adding them late works, but putting them at the tail<=
br>makes things worse, so I don&#39;t think it&#39;s worth a patch for spee=
d.<br><br>Disk reads compared to mainline with Xiang&#39;s patch, in emulat=
ed guests (QEMU<br>without KVM), with a small memcg, 8 shuffled blocks each=
 (95% confidence<br>intervals):<br><br>                               late,=
 head         late, tail unless<br>                                        =
          someone waits<br>  16 sequential readers        1.00 (1.00-1.01) =
  3.00 (2.93-3.08)<br>  1 MB files, all of it        1.00 (0.98-1.02)   1.1=
7 (1.14-1.21)<br>  1 MB files, first 16 kB      1.00 (1.00-1.00)   0.67 (0.=
67-0.67)<br><br>That&#39;s the classic LRU, and MGLRU looks much the same.<=
br><br>Your rationale holds when the speculation is wrong, but I only see t=
he gain<br>when the rest just about fits. With 4 MB more memory there&#39;s=
 no difference.<br>With the 16 readers, nobody was waiting for 99% of the p=
ages when their read<br>ended. At the tail they get reclaimed before the re=
ader gets there, and that<br>happened at every memcg size I tried (48 to 16=
0 MB).<br><br>I also tried the tail only for the part of a file&#39;s first=
 readahead window that<br>nobody asked for. That fixes the sequential reade=
rs and keeps the gain for the<br>first 16 kB (0.66), but reading whole 64 k=
B files took 2 to 6% more disk reads.<br><br>Others have run into the same =
problem. Lei Liu&#39;s RFC with a separate readahead<br>LRU [1] about doubl=
ed the file refaults. Ehab Ababneh reported that moving mmap<br>readahead t=
o an older MGLRU generation (6cbdd9726fb5) cost a Cassandra benchmark<br>ab=
out 20% of its throughput [2].<br><br>The filesystems turned out not to be =
a problem. They all end a read with<br>folio_end_read() or folio_unlock(), =
so I mark the folio when it&#39;s added, and the<br>first unlock puts it on=
 the LRU. It&#39;s about 110 lines, all in mm/.<br><br>What late adding doe=
s change is running out of memory. Reclaim can&#39;t see the<br>folios any =
more, so I had to make the allocator wait for reads before it calls<br>the =
OOM killer. With 56 MB of a 64 MB memcg being read from a disk that takes 2=
<br>seconds, OOM kills were:<br><br>                                classic=
 LRU   MGLRU<br>  mainline with Xiang&#39;s patch   16 of 20       1 of 20<=
br>  late, without waiting         20 of 20      20 of 20<br>  late, with w=
aiting             0 of 20       0 of 20<br><br>That MGLRU figure depends o=
n timing. In an earlier run it was 5 of 6.<br><br>That&#39;s a contrived te=
st, though. Have you seen this happen for real? If so, I<br>can clean it up=
 and test it on KVM. Otherwise I&#39;d leave it at Xiang&#39;s patch.<br>Th=
at one is needed either way. Without it, late adding does fix my slow disk<=
br>reproducer (0 of 16 guests ran out of memory, instead of 16 of 16), but =
it<br>doesn&#39;t cover khugepaged, because that isn&#39;t a read.<br><br>T=
he test patch, the loads and the raw results are in [3].<br><br>Matthias<br=
><br>[1] <a href=3D"https://www.google.com/url?q=3Dhttps://lore.kernel.org/=
linux-mm/20250916072226.220426-1-liulei.rjpt@vivo.com/&amp;source=3Dgmail&a=
mp;ust=3D1798716188833000&amp;sa=3DE">https://www.google.com/url?q=3Dhttps:=
//lore.kernel.org/linux-mm/20250916072226.220426-1-liulei.rjpt@vivo.com/&am=
p;source=3Dgmail&amp;ust=3D1798716188833000&amp;sa=3DE</a><br>[2] <a href=
=3D"https://www.google.com/url?q=3Dhttps://ratatoskr.run/linux-mm/2026/09/1=
7493463/t&amp;source=3Dgmail&amp;ust=3D1798716188833000&amp;sa=3DE">https:/=
/www.google.com/url?q=3Dhttps://ratatoskr.run/linux-mm/2026/09/17493463/t&a=
mp;source=3Dgmail&amp;ust=3D1798716188833000&amp;sa=3DE</a><br>[3] <a href=
=3D"https://www.google.com/url?q=3Dhttps://github.com/matthiasgoergens/read=
ahead-lru-experiments/tree/v1&amp;source=3Dgmail&amp;ust=3D1798716188833000=
&amp;sa=3DE">https://www.google.com/url?q=3Dhttps://github.com/matthiasgoer=
gens/readahead-lru-experiments/tree/v1&amp;source=3Dgmail&amp;ust=3D1798716=
188833000&amp;sa=3DE</a></div></body></html><br><div class=3D"gmail_extra">=
<div>On Wed, Dec 30, 2026 03:47 PM, Andrew Morton &lt;<a href=3D"mailto:akp=
m@linux-foundation.org">akpm@linux-foundation.org</a>&gt; wrote:<br><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">On Wed, 30 Dec 2026 15:22:51 +0800 &quot;Xiang Liu&=
quot; &lt;<a href=3D"mailto:liuxiang.277@bytedance.com" target=3D"_blank">l=
iuxiang.277@bytedance.com</a>&gt; wrote:<br>
<br>
&gt; &gt; Tested-by: Matthias Goergens &lt;<a href=3D"mailto:matthias.goerg=
ens@gmail.com" target=3D"_blank">matthias.goergens@gmail.com</a>&gt;<br>
&gt; &gt; Reviewed-by: Matthias Goergens &lt;<a href=3D"mailto:matthias.goe=
rgens@gmail.com" target=3D"_blank">matthias.goergens@gmail.com</a>&gt;<br>
&gt; <br>
&gt; Sure, I will add Cc: <a href=3D"mailto:stable@vger.kernel.org" target=
=3D"_blank">stable@vger.kernel.org</a> # 7.4, fold a brief summary<br>
&gt; of your OOM and khugepaged results into the changelog, and include you=
r<br>
&gt; Reviewed-by and Tested-by tags in v2 once Andrew is happy with the<br>
&gt; direction.<br>
<br>
Yes, please proceed that way.<br>
<br>
Funny, I wrote this stuff back in, umm, 2002.=C2=A0 Since then a few people=
<br>
made a few alterations, not all of them beneficial, but really nothing<br>
much has changed.=C2=A0 And I could swear on a stack of bibles that at one<=
br>
point I had fresh readahead pages starting at the tail of the inactive<br>
list.=C2=A0 Rationale:<br>
<br>
- if the speculation was wrong, the page gets reclaimed promptly<br>
<br>
- if the speculation was right, a read&#39;s mark_page_accessed moves the<b=
r>
=C2=A0 page to the head.<br>
<br>
But it seems I never upstreamed this.=C2=A0 I forget why, Perhaps I had a<b=
r>
local version and tossed it due to the reasons which people have<br>
described in this thread (thanks).<br>
<br>
<br>
It&#39;s ambitious but I&#39;m thinking that what we could do here is to no=
t<br>
put readahead pages onto the LRU at all - don&#39;t add them until the<br>
read-IO completion interrupt.=C2=A0 In there, prior to unlocking and after<=
br>
inspecting the page state (is someone sitting in lock_page?) place the<br>
page onto the appropriate end of the appropriate LRU.<br>
<br>
Unfortunately reads don&#39;t really have an analog of<br>
folio_end_writeback() (and some reads complete synchronously!) and<br>
doing this would involve poking around in the internals of many<br>
filesystems.<br>
<br>
</blockquote></div></div>

--000000000000b44b8f0663d8217b--

