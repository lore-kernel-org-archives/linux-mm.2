Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F420606A6AB
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nc2/RWWN
Received: by kanga.kvack.org (Postfix)
	id 578726B05E5; Thu, 10 Dec 2026 08:13:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 529CE6B0822; Thu, 10 Dec 2026 08:13:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 43F036B0833; Thu, 10 Dec 2026 08:13:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D07416B05E5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:13:20 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5F06CC0734
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:13:20 +0000 (UTC)
X-FDA: 85528114560.09.C73F97B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7A84914000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:13:18 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Nc2/RWWN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796908398;
	b=v/GL3Qu4lN/P1FdLY1QDgDFmtMnuxGIltQXyitRAfX9NlNJh14aHhcvOOJ44EE7zoz8jYk
	ISn7gtDGY6sEr5luKdUtv5mG/ORhteT2TPENKblUqmk99WsZu1CzMzDqp9K5I0Ye2z916d
	6JytgQBBRZJ4R+bE31RdCNe2uGCNvWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796908398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ayLjV0acprAwAfelNPwgBLX/hQge7xuNPNK2H54EQn4=;
	b=TsAJhTQttOtUQw2D29s01f1yDq3HO34i4NbRf45CEBhNf/qc2wTsLZnc8S194gU+rtB6/z
	LAVKrWe3sNtfilHx0Gdp6oLEBnGOV1l9yqTDE9Kq7QcpyepCG0YWr3zCMU/ZE2i2KhYpSj
	594Z1lqJjHCvEjzPzpOn2iLAbEM6XiA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Nc2/RWWN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B22DF4457B;
	Thu, 10 Dec 2026 13:13:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CD61F00A07;
	Thu, 10 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908397;
	bh=ayLjV0acprAwAfelNPwgBLX/hQge7xuNPNK2H54EQn4=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=Nc2/RWWN7cALT86jigLcWoedXuN5fW2xNHRO3mXvOreVVpG8Vh50peVxbePzU/dWQ
	 sPUFNj9sVqNCsLN1f2sX92rJ60TcpS6q97AmcMk6DoPFNCflwVQQFryTHWSqKzzSZK
	 TVCVJDvMprZfa0NkbHJDqWhj1IVYLGksah8MsJG3+39qOXvfJLWj2y3wL5KqYmcHjV
	 V+ECUPSFlqIWa/iEzV58/LdBupIBhB3mk/x8xu0SZm3X1wHWMe9r1RwiuXz9UaP+ZL
	 cl4wD4Tn2ouk7m16FthTFC7/8AS427Q4S+9Gy7L5VS2LJ1PuWnlvRBf/v7yn2Fbr1K
	 MN1N7gSc+dZjQ==
Message-ID: <c3d28b47-9334-47d9-8007-90588374bbeb@kernel.org>
Date: Thu, 10 Dec 2026 14:13:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] mm: avoid write faults on dirty shmem after unprotect
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>, ljs@kernel.org,
 akpm@linux-foundation.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Peter Feiner <pfeiner@google.com>
