Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4D19606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 13:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jU6iOMBL
Received: by kanga.kvack.org (Postfix)
	id E1DF46B05B0; Wed,  9 Dec 2026 08:58:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCFE86B05B1; Wed,  9 Dec 2026 08:58:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C97536B05B2; Wed,  9 Dec 2026 08:58:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9E26D6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:58:53 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A9C79A7ECD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:58:51 +0000 (UTC)
X-FDA: 85524600462.18.608627C
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	by imf21.hostedemail.com (Postfix) with ESMTP id B60D91C0003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:58:49 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jU6iOMBL;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of glider@google.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=glider@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796824729;
	b=40gfNFhH/1SBVaC/65gY2MRITXntse0KRvKFZ+AwPhe5D2GNmoKMetJpvp8RhGOMb/Wlgi
	wKGNZk37pAd3c1K0SnDYPgknNkbd8LEGugQogAS7VHPGsiXtLZmpXULY/J6vfIPZO+Bo42
	j1/IuLf3pDnNqZYosPXz6ti91LSt0b8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796824729;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KqnnWuYYYSbKH0g3q9eun95aLv/PyMmWXLajJgE7Qyw=;
	b=ysvnYopxRHL/5wZ/5DVKatM633Pg2QjNAGP+lLPDveTEoxiFHQHfPR/e0gGcBFW5Th8Qwk
	u/Dmbpe6QhyPSKrTPqeV6pVUPhl6mqPkljJz83QvLUG4UZcIAoACL4YuIgnjkZOLq1E9EX
	0FM+7hExGrxMJiIBBYpunwaZg5EBaBA=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jU6iOMBL;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of glider@google.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=glider@google.com
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1aefd1bf74aso684862c88.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 05:58:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796824728; cv=none;
        d=google.com; s=arc-20260327;
        b=dZLGxda0iXT+BurDn7feLLxijl0kV/WDD6rDIYE29+nrZddWPrnBVaSc3eB/YRu9eM
         9r5ZiFv2jbzIqRwHEjA0qo9LS3IIMNPUPQCJzlVlqiw2KIGewU5RlwpLrJQvpe7DB1l1
         fYsjxXuQN5siZ4h8IQlAvYzxKXLe5iRoiWLFGI1EU1IE/8Me051rtlCcyiKRNgZPcIgG
         dJfuLMjd4j7gvtaAXzjEiXd0/NWOgIPooDRSJ7/ECs4apO9clIoJZxAWVZIdlCkWARL2
         PTIsnGO9Trf/wVrL5hu7qWbw3Ahku1LMR6uhzSpvWZHNoxZYMeDtZ5Bhp/i2CwAUvlPe
         K5mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KqnnWuYYYSbKH0g3q9eun95aLv/PyMmWXLajJgE7Qyw=;
        fh=NPlIpPpY/UBbOWxFoF0JgziHHjQVGxerZ6pYf7RoOqQ=;
        b=JemsMR67TKT5dVioMSXPz3SVlmGj/DO5upmlypS9MBJ1UlB3UrK7zZBXy1dXYzySGD
         GZVrISYcguVu3YeH4NsB7hdjSSCK44XI2uMsyXGYmhfen+pEq3gudPX/k6DK+ujWS0PO
         qY4norVwLjaHJ1ycDiw+LexFpVKFYZBgWtB8bWTLPiFUGP21Arq+CbTHYqZjtVau/W+q
         fYCtAh2miG1YgYnM+bnG2IrgedGaQK03zCmMz2VgliZ8zOBil/C3a6QAktMsW2x8bOfE
         Yq+CsxgSREnuMndEXf+e06wEcKQyaRo9UF4p3eHoyju5uI56IRRaY11DIwNgYVSLPEBt
         Yreg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796824728; x=1797429528; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqnnWuYYYSbKH0g3q9eun95aLv/PyMmWXLajJgE7Qyw=;
        b=jU6iOMBLkUf1mXokCtk2DKVgjhc/p+s6ESOQ+glObqBC9WOEPqEZfJILsBL6U2BGfW
         ipC0OhwU878OYGdE+5RpbluAOtq+ISUycW6ExTy/bS0xMAf5N+3fMLQ//ChaRjfJH6uL
         0lSBUgsa6UjQCFZYTRulMfcy0iUU0Q4R4S+q6i+IEGRTmYOn6CW9pXyqrYPJNtAZ9Iha
         5DfWAndcPWrpAJrIGl1hj+IoJAG65Gf3Unze8EEvpDCKT9YPQqJ/aYW99hn5k12CQULJ
         k9Yj3JPBYSAyQRrGLd7FiK1FThhnBrRY7xim0/6ZNOZRJrhlSMYlTsJ3lmEHetKLSlCu
         NytA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824728; x=1797429528;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqnnWuYYYSbKH0g3q9eun95aLv/PyMmWXLajJgE7Qyw=;
        b=edWifLGOTJkEfl8c6dFWH08TEro1Q2THJ70M738vgQbNNqr2PSzlNKTb/DTOsyOW7p
         GJsJ8WGgaUTmUH3LwJhZQ87MK/dlbGYJ5TLFHOICPJAJHp1oNXmV9z7u7d65d8PhNGEl
         qoCZvSuhDtuerYqt82t4aBCWfw00tYKDMRptZhUfqCtoQsEG5ZUN/Iz1TUAvvyuXhQ6f
         iXv44K/h0Bvbp7uTfFH55veXrgskRSBcSMna3WP6owvlvLxCXAf84qUoHy5795OOjGOY
         r3rgGVCS43s1Tk3a+VWjT9nvbQO1ml4eQVWTeF13vecTP1P2IqSm7LaYUcSDNzZx3kxd
         i9zg==
