Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FE46606A33C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chgFdE0t
Received: by kanga.kvack.org (Postfix)
	id 545BE6B0820; Thu, 10 Dec 2026 15:20:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51DF26B0828; Thu, 10 Dec 2026 15:20:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4337A6B082E; Thu, 10 Dec 2026 15:20:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D01A86B0820
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:20:58 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 50638A84DF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:20:58 +0000 (UTC)
X-FDA: 85529192196.14.8D702D1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9329CA0007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:20:56 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=chgFdE0t;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796934056;
	b=7+FvkTms2sSaaKB7kf5h2AFURYwLk+qhKBoMx6/W6143LdBn6ks5ifTCB8gnQc5NWmIKDq
	tM/UeBXYA1kHGzagNJaxdws6E4FqRap/HkOXlGbtq1f0YMIhf9w0CO/Tdszc2s2lb0k3oA
	IQ32CQmdXeG8I/FGtTLca/rwu24tYxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796934056;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=baarZAHaG3HBXCKHJay/q3+C7cVJxcS5EZFLCu/Puwg=;
	b=cx8NgijBGqIeWuPjtWYUHFylPfLpRghFI4Jf8B+ru64O10DOG4FKaj4nRsIy8G3jCZLvyu
	Vgm5CRTlNI7FcZmZ8ivleYzZlGy/wBaEnrt5I4LXJgxYqQhPnookOGFMCI8Mzg//334gdu
	kZO07hDbTN+vs2bqA/mAnbc8ifwyBqQ=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=chgFdE0t;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0EFDD62900;
	Thu, 10 Dec 2026 20:20:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3391F00A04;
	Thu, 10 Dec 2026 20:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934055;
	bh=baarZAHaG3HBXCKHJay/q3+C7cVJxcS5EZFLCu/Puwg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=chgFdE0ti3CVV4twEPRhxokRfNvGittyct+xuywM3vst/IzjFbfCxJqwsgiXRg120
	 ysJ2sEzjnJ/1o4Lp4wrRAw2KuoQWmlP06shR6m64Ul7bIQyAuwMBCs4NXdIcGiTxKI
	 oramv6N5kp8gQl4Uc9sNHUjbCSmLafyXlFmLy9130O1/iZBHYzQ0Uj0Y7gljAoCHJQ
	 39zbIzFkOHkAtq7ZqYspS2g5yrfykX9vjYAWMETUVx8CHss+AKkRNmZNzVbMrWvoTP
	 yS1/FWtgsTTde2w31NjC9db6xh0UTyZQv+TqbOb3O9PTg3aqqErBn0zZBhws+6xbuh
	 +Y0TA+VgpBrxA==
Message-ID: <349b8861-4fdb-4422-8c13-c74ac3410802@kernel.org>
Date: Thu, 10 Dec 2026 21:20:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
To: Jan Kara <jack@suse.cz>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Sungjong Seo
 <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>,
 David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Darrick J. Wong" <djwong@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Dev Jain <dev.jain@arm.com>, exfat@lists.linux.dev, netfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
 <hrlwfc7xb57agn4nzeu3vvfyvl645kcs24qtjhbpggb3p2hlcx@tdsybpbhiyzd>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <hrlwfc7xb57agn4nzeu3vvfyvl645kcs24qtjhbpggb3p2hlcx@tdsybpbhiyzd>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9329CA0007
