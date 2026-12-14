Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49AA2606A331
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hK4pzI2O;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4br93pSS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TvCqAHgm;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4B5U/pR3
Received: by kanga.kvack.org (Postfix)
	id 6266B6B05B7; Mon, 14 Dec 2026 08:43:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FDED6B05B9; Mon, 14 Dec 2026 08:43:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 512FE6B05BA; Mon, 14 Dec 2026 08:43:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2CE6B6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:43:45 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AFA33140398
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:43:44 +0000 (UTC)
X-FDA: 85542706368.22.63E1F7A
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf23.hostedemail.com (Postfix) with ESMTP id 80330140010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:43:42 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=hK4pzI2O;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=4br93pSS;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TvCqAHgm;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="4B5U/pR3";
	spf=pass (imf23.hostedemail.com: domain of clopez@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=clopez@suse.de;
	dmarc=pass (policy=none) header.from=suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797255822;
	b=jigiQQ4jgnEjy7/HTLqxn21ttkC/COBsJp0Qfj6PTOn8/KSnGpqQRLJGg0L/3Uyr7P5qhD
	ekNmJGGPGV0fl7sc0AnzWD8Sd1sC3QgzcsQXsnl0eFf5aWgBS5/ZZm/surx4QR5Dx3mN1m
	H6QoyJI+WgkFWHSUOdYOWYzbab3xQ3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797255822;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=AiBMYWVoSeS1+HWyaLS85R9q/sGgKm5XSUxI1ANUreCrXkQTud3J5VxD7whN2nSGuVB+6j
	m2vvb6YcT3PFLv/PSyNgzKVCrgTNyY3o7ERxkEyMsxJOrakiNffBlZ4+Z+PnexFeT4IaJp
	Afd1XrWuF5U+/ZMpPgo11ZgriM/oF7I=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=hK4pzI2O;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=4br93pSS;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TvCqAHgm;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="4B5U/pR3";
	spf=pass (imf23.hostedemail.com: domain of clopez@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=clopez@suse.de;
	dmarc=pass (policy=none) header.from=suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E3FF81FB72;
	Mon, 14 Dec 2026 13:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797255821; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=hK4pzI2O7+u/KD7S6Bq5IhkkzXBrbciviilEhz9LgBnB6BSEUHzqk7bMI1oYOU3mGB96qA
	aHGTOWD9AuNF6TZFBTu1ICuPHpcRFG1ypwN2YPI2XFV8eD6zrVrzn03j0mLTZXfrqqo7L0
	BXFF4dYD3Svsn4mOADjvgHd6wZr/01M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797255821;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=4br93pSSFuTqhyNi95QLnGQGdn+JR9FLFYabebLDz6tGCbSLvfm6v1lziTK9laIDz5/M9N
	Ag9eBXlDjD2RcGAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797255820; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=TvCqAHgmQuuoPIJcfRCHqTwUGP3/fqcebBQnJSS+EDKOegBWidDy/8T/mNNOb8tbg9CG1w
	/i3IOyuB8fXm5YcAmOMPdTvI7so8tBIY/Cz0pOYN6OO1KskZ99TgRLRYwTaVI4OVPbjpwf
	b/f5r34q1e4OhN8s/LJH+hRud3nambc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797255820;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=4B5U/pR3r8fLqhZKmEYbZjPxqncfRCt9zAyj/Foyf9Y0IX6FowtiC+GWuU+a4hsCl80c0t
	S7xqOd2fr20QZ9Ag==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0CC6E13353;
	Mon, 14 Dec 2026 13:43:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DsYGNIvyH2s7CwAAD6G6ig
	(envelope-from <clopez@suse.de>); Mon, 14 Dec 2026 13:43:40 +0000
Message-ID: <a9b4b6d2-b530-443a-b49e-04ed01518bfa@suse.de>
Date: Mon, 14 Dec 2026 14:43:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] mm: avoid write faults on dirty shmem after unprotect
To: "David Hildenbrand (Arm)" <david@kernel.org>, ljs@kernel.org,
 akpm@linux-foundation.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Peter Feiner <pfeiner@google.com>
References: <20261210115008.623294-3-clopez@suse.de>
 <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
From: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>
Content-Language: en-US
In-Reply-To: <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 80330140010
X-Rspam-User:
X-Stat-Signature: rrpfkmqa1cm1tm93848srmm1juhwfep3
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797255822-872043
X-HE-Meta: U2FsdGVkX1/yfpNSqPhCkB4/kdlh7szeyHzFqAGW3X0MUcyqujEpMZfvpmfJZCJxPrEWrl7euUqIiE5sdHIf4ENg2OZWym7hV9Te1fBF1xrswAxm64HFMpox24FWhNpuyXu2xajljouZG8ZrIAncGWEdjZyCO2hJEEV5/voVr4HHKTcaU4s+Z9EX2oEYq78Ykai/6KogRhapK5uMw9YCAp4NRfiJ2tBukJ/AUbXgw+TOe+ZcdGWQZ/lTV8BBAwzPGwMlYrnt2IJJlLfxuVLHI9QQRyPOJ/1TyyDrwJ6oNMbrKUWLqOutC5BdorJFSzYgjynGu1xDD622XX9rATBzknkimQMpqKd5s65KFQNs2EBG5YY0PKFqSUBCKNRLwGl61cRfgxg1bX7QZ6eY68leaPv/q4KT1NxFk6wH4+JUL9hmq9d3qeK3KS9ZHhVbdPSNuifxJVf40FZNq8KeWS0hfP7Y4Fka8FwHw61V0CXcVX0QtcOi9PeK+jKooaYVhr2ao5Vc5tcKdKg07SaTQPRj71aSLbucCkC5E0DDUMTjS1f0u9XQIUqihIh6q3hOVe6hUiSZqoK5T/G51BIfExCQnbaq4QZFLyvIixFJ961vI3u0qpZnyDIbswEkN93o4JSnGAffNXKD6tCLuZNgj/OkELShJqNnCxcxFTUYryzHq1Dwg85ex7Tvn24ljXsGZLse+BhfO/KkOmybBqczzB7m99S/d6cRBlfueqZzJWIR0wOAOqZyihvL9xW3IE5RJX/WphAgxFzg7LFe0gVLD2IZzQt31BGuMQncEu4gAEe7Ltp5Crd5lihVNd7412uVcemT4U3e2wEHi4QceCImJae/synJe8vVCqWT5czde5VwHnlMW/u89rNbrriWrQM8I7mWcyaGaud7SBjMrjDNwSrGQqoSSLydLQ926myzrNK/iHuFQ9gxi8gljXL2dn6yLghEHrQlV3h2fUr+Gy6c41q
 nZsP/qG/
 r56HQkozquuongJWSNpPGVDa8+pR18dJUrximUdKZRK2MiWJSRK6w82Bpw9TSLEPePFHVmypHPrCyLv9c0gcJ9Uy3h+4DHPp2Hf3hVOv3dt9V6EJPpyobw6jwqZVE52aXBZwWRDnHHhFFldLnBjhOakh/5VtcrZ4oxGoXqpYAEOWhPbtKcGOXLXfjj0iUbKAj/qb9eNaROgFDhvP3LNCjOovbxCAbTQDJTbsPXk4PJ/sBkw7zyzlr7riJkJynpiO/mrpLj5AYOLq58zlPdwobi/vZRw2j8IJ0SLsBNQp9Z+h+UHzePdrQjW6SIlJPQmJBGoDDdtZ1I7wQ4cOt0V74F+Psa0ZCbLkbgRnZyAld11ZewanoaX430jf9ZDZ2Nc25WKiUczqA7n+ic6beijS+IY2e7Twyjo4GIVKlyfBRTt0KioYH7bolT18fx0A8tIqNbgnRKv6oDNWv1/Vvt+aggkm/8ltFncyACPKTDKmJvpdTcNIdv3Kep//LKKv0nlt5Tc50nC5lfLwXoKWOMt8zHgpxA67vahDhc6oE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 2:12 PM, David Hildenbrand (Arm) wrote:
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
> 
> Do we have any history on why this was required in the past and why it is no
> longer required?

The check was added in d08b3851da41 ("[PATCH] mm: tracking shared dirty
pages"). Back then, enabling writenotify replaced vma->vm_page_prot
without preserving bits from f_op->mmap() (e.g. caching attributes). To
prevent this, the check made vma_wants_writenotify() return false for
those cases.

As the commit message says, the check is no longer required since
64e455079e1b, because vma_set_page_prot() now applies pgprot_modify()
beforehand, which: 1. preserves the caching bits, and 2. makes the check
always pass for that caller.

The patch fixes the other callers, where vm_page_prot doesn't match the
VMA flags (because writenotify cleared the write bit or because
mprotect() has not updated it yet). The check mistakes these for a
driver change, preventing MM_CP_TRY_CHANGE_WRITABLE from being set.