References: <20261210115008.623294-3-clopez@suse.de>
 <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: yrydpnxmyypmqcb1op9oe3i3iancupz5
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 7A84914000F
X-HE-Tag: 1796908398-437724
X-HE-Meta: U2FsdGVkX18anjhIoFqWbDOKNq2oL0l85gLN3szebzya2LICTdpDBJTG8rszL9xz6One8IHQrZRUXcsJssqgQuFs7MurNXeT2LIQNeGIRMKXrmlcB5OHbHQkhZe8UV/C3AD7KVpYgG/+5SJezpk/zKb9gmMoADggTmdmXhk+uWJGXfaRbh6RDLHKwh+yJdeD7kifrOp6GjNlZAGtgchHV73hOYnnG5MR1eq5eb650R0483vUj+0X5zb3KMxgwUxET6/ROat728eKBdrJ+vxgmXgQY8mNrWXgKNuK4f6hGpTZnPUH+jWs6WZZ4mah1yG37SHiLO7JvYyFy/Pu4Vk2P/76tBkm6uPEbjcq3Gv2cIyclN4kF71TkzZmfaD5PmeDLWUmyziJ2t8qDRNdSprInycCbwx/PZWgavmM0z5WjIn/axqmTm6oH7sxw+jXUZFmxw/rSyZGR20g84irpQWHWxC2NGXX4ojg0ycw5FdL2lNooCG78XrhlpQ0NfB42MlXYwXhmKgGxSdDMJ1Srw4Ts/kVj4DnjehoRHyY37iJs+ZafURsVA28ruIF2macg0CgsAG98bmDN3RPoCKo5S/aERIauNH1eOsRJXB6D4IJs1xleNU/WRVLvKKM9B4h10/sPrq4dAPN+BAis7r5RM7HbmQJGb7bgFNEEInwnCwBi0tLWNzhTQaqY6G4NFJVjwd00vVSwLWv1ZLSzOOMeq7PPK5Yw6JSXHw4jta1sDr79caoRPBzC0k/R1cNtIfHQzDRS9RsTTdN/Dp0N/aCX26OBQpEeOnp5ASIoO1uw3wbqHWJKLhAJDq/ETlg79Vy420YJq7ns64H01FCAPSQk39fV1v6oVgViNVdm/uCAguNM8LGQ+Aw18ayV5aEdaniAMtg0ANw2GB90XSaaLB1Rqvh0Gruq1y9t/IazZZ0qk5/Sf0Nw0RQP7dFtXnd+6+DPGCZf8u3Wp2BurEzSiSi8Sv
 aAtT4bV3
 +p4zfBQFc2SuSRM5RFiaL/QSra69LrJwaMhWcoFS857UGLeVyf86oYz5BarO4UgQyO4n92d0GW7BU0sjTUtt4TaP50YOxZ7ibrSLUTyAndLT9NEz4u2cfo1RLLEELvYtvlTBYyC4burnYYCVZy4NiKj3u97fREP9X2zZDDH8KiAOUjDp+5ZwZKTSDlacq5vWGwsmqAwWd20Z4ZJCIrXN9g2lEobhOiBV7LVkBWSYyXU1cpOAvCH3ORCrQ3WabnAfknOjJBbCFIwzfVwvA7DWgh5ve7CA5C7F3KMYBl5OWvZ3Sylcyw0vCiHbarfdgHxC2lhbpBsHXz2s79lhkZ5dwhipgbcocJUXeSilwZ7NV+tbiRf1DfcZZd/+Iw2F1NHFyfAvXHUhZn+7EpcLsbR62t9rFbhN747JugS1pYVQ6ze0lWIniMbENbYvhcCHciCkm5+gT7xNx0/loiLQiMghDPh1Y4hKVhAseJDhYdM6zKgd1JONG3OWAclV+JuO49K91ZqnzWIw9dYoHgb70vVrbsktphWQr5eYUczab/14qGF0AO0QOx4HeRaTvnfrjVxcOOmhFceMyphGssYE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 14:12, David Hildenbrand (Arm) wrote:
