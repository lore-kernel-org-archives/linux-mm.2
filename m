Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15224606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QZdkBCiF
Received: by kanga.kvack.org (Postfix)
	id 299706B06F6; Thu, 10 Dec 2026 00:45:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24A056B06F7; Thu, 10 Dec 2026 00:45:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15FC26B06F8; Thu, 10 Dec 2026 00:45:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA6F6B06F6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:45:38 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7D8F4A065A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:45:36 +0000 (UTC)
X-FDA: 85526986272.06.F30086A
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	by imf03.hostedemail.com (Postfix) with ESMTP id 2165420005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:45:31 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=QZdkBCiF;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf03.hostedemail.com: domain of wangxuewen_ky@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=wangxuewen_ky@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796881535;
	b=o3UHPhz1IvGRGdcmwugb/sQDnvAEMAdgs9UlvH7JUEsaSPkX3vEpMbrDsPZo+Jc6Bq/jVk
	5etm9vgMmaNoWE8gkWx+c55Wl8EW14/6OFU4k4s4j7H7tRFpiruHcEWKD6dMi4PGOMBabE
	L2+uLGSRd0k8dgEbRJHPVkygIhH/dbk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796881535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uHDagD+TJmSvvjYgGZcl8atyl3EzoTb4s4mJmvRxT7k=;
	b=KDMtA8COm1quugY1gmebfIUQiagxjA8LRHLpLlofF7uWb+L1t6zJLmSwu4hmaSJzICGO+o
	itbedL6waJO0EKxyaVzi9esveRRwU5ovd9oFsRunqxI8ggc4YiKYOe4gWq+ym6mh5mOcls
	M20rfW2AvCIf+710OGoNDOQHAFMMpUk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=QZdkBCiF;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf03.hostedemail.com: domain of wangxuewen_ky@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=wangxuewen_ky@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=uHDagD+TJmSvvjYgGZcl8atyl3EzoTb4s4mJmvRxT7k=;
	b=QZdkBCiFuVfwjhixKDtay7m8sFhJdKFBxpxIRw/LxN1WNnO6v/kVt+IqxdmPCG
	fThs/iaAxiO9zH7fIzzlStu6OLvxBkutCPwHLYDmEAM28ozimhRNJUxwkg1AlTXC
	a+n2Mfc1zRwivsG5/bSUYAOqPr12tppUhJpaXq6A0Ah3Q=
Message-ID: <667a7174-8df3-4177-a5ff-0c6dd6bfc889@163.com>
Date: Thu, 10 Dec 2026 13:44:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mincore: batch page-cache lookups for page-table holes
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, liam@infradead.org, vbabka@kernel.org,
 jannh@google.com, pfalcato@suse.de, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
References: <20261209121128.2132438-1-wangxuewen_ky@163.com>
 <axlIyZQO2zdJH_A2@gremlin>
From: Xuewen Wang <wangxuewen_ky@163.com>
In-Reply-To: <axlIyZQO2zdJH_A2@gremlin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgBnNC1YPBprHf1hLA--.29502S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF48Gr1rAFWkGF17ZrykuFg_yoWxGw17pF
	Z5G3Z8tF48GFy7Kr13ZrnFqF1S9395Gr45JFW7Wa4xAas0vFna9r4Skw15ur4xAF1kCF1I
	vay5t34Dua4jvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYXd8UUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC7xuGb2saPFvGSAAA3F
