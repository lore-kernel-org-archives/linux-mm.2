Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FD4E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 14:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJkMxDSg
Received: by kanga.kvack.org (Postfix)
	id 255BA6B05B0; Wed, 30 Dec 2026 09:51:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E0F96B05B1; Wed, 30 Dec 2026 09:51:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CF226B05B2; Wed, 30 Dec 2026 09:51:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D89616B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:51:43 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C977E40BBB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:51:36 +0000 (UTC)
X-FDA: 85600938192.09.90A18A6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 121B720015
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:51:34 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZJkMxDSg;
	spf=pass (imf03.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798642295;
	b=MlqrNTTbQsBbbPFQMZeRb8DgoJZbnUFWh5Z8m46qIy5vpmy1f4EDcCGeQO8wh7jh05CCN/
	caroplDnSuIftQvu/1Gp7d1tLUQfyj41xnICX9tk5Wuf64IrBQW1V49qXivLyWCI82yvQV
	INtb4esb7XLGmIexr3tSlD9Z+Pia3X0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798642295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aKgmp/LsOsLgnXkDx9WoxNNd2zmwCrjpDXEzgQDRnQk=;
	b=SqXr34jcOwtWyz/P5GgtZU7rUL6K7d97isSKPamcKZxv5ZuTqJDf7q5wZuA2LV+Eyo7EWI
	SFlf4X7TKZvDlwLMhuBqDxGJLCnbrQW04FebLH5Bd5SJLH/NAx/MxrB1+MdegYTJtsAYz3
	5geTt38Vxu8+eGKolvY6NRYR1YDP2IA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZJkMxDSg;
	spf=pass (imf03.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D0B261143;
	Wed, 30 Dec 2026 14:51:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D1A1F000DB;
	Wed, 30 Dec 2026 14:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642293;
	bh=aKgmp/LsOsLgnXkDx9WoxNNd2zmwCrjpDXEzgQDRnQk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZJkMxDSgD6LR4XftNDaJ7wNK/Fwjhzf1zC9YZYGF9cJmTh2Y75fhqhIC1DPnqVjpE
	 tL3sXQ00xM6oqq7+BFSGvsvsCZphRTpD1ToQp7NQxWbgm+seTMBu6vP+ENqyIBdrk4
	 eznIiMTJ6Vuzth8oHL428curK4MQCvN5zPuqytfi5Yw7XQK28TmPxGZwwkXq6ZVs3g
	 L2a2LI2T6jwKVbt/duZ/LpLvs40HHRY5SVQfujzkMsX7p2YcfR+MXpfd2npGHHtZkk
	 KGU0+pHxs4UVWGVqkCO0jcHEx08SR1TMDgjFinA8zHNFezZGDWkt6Uyc1IE+llpz2w
	 IzPeIsKxB1Mfg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 1/7] kho: free restored vmalloc pages on failure
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <179861776034.2345675.9804063641727108753.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-2-tatashin@kernel.org>
 <179861776034.2345675.9804063641727108753.b4-review@b4>
Date: Wed, 30 Dec 2026 09:51:30 -0500
Message-Id: <179864229088.942462.2040799177993497621.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3543; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=wYfYhIY4soTJVQCNHrHkjSWMvo3sPkF/BztApjNKCQA=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNRpzs231Gj3ME8/h7KjPxW3DdmFBIGrU69QJp
 mpWyt5kv86JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUacwAKCRC7dyhM23N6
 3kaQD/wLOfX2kIKptPt5dpdOK1+LwBUGU4oN4IGjQ/aZjS0O7hd63bNyydu3bTc2n/LStyBsdvf
 C0LLfTIAFUSquAtzbrnQMxZF1IKva+5QIAvsMEbCD0k421qoQ2Pod2BIFJSExin4RtfQUXoYLzs
 Qt4eOW8V4zA6eU0vbw+9F0916cuiKqey3HSglvx0ot4Am1X6rGHiOa/GFp0J2mXUaDWnKTIPt7T
 5o7EzrmQiiKduLp3lIVnklLtpENegITJ0xwlU8ddOQjmrf8T70M4/Iv6gDwrmwZaCO/NgJ+2cXV
 NMtGmO/zbXuwy0iiPzLoxrwoF+QNR5r88S5/GvJhPfI1Wbu+bSWSEu3qdhG2q2D6vYX6nUeaYKU
 FIvLti6T2P13qgeAuQkXIjbCg5d+Dvyj6HBErHe+xHzG7J9z3FcayzxU8mS8j4NtUmaAM6V+zm9
 0qMtQ5YCMMkAJfktS0vq62WhKImVs6VQhPpOIoWATY0saLRwGxqk7qP/dhmA5WSfb1W8QgTcD90
 mR26V06MzlKt4+53M6eBAkAOW+KDBRfIcZ6J1aRytcYQryPEWYVRLnaYkM5ntZAch+CRodgx1BD
 MihMg+oZKgv3zk/uSvxdcKREwduMhorK0FN93+0z/usr8EeoxOCvdIBhA91M4xLCCBMvBy7txF5
 WOH0DnWgRm+Hpgw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Queue-Id: 121B720015
X-Rspamd-Server: rspam03
X-Stat-Signature: r7e856hmcjn5g376f9ehwtdi8ddds5hn
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798642294-659980
X-HE-Meta: U2FsdGVkX1+nA7TUBoWbRitb2uKTbEvzeVuzBpfMYLzTsoLv7KizwiDnMO2DM6hYHMSvcutToXlqL9GZi52Iok//vTOjqlQwMsu80gyPFmj/coWMKHYtyKqL6iw6ne5aJrUejAKL+H0xjMABHlul2UCx2YEP0ehbPe45D+OZv0ZfuSZQEdDGGnA6V0Ji0376xGy2AXp69+aYAXFGFcgQu5NrSaWSu8gT+Ly46HhllDjWC8/KodZzRoREL7HMd5h7KrutTEPiLuRUI/8fEiY3kAN0qVQcnWAJWWV0qDP7HurpFPVOqIieJSEtrrA1iAcQ+S3MpSCJ+T3K1ni3Imo5mkBIWL/OhsyTddzfumPwAyztAs1mxgwdDf1YXv9RrG1apWIV+MMS5tK5wAKRISi6HuobKkq6P4n4g8Ly7eCVVHSVwV/n7tMwagofiLP3Gmv4Q0TxTcixZYpv+F9KetJGxxbJzslaNKGpttt3BN5eT4Omx3O/jKPqqsjPxZ3N7QZARzr+YSZvTFqAVmw2K9SwYfUpD7YfDsDQApc8A7qkKodjysWia20uE6EFuieG0LdzrsNEv53eM0ufuGI0xprMuYfyzupr3ZNHyL5c8Z2qRleC+fLmQw3JqVJMnvCaxqg16U30WKqTL4BruXXFSPIL5yl8XL/K+Drypxs2eM5HRABEk0MjVIPEWGMe6MKxWDDO4TdkBh958M2wF9tFsFmAMyN8tpFsSHwqgNnaKMTJfRKz/F47+EvbT+W7RsCXK9BH4xvFmYFFO05IaEv1RAjjlqE+13qQP7kve41PG8vfryjzgLdJcqgCaTFtEYHtwszv/lD4C39JASK3GbY7FIs1AWYkNo08+fQAmGt3eBB8ocGoZVbSI8XGfqfmC2aEGjVeUy8fmFALHxirG4KxiB2L+xPoOVM89mzH1FRlKg6N57xaGoPm+xT72XmpnvcM7mx3oDDfWUgjdJYdVgu4etP
 iGihQmiX
 OYcCLbCLL4B+FCIAs8lT0VRDq6X50q7fIO/GUsvwuGEy07HrHlPsYyf9EDMMI/UchAzh/ENosY18iqs45BIk1PTdFVqnOdlAMbe7LH/wp8/r+d3pIHSKBmmqjTBVx4l8KX3ERRO+1ewXahYZeIHgENlzWvi02etwE/zZGl/SwIzGMY/9/uc4jtgySJCgQDSUrbeXq7l2zrQfnSQKxJ2kbuzCUI9+gl2d+TH9eU8BM4LKqDWWnr4oQhXtGb+3+tb24IXO5cea8y3jadDHRfwOQQlPNcwFyQbONqX+cDo5y8nl7jyDRr9QriaofAMkvMak0pAMPz7KW45EuDV6vbfaubMSSgFRkXvST4DnlE9oyK0yV9iI5JUvMpLU+nQ3tl0k2hrCTKNQ8wJJw1a+s22L4aleBImjiaDgsd9oovLEFpPXfIdd7LKdt+KZtdDlvMhy7aGbPBsoz3WXtl6z+fwToQh4X3fj/jXkS49JlG/i7F1EC+U4ljSzkIqJQ1A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > kho_restore_vmalloc() can permanently leak the physical pages backing
> > an entire vmalloc allocation even when the handover metadata is valid.
> 
> How metadata validity is relevant here? ;-)