X-Forwarded-Encrypted: i=1; AL+hErHlPOsfMlLI+ysudyaLtiN9eiCXmaweOXvlu588a+ngQXrGG3vZELELolrypTSfoSDpTuLT1TkZhw==@kvack.org
X-Gm-Message-State: APuU4Z9qcX5XSkeBRGMAywC6/FO9yOO4znXLKRbcBFulO1zNV1VFrsLE
	m/nixCp5pe86r+LyZqmsA5fZcADMwhoRMuVSWPKlPFKgm84+UpuzX//DQzr27uv4Sa392Aus6G2
	a6krKg72YwzN757ITa6ZpTFKjepNaciJIyV7kISpr
X-Gm-Gg: AZFdTZfNlJmvNyIM+20DCEMm0kze6TX3Mywxu8AfxUEbMXblCRPqupIKnRWTMKUzS8a
	6iFBi4f1ZffepsMhlLjRG2t1UkOwd4otd/k/35mKJ9XlEQL0RZuLDDDICiGvdi26PEe9bJ5MGlA
	Puq6DPF5IBlUqSZfJioI8294DQo1xlwH9PmkB6qDRHvrmXGUqZ7yrU48Am9Q1W4AorgjGjFrnKE
	q4jYXxri5oBhEuxT0E8d9i9UJTFL4IStVez1VvhB1F+VeAibIZnIxhzAsATiRUSM60JZk/prk9Z
	Cs9ke9hPayAzSPALYkqu65XM5uJCNk3LUQSVofEsUWgs3cpJOEyWC/Rg2R4NcMRG3mPf03PpPcR
	DlfaMmARk6fXWGAtThm49xtJPW7MURpU9K9w5O6ULK0kLBxIAf3Wgaqat0Pt9MX7c96gr7a3yeF
	4lgJEe4G7E3k/9
X-Received: by 2002:a05:7023:e62:10b0:1ab:90a8:87a2 with SMTP id
 a92af1059eb24-1b5f3822d89mr4988238c88.11.1796824727533; Wed, 09 Dec 2026
 05:58:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-2-hao.ge@linux.dev>
