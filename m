Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE57F606A338
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcztWJIj
Received: by kanga.kvack.org (Postfix)
	id EDB4E6B05B3; Tue,  8 Dec 2026 07:09:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8CDA6B05B4; Tue,  8 Dec 2026 07:09:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA3F96B05B5; Tue,  8 Dec 2026 07:09:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B48286B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:09:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4D8DBA89DC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:09:35 +0000 (UTC)
X-FDA: 85520696310.21.F542060
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id A6CF016000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:09:33 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YcztWJIj;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796731773;
	b=DQ/zD0+SGpvUJU4v7IArZK5qVRSWRnWmmz6KV4WSb8aitNo+4vydsAGlSe25Fv+cYSLfv0
	WfJYpBxYjtrnyGeDH4/PtxauaSNVKbphhKoOv5H6lRSc7W/ociDUHH0s2FZUeDcErH7ATZ
	241peCa95Bdqyry6+mR/GYHqtKpkIaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796731773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=csEnZGou48W2n1lQduooz8KUj68uG2wX4+piiREzhOY=;
	b=2kw5+eZqB6cVJsV27igzMvNTrSsueAp8pbRjYwG4V2RbtXmIGMXtJfdssWUR3Gy1w7z9Qv
	iz/WlOFbmOPB8sI3LjIt5qFBIVKhgjFPWlNcPz0W36l9sqJ738p9LDp6Lxnn7esbAcZyb2
	HSPTdnNeWlb5hLFLiQnp47XEu5jfbP0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YcztWJIj;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A4B76190D;
	Tue,  8 Dec 2026 12:09:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2481F00936;
	Tue,  8 Dec 2026 12:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731772;
	bh=csEnZGou48W2n1lQduooz8KUj68uG2wX4+piiREzhOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YcztWJIjHoa+NeSXap0nwX8Ol7bbuS07ghUcEehZC4/0T46mwtxDWhKiXOtx9l/cN
	 67WVB6fyrBecW2w7iUDHTlqJrtoXlH7FWL+H0/sKDi1t8JIgJaqU3zC9g9ZH6jKAQr
	 +T7isb2y1zFN6HWQ/3KRCJOROEIrzSxCC2rWJlWHPJMZe15aVUdnKVkPm+AvO0arqE
	 nOamRw410I/B9TeBcvnc9yyAZDOfc3qJUECNLdWHoxA8LCKM5vkt71xcLpKlGAy2YS
	 9ePug0+3grVYie8UlQkVh3pzDoPPu88oNTIl7zJkwZ0GTVsA2ppKBLEIbVk54fskjJ
	 tYDyopQNrCfzQ==
Date: Tue, 8 Dec 2026 12:09:27 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Ritesh Harjani <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure
 guests
Message-ID: <axfylkW0wUOBPu0C@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
 <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
 <aw7bdETexi6sYIdb@gremlin>
 <ld60uv4f.ritesh.list@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ld60uv4f.ritesh.list@gmail.com>