X-Rspam-User:
X-Stat-Signature: p9rm3aas3et81pijpwk6scgyffh5ptnb
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796934056-942858
X-HE-Meta: U2FsdGVkX18N5pcnGkqfZdXpqTOaSR8tw27uPb8rw5m8wVpHmvJiu7pJQpjA6B87HT6vbVLj2H9SoBl5LeXtDZqYyShQqNLK5PiuDPIQrz6cH4n1NsYOqCGMcF4sBihdFlIRhcxJ9yyvaPbAxnmhVw5eDo1AhCCLVqUFVLRqsfaiUnlO83porXCJq/2LPvDGJXyd0+uC2HhkUYyUNhJ85sM3gpUSXEDM6h9kmdVKFsY9Gg0aSI4pdDct+jha8ia9CayZvqSIQ6tY4qSWACdzL9SbEcM+Ny2eUTQBy3jL0BMz3kL1CjGSaVj57HS7Q5SeXncsGFOBw7zybFXiiEPepiZE1QTfPbX0rLIyKGKmEfxtvt9mzQ0zk//Hb776io5d8lg9cHCboEih5j4ZJHcIm4fpub4fugu/q9UhLUrcUvUz1ZPQFrExXRhmxirYzEbCKHNngs61fiOG0bG3wyMHYx9Mu2Sr6GT81jiTGBZBzXALWKna3De68d//6HvjpfDk2JJHWV7eBgmEFvt2FYQS4PH3Tk9Be1hybmFAYb1VSoH65/DkVeAaksKHNdNMbis4yWgMAmQDCLLWPTpt91qfuoyHBzDYPhUwuVH9/rZR0YRPKpJyBPwzVSQ/EEebcjkDNTt0eRiyX3ZMpgWJNR6t289g81GsTZdnH2r1cwZCewXjJo6C8XK/KRmu7Lu33dOSdskmI5Ej3Hl2h8aZ24q7EqHjYCpGBr1UPeG6QBSWWAci5d0EonTzOyS/TPSTW21sdTaP2gAo/wc4A2TC6zPM2S+wQzSrL+ej6X8to5aLV9NRv0P1NqdC1/SQHr6KomzoCEyHXtCnRvSa9rzVBF6GihSNoQdJdFOOezggV4jMJ6yTs8NTsSheMyUjCJUn/mAK+LqyyVrMo+Hbt6Tw+3DqL6hBpflbjoazRnPmub2vA65NNhcuEhAWk6jpy+vNRcEN1iIcAfF4SrzXH30qkSt
 uo7t3BLE
 HpHKJT7ArS0/no4jcVQ7E+Yoeewis5ablG+pjF5e2M2HKq+PLp3ghk7jcQ+4DGj8P5Ri9W2v7s74dO8YUJlV7bGdM8yxhDUS9YJiokAy6yfZfJE1Lt2zWmbkSjjBChjgV2NoExV4lOk5pUVHM14DWMqWkuthjKuw5Mg74qnHBE2r1pHUvL2ElDlxpfnshFbfWTqONOtP3xRDXN7FDWTaKFFsNEw2y6eL1jktkV2vuHtVxhLtqxyzRRoMkr+gNTrh4glc+XofsNDSNbJxtS4yd/69GpdA1FIM82psdqDhtT2fXqd+pR8wK/uEYR9jLoYCUbEVjzG/3rdvGq5N27EKdQxzZGULSAEZMkgn5agQORR4G2kYcMdd4AogOXSQxEdSwao3DveuTqP+zUZfduOo8pHUl3A0i3XHNx/u616xOq11odbXkmcspV5Gj1f0VOsUC0vTBin7UQDKl40vFGNvTtnTEPmV3jBVcei3wD3a3hv2tjm4YHx/zxXzUIZgoJjOohEHkW3qk56T5LaPPV9ejfhxNOy3+bLqIx/socfWYCXGePss=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 13:30, Jan Kara wrote:
