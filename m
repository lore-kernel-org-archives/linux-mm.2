Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 660CC606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKoH/pee
Received: by kanga.kvack.org (Postfix)
	id 758526B05B5; Tue,  1 Dec 2026 09:35:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72FF16B05B7; Tue,  1 Dec 2026 09:35:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66CB36B05BF; Tue,  1 Dec 2026 09:35:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3BBC06B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:35:28 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B39B7160ED4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:26 +0000 (UTC)
X-FDA: 85495662252.02.4B7F2DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0E40240015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:24 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HKoH/pee";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135725;
	b=vC+K4iBs158E+Ts/2iu/5+O5lWwkZlvoCnpt71HrPXwIDiaj2NebPUg1iasSRwJKkY8wb8
	Q/qoY1jM0DgV0D4uxpBO/F1h/Euv+xEUy4PdjWqmLqfR07T50vqRZdM0ny2GVV2VT9K920
	KBZczBSPSGopm+hMM030OGlSyyCLbZE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135725;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zaCVC12xhDwUX3BTHHy6ZX3XsmSshMITArvO73aekus=;
	b=7cL6QfIbYCDlZ4QwfZ+rHoHmhL8XeiA8jON1LNXCgCFYb2yvaCfjyE7t4Ja9eMn8oE5y/v
	yGIn9Etc+Lx0eNvlD/9AnxdD7PvEpbDtX/M/Q1b+le3e3XzTBFHM4pNet68uC227f/nq98
	uHTgB0oiSEdyKaiJWQGxKx5ItL02v9I=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HKoH/pee";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0534D601C3;
	Tue,  1 Dec 2026 14:35:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 485301F00897;
	Tue,  1 Dec 2026 14:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135723;
	bh=zaCVC12xhDwUX3BTHHy6ZX3XsmSshMITArvO73aekus=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HKoH/peeTSCG8LjcTs1ywBIOsAP6iNihijSz6/UrC7i4Epafnv/SAbm3COPAvjxO0
	 7ZR8755PILm7IBXOVp4z81Iz8S0T43KnXWGOfhYim3PrtSFWhT7aK4nW8tNDhMT1q1
	 uJF4sZEokcThzeT1ynC3s8ocyiGhsDf9RzFf+zgtIdyoOBm9PyNVOXnsITBHZHzHWp
	 FkkVjITGPdfsmApQfq/YRvZ7b7Yi5g8GdQvyZa/2dypqd07JzFdUIRFocbKzZX1nl6
	 12fa3Uajf/1Rj/iwMfUP/VDwsi1kFi9Y3tPRfSosCE1VHAB+YmD1+h4AiWNsBD0llV
	 FveT5mk4s0kog==
Date: Tue, 1 Dec 2026 14:35:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 1/2] KVM: PPC: BOOK4S HV: Fix memslot rollback in
 H_SVM_INIT_START