X-Stat-Signature: ihb6sagq5s4fsxnephmqc3qpj4xbmw71
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2165420005
X-HE-Tag: 1796881531-635555
X-HE-Meta: U2FsdGVkX1+zBE2mkqqMGBNUKsiJPo/dGJrEWqlpfgbVx9LEmlwC9614q1RZ+M2SIZPPEE/0mMO4SkWAWHxrpA7z3ClybZAnLEJMlifH6I88+MDX/ROToYJNp5mBa+wnHS2x6FDkOGyoSuSa1g2ezkYVLMJ2IDFQCnJs6LPMqTA8/Km5qYTE+Cjc0i17PPFikm77QGg9aIQFTYyZ9afjH7Orhl9hFLXFlBv8CHKjsMIwa6VoEoGQLUTvYB2GPwGzZfEobBzdUT31Wr7MuBczUr4y74LmNYpPY4DYtThtj0I8HuPbeX82SsMFxee3fZJaK4i34BaxATRtOz3czTATNaRuLHH8EqrGmv3WwLEzz43LPiLYQtDQL9EW1J5OTTY8SkJbCoScDeK1RK+hkz4RPPZUmQRd1N+HncOylcYaQ2tx90WVKWQTQUxtBs0U6LJM5gI/v22YkJHiM1YyHExu7iMXaBE2uufyzT1JFsm76lcV0c7+UzPqELZoXAEvxD6RkKOOppXcKspUtEf6Su2aDGwY5nmCqc4wEYGAXfIkpeqmoP1SMW1AVEV7TrNEKIrcJczIGQ98Ry6zmX4l90Ovr2pNwa+eV14rYZsnT2igiv6xEzpyt5iIJ2j2/PzTR4gxvQwf3O1d9J6J5PgcBw/qc+zZZlw225YnkvcIL2zn9AbFf3QzYz7SINd2HhckyEwk2iQTSI6JytBy3hcy5H9MkBncpvYBnLMMWvH84HCpiZdPV/xggTe6Z7V3/JKEUakjWhTivqLS+Fvt9TXf5XQTM7pMSUR7t3vSzPEXUzV6Ee6ZeHf24dJcu1kKqWBK9yNZrddWW8E/bW+ab6IIrFYEFTvssYcrt97N/xfVVxJ8JpL4oM6N7mFbNpBBJl83D5IBjxqPG4vRutw1Pm/ZDPhlFUz7mE2ej/HxcwcFGlpp25ynHF38p6l/rGt3JV3X/oozm53EKgk8tzOt7y8e5R7
 97hhsOUd
 l0sUaGduQhsYwYkm3og1yt4xq+SpUPtcp5dBjmXIIV/Ko21x6vsFCgPxbbVPU74CV5k6AJJMOR7zTRdSODCLS0lKdk+HU3lQyTVmHHO81PqJUFeF4T3ZAYfrLT745lz2Zv/OWfGIKfQyPQZNiilYbwI7nIZ6V/s3jfDsNXdhViBVDxruVt89hnd5YuCkIJCUt7LHwdamL/pMskc6/MLusOWzBnNSv7eXJWVDBJoxv8TadtBCi5ney2D0akmOg386VbkP9yqnzHIukJEZ9BCCfJSX89lACgr+wyNovcGTbCNBW4P5P5GqHD/1tarpgPbvaZi5oXFKD+ktEdYBAsQixkxNCJ2jzHNgk43xVpuAoqiqawrSxOn7fGMYq9KYQNBVLR94ROVfc8c04168dM6KY0/a3oTqMfAlTya3R/B7umcyr9RSoOy08bIdzOgBESmcbNKVQoNyqot0pGdh376fYklc9nX247S2tDus6fMLZltOJL44vH0GdVkTJBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/9 20:31, Lorenzo Stoakes (ARM) 写道:
