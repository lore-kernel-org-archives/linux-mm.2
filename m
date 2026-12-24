Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6B4E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 09:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIYrnkXW
Received: by kanga.kvack.org (Postfix)
	id C9B3B6B05B0; Thu, 24 Dec 2026 04:51:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C230D6B05B3; Thu, 24 Dec 2026 04:51:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEAB16B05B4; Thu, 24 Dec 2026 04:51:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 865E96B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 04:51:48 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 10D92A8A24
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:51:48 +0000 (UTC)
X-FDA: 85578409896.08.64117AC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5DCCD1C0002
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:51:46 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FIYrnkXW;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798105906;
	b=OMB7AON/fgkXQNct/mgWyTFObMutbQX36KseQUBMfJ0FeS9EUF8cMiA3S8DzBtFMNXILRp
	F0/EkiZfshIWuGQRNWCejz0mBC5/hHJx67OQzLiNG/9vL87RHySAzc8to7evLEV41nJKWT
	p6g3lx3n1mfQnZlnAy4UHzjW3I16atA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798105906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=18BSPo/jH7HIQoLYZuh69v6k9niabA9+r5/eYgQ7nyQ=;
	b=G4vvsc5z1SbhEwdweZ3iAMKZ8DHkdfPjF2zXoMvBlzoUAzsusUkw58QUyRC7D/ofIu2Dav
	7CaZFw0hRXWo8AX6LBOWrx0llucBy2I8C328HOsnL/VdVyDeNiKjLIOVqgGOlztDFP9l8p
	unXFhutbSr2ajFHZoWXx9BhmI0oiN2E=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FIYrnkXW;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D916A60D54;
	Thu, 24 Dec 2026 09:51:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACAAA1F000D9;
	Thu, 24 Dec 2026 09:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105905;
	bh=18BSPo/jH7HIQoLYZuh69v6k9niabA9+r5/eYgQ7nyQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FIYrnkXWw2vM7S+ULOz/uEj1VsIlTYmGZp3rE3DpNlXY4hEx8TLlgjJnHPIdMFvyj
	 JEFUfHC0seqAWTJrRyCrfD9Tm34Z7jcUnRgR11jxPCO9b4mO2dYDdQTKqJRuFq9Txk
	 lyQmGYTrqYyCyHlJwYMzIE5ergfOCsmlon5lt9nX2G0Mrnvs/J8qX8IPK412nVlMNX
	 YJWueLuSBuj9kkYpmOSiLt80HWtOAPFtEhRf9g2xEy3kQabjAcmbLxNgrPCy0TA/m/
	 GfcHyn+RKkQP85HqggbniwoD3oTwBo/oEqmBeQ6l553UiZb9vWs2OZyrNSs3Qv6BEC
	 e+cupANBKk+pQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>,
	Borislav Petkov <bp@alien8.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <db20ac7d-a1f1-4031-b5b2-ff592128d274@amd.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
 <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
 <yq5asdztiytb.fsf@kernel.org>
 <db20ac7d-a1f1-4031-b5b2-ff592128d274@amd.com>
Date: Thu, 24 Dec 2026 15:21:30 +0530
Message-ID: <yq5aecb73t25.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5DCCD1C0002
X-Stat-Signature: 4d79k41shwg78abgn61jupyszr1t18j4
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798105906-116155
X-HE-Meta: U2FsdGVkX1/9/zYZvwyogYMlAbbHm4veqVckNCvOHXHY/Yps7xROGVWlcDx4q+NF35rI3SyVgLstx//9F32Ta/LDH0jqCbxML/PaOG+tcC3YeFIvkms1I7bgs5V2z5hYWZuW4yTc/id6YyRpxMum21Ht/dyiNG8SsRdxD6rhLrzhK872ImRoW4tFIzKIfA8tKJG2bgc34a9/QYzj2LyHyDUSG6SEYiUnOPUlMBLYUCvkAHgx/yf2O7AWnUoL64egaiSzMBatO33uufSH1pcHu0RqpET9nS68W9KxAJ5EcQ8kpL9z4xixTiLH+Zyn7JQh30Ae3aI2LckDACkioU5TwGbNW4c5FssOF6RwjtSHlSe52kvEl1D+QYWeYJuwR4dhmp9Sx4bQdIbMerKGxzLom0nzYdHOK20QfNGTlZiONo52vzw/BC+PsTKqssZUn58gVFtYk+RJ4r4pW4VhyOw10+FdmWHSKRQf1tClQdl6i0wFUYXJObKSAutZR9SavMdw7qzMo3nmnE7NUXyoplnUnT4HSWfNGivFCER96D6EM3GetqElPGaGtXZi92c9+RLC6QUCwq/pwogeTUipbsO92V7S9GzACydXxVtnTuvN37+Ja3Z3hUCXIe3gS+kNqwitRc/7aVwOnRYg4Q+Q5E5UJDMpTUSlg7qWwt6q74Bos4WFhB23Oq9CiBeNEcLfb0LSn3030vHiGBFh4vc8gf4Z1wRXzVm41HZuTOna3IX+VRRC3FVKc1SxEG4dqgSV1u9DNtqq3H3sUseCcTPELK/c3sI6KyauXlBhmXUWeNZlKPtqco08eGD14JPYfjG3dN5ruprRSGSxzB8vf2xrO5YGW/C1LafQrbFQPsJmT1kw0tXO3H/CXbPpiV7OEXLeEMsB7L5Y+svplVSJ0i+inSPuVK+yRZUTTbzEMzZUpeuj20fPG5+2uNOAY9cjCbAh8M1EYFCrxXKXVtmcRx2/0+e
 3mpIXC55
 X6TnE2ABiRaCsQUG/jGFyQSBZBSXZPF2DDBB3v13fMyHfgjlGG54Iar4fqjqzy6yKP07Qvu6wes7qD+uIJiaega+lmqtwuD1WBQoinc0qC+g9L11qcrEhAYTmhfn9mpVVvKz8sEbaK7WseWld67oZa5WsahqdFgSH7MLA+cHILrZzb44Y3L7nthm129mVxCFq58sAM2kaqOwvrQSvRYc8gbPFW1ppdsNaVq9eBBROKLmp/xTTU5BWjI12alkmARJbu3p03fAOTGDikGsdPtpkuC3cHxhCX3qcaJbIma+uVCqjumdsEGBeT2sQiyMaRjdBgaXRcAJkdd9FD2d3r+mLa6Nn1+jNmH+D9Mk0kpq1OZ73uwV+RntLTi7bqF8y85dquxC4oiZgpHjSiZwICoY6Ne8YLv3QRRWXwbVdQzKdrv/6J3g1tiuzdnQqSvIxlwfF7xpYp1AMvZVSD1LDLNWQVzSca4GneUkefeDpGBupov5q6GNhcG9w4Qu7XRLSp02R7V4jivrh+D3OdxP4lHO1VJNxZLCkNh4Bfg4HUAMfI8Myqvd1qMhmPbQL83zv/ocoPCu1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 19/12/26 17:12, Aneesh Kumar K.V wrote:
