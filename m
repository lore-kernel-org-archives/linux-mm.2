Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6CD5606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 05:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LrmBxodp
Received: by kanga.kvack.org (Postfix)
	id C7C2E6B06C1; Fri, 18 Dec 2026 00:45:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C2C746B06C2; Fri, 18 Dec 2026 00:45:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF5A26B06C3; Fri, 18 Dec 2026 00:45:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 848CB6B06C1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:45:08 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 64412405BB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:45:06 +0000 (UTC)
X-FDA: 85556015412.04.83D6361
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf20.hostedemail.com (Postfix) with ESMTP id A6BDD1C0013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:45:03 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LrmBxodp;
	spf=pass (imf20.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797572704;
	b=wenXaAJzOVXbMLwph6ZxIYAA34LA8f48qX8lzXar5g0LvfYmJW6PPZhDHiptUUGs862Zhm
	/29uY0KTvEyoOl4nsFwFETLhVd+M0MoX9batv1djwW+CkPH58emTM16OfKByu93miZPFnM
	ZRvZFa4WqzDKYMFjh+w6NbwDW64okzI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797572704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
	b=O0bls08NxoyymJxKRbveLeR5hgSNl80BvVp0byV5KSuk4WVAP6ap/aCPNZWAJkRpKOOJrm
	5hy1xpL+9b2O/65nx4vg7CeORHPa3Avv/0c5UcKeaS6xqJr0ibxKNEGBSHFT4ZSqWF+oa7
	MV9zt1YHKCnDfSKkkdlCCZVIcnlPT7A=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LrmBxodp;
	spf=pass (imf20.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797572703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
	b=LrmBxodpHIwcEabCiQUGrBSsQL0D7/BQm/rbYQ2NwcGB6XbP6VAhiSyBf66XabkHqeBNn9
	hCH9Cr/hQZbFM4aYuI10fcL6Z5p0lYVuQa0rpcTu88+C6dhRvLrDRTZYA+c1rgixk93diI
	5ZxLAo5Eqi9YUC0UQcNaZiSQ8WDWiqM=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-113-TY-y3ZQzP-S33kf2aJqQTQ-1; Fri, 18 Dec 2026 05:45:01 +0000
X-MC-Unique: TY-y3ZQzP-S33kf2aJqQTQ-1
X-Mimecast-MFC-AGG-ID: TY-y3ZQzP-S33kf2aJqQTQ_1797572699
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3b4cd126b56so1297261fa.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:45:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572699; x=1798177499;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
        b=BHaUURROhoRZt4koqnJRuFyFjzp+YUXdZUWoDA1uKjsyQBartniD0XRVZle/3J+oMU
         P1xZluwQSiNOgw3aRP3lXqa9ZQOxxInCCGLr4lzA8XeSY+3P9OwvCt0IFmfEhyE3Yo/n
         HSuIuyZ5j2DDQjMqem4clRu2VJLs4hqD+4U0gB7aPUzgHhkT3HDSMoWKSdm9AJWxR18v
         3G5Pu+4Gup4XvphvtffG4KE2Y8gmPsOIpMVRGJYFqIeSWy+3CXWuf2wf6jKj6pn7UAk1
         8C9en+QJv0/cN7rmTWcEJ8eh/HEXXM7P8tReYYwVPw09Jfe0efFUkXw28gSDxzbamPW6
         TwRQ==
X-Forwarded-Encrypted: i=1; AL+hErGzrtRVH02KIdejGKjgtYdx8mfrDVzbDS53oNQvuRm5D8bJPgffuD1GXwvfyku4eEbS/Dt7FmTz0Q==@kvack.org
X-Gm-Message-State: AB4q+uHEYRX/Dfm+CRZH8V3VIcweiKAJj/+jW30/75vd98b8YEk3zXBT
	C2nOKulHOW5qwOD9COMZlIiAmkzvrI0affJeqeWlg7kcN5GT6s/BUFq3AiO/OXkWqBhq0m8dNxA
	pE1+ujkVr5TrPxgj/sQA2HLVOqb83iNGaqDopE8w6vuWk/hEmOwI=
X-Gm-Gg: AZFdTZfHWCKJdmTrucfNeHMRQAyh4XU8KmUPLNDlk1wYZV8wxDRUYiLJ0IOW1CRlpHK
	tn0SoUAuVvqJF3RnSrl6ODVsACQuGza72vRBrmdlKfTze9GFfs/vihOg4TgChl5OtixHsoHxnEZ
	LfiAgHeJiLHNPG0ydlSmsSQ823YQP6ytNdSwsf8StXR+W8QkYKk1+/rcF6p8+2DMYr+JS2IufM3
	dHuZCtS/iuvG2q0vh8A7lHiAeDG/7kNVqop5NVYvoRjdlljgVnIIUti1Yp6GBw3kmVZleVU+bMy
	YdNkCUqp2HpwTosLDfXOd3j0sY8Q+YEv1WRyyCBcQ9NQj3Rqq6+vna+kk64gDFJr6Xtb/QVeR0g
	Cl+R+nIyUkbqFQEkpK83eaTj3vM9Xr7zG9taL56pTsLkV9VdlznIXgYIaxdMy2EIVSFGlBzRugX
	mmdbwgX3ClXBVWA6k=
X-Received: by 2002:a05:6512:3054:b0:5c5:52d4:cee with SMTP id 2adb3069b0e04-5c5554ffe52mr1081560e87.6.1797572699303;
        Thu, 17 Dec 2026 21:44:59 -0800 (PST)
X-Received: by 2002:a05:6512:3054:b0:5c5:52d4:cee with SMTP id 2adb3069b0e04-5c5554ffe52mr1081554e87.6.1797572698777;
        Thu, 17 Dec 2026 21:44:58 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm2279580e87.28.2026.12.17.21.44.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:44:58 -0800 (PST)
Message-ID: <510f5987-2e30-4b69-8768-0b768e5e3735@redhat.com>
Date: Fri, 18 Dec 2026 07:44:57 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram() only
 after the copy is confirmed
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-18-mpenttil@redhat.com>
 <sashiko-outbox-276729@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276729@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zGDiAhgjghS4YwwTTJz9SZm31kUa57HkuncZo2JtRcE_1797572699
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A6BDD1C0013
X-Rspam-User:
X-Stat-Signature: efdeeoft4gif1jked8fw8n6pe3e5ds77
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797572703-553280
X-HE-Meta: U2FsdGVkX1/o1OjIwda4z7Grkwf69KzpybrVHkqrja9q8n6/xFoI7Pxkx0ZtvFUVPJqiEIB+WrzPPooMNydAq8flrFXpX/tXQ7sQlVr41eZYZiM1HCbBfZO0d4f6/Mv5Emg8rVBiitIiHc8uhl5xNilQ9fDsyfpfT/FcemdmNpf9IuaStB12VkGsKmlLHqkTcf88b0QFQckhNzr/03fAMvxvEBZRQyjtp1qP6Mwb4KNHfMqY927enyKGk1PLcCSWua7Jt+KEnMwu5J1zFc5ppMmVi1aiC51Q0I4CAq+nTX3qoqDxFlVJCu77Clw5pEPA7K423BQ2McyD26674ZM73L9HOuK5iTGNjH/9O+gx8ivh+7d9tgUmNoZQZLv/UMMGbN+PvLxszAzrhcVYnFUQaN+VxVhiYOtJCvqr/L2LnFvr5iDT+mQN7cMg4O/FkJkVDiJCtUgckJKTONLDLJWtVK+oNllOC/FnO3lBEKdXqTo5v0CCE6zU4lCx2bqXPpNHwgJhd6A6dQswb4ISlFQ2KPIC6902fZ6wVIjYozxkmkDUWOUzncgDQkDnWhvZeTgKVRoVssi+FTU1F+OtWu2R3c8QZ2VAWweb79FP9KShFaI5r+RlAQ/wvUhe2SZdpWlJv3KRkgC+eKNCIODBY+CGYVl6PUNpns8GdpgznGG2CGUEEn89YDS57ZcvTEWAFcqoPYudVjMLFH46Grruj03eiYsZfAPRfv0RNknpgaF6/Ds5viBjsVRhM6EvPW94TSykQq7zEsSOhdgBfCqHw53IalV8oJXUPxxs/b8LkNoazlf7hRSUSYVVCk+FEsh1umhEaSkcKndNB84mCH6bnKIc807F7zv0VdXNuIsNvf7BFet+yM38a//Vi1hebT/xmHQfnhez8XPcKZvJ3hXUPJEZXvsqh3kEIx6V6ButCylfcMNTfQqJhebu7J9eeS6XSY/p3sV4EcDcen9HW7vs9qy
 pcgJNxZT
 BmdPacwXCygEMM779EsP1N43puhXQ1iMgo+nmYyM4Fdc0VD7CT1Z5NDULk+J8FzoPxKyWTRgLC53xNuqJ8zffNL1mZisdMfUPe3E0s3dyCgPmPkEyYQCQ7Bl0NQztmKNGQXY2DudCNKW3sge2x6yiHto+bYi58kXnRyoK/4005xiDUPBrUpLLNH1aRKA6tLdx/LFudNjMAGS6oq1aeLt9KFl39v1VD3SnMJbPGsvcQbfIUBwQcRP5QPk9GKkFnk/cfC5mgfublRueH9xM8H6GpVr9mVDyCOwtVsPC3lE+zqjJZuQzE6Rt1d9U4RSnfGDmq2NgcUQActYA9Ql+GDV6MU9tkN38+MMo8e4XkTXbGJlmBrzwsTCuC5KlWX+YML1Bi1Q7sEag9hVlZyMtTU/19UDyMghakUjwR1uTe3ZpppYRS8ZEf2JgVe2Bg4QdUKHWzBdrPWn+Mifvz/0+L05GB3EvF+8+oUbscp4tIGYj5jAocK9I3wgx7rXAJbhNTwysGvhj8kSZsKk4Sd7L0ut+h2pzVzgpBpkE/YCDg5o3EVzVr3entbvB+qbkcvrxZt8Nr1qkospMqs+kcEgU1pOhrUCnYqHCY70xlClxjAr2VLT+/aLCaJkAVhFxpzdhotJINCbjeA6o16nBl50y0zLQvtLIcPZSIlqvIlinLURvkzAj3Ugt+QV9rcpODvDAt4SE+TUoSjE+ccfjq/U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/nouveau: unbounded folio and DMA leak in
>   nouveau_dmem_migrate_abort()
> --
> 
> commit 9c1168da5ddeb287b6e798d13b249b09bef4cd2e
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed
> 
> This commit pre-allocates the migration fence, holds the copy channel lock
> across queuing the copy and emitting the fence, and waits for the fence to
> confirm the copy before committing the migration in
> nouveau_dmem_migrate_to_ram().  If the copy cannot be confirmed, it aborts
> the migration so the device-private PTE is restored.
> 
>> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> index ec6332d7d5b3c..218e016475f07 100644
>> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
> 
> [ ... ]
> 
>> +static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
>> +				       struct migrate_vma *args)
>> +{
>> +	unsigned long i;
>> +
>> +	for (i = 0; i < args->npages; i++) {
>> +		struct page *dpage = migrate_pfn_to_page(args->dst[i]);
>> +
>> +		if (dpage) {
>> +			folio_unlock(page_folio(dpage));
>> +			args->dst[i] = 0;
>> +		}
>> +	}
>> +	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
>> +}
> 
> [ ... ]
> 
>> +	/*
>> +	 * Commit the migration only once the copy is confirmed. Without a
>> +	 * fence the copy can't be confirmed: treat it as failed.
>> +	 */
>> +	fret = nouveau_fence_emit(fence);
>> +	mutex_unlock(&drm->ttm.chan_lock);
>> +	if (fret)
>> +		nouveau_fence_unref(&fence);
>> +	if (!fret)
>> +		fret = nouveau_dmem_fence_confirm(&fence);
>> +	if (fret) {
>> +		/* finalize restores the device private pte, data intact */
>> +		nouveau_dmem_migrate_abort(drm, &args);
>> +		ret = VM_FAULT_SIGBUS;
>> +	} else {
>> +		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
>> +			       DMA_BIDIRECTIONAL);
>> +	}
> 
> [Severity: Medium]
> Can this leak destination folios and active DMA mappings without bound?

Deliberate and documented (see nouveau_dmem_migrate_abort()): with the
copy unconfirmed, the engine may still write the destination, so it
can't be freed or unmapped safely. It only happens with a stuck copy
engine, which needs a reset anyway, and it has never been hit in testing.


> 
> When nouveau_fence_emit() fails or nouveau_dmem_fence_confirm() times out,
> nouveau_dmem_migrate_abort() clears args->dst[] without freeing the folio
> or recording it for teardown, and dma_unmap_page() is skipped.
> 
> Because neither failure sets dmem->migrate.chan->killed, a process catching
> SIGBUS and re-faulting the restored device-private PTE can repeat this
> indefinitely, leaking up to 2 MiB of host memory and an active DMA mapping
> per fault and leaving dangling mappings on device unbind.
> 
> Could the abort path latch a failure state so later faults bail out before
> allocating new destinations, and track aborted entries for cleanup on
> device teardown?
> 


