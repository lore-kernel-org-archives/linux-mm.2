Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADF15606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KgazlE9L
Received: by kanga.kvack.org (Postfix)
	id 320036B05B4; Wed,  2 Dec 2026 16:38:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F7606B05B5; Wed,  2 Dec 2026 16:38:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 234176B05B6; Wed,  2 Dec 2026 16:38:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BB6ED6B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:38:19 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 57857804BF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:38:19 +0000 (UTC)
X-FDA: 85500356718.23.34135D6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 714BDA000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:38:17 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=KgazlE9L;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247497;
	b=JiX7ne92IglVgfNQgSoXPpm5+UrqLd4otDKx8/t91zQ0alcvAjtA9LmAsocG4gIo6n0ari
	DDoiOnj2nfyunSt8Ow2Bg9kA6iutTCIcjROJ7Sz1EHVaEv/9JJYj5lluvnWwltAc0cluzE
	Iga5AWkPWq0gW13YY82h/X30UBUsQRc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dc7j5hvR/J/lYyh0+k/jPQI/TWXVDXN9cLuCDYv6G2I=;
	b=F2xhjC90Dp/7zIX6t6AIpvyvDS3dD2y0e+ik+i4UF7D29t85LRk0lhZX+tKSGEHaWZloXX
	AVx2/voalTqB+XZXAiU487QEbRiHjIloTWMJX/GQhKO/M9trIB+IrgOYuT0Rs2Cy5fGXs0
	sWzb/f6j7qKlR6tIGwoFpmrrw5GP+aw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=KgazlE9L;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FD3541461;
	Wed,  2 Dec 2026 21:38:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4121F000C1;
	Wed,  2 Dec 2026 21:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796247496;
	bh=Dc7j5hvR/J/lYyh0+k/jPQI/TWXVDXN9cLuCDYv6G2I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KgazlE9LhSQc9usiy7fVa2wtOUvyAm8LDQEBG5oHivAXOtpimGLkB4reWC/Hv93+r
	 vga+gCk2+ysR1CAU4WtKtpI0fb0xRfpIc0iVXQ81hybIz/260csyUHImaImLjoEZ1+
	 fULA/a5PaOvn6Bt5ICzeWjx414wWbTHQmIRAreJw=
Date: Wed, 2 Dec 2026 13:38:15 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Wen Jiang <jiangwenxiaomi@gmail.com>
Cc: Barry Song <baohua@kernel.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, catalin.marinas@arm.com, will@kernel.org,
 urezki@gmail.com, linux-mm@kvack.org, dev.jain@arm.com,
 ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org,
 leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 ajd@linux.ibm.com, jiangwen6@xiaomi.com,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches
 for vmap() if possible
Message-Id: <20261202133815.8e89255e321f272c2b2c4146@linux-foundation.org>
In-Reply-To: <CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
	<20261107134953.748622-10-jiangwenxiaomi@gmail.com>
	<949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
	<CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
	<cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
	<CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
	<CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: oqqgwj3rb4jbbw3djcfu66xkx13omfda