>> Borislav Petkov <bp@alien8.de> writes:
>>=20
>>> On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
>>>> By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assi=
sts with the
>>>> private-to-shared conversion.
>>>
>>> No entity like that on SEV. Only for some special handling.
>>>
>>>> The connection to zeroing is that the contents seen through the shared
>>>> mapping need not match what the guest wrote through the private mappin=
g.
>>>
>>> I get the feeling you're making assumptions without looking at everyone=
 else
>>> and imposing some of your rules on them. Stop it already.
>>>
>>=20
>> It is not clear to me whether you are questioning the description of a
>> =E2=80=9Cfirmware entity=E2=80=9D, or saying that a zero-filled private =
page remains
>> zero-filled after conversion to shared on SEV.
>>=20
>> If your feedback is about the comment being too abstract, I agree it can
>> be more precise. I didn't want to capture all the architecture-specific
>> conversion details in that code comment. As Dave suggested, I can
>> capture my understanding of those details in the cover letter.
>>=20
>> For SME, IIUC, setting the C-bit selects encrypted access, and clearing
>> it selects unencrypted access. Reads through the encrypted mapping
>> decrypt the stored data. Reads through the unencrypted mapping bypass
>> that decryption.
>>=20
>> set_memory_decrypted() clears the C-bit through
>> __set_memory_enc_pgtable():
>>=20
>> cpa.mask_set =3D enc ? pgprot_encrypted(empty) : pgprot_decrypted(empty);
>> cpa.mask_clr =3D enc ? pgprot_decrypted(empty) : pgprot_encrypted(empty);
>>=20
>> I agree changing that attribute does not itself decrypt the existing
>> contents in place. So if we write zeros through the encrypted mapping, I
>> don't see how we can expect to read zeros through the unencrypted
>> mapping afterwards. A caller requiring zero-filled memory needs to
>> initialize the resulting mapping.
>>=20
>> For SEV, my understanding is that the guest C-bit similarly selects
>> private or shared access(similarly vTOM also select shared or private).
>> set_memory_decrypted() here first calls amd_enc_status_change_prepare().
>> That calls snp_set_memory_shared(), which issues the GHCB Page State
>> Change request. After that completes, __change_page_attr_set_clr()
>> clears the C-bit in the guest mapping.
>>=20
>> I don't see anything in that sequence that guarantees zeros written
>> through the private mapping remain zeros through the shared mapping.
>> That is the reason for clearing the memory after conversion when the
>> allocator is asked to return zero-filled memory.
>>=20
>> I am sure you already know all the above details. Hence it is not clear
>> to me how to interpret your feedback. Are you objecting to the wording
>> of the comment, or saying that SEV guarantees that zeros written before
>> conversion remain zeros afterwards?
>
> Nah, SEV guarantees that the content before and after flipping the
> Cbit (or switching ASID) will differ (because of a different
> encryption key or no key at all).
>
> It is as simple as: if there is no GFP_ZERO anywhere in the memory
> allocation path, then, on AMD, there should be no memset(0).
>
> But your set_memory_decrypted() enforces memset(0) on AMD, always.
>
> I noticed that so far when the guest needs shared memory - it most
> likely wants it zeroed (hence GFP_ZERO) but not always.
>
> For example, when the guest allocates shared memory for SPDM/TDISP
> evidence which comes from the host - the guest does not need to zero
> that shared memory as the guest should be ready for any garbage the
> (malicious) host puts in there.
>
> Makes sense? Thanks,
>

I guess this agrees with what I described in:

https://patch.msgid.link/yq5a4iccjt8z.fsf@kernel.org

-aneesh