> On Tue 08-12-26 10:13:18, David Hildenbrand (Arm) wrote:
>> When growing a file (extending i_size), pagecache_isize_extended()
>> write-protects the folio whose page the old i_size straddles, so the next
>> write access through a shared mapping will properly trigger
>> ->page_mkwrite().
>>
>> This is required for the filesystem to prepare blocks beyond the old i_size
>> before user space can write to these blocks.
>>
>> As soon as the folio is dirty, we assume that the entire folio was
>> prepared and can be mapped writable without going through
>> ->page_mkwrite().
>>
>> However, pagecache_isize_extended() was never updated to handle large
>> folios: it only looks at a single page straddling the old i_size, and does
>> nothing if the block size is at least PAGE_SIZE. With large folios, a
>> single folio can span multiple blocks beyond the old i_size, and we miss
>> these cases.
>>
>> Consequently, we can end up with writable PTEs mapping pages of a large
>> folio beyond the old i_size, without ->page_mkwrite() having prepared
>> the corresponding blocks. Stores to these pages don't trigger a fault,
>> the blocks remain holes, and writeback cleans the folio without writing
>> the data, resulting in data loss.
>>
>> Two examples where that can happen:
>>
>> (1) finish_fault() maps the whole large folio writable after
>>     ->page_mkwrite() prepared the folio only up to the i_size it
>>     observed, but i_size got extended in the meantime. See
>>     set_pte_range(). For PMD-sized folios, finish_fault() maps the
>>     folio through do_set_pmd() even before commit 19773df031bc
>>     ("mm/fault: try to map the entire file folio in finish_fault()").
>>
>> (2) change_pte_range() batches PTEs of a large folio when restoring
>>     write permissions, and can_change_shared_pte_writable() considers
>>     all of them writable if one of them is dirty; but the other PTEs
>>     might map pages beyond the old i_size that were mapped read-only
>>     after i_size got extended.
>>
>> Reproduced (1) with ext4 by racing the first write fault in such a folio
>> with a write() beyond the folio that extends the file: after fsync(), the
>> blocks beyond the old i_size remain holes, although the mapping was used
>> to write to them.
>>
>> Reproduced (2) with XFS with 4 KiB blocks: write 64 KiB to a file to
>> get a 64 KiB folio, truncate the file to 8 KiB while holding a folio
>> reference so the folio is not split, write to the first page through a
>> shared mapping, extend the file to 64 KiB, read from the sixth page, and
>> mprotect() the mapping read-only and back to writable. Writing to the
>> sixth page then does not trigger a fault, and the data is lost after
>> writeback. With CONFIG_MEM_SOFT_DIRTY the soft-dirty bits must be cleared
>> (e.g., through /proc/self/clear_refs) before mprotect(), as PTEs with
>> different soft-dirty bits are not batched.
>>
>> Let's fix it by write-protecting the folio straddling the old i_size
>> whenever it extends beyond the first block boundary after the old
>> i_size, independent of the block size.
>>
>> Use the maximum folio order of the mapping to avoid the folio lookup if
>> no folio can extend beyond the first block boundary after the old i_size.
>> In particular, using this, nothing changes for mappings that don't support
>> large folios.
>>
>> While at it, update the comments in netfs and exfat that refer to the
>> old behavior. Note that netfs_clear_stale_isize() already handles large
>> folios correctly, and exfat does not support large folios yet.
>>
>> This has low urgency, as it is harder to trigger. Still CC stable, as we
>> can lose data.
>>
>> Fixes: 6795801366da ("xfs: Support large folios")
>> Fixes: 19773df031bc ("mm/fault: try to map the entire file folio in finish_fault()")
>> Fixes: cac1db8c3aad ("mm: optimize mprotect() by PTE batching")
>> Cc: stable@vger.kernel.org
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Good catch and overall this looks OK to me except for one thing:
> 

Thanks!

>> -	folio = filemap_lock_folio(inode->i_mapping, from / PAGE_SIZE);
>> -	/* Folio not cached? Nothing to do */
>> +	/*
>> +	 * Look up the folio containing the last byte of the old i_size.
>> +	 * Nothing to do if there is no such folio.
>> +	 */
>> +	folio = filemap_lock_folio(inode->i_mapping, (from - 1) / PAGE_SIZE);
>>  	if (IS_ERR(folio))
>>  		return;
> 
> Why have you changed the lookup from 'from' to 'from - 1'? If the old
> i_size happened to be rounded at the folio boundary, we really want to look
> at folio at index from / PAGE_SIZE. 

I think I managed to confuse myself after removing the other earlier checks. Let
me thing this through ...

> Plus in this case we don't really need
> to zero anything which I don't think your conditions now detect (previous
> this was handled by "bail if !(rounded_from & (PAGE_SIZE - 1))".
-- 
Cheers,

David