> On 12/10/26 12:50, Carlos López wrote:
>> When UFFDIO_WRITEPROTECT unprotects a dirty shmem range, its pages
>> should become writable right away, as intended by commit 931298e103c2
>> ("mm/userfaultfd: rely on vma->vm_page_prot in uffd_wp_range()").
>> Instead they stay read-only, and the next write to each of them faults.
>> The same happens when mprotect() restores PROT_WRITE after a soft-dirty
>> reset via clear_refs, and on NUMA hinting faults.
>>
>> This is because vma_wants_manual_pte_write_upgrade() returns false for
>> these mappings, so MM_CP_TRY_CHANGE_WRITABLE is never set. It calls
>> vma_wants_writenotify(), which compares vma->vm_page_prot with the
>> protection derived from the VMA flags, and the two never match once
>> writenotify has cleared the write bit.
>>
>> The comparison was meant to catch protection bits from a driver's
>> ->mmap() that pgprot_modify() would drop. Since the fixes commit below,
>> vma_set_page_prot() applies pgprot_modify() before the check, so the
>> comparison only fails in the case above. Remove it.
>>
>> Unprotecting 1 GiB of dirty shmem with UFFDIO_WRITEPROTECT and then
>> writing it, in a VM (median of 5 boots, 10 runs each):
>>
>>                  unprotect   write    faults
>>   before           3.7 ms   157.4 ms  262144
>>   after            6.1 ms     5.5 ms       0
>>
>> Fixes: 64e455079e1b ("mm: softdirty: enable write notifications on VMAs after VM_SOFTDIRTY cleared")
>> Link: https://lore.kernel.org/r/20261112142039.907090-3-clopez@suse.de
>> Signed-off-by: Carlos López <clopez@suse.de>
>> ---
>> v4:
>> - Split out of the KVM series (David) [1].
>> - Remove comparison instead of passing the recomputed protection
>>   (Lorenzo).
>> - Describe the userspace cases and add before/after numbers (David).
>>
>> Benchmark: dirty a 1 GiB memfd, write-protect with UFFDIO_WRITEPROTECT,
>> time the unprotect, then time rewriting it and count faults. Patched
>> and unpatched kernels are booted alternately with pinned vCPUs. The
>> same test with soft-dirty and mprotect() gives similar numbers. Private
>> anonymous memory, as a control, is unchanged. Unprotect is slower
>> because change_protection() now makes all dirty PTEs writable.
>>
>> [1] https://lore.kernel.org/r/91f70794-470e-4d37-bd84-023e832f36ea@kernel.org
>>
>>  mm/mmap.c                       | 2 +-
>>  mm/vma.c                        | 8 +-------
>>  mm/vma.h                        | 4 ++--
>>  tools/testing/vma/include/dup.h | 4 ++--
>>  4 files changed, 6 insertions(+), 12 deletions(-)
>>
>> diff --git a/mm/mmap.c b/mm/mmap.c
>> index 7618e72766a5..7d2b8086f82a 100644
>> --- a/mm/mmap.c
>> +++ b/mm/mmap.c
>> @@ -84,7 +84,7 @@ void vma_set_page_prot(struct vm_area_struct *vma)
>>  	pgprot_t vm_page_prot;
>>  
>>  	vm_page_prot = vma_pgprot_modify(vma->vm_page_prot, vma_flags);
>> -	if (vma_wants_writenotify(vma, vm_page_prot)) {
>> +	if (vma_wants_writenotify(vma)) {
>>  		vma_flags_clear(&vma_flags, VMA_SHARED_BIT);
>>  		vm_page_prot = vma_pgprot_modify(vm_page_prot, vma_flags);
>>  	}
>> diff --git a/mm/vma.c b/mm/vma.c
>> index c82e9306b11a..f2f4254b1a98 100644
>> --- a/mm/vma.c
>> +++ b/mm/vma.c
>> @@ -2280,7 +2280,7 @@ bool vma_needs_dirty_tracking(struct vm_area_struct *vma)
>>   * to the private version (using protection_map[] without the
>>   * VM_SHARED bit).
>>   */
>> -bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
>> +bool vma_wants_writenotify(struct vm_area_struct *vma)
>>  {
>>  	/* If it was private or non-writable, the write bit is already clear */
>>  	if (!vma_is_shared_writable(vma))
>> @@ -2290,12 +2290,6 @@ bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
>>  	if (vm_ops_needs_writenotify(vma->vm_ops))
>>  		return true;
>>  
>> -	/* The open routine did something to the protections that pgprot_modify
>> -	 * won't preserve? */
>> -	if (pgprot_val(vm_page_prot) !=
>> -	    pgprot_val(vma_pgprot_modify(vm_page_prot, vma->flags)))
>> -		return false;
>> -
> 
> Always sounds too good to be true :)

"Almost" :)

-- 
Cheers,

David

