Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B92A606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGGwrA0l
Received: by kanga.kvack.org (Postfix)
	id 6F3516B05B2; Wed, 16 Dec 2026 03:35:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CA536B05B3; Wed, 16 Dec 2026 03:35:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E7B56B05B4; Wed, 16 Dec 2026 03:35:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E98086B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:35:40 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4D58BA857C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:35:40 +0000 (UTC)
X-FDA: 85549187640.30.366A8F9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id A0EE7140005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:35:38 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lGGwrA0l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410138;
	b=luDEJtb9cb3TQwqeBV4hRVRGfYrgI6iLDLSZfkvrERSQ3Yup7bmm1EKPxc4LsFTlKDp+Bl
	ohSwb7fl22yEn7v0GhUeeKkK6v5uVOcp6EI6U9TaA765vGJMzXgc8tgPQlGLPpVNdiwdE5
	ZW28WrMmm9rN2Rsw/vYJwBL0Klr8s98=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xc9fE6QMB0DLX7jetZvXu17ZbVE0zqnCRbV5TGxA5Ag=;
	b=8dfEv3R7W4Xm2q1ehxNnBRLV8MSF9SW7+gMn93owBDH/BgT7GU+kILUbEtPraPGTFf4Sxh
	VMnMx0tmKbv6Yj7EXJ638U5fGhXlBWjUpGZtwVHFW9kvgqkYkhgVOAES04xIBOrirTizzC
	OJKxbDhAH7El9gdCwZkPukRjp2As/uc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lGGwrA0l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C86D361FAD;
	Wed, 16 Dec 2026 08:35:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E6D01F01562;
	Wed, 16 Dec 2026 08:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410137;
	bh=xc9fE6QMB0DLX7jetZvXu17ZbVE0zqnCRbV5TGxA5Ag=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=lGGwrA0ltF4KfwgM2mzlnyoRIUFO6aMQbRHjY9MuUsJ9i7/GKaYfJMihZTWtQA7Pt
	 MMohCrsexOztSlDw304aHj6uz8/mUt4wqVmriSy7kFznncl0jHTsIuk1TFK1f2qpgz
	 SYQyUSeL9mZxssQ/fXPyOzmrgiC0nUcA47guw4PvczmLOnddQeOHEHkPFPzPC9kKam
	 IR2rAHHEuA9pRqymPmYj+X++wVYeEUHulEg+sKeDQ+6GgxBsGAQtfwefYDbAcDyJjJ
	 nh08TEi+y/Afq1XAStlHytGo31H2AwEMBzQp5StUoO4mWglgqtxw8lfn4iwyLUurv8
	 L8mumdMkc6o3A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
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
In-Reply-To: <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
Date: Wed, 16 Dec 2026 14:05:19 +0530
Message-ID: <yq5aecbhk4hk.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A0EE7140005
X-Stat-Signature: 5smquhpihj38x1o4zmjuyagk44gagrt9
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797410138-508167
X-HE-Meta: U2FsdGVkX19Hv3mHQEusR2RKwSaref8FhwnZKrCpQ/VK+PaEaiTpfL6+3WkXH9/do/R3389T/lOji4s375iBTc9C0DPqW2GyWvSrxWFvfAp1yLIZy65ZBD0LG0TNNCW74wbD/NAXPcW0XWJXd8NvgfX6RJOATNrc5SJOdCID/5ZBT241kHAEOUMdgxVDIlw7kxKTlYsZ0KYnu/2pXjFkEh8LdbpEEXYQ/IqdECuJSOWFr9+CrXPi/cjNjxJfKO+6GGrLViSUsrQ1SjwgMTOsBspYFbNj62gwK7F0n9zVTl6LJiITkf89O6V5qonigAwez9CmlGT9ZM60F8TwCTVeMthoEuWK7JtEJgeAM+fSCZ5XZM05pbOREAxBUDVZD8tBEJjp0ix6RFrFM05EjNFZaRT5r9JoX7bds/YvVPa8qVsjcEED6YdMFwToniPW9LGwgscQQfc2cxtFlOJjBBnzXWRg1qE3i74qi84JHS3qLv/yG3vclA5h6TnMcgHBbOpGud0ieG7jYsF7Oxp/7nCxSC01BjPdCIbOloNJj7PtXL6LajoUoABGyzaX8gfP5LS5RhT6PlCuzZfJR5ohy8fGfF+H57AkADTVMfefwd5tCuikkkV2xBtLzFyrWCvAgMMqYO1hKVaXjYsiZ64ceYK9ur/+GG5bV5SBB0uxKcXgoMmtqoG/vilYHzEag6rpdX0J+XHnQ4nqjnolcxMKFzJMa53TdDPaPfYqz8Pg440/dqB48cRcpA84S0nGnVNtpJT7S3IurvlDMRMYjmIjbnzPkpbcXYg1NkptBEnH7lv1zFfeav4KqZunC1JC49f1FBSf75v0Y7PTcY7ekcwr3otn+V2SUFL+/pWisI9SoG9V2aLobddVAX+In3KmJOqEmHEFBMgF6W1LfzTYxKbceDUQKneZo39qpWfNn4GOw3YGfHYyyLfphD74JY177RL2cku8pzRSAO/GGPr8dPw0hUQ
 yenxyfDh
 US+JfpcQU06F04CvRMLNe5b1cs8aRRDjg/wZDZYXZJ/HcSGZoGw2We42QuA2qpCBhcZPgiogH0MjCNwVS37E2k4LbgXJSHnybSIixc4GkdxMvp4FFxUfWRcpQMBkfk0++EqI2flT3okS7jtxTxiqkPW850JmA1Gbwo8rXuZVaub+PhoQxlnKdcgdFanW6aMh4HNyLnKBn7NpVRlCaUc2O7ioJHq8TahhsiMhIlxWSFpflXS0So2WlD0LTZiL+y1yvTadocqKJ+9G9Buc+Che2F1z4EiHACgv6Jv70YnAdeiWFCzXSrKU8e0RBLqL1xEcO1qJGHdjn6lTJYqZ0XqUGkw93YYR7aGTY9G9dKiJrztGNGxePJo0OIX6qPQXxuW+N98VM2tF67/dCedGalxtDtM6pHQS1Wua3nqrlsrZBHBiHmpLgILCaCxEy/inUOxmiCD1DcH1gZGOhX7HKS7VAeEQzHnrJommunsSTY2NbteV2ZFgbPzrfMHAZr+9CWYY2wUNozybPE9KMhNe3kQ5oJKldF8BmndlrvBJ2TxPwgUHnbORd7ZrUNfR8e5Nz/fmRn6wC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 16, 2026 at 11:07:39AM +0530, Aneesh Kumar K.V (Arm) wrote:
