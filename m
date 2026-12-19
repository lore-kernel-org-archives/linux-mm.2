Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E36B606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 06:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bx/vgjjB
Received: by kanga.kvack.org (Postfix)
	id 3697A6B05BE; Sat, 19 Dec 2026 01:12:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31B346B05C0; Sat, 19 Dec 2026 01:12:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 209966B05C3; Sat, 19 Dec 2026 01:12:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C7B466B05BE
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 01:12:35 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CF986A0B90
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 06:12:34 +0000 (UTC)
X-FDA: 85559713428.12.081C0A7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 3F0BAA000C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 06:12:33 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bx/vgjjB";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797660753;
	b=jVu9NZsAt5MaF8LjrJl8K3MJGcXV9BIp30Kpl5/JcaQaYnPjmMCk1w4325+5chbbN6PzIE
	Rm7U47zcgLbI9t8jAN+6B6hTq/sqfQq/DQWmNDJU4stYjgS8HpLVYz0xIcACd7v9xlVMOl
	JT0dwhmPeFN++xOr7tcJxJYzv6eiPcE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797660753;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D0jiM2oWvPznZyhKbml+e7HHXOhACGDSR2eT+XSxwUg=;
	b=tYR0bzNvN8L91lJENYNDmpNu9GcxZ8BeSb0vT68jqfqYHeUay2TYrpQhQmfHywQxAQLhDb
	N7rswbs/2JKHnUFmBhzitymYTjgkLZo51MXNcdTov0GM4OQHPYw/zrYvtlz551voXB6RXY
	TspLQpoJUWvnwMj7Q2dDwUKp22a+dIE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bx/vgjjB";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7389460128;
	Sat, 19 Dec 2026 06:12:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2C71F000DA;
	Sat, 19 Dec 2026 06:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797660752;
	bh=D0jiM2oWvPznZyhKbml+e7HHXOhACGDSR2eT+XSxwUg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bx/vgjjBjow45ALWMjBSPp3XRG1G8RMeCtiE/7X2+BOMGUaH2yDeKf28UOmM6kX0u
	 ACzwQtC4/6wY4y6aIfqcfGlikNgIjEz6UIgNjeX+mBg6BxNDaj4d1gG8HL0gJlIBaB
	 nyLX5QbQI6sijHMWe9Q2ZLFQqPF8rFXZk8mMXU+5badjGBDAAxCKgK3p6PFB0a8PN6
	 HjSsoC4bXs/Gq0095PSlnkNy+LxxG3lfp7cKcgwoPl7QpH2+K3IaymVAn8ysDF8lBH
	 E+l+//YWaPEK9JwULj0VqD7BiorGup09xV0qAWdLPUeAyGfUiS+l4h7l7tTxpH2gGy
	 JLdQYi3VC4I9A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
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
In-Reply-To: <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
 <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
