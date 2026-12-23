Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05A0E606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1F2Xm2b
Received: by kanga.kvack.org (Postfix)
	id E70BA6B05BA; Wed, 23 Dec 2026 03:47:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E21BF6B05BB; Wed, 23 Dec 2026 03:47:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D113F6B05BC; Wed, 23 Dec 2026 03:47:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ABB5F6B05BA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:47:01 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E26C51C5752
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:47:00 +0000 (UTC)
X-FDA: 85574617800.29.AFB2202
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3DDDE1C000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:46:58 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F1F2Xm2b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798015618;
	b=hxyeHK3Nu+S63aDv5pNFh+jvajrJxUeLEq5lQ/RwGDK2zcWj1dDK8q+xxUVS7lOrNoeana
	nlVH6dHswdRzTTXwIrVcjmK4djd1O4y0s6tSYxQoY/JQSIviAOTDI6y3Dciv1dU8bnqQRw
	qNPAMPEIYHteLZGGJ9IYLptc+rX4pxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798015618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6fYCuELcnK1+6GIwXnL8M/b6XE77oe9ZR/lWKTG26ww=;
	b=VsnTNIXvLc+oqaeReG2oCJ8RwoGdZm7AovxCulizo2WZ3xfnfhq9S3zfS+X5msIDsJGpPr
	XhyPr2rKeBFz/lA4bCpPVMBhbW2aNIIA/Wzs8m6M2xLeBflvTh/gavhCuAwZhqk8/Oibxk
	mtAAAMhjy/0OWuuCBAMIZdMs/4+CVlY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F1F2Xm2b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B30FF6010E;
	Wed, 23 Dec 2026 08:46:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32821F000D9;
	Wed, 23 Dec 2026 08:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015617;
	bh=6fYCuELcnK1+6GIwXnL8M/b6XE77oe9ZR/lWKTG26ww=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=F1F2Xm2bZR6bkI7U7iYFlW2rC72W8NDGmto4i4Hy0zKnQjr0jYvYAfjxeBEasRB5z
	 YEAbQhYBwUyS0proFB7fog9vKBDElxfG7yoO8EcniNNyyRNnebQ4XDRwqBQK11uram
	 zvb3f9W+T2xuv2CZIduusho+ux+RfJxPjyz+3mhpCGG9j37HR5uJbMvbojbqeOQLs8
	 LTj1cUMaVHYGwkdPhrwyagx6g+NvGcGCfF6f6eUAhMcfJ91sUU0JBwnewiP8OQM/4f
	 MGMgjVnbhn9FxvXz+5/zbAAAHKIGVWsBcDLlA7jvsocKll9Nmd2N8U4Oe5Hyw4/kYI
	 DQhI9XXqUaeeg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	media-ci@linuxtv.org
Subject: Re: [PATCH v12 02/37] mm: Add an allocator for CoCo shared memory
In-Reply-To: <sashiko-outbox-274528@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-3-aneesh.kumar@kernel.org>
 <sashiko-outbox-274528@kernel.org>