>> Clear the final mapping after __set_memory_enc_dec() succeeds.
>> Conversion may change the contents, so zeroing must follow the
>> successful transition. This applies to the common x86 wrapper, including
>> when no encryption change is needed.
>> 
>> Cc: Dave Hansen <dave.hansen@linux.intel.com>
>> Cc: Andy Lutomirski <luto@kernel.org>
>> Cc: Peter Zijlstra <peterz@infradead.org>
>> Cc: Thomas Gleixner <tglx@kernel.org>
>> Cc: Ingo Molnar <mingo@redhat.com>
>> Cc: Borislav Petkov <bp@alien8.de>
>> Cc: x86@kernel.org
>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>> ---
>>  arch/x86/mm/pat/set_memory.c | 12 +++++++++++-
>>  1 file changed, 11 insertions(+), 1 deletion(-)
>> 
>> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
>> index 2aea3c72dd75..17379586093e 100644
>> --- a/arch/x86/mm/pat/set_memory.c
>> +++ b/arch/x86/mm/pat/set_memory.c
>> @@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
>>  
>>  int set_memory_decrypted(unsigned long addr, int numpages)
>>  {
>> -	return __set_memory_enc_dec(addr, numpages, false);
>> +	int ret = __set_memory_enc_dec(addr, numpages, false);
>> +
>> +	/*
>> +	 * Firmware may scrub pages with nonzero values during private-to-shared
>> +	 * conversion.
>
> Which firmware? Where?
>

I meant the CoCo firmware stack. As you can see from the existing x86
callers that need zeroed memory, they do memset() after a
private-to-shared conversion because the conversion can modify the
contents.


>
>>	 * Clear the final shared mapping after the transition so
>> +	 * that callers receive zeroed memory.
>> +	 */
>> +	if (!ret)
>> +		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
>
> So I looked.
>
> Lemme see if I understand it correctly:
>
> "Zero memory at the point required by each arm64 sharing implementation."
> - that sounds like some ARM requirement.
>
> So you're adding alloc_cc_shared() and basically making it a rule that if some
> sort of memory encryption is in use, then memory should always be zeroed.
> I fail to find an explanation why, maybe there is one.
>
> Oh and caller should be careful not to zero it twice.
>
> Why twice? Because you're basically saying, oh well, set_memory_decrypted() is
> a good place to unconditionally clear memory - the name is fitting </irony>
> - so let's do it there. You're basically dancing around a bad choice
> - something I've been trying to explain so many times already - by toggling
>  the GFP flags.
>
> Dunno, I would've done the straight-forward thing:
>
> void *alloc_cc_shared_node(int nid, gfp_t gfp
>
> ...
>
> 	if (encrypted && cc_make_shared(addr, size)) {
> 		...
> 	}
>
> 	if (gfp &= __GFP_ZERO)
> 		memset()
>
> That's it. Plain and simple. Clear the memory when the caller requests it.
>


But pKVM needs to zero the memory in cc_make_shared() before marking it shared.

>
> No hijacking of existing interfaces, no adding of a _nozero() new ones.
> Setting memory to decrypted did not really have anything to do with clearing
> that memory.
>
> But maybe I'm missing an aspect and this needs to be that unnecessarily
> confusing for some reason.
>

From the SME host memory encryption point of view, I agree that there is
no requirement for zeroing, and we are overloading that API.

For pKVM, memory needs to be scrubbed before sharing to avoid exposing
private data to the host. For other CoCo implementations, a page that
was zeroed before conversion may not remain zeroed afterwards, because
the conversion can modify its contents. Callers needing zero-filled
shared memory therefore need a memset() after conversion.

The conclusion from the earlier discussion was that the API converting
memory from private to shared state would also ensure that the memory is
zeroed on return. Having this clear guarantee lets callers in different
parts of the code avoid doing memset() multiple times. The architecture
backend handles zeroing at the appropriate point in the conversion.

As I mentioned in the other email thread, I can switch this to
arch_cc_make_shared() for CoCo private-to-shared conversions and leave
set_memory_decrypted() untouched.

Catalin/Jason, any opinion on adding arch_cc_make_shared() with this
zeroing guarantee and using that for CoCo private-to-shared conversion?

-aneesh