Date: Sat, 19 Dec 2026 11:42:16 +0530
Message-ID: <yq5asdztiytb.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: oioimzweizgbuwszrxujc8pw4m34ita4
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3F0BAA000C
X-HE-Tag: 1797660753-162210
X-HE-Meta: U2FsdGVkX1/lF4k7cr9ASoE31Wu5rbKjlvTYUflVtqdA1Ak0FyuLLg/ppFNcQ6+cQx+SuaAmpghZg4IxwYVt3oOZXxULFqOqvi6JfxZUVqkm8YL3FABQNGSJ0ebmlFbjebxL/6hawhPURrY2kfz8Xf44+Vg9tQ4aDsRnRisrFb1IS3MwM8bDFqINgX4cqicCmu6wCU+/JCMwXyvPfcEQVw88m5GfCVyD+sXME4ArLilhSUhTOrZGV6ALMkvcKKnQmRmn3w+WFxxG8upqlG4NbxuMpjTXkQUoa44jA2OVIEdJSfW+GV76V37akSUUi/mq/19rQTH3qG3la5a1ygVdMmX1NJ5L+VEg9RjWR+BeZsKT2x9aHzP+uxwLRTsaicVDPr1iCRcwFF9vKpMQOOhD0nugcmA1ZeYFb73Kik5knde3JWsOoEv0gG+Re5rAAY68i028Oqk6Cg3Q3oE21WGlJidAdhlO0YpBX8M20H6mEqeRRvKQ4jirjG80JOiKB9MrNXdTM25sHqJ2M4h2lfRYbN1pWoakqR1KXbbrRpj4PK9ZeTb3GXWB9beFUKsbmomKp4ImdQS2RKzKTSQVxyJdU3AFMEq45P6JWZG8vrXTtRCcrfAmxRoYv5Mi6esF7UOAvgU5A+aAU1rYWVQNOKDgd950kFGduOO0l9wiJuK9kTgC+zY/li5e+2QKljLs5pTphsbS1VsTDKnrIJZSNlBUp7+C5b6olvWhzCPIAMsiDNc7j20jEKmnybVE9obUG/dIWpX/aSIeylJKBkKbdHT8dSxWGljuzVMZaqYVLJAts+ULoZ+PlEDrGnlSxavxGpUpTjFi9Rx6ZgCz+yynVsZsd2pj+jBD1gACHrg2LxKDXNrX1EifcWNz5MMD+hIPQWldaE1kFXCi+KjISCVTZFYaScgn9VXZH5UzVWxT915v7ta4v2U6movG6CbM9fOusJ2b39v8Ub6johawh0Pf1YG
 UdnDoUj+
 rT49BaZ9Bz2VvZhcuuYdaikt/X/eY1iocM+kyO8ti0zvg9IoE2MGU9NrFfml7LmHpqz2rRKJ28ebO7THTvXAF6cR5dEPjVzTepCXF+3p/Y6FyLRnBo86zs76VvxSTs+ROsj5vWa84zEslk8+VydjcuQlnLDx0SItAf04mklNA4oP399AEaF17me1ER+85iBM4fXfeUGTkA8D/39AWwIhDWuhrNwAe3KBL2ISm47rvyI4NVEbb3+euddE/QzDpG8Xl6RZbGvHuxpT2n4AZd17ON66o9XAcRqpIyNCGTwqtXBT6T66z0YM0C4GlB6kIFPoJEMd9KXRBDe4Zlxsvtv0ZdlgK0rBOzraByxXrfbJl018UiwfPeJWehP8/wDWTtMquZoV838KTusoXTKa/EAc9E8xSjv1c18hVcIPT2O21Ba0XAxmbVMIkEon7Xf2zwkvXPahw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
>> By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assist=
s with the
>> private-to-shared conversion.
>
> No entity like that on SEV. Only for some special handling.
>
>> The connection to zeroing is that the contents seen through the shared
>> mapping need not match what the guest wrote through the private mapping.
>
> I get the feeling you're making assumptions without looking at everyone e=
lse
> and imposing some of your rules on them. Stop it already.
>

It is not clear to me whether you are questioning the description of a
=E2=80=9Cfirmware entity=E2=80=9D, or saying that a zero-filled private pag=
e remains
zero-filled after conversion to shared on SEV.

If your feedback is about the comment being too abstract, I agree it can
be more precise. I didn't want to capture all the architecture-specific
conversion details in that code comment. As Dave suggested, I can
capture my understanding of those details in the cover letter.

For SME, IIUC, setting the C-bit selects encrypted access, and clearing
it selects unencrypted access. Reads through the encrypted mapping
decrypt the stored data. Reads through the unencrypted mapping bypass
that decryption.

set_memory_decrypted() clears the C-bit through
__set_memory_enc_pgtable():

cpa.mask_set =3D enc ? pgprot_encrypted(empty) : pgprot_decrypted(empty);
cpa.mask_clr =3D enc ? pgprot_decrypted(empty) : pgprot_encrypted(empty);

I agree changing that attribute does not itself decrypt the existing
contents in place. So if we write zeros through the encrypted mapping, I
don't see how we can expect to read zeros through the unencrypted
mapping afterwards. A caller requiring zero-filled memory needs to
initialize the resulting mapping.

For SEV, my understanding is that the guest C-bit similarly selects
private or shared access(similarly vTOM also select shared or private).
set_memory_decrypted() here first calls amd_enc_status_change_prepare().
That calls snp_set_memory_shared(), which issues the GHCB Page State
Change request. After that completes, __change_page_attr_set_clr()
clears the C-bit in the guest mapping.

I don't see anything in that sequence that guarantees zeros written
through the private mapping remain zeros through the shared mapping.
That is the reason for clearing the memory after conversion when the
allocator is asked to return zero-filled memory.

I am sure you already know all the above details. Hence it is not clear
to me how to interpret your feedback. Are you objecting to the wording
of the comment, or saying that SEV guarantees that zeros written before
conversion remain zeros afterwards?

If SEV provides such a guarantee, can you point me to the specification
or code for it? Is it conditional on a particular mode or conversion
path? That would help me understand what I am missing and how it differs
from the sequence above.


-aneesh