Date: Wed, 23 Dec 2026 14:16:43 +0530
Message-ID: <yq5a5wwkl6z0.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3DDDE1C000F
X-Stat-Signature: 7nwqas46pm4ypy6rnj9nso6amppnbkz9
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798015618-707369
X-HE-Meta: U2FsdGVkX18fyGxUfh5evZ7YekBjnBW+0o3r++oSV5jennNphFg32Ln40XIHdkPnFdI8ibXD3YO/sDVgaR8KNwE8L7oXCqCPis+zGjaqs3EY5qx61o0jSfC4pe5cOnyqA7u0Ru/VsmwSP4T59w/+JPCv6PvmelWGB51MqDN8UYH+ET1e33vU37CX+XoHljegfReXfA6ZiS69eMtaiUI2kRn0AuyR35m6uFVzsaHbTuH4zNjSQYh43LUQjAjNWBur3fAQRx9+pjxsqomj9ae3WRxnpSY1ID7UfHpOUsP9l6wNqglMRxkNl8czYm6FrMPVm6Tc9EdZfmmNhC+UGGgguJV9m2vs1HvXbcRmQwhtn4WPqER1eMC6aiMb7OGI/ngOrY0aw3irYzvjSLSgVotxgA/T8w7rZHvh3JVyMrBeGoo54BqNzVzjTIJGtHG2oz9yR6SA3Saefl3rXFajToWxhk3k4wQlia8uQ/bo1abQKjlot6/29Mo87668NZMpE4bO9sphn2T9QPGuG78YA88WRDNrN6jRh70YKaSqavqYEV0o+DCyMeoEJW/ihlNvPUyM91crdTRXhNTq/b5wKgqfmatWx9r+cQTKIIuYD8sLLSIsf9CWW7DNdYR5PyLlsc/KfnunLvI7iZbxxmphWp8SvZ/wDYMw6FXwZkN4UspfgmQ2jJqcVzHHqy/sgUvhSRb+JS+SC+jBun7N4N7KKUGK+YOdPqVcHG7hPdgZdXkFuhnnfIgbyculwKEPxwUNWenKJYjkQgKZ27K2yhTJVuM1+XdmW5A77t3OnVz4d/Dh6UJroyNxPkEe/K5MHjEnHAHfoTzXA9oYXjvWIcRT4zWeMEVgztyIyFAWTK/I2UNV87bxLiXWV1BhIreeADDZ1ll19nt/CPPKCIDxgDfNVlgWXN9dwbP9HisG+eDFJy3sje9JiGrM9mEeqlWOTrm644I6wc9ZWNP4DcSLGnrX+ym
 MJIVmuBW
 VV9cc+1SpMC65ISTV+op2zXjn47bnoVhKUVgP6KcZYkORqBdp8Ku7buajTy14i3QuerFTGQ8CJvFgEk+weACPe0g0WBSUg1ImisRRpF5dCs5cPwr0egQEtckDwSxSVEb43Qx7wRVHICrUzE36gBllPdw8a8RYp5iktrFz9Yyxg1vDuZ7fX4gMPKDZkPxL91UqVkyVtbGSAcDetv9VX8c1o6aGB7uMcCURM8hcNESnhddfsVNiEsvduHk758Eb/qDNniFugG1dIo3MkuSgp8tICLdzShSGnd/ghd8xHVPWr48h+KJE+rAxwD0+ZFURQkpv9RQxmWqwCxUOILaorlwSo/FoSID0hCe5D7IWq52nOiWTNZ1I667Bd2Wg3P8UippcsxkDGETQh6TJ4o7HI7yNGrbwx+iJycObCZc4Qj69dxzSXHlAo6yFJ6JtUZxx5W6eHOzy4EkpdjS6j3O7S0kmESF6rg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

 [ ... 41 lines skipped ... ] 

>> +int cc_make_shared(void *addr, size_t size)
>> +{
>> +	int ret = cc_validate_transition(addr, size);
>> +
>> +	if (ret)
>> +		return ret;
>> +
>> +	return set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT);
>> +}
>
> [Severity: Medium]
> Does passing a KASAN-tagged addr to set_memory_decrypted() and
> set_memory_encrypted() fail and leak memory on arm64 CCA Realm guests?
>
> Under CONFIG_KASAN_SW_TAGS or CONFIG_KASAN_HW_TAGS, page_address(page)
> returns a linear-map pointer with a non-0xff top-byte tag.  On arm64,
> cc_validate_transition() succeeds because virt_addr_valid() and
> virt_to_page() strip the tag, but __set_memory_enc_dec() checks
> __is_lm_address(addr) without stripping it and returns -EINVAL.
> alloc_cc_shared_node() and free_cc_shared() then permanently leak the
> compound allocation.
>
> Under CONFIG_KASAN_HW_TAGS, hardware MTE tags written during alloc_pages()
> are also not preserved across a destructive private-to-shared transition,
> risking tag check faults on subsequent accesses.  Passing
> (unsigned long)kasan_reset_tag(addr) in cc_make_shared() and
> cc_make_private(), and accounting for MTE tags under CONFIG_KASAN_HW_TAGS,
> would avoid both issues.
>

TF-RMM currently hides MTE from Realm guests, so hardware-tag KASAN is
not enabled in that configuration. However, I have not found a statement
in the RMM specification that rules out MTE support for Realm guests.

For an implementation that supports MTE, would we need to restore
allocation tags after a private/shared transition?

@@ -284,6 +285,9 @@ int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 	if (!is_realm_world())
 		return 0;
 
+	/* Callers may supply a KASAN-tagged linear-map address. */
+	addr = (unsigned long)kasan_reset_tag((void *)addr);
+
 	if (!__is_lm_address(addr))
 		return -EINVAL;
 
@@ -314,9 +318,22 @@ int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 	if (ret)
 		return ret;
 
-	return __change_memory_common(addr, PAGE_SIZE * numpages,
-				      __pgprot(PTE_PRESENT_VALID_KERNEL),
-				      __pgprot(PTE_PRESENT_INVALID));
+	ret = __change_memory_common(addr, PAGE_SIZE * numpages,
+				     __pgprot(PTE_PRESENT_VALID_KERNEL),
+				     __pgprot(PTE_PRESENT_INVALID));
+	if (ret)
+		return ret;
+
+	/* The transition may have destroyed the allocation tags. */
+	if (kasan_hw_tags_enabled()) {
+		struct page *page = virt_to_page((void *)addr);
+		int i;
+
+		for (i = 0; i < numpages; i++)
+			kasan_unpoison_range(page_address(page + i), PAGE_SIZE);
+	}
+
+	return 0;
 }
 
 #ifdef CONFIG_DEBUG_PAGEALLOC