In-Reply-To: <20261203092728.157806-2-hao.ge@linux.dev>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 14:58:10 +0100
X-Gm-Features: Aa3M54qos8fkUO7yD9uaqv-2zZrdljLlADAKs-E_70NwPJP818pphsq5fCYQzWY
Message-ID: <CAG_fn=VE4OEzL=qVa4xBzrDmOVxWcGSV8SUep0cobND1eBtmTA@mail.gmail.com>
Subject: Re: [PATCH v6 01/10] mm/vmalloc: allow the vmap unmap paths to run in
 atomic context
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: B60D91C0003
X-Stat-Signature: sxdwwgy8axyeqh5fy34b7nrqjn58xy6c
X-Rspam-User:
X-Spam-Status: No, score=-23.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796824729-846397
X-HE-Meta: U2FsdGVkX1+TlOsHFdT2FOfDBRj4r3fC9QDPntC1NxSGFqAXvuY3THDxF5N3Zv0KB4tlWpOahc/S1L+U72R8Z3t9DuOajvmK4d1yQMeBo6y1NzNJta0fATYjUmHxn1YCq3XSRLqp/i0FOA3fKIII34dJYVeWrP+fczdpaNuohzTZ38bo4XGZ+ZctVN3mZ1a2rpdqDlDa5UufpfrcOw6FSBPIhwM/durafDCKMJqa0AmAROT6UvgBSqZ2bCbE85m0nfzXK8pKiYaZeWJUXYVr/6tR6/9H4Alhxrp3tUKCcTUD83OyARuIVVJ7CuAHTN5GQqOINBfpkPvZBT+wuz8s7GGY4FNNGbXJ8f9qEVio4kqaIa/IlqHxDcxpbBS5uaGYPWpdkkwNoq/GLYmFLRWTeUGe9R5HtkGQWzRoPjaWH2eriVIKUt0ao0bI9q4bu5dPdPczUu3VBTT/FVgoJiY66I/6pFUsHsasprk3h4IFQFUWkCvC6gGySzANrJyd3Ms4PrDruRrznAoQzc92o31gCrTlZb6vNZ8KFOdsfMq6pXtfc8wwiHfoPCNAVZ/nT6n9EI0eBj1L6d7qj7zgtbNtGByWUE12riSCA1jM6l4BBVTGQb9L6lAgdDI+CB3nuu4jGKkyJVfB5rm2igGA1xlNOGhIRXaKH7eC1CVg/EzEPBPRAluLXuKJwJlR9FZa4Y/kiTIvKTZ9nguyxKgVWezMGDVoGTnCCUSrayzCh48/uDSVU3EDe5f40SMKFA4D53xzaiLNaMTXfx3kHNVzLvXd+GaqxVCvr5VtlXxGgCefwqxfloIQz55F7k9nS+qsfFYk+690M8I0k+9W4BRuYXq0osA54jcraOMITV0WMpdlhRblqN9lroqaQ1yU0nXnmze12Bk5N+cWqDRqiv4UCIcJrARF96IMFFmMDN96QnhtBx9PwhFZnxQmixkyoQVNRpxNktaWG4HMJ+tm4s0rWsS
 rJ3s2r+3
 gvqPoiWFvnrI6ZLk1VxUmGF1u/ZkgxZJkQywlCqrtLEX9/ZIOgiqwNsDYEmNRRW/pBISMz4/89tLE5qLWk33huDU8SfaHFEQThD9IRp/sZblUDKDURprh6OEuFnNyhAizo/W0uWxrlEDTVY4/DsCtUrmwHWweJ39inVGJNr6kgxcyXGz0w3gR3MEpS4EbOOLLNupxiFT/oZTcrE/s0mx/lUxiICTRFT506kPtWgN92esnwatFFC/IqjHXAblUE52bcUXymOwZ1seJEu3Vk3RLY2tyOOrijIvtnMZLZV0QylnJBhSHbu6Qn8koXsMFrTvIgFquFua8ry7PJE+DQSunC1xJk1oF/zla6Df6sh2Hj3y3ykF1Ezn58oGqcT1EBSMRH1/i50/2IXi8/6UZHaPMBJquAgegqb2bIoMSuStom/Y/SpQUfsguRjSeOVWAkLJq3RVHBpDikoeZRwzyIyG+fOSZEtZaclTLaO/ZmYfYmFXSLmnsHxbbdODszbZaxAKICfc3DsiVk5wzzoGXDgtEDwPIDccwQFR/cMOBA2/ydYqvNiOfk1YzhSQLK5kRjeULXnQu1vkv0ERXQ74=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:27=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> The vmap failure paths can be reached with GFP_ATOMIC or GFP_NOWAIT
> since commit b186a94227b7 ("kmsan: remove hard-coded GFP_KERNEL
> flags") and commit 8da89ba18ed4 ("mm/vmalloc: handle non-blocking
> GFP in __vmalloc_area_node()"). An undo of a partially installed
> mapping has to run in atomic context there, and the cond_resched()
> in vunmap_pmd_range() cannot schedule.
>
> Give __vunmap_range_noflush() and kmsan_vunmap_range_noflush() a
> can_resched argument and skip the cond_resched() when it is false.
> The existing callers are on sleepable paths and pass true, so nothing
> changes for them.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
> Signed-off-by: Hao Ge <hao.ge@linux.dev>

I agree with Sashiko, we need to CC/not CC stable consistently here
and in patch 02.

For the KMSAN parts (but see two nits below)

Acked-by: Alexander Potapenko <glider@google.com>

> @@ -152,11 +152,14 @@ int __must_check kmsan_vmap_pages_range_noflush(uns=
igned long start,
>   * kmsan_vunmap_kernel_range_noflush() - Notify KMSAN about a vunmap.

While you're at it, can you please correct the stale function names in
the kernel-doc?
(kmsan_vunmap_kernel_range_noflush -> kmsan_vunmap_range_noflush,
kmsan_map_kernel_range_noflush -> kmsan_vmap_pages_range_noflush)

>   * @start: start of vunmapped range.
>   * @end:   end of vunmapped range.
> + * @can_resched: whether the unmap walk may call cond_resched(); pass
> + * false from atomic context.

Optional: please indent "false" below "whether".