I wanted to emphasize that this is not about malformed-metadata failure
paths.

I'll drop this clause in v2 and just say kho_restore_vmalloc() leaks
restored pages when a later step fails.

> 
> > It restores all the pages before reserving the virtual address range
> > with __get_vm_area_node() and populating the page tables with
> > vmap_pages_range(). Either step can fail under memory pressure.
> 
> If we have memory pressure at restore time we are fscked anyway, so I
> doubt the importance of backporting this.

Agreed, I'll drop the Fixes: tag in v2.

> 
> > Restoring a run clears its kho marker and sets each page's reference
> 
> A run where? ;-)

I'll reword this to say "Each kho_restore_pages() call clears..."

> 
> > count to one. The error path frees the array of page pointers but
> > never drops those references. The caller gets NULL and has no mapping
> > to pass to vfree(). Retrying the restore cannot recover the pages
> > because the kho marker is gone.
> > 
> > Call free_pages_bulk() before freeing the array. Release only the idx
> > pages recorded so far, since a later chunk can fail before the array
> > is full.
> > 
> > Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  kernel/liveupdate/kho_core.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> > index 055e0fa3e6048..f185cf24f7d98 100644
> > --- a/kernel/liveupdate/kho_core.c
> > +++ b/kernel/liveupdate/kho_core.c
> > @@ -15,6 +15,7 @@
> >  #include <linux/crash_dump.h>
> >  #include <linux/kmemleak.h>
> >  #include <linux/count_zeros.h>
> > +#include <linux/gfp.h>
> >  #include <linux/kasan.h>
> >  #include <linux/kexec.h>
> >  #include <linux/kexec_handover.h>
> > @@ -1575,6 +1576,7 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
> >  err_free_vm_area:
> >  	free_vm_area(area);
> >  err_free_pages_array:
> > +	free_pages_bulk(pages, idx);
> 
> Does it work if we jump to err_free_pages_array from the middle of the
> loop that restores pages?
> Even if it does, it feels fragile to me as we rely on free_pages_bulk()
> being able to actually free KHO pages.

Yes, it is safe. idx is initialized to 0 before the loop, incremented
only after kho_restore_pages() succeeds, and already relied on after the
loop (the idx != total_pages check). So whenever we jump to
err_free_pages_array, pages[0..idx - 1] contains only restored pages,
and free_pages_bulk() only touches those idx entries (and is a no-op
when idx is 0).

Once kho_restore_pages() returns, these are regular order-0 pages rather
than kho pages, and vfree() -> vm_area_free_pages() already frees them
with free_pages_bulk(). So I think the current approach is the cleanest,
since it reuses both the existing idx tracking and vfree()'s freeing
path in one line.

I considered alternatives and do not like them: the pages array is
uninitialized at allocation and I want to keep it that way, so we can't
rely on NULL checking during freeing, and adding extra variables to
track the error case would just make the code worse.

-- 
Pasha