Message-ID: <aw7bEDUZw7gdRUbc@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
X-Stat-Signature: 1so6cz77obxtijxrfj94ztdgzuxrr7sz
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 0E40240015
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796135724-481795
X-HE-Meta: U2FsdGVkX19SyYkqnip/rdoMDq2kNuycvwdKzYHE3kORZCUreUa4k9vDfmVobJ1q2pCmPBsNRPagVh4fTQamAy4eZD5Yo/e+8ktyx1iT3f9dEBnwGrHh9U2dQ3VFcxNZEyUm1HTYXxYQWYK72r6m6YHKK4R0vtdkWc43KSq2YAW6KkeY0sklDVdhgE1ifLm1Xse8c4gTU7ciPm6nVt5jaICESQ0QdJETmh+HPF8mOKE/XicsGEbwTz+c1hSA4XNz9WDmE992vTbmAyIGUiyWhrUJFKuJf7HFPog/IpO033PjB8Pze1vB6KmV0RnEF4VNCrRBSo6oXTAM8bwryEnB9TWW29xEEefkw5mCRgiwZvLbeg+h8SAhAQontOyrPL3+HsBP4qlYPWyyCP2X0LdIlNS2wTF5t99UkC4+chRm9rAlJM2LpmMZW2whpFHuTa7M5trl9z8zdgcc/KObCXt8AybKgini9g4QBwpK/K/ygtVOO0rVhVX0OGRCHHkbxk4ZCaaacPS1xdcR0HKcCvJl92FK/rI7jFNp0bwkiAXwzqk/+IpEvDdvZiKYWPxjLhz8ZaGO/PK+3HOdfSG4kc6wxLeCEPhfcrf+hDfCzbbVEOmQXu25L04EPXr2Wmc2ECMHmpk1mbFYoKJOnmukM87X0WnEmzgGrvAuzSBDd/uIlksUx2zqDrJpcGCbQROcFsxMShCEUCaEs6ldLnknTxQzDpQLb5Hob6StLfj+9gVfQHKrIyPM6qVAnqFxPtgo4W2JfGSTG10yiFPNKF+nrYjjz0ZOm08vzCrI1H9iWfj5DoKsCd6rjg0x72ZorYDLFHrDNLMGUupwR/GYglSbPD+I3jO2FbFBXHMw4Ffq+A7eLqQA6OWW9b5zlyrPX2/sKbjY0ExcWYFrEXzRWXDcs1OQibopmCpWEHz4706yUaHtJhk1iJAGAUkkzzrArF8a95ExLOic+b2aAKgMGFXccqV
 zQ/Z0Wt5
 XCtzT63Yi/ZsIOj19yzWlng4ayvo2wY1hNmklp91iPSvY5h9UA2Gw+qBGu26+af2mNq8cFTndev5bNFt+EVvujM1n60kAu4UGkIqhFwvNLLP5UXcdDeMDaZPnmwuFv2WF/Yye/5u8Vcz1BzSxbhWb/k090dx4l+2XMOGUgVvTJ1KZo8LR+I+baAfSAD5pzc67A+XFomU8xDAKLhhu9//ifwIenacm8rn3eDD40lDaIvNFqEzr1hQQLtagA+k8G8FhBt6VIjW+udlYzcwZWNy2xdGu+O9rC0v65sKF3kzHPxDIomavcnwnNh/F5XZd5EiTaDQHZRIw+qq19QzShArS0fyCJ/QPdnUqDqDnwE/q87le0Iyj8SClIR7ifvFmmj/GLvhO9p+nYFezOiiTJeBWKnTCd9b3O47o9Z/HREYK4I+XOfK+IR5u1Sc/sh08KUraKB7MgpCJgNpbILBHPjE/8PTM5wOP5RbSh/ACtzZYVHq8ifV8XzmqxmZU4k+yK7D8TNS2oFdemzrCQ/Avh5wG/TL+d3m2qvv16EBzb2+5YfY8AjsPJuy9YtCTxdOBNTuanpdp/TpmywNarGgQT6WgLewVsl3lemXYCXstMiI6fueAGjcc0CcMfp5ZMxViIoFJkVRZGIHQddgUHhA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 08:21:13AM +0530, Ritesh Harjani (IBM) wrote:
> If registering a memslot with the ultravisor fails,
> kvmppc_h_svm_init_start() is supposed to undo the memslots it has
> already registered. The loop walks them with "m", however it wrongly
> passes "memslot" instead (which failed to get registered).
>
> Fix the loop by passing "m" instead, the memslot which was registered
> successfully, for rollback from the beginning.
>
> Fixes: 2027a24a75ce ("KVM: PPC: Book3S HV: Disable page merging in H_SVM_INIT_START")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

You need some PPC guys to take a look but FWIW looks OK to me so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  arch/powerpc/kvm/book3s_hv_uvmem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/powerpc/kvm/book3s_hv_uvmem.c b/arch/powerpc/kvm/book3s_hv_uvmem.c
> index 463aef870c4e..190f64d992d8 100644
> --- a/arch/powerpc/kvm/book3s_hv_uvmem.c
> +++ b/arch/powerpc/kvm/book3s_hv_uvmem.c
> @@ -497,7 +497,7 @@ unsigned long kvmppc_h_svm_init_start(struct kvm *kvm)
>  		kvm_for_each_memslot(m, bkt, slots) {
>  			if (m == memslot)
>  				break;
> -			__kvmppc_uvmem_memslot_delete(kvm, memslot);
> +			__kvmppc_uvmem_memslot_delete(kvm, m);
>  		}
>  	}
>
> --
> 2.39.5
>

--
Cheers, Lorenzo