> On Wed, Dec 09, 2026 at 08:11:28PM +0800, Xuewen Wang wrote:
>> From: Xuewen Wang <wangxuewen@kylinos.cn>
>>
>> Page-table holes currently query the page cache one index at a time,
>> repeating lookups and reference operations within large folios.
>>
>> Use find_get_entries() to batch these lookups and fill each folio span
>> once. For shmem swap entries, continue batching adjacent indices. If a
>> gap may cover a multi-index swap entry, release the batch and use scalar
>> lookups for the remaining range. Release referenced folios through
>> folios_put() without draining per-CPU LRU queues.
>>
> 
> A commit message should say why you're doing something, this doesn't.
> 
>> Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
> 
> You've not said why this matters what workload actually motivated, user-visible
> effects, really anything.
> 
> In any case, we're not really accepting this kind of change [0], esp not in
> -rc6.
> 
> And the code is really horrible, not upstreamable at all.
> 
> [0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/
> 
>> ---
>> 64 MiB KVM queries on Xeon 6766E and Kunpeng 920:
>> CPU time change versus the unpatched baseline (negative is faster).
>>
>>                                        Xeon     Kunpeng
>>    Resident large folios, tmpfs        -98.55%    -98.91%
>>    Resident large folios, ext4         -90.48%    -93.01%
>>    Order-0, cold swap                  -15.53%    -30.25%
>>    Large-folio prep, cold swap          +0.38%    -58.63%
>>    Order-0, swap cache retained         -9.65%     +0.55%
>>    Large-folio prep, cache retained     +0.42%     +0.01%
> 
> What are you actually measuring here?
> 
>>
>> Resident-file results query page-table holes. Large-folio preparation
>> means >90% compound pages before swap-out; reclaim may split them.
>> Warm swap retains swap-cache pages; cold swap evicts them with guest
>> memory pressure and verifies zero residency bits during measurement.
> 
> I can't parse this sentence at all.
> 
>>
>> Medians of boot medians, 11 samples of 128 calls after three warmups.
>> Regular and warm-swap cases: eight and four boots per variant,
>> respectively; cold swap: sixteen on Xeon and eight on Kunpeng.
>>
>> Functional, folio-split and concurrent swap/truncate/punch/regrow checks
>> passed on both platforms. Separate x86 Generic KASAN and helper
>> ASan/UBSan checks passed. x86/arm64 builds were warning-free and
>> i386 mincore.o compiled.
> 
> What actual workload motivated this?
> 
> This whole thing feels like you asked an LLM to be succinct :)
> 
>>
>>   mm/mincore.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++--
>>   1 file changed, 73 insertions(+), 2 deletions(-)
>>
>> diff --git a/mm/mincore.c b/mm/mincore.c
>> index 3ed3ce06adf2..41b0fa69fd63 100644
>> --- a/mm/mincore.c
>> +++ b/mm/mincore.c
>> @@ -9,6 +9,7 @@
>>    * The mincore() system call.
>>    */
>>   #include <linux/pagemap.h>
>> +#include <linux/folio_batch.h>
>>   #include <linux/gfp.h>
>>   #include <linux/pagewalk.h>
>>   #include <linux/mman.h>
>> @@ -136,12 +137,82 @@ static int __mincore_unmapped_range(unsigned long addr, unsigned long end,
>>   	return nr;
>>   }
>>
>> +/* Only used for page-table holes; single-page PTE lookups stay scalar. */
> 
> A single AI-sounding comment...
> 
>> +static noinline_for_stack unsigned long
> 
> noinline_for_stack?...
> 
>> +mincore_file_range(struct address_space *mapping, pgoff_t first,
>> +		   unsigned long nr, unsigned char *vec)
>> +{
>> +	struct folio_batch fbatch;
>> +	pgoff_t indices[FOLIO_BATCH_SIZE];
>> +	pgoff_t index = first, last = first + nr - 1;
>> +
>> +	memset(vec, 0, nr);
>> +	folio_batch_init(&fbatch);
>> +	while (index <= last) {
>> +		pgoff_t batch_start = index;
>> +		unsigned int i;
>> +		unsigned long done = nr;
>> +
>> +		if (!find_get_entries(mapping, &index, last, &fbatch, indices))
>> +			break;
>> +		for (i = 0; i < folio_batch_count(&fbatch); i++) {
>> +			struct folio *folio = fbatch.folios[i];
>> +			unsigned long offset = indices[i] - first;
>> +			unsigned long pages, count;
>> +			unsigned char present;
>> +
>> +			if (xa_is_value(folio)) {
>> +				if (!shmem_mapping(mapping))
>> +					continue;
>> +				vec[offset] = mincore_swap(radix_to_swp_entry(folio), true);
>> +				/* A gap may belong to a multi-index swap entry. */
>> +				if (i + 1 < folio_batch_count(&fbatch)) {
>> +					if (indices[i + 1] == indices[i] + 1)
>> +						continue;
>> +				} else if (index == indices[i] + 1) {
>> +					continue;
>> +				}
>> +				done = offset + 1;
>> +				break;
>> +			}
>> +			pages = folio_nr_pages(folio);
>> +			count = min(nr - offset, pages - (indices[i] & (pages - 1)));
>> +			present = folio_test_uptodate(folio);
>> +			if (count == 1)
>> +				vec[offset] = present;
>> +			else
>> +				memset(vec + offset, present, count);
>> +		}
>> +		folio_batch_remove_exceptionals(&fbatch);
>> +		folios_put(&fbatch);
>> +		/* Swap entries can cover multiple indices: retain scalar lookup. */
>> +		if (done != nr)
>> +			return done;
>> +		/* A folio ending at ULONG_MAX wraps the next index to zero. */
>> +		if (index <= batch_start)
>> +			break;
>> +	}
>> +	return nr;
>> +}
> 
> This code is utterly horrible. No thanks.
> 
>> +
>>   static int mincore_unmapped_range(unsigned long addr, unsigned long end,
>>   				   __always_unused int depth,
>>   				   struct mm_walk *walk)
>>   {
>> -	walk->private += __mincore_unmapped_range(addr, end,
>> -						  walk->vma, walk->private);
>> +	struct vm_area_struct *vma = walk->vma;
>> +	unsigned long nr = (end - addr) >> PAGE_SHIFT;
>> +
>> +	if (vma->vm_file && nr > 1) {
>> +		unsigned long done;
>> +
>> +		done = mincore_file_range(vma->vm_file->f_mapping,
>> +					  linear_page_index(vma, addr), nr, walk->private);
>> +		walk->private += done;
>> +		addr += done << PAGE_SHIFT;
>> +	}
>> +	if (addr < end)
>> +		walk->private += __mincore_unmapped_range(addr, end,
>> +							  vma, walk->private);
>>   	return 0;
>>   }
>>
>> --
>> 2.25.1
>>
> 
> --
> Cheers, Lorenzo
Hi Lorenzo,

Thanks for your review and feedback. I ran mincore() microbenchmarks,
but did not clearly explain the motivation in terms of an actual
application workload or describe the measurements well enough.

I also understand that this kind of optimization is not appropriate
at rc6. I'm very sorry for submitting it at this stage. I'll hold off
on resubmitting it.

Sorry for taking up your review time.

Regards,
Xuewen