X-Stat-Signature: p84f6kn65uftp35p3tq7p9hdawi7bon5
X-Rspam-User:
X-Rspamd-Queue-Id: A6CF016000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796731773-358910
X-HE-Meta: U2FsdGVkX1/pZfKCBjih51wEF2G2mAJnTmtmHEHDFkl3KWByfWDC6diLeFLW6JcCvDfyg1Bdc5ZuWK7HNEwt/bLssk9/R19WnP0SHccvZR2I2YzVXOPkSB8feNeMxeFdNkHNAgAmreNK8tuKKN2ZfjgC19kdwojE3yxVdxW405W0X+90IRRfoK2FLe1oB56weFknDB9AD407F5X77Fa+TRMqYouGQgtnLhVI7/+eh1w4JfF2Mfo0K9iSu+HaQ5hW4uWwijFU8LgDt8/wCdt3lx/+i3k86aXFLd8+06G/YriFtP5FJzQm7rT3Jp95AtDfJNr4KFz5C6mr82OIU+QPcZzH9dCwBzZpBW18XMyD+ZKw2isLB97jayTte0YYMMlgdIxD8BkMGzQMWImrLoJ0Y8GFjutpvzjv1+88ex+w9RAWNNKTkqyHinW/BuiDD7xK0DzjOPp2qyNCRrt+utoI4OaRKHo2woqBjMHudmi9ULOPVvQmk6O7L3xhGfrU8fPFCAwAkE7hHYki1FHpKD/QsfDDCcq85TiPX+RrLtHxwsAGutMxajvl8T1GzdfHob5b1OVADCmvqzcqX3iREHqPQ1HPYu5FAikyayTrUsIsLEJTU1vQqZ88fJns+0TFdj9r/54BchOlrq14UvES2ZdaPLj2cfXbVYgG8pL9dNiaPbepYpYXQItqtwD/+sA8bUb8NXy4CNcot5f5V1xygD7jO2QXxx1VOE6d+BAzMW10y98Eb3isgS8+7oBYb5Gpg5TXmiJrr3BiCa7iZEO2w6jHOyB1+UR6+4sW4i2zOWdLD+akCtPvz1llB0VwVuUPIRFtY+8Uv7Ji3QCmLogk4sOHtuPyMIT1AcgJM1gYsMkY6ztE3cTrQC9hfsDa246CzD/WCFXtBEwSGZ6Sa/WmBs2ys509371wH63H24bKijPzypQ6XM4yMbt+n1YEsvQVq1o9lNe7hw6t/Wcbd7+5vFu
 F1dSGSwc
 JUm83ADaBjfLkdFKTKvExfv6+oil8QTKzFvfIecL0jb/fAPm9dBZtwSh9CYZnFpws21mW1jKyNAFdyfHpdUtFKQAUOJHb870f81Lt22poLIbIGFApTkPtsFaolxRMfFWO14/sY01K6YVTFbaNaHq1En0POYM0+7D5VWLTVwcvEnFrcuWRRhOLib2XIxXGAEPM7yLtFVpIsYQtkA7zuE5DbJt8d8t05mQI4jViDGWMVgOdJYpLZdhvC4gV4tFB4XoGp3/SIKYzJitQ+P3uTsq+Dg+SGXnVXc77Pw30z+jQGWG9qOCY4mnvbpjdqOM1RoRwlJ31z8/mVMgbKEyesoXA6CNYbg5FSLqxVu8KXcx4NP9Mu69Ie2SYdm02j10a2xVvuNbKxh+wKXMAfZPtPvycGfMXifv1DA51sLRhDqCetv0Dqr2+wA19gb9JGJ84vfKYpSE5CS4U7yuJ3OmJt0lZSK/APWDAoEBLC+Niu6SdafBdlTJSYR9vM9UPImoGZ31qzZJfg0WDYdxS8Ydndcq5v2V+MfN+TFigrJvnAcLI/j642JcLVHyHQ1BTw2u8z1+h9E+p/WeXPr/9FKtu4ecC4U5Y+7eq//N+xQc55hAazu4h0Q9q17YNOD1snWX0aG3adVZBm+lAPvmTcTI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 12:17:12PM +0530, Ritesh Harjani wrote:
>
> Hi Lorenzo,
>
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
>
> > On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
> >> Pages of a secure guest are moved to device private memory with
> >> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
> >> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
> >> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
> >> them. It does the reverse if the H_SVM_INIT_START fails or when the
> >> memslot is getting deleted.
> >>
> >> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
> >> IIUC, ksm_disable() was introduced for this purpose itself in commit
> >>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
> >>
> >> Also, it seems there are other existing issues in current code.
> >> For e.g. The current code can turn KSM on for the memory the VMM never
> >> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
> >> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
> >> it's memory.
> >>
> >> Note: This was spotted and reported in one of the series which was
> >> converting legacy vm_flags_t to vma_flags_t, showing concern around why
> >> powerpc has to call into an mm internal functions. Besides, this is the
> >> only remaining user of ksm_madvise(), outside of mm.
> >>
> >> Let's fix the existing issues and also address the reported concern.
> >>
> >> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> >> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
> >> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> >
> > Thanks, PPC guys should take a look
>
> I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
> But yes, will get an Ack from Maddy on this.

Apologies, not meaning to say you weren't a PPC guy yourself :) sorry rushing through these things.

I meant moreso the PPC maintainers in case there was any objection there.

>
> I was thinking that these two patches should go via PPC tree, however, I
> guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
> upstream yet, which can cause a merge conflict with this patch.

You mean the fix? The conversion itself as a whole is ongoing long-term work
which will take some time :))

Is this change predicated on the fix?

>
> I can wait till -rc1 release and then rebase this to be queued in
> for -rc2.
>
>
> > but I love us un-exporting ksm_madvise() lovely :) So:
> >
> > Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
> >
>
> Thanks for the review!
>
> Sorry about the delay in responding - was on travel last week due to
> other work priorities. Cleaning up the backlog of patch reviews this
> week.

No worries! We're all snowed under ATM I think.

>
> -ritesh
>
>
> >> ---
> >>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
> >>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
> >>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
> >>  mm/ksm.c                                    |  1 -
> >>  4 files changed, 40 insertions(+), 57 deletions(-)
> >>

--
Cheers, Lorenzo