X-Rspamd-Queue-Id: 714BDA000A
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796247497-741263
X-HE-Meta: U2FsdGVkX1/tG4/7VsbCiTu8Dztnc2bujVJ0+zC3g59HTOJE4bV38A66fjz+iGLrfMKZ+OxlLYwZQUXVQF+vm9fUMaG6lSYo47A3NYHUEPEe7y65+4FiY/YKzARLoRggr+K4lOJySuvGixViGeVhBC4Q7vQf3z3YAeyRu/GXfvHIIyR0uVdJ//kkQIV/QV+K5gYsadhSs5pWDmLSLTRaWZBmPlLfj7AwuqWJBocND2+5VcoHZg9q7/upzXVHvqy0NYf8pDBWi7cWDecbe1/m4X2hi4Ds/GzntwpGK8XueanrSVC0zt3Lkcj3kuLmLss56HychAuE2dDZy88EidMFxQIsUj5Vn+s9xPwckaXlvm21lPIZrJypFNTvxwUu+4o0EXllZTkKRtrNALLkebkQbrohs/G31eIl2FLcx23fabOgphSeqVM8/LacIJya2CEuuw+W2B2C6yGAKthuOM+P/eZjWbsTrqjEMvdsrZArpaxcf1ip99P6VMiVQJwn0xpkGrGwfSTK7gwaMpV+vP4vVf7QD31fDEZrgodfV7YrLnViTHNH9GWUqGAIGYLGv5Zrb3B0rxE6yGTK27qKNNSTRxQlzDI9XOCD5zrDXMEdZOABOEcQhumApywcDfpzh+CVpjq4Mkw22R/DqFB+EKpocAyl3FRhzGJb3U0q/3VCdgkni9mIBMsEvKkecTf4hHe4uGep1VkWHUFKASkCWomlFQ2mpubFpnekIxjF82HYuEuM4XrjCJ9O2DvaFVxxz4+hpwlZxeFbwHVh3BuqsYshB5hWM4lQx3dCYCoj8JORmuXXLZm16+nuXb6SgJg2LnFmY64T8TZdOUInvSaK50DijM/ueBW22oHtAoOxI5pDvpiZg/wud1jZ31bvXlVo2R5n0TNxoe622aMxPqYhvnb6LUxICiyfVjZsOyt3GlN4A1EQdXxQzXSZ63CQ3nG+o/ahWZY5COu50CoJFjDRB3k
 ju7CxbTX
 lsXFOJ30IGrzijEhYj70wUtMG0+SS9OxxBZEIRM4eI5VNpDuO0HPhtH0/QtOqoLwESF6kbA+qcQZZBS/9+CzLbRLOkqYCbUAqrqvCS5DI1NpD5e32GKIZcelvnOD0gUOivufn9VCvtud4CiC2SpP2wluVQU0vGQ9kpNI0/bWW7gUftQHtuGLvTJUt9u04SQHg3KRyB6pFKHma5Y05r5ihpj1c/pGHZMpTH2krczvrZL5coKVs8SgOUezYzMtyY0+nByQrX2Xlp7LPij27JNUDV3C2J2om64ZMyX0DldPiWAnnRwA5Kfwpokj+CQt5kwETmE10nrsvDpOV0gCaida6YG3mw4dkEEDN40UkiTXdHZyA8+phGvjq2mE85SlQlfxzYQYQrOboYvK6oUMnDRMcudTL2bZfDl1S5rU6oEE8S35xlFigkOkpzCFHQkIQHWVZyVyhO+o3U+uVQz5K9e8sUjmVKfZ+fZFIiAtkN44EJiwNMdylOk6wPoRT35Zjn0ajRjkh/lfBB/wOZw0coRQ0qHF2r3gO8xsqegx2cfxI0Emva4FKIf3kTaeqUb1xM+xF646HEbBBE658yTE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 18:23:00 +0800 Wen Jiang <jiangwenxiaomi@gmail.com> wrote:

> On Wed, 2 Dec 2026 at 17:45, Barry Song <baohua@kernel.org> wrote:
> >
> > On Wed, Dec 2, 2026 at 5:36 PM David Hildenbrand (Arm) <david@kernel.org> wrote:
> > [...]
> >
> > > >
> > > > Hi David,
> > > >
> > > > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> > > > area until the mapping is complete, so show_busy_info() skips it the
> > > > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > > > the stores to area->pages and area->nr_pages before the flag is
> > > > cleared. So this race is covered as well.
> > >
> > > Is this patch already upstream or could we still add Fixes and decide on stable?
> >
> > It's still in mm-new/mm-unstable, so I think it's perfectly fine to
> > add a Fixes tag?

On Wed, 2 Dec 2026 10:13:34 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> Apparently this thing here fixes an issue:
> 
> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
> cause a NULL pointer dereference in show_numa_info():

/proc/vmallocinfo is mode 0400.

And I am told that the vmap(VM_MAP_PUT_PAGES) callsites are also
privileged:

- i915 GVT setup: Host administrator creates a virtual GPU; this
  calls shmem_pin_map().

- i915 selftests: Must be built and enabled through driver/module
  setup; normally administrator controlled.  These also call
  shmem_pin_map().

- I/O-iterator KUnit test: Runs at boot or module load when
  configured; administrator controlled.

> Yes, the tag would be
> 
> Fixes: b944afc9d64d ("mm: add a VM_MAP_PUT_PAGES flag for vmap")
> 
> David, do you think it should also have Cc: stable?

The patch needs some dental work to make it apply to mainline and given
the above I'd say we skip cc:stable?

