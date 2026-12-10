Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE1C9606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aaV8eT+H
Received: by kanga.kvack.org (Postfix)
	id D2E996B0735; Thu, 10 Dec 2026 02:51:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D06A56B0737; Thu, 10 Dec 2026 02:51:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C42D26B0738; Thu, 10 Dec 2026 02:51:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A3DA96B0735
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:51:00 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3A6F91C3FB5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:51:00 +0000 (UTC)
X-FDA: 85527302280.09.C1AFB01
Received: from mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1E58340003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:50:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aaV8eT+H;
	spf=pass (imf01.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.104 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796889058;
	b=H3aqWdwfOIxvWPZg97N+Wrdl6h3A5iTzga6uau96x1vewtHDKBkmSZHH/7JF61jkmQKbIA
	v8v6qtIC/NAJj6i6mI8/wLzKKWYoFedy8I4BNE2ymh4esT9PQlDk+Nj0f9Pp9CZ4XQNgjt
	/chBKrP69q6z1pj4l1NGBQzHK79Y2+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796889058;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hK3UEDVC+qmLpd5RgWucQ9+MKufHJhZT4+kuCvyXaRs=;
	b=Z6NIsTYGcl694OiEWFiyYH1YER5co5KyZBzzfotkaH9cz+CTG54LvbTB51th2Y5AWRoK5X
	qA55z3t1zQ8Lr8n6g24dK06XRmuISFcfsugVaFJlMzaXPTko9dPZXuAevYNCAGAH+r5lEv
	0Y4u8BjrWuhnfXc+JSlF6AC+WnRnYwk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aaV8eT+H;
	spf=pass (imf01.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.104 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=yBkq24ScVplpLG5YV9M5vsNnydg6wdDYiD6lG6r0zFM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796889056; v=1; x=1797493856;
 b=aaV8eT+HiEclTMKB63q5Mgy1q66+OLBTT+XaiEtApr/dcAwNakIJ7PJT1PR7N90gIPYsk53J
 NiziPSNyqVQINaUQKj8UlZKTW3NWJ8rpWPOnlXjZj592YTwJ75ABrvEvPYjuduCQ9uWtFqSfXIF
 ekh34+R4s2EQZLjasRRZBYfA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4f5dd82a3945d9e5;
	Thu, 10 Dec 2026 07:50:49 +0000
X-Mizu-Trace-ID: 4f5dd82a3945d9e5
X-Migadu-Flow: FLOW_OUT
Message-ID: <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
Date: Thu, 10 Dec 2026 15:50:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev,
 ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com,
 usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
References: <20261209020219.509452-1-surenb@google.com>
 <20261209020219.509452-4-surenb@google.com>
 <sashiko-outbox-257902@kernel.org>
 <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1E58340003
X-Stat-Signature: z3w3wcy67u3qfzyns46uiggmrkw73ssb
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796889057-59181
X-HE-Meta: U2FsdGVkX1+JEFo9h/5faHPfgPwj7/aT9XT1wOX4PZdMeEFPsxc3GCZ32V4rLmo3mDS7aXONy6AW2BTAx9aQlFeusl0l1hLm72fCCQpfhDSYSEpidK8q2BttHcxhffg7LRW0VZ8c/jqtgW+tV0zsVspsjium+WMXIPQIAbv/O/t0pGlDPasKmJ9Uh1KrtDXmuec0dHPQ4yIrZT9CEoFLFZ6RBRVguBdphUzwzVNhn7T4AZXqYA7bu7S6x84WOcuecPwHd2mZ9A6OhPvjBahBnZjgOF0Cy2NkhIhlcpHrfYbsM1mIi59TKox02yuqKvT+I9yxXDPp0qsccPh9Iemj+LKeGM6eA+lGXh7wQnVVzKbDyH7hf/ARJ0/fcTKz1Hr/HRELgNbIzUL0a93c1motVL7TffArlggRx7ggLtGGOFyHExNd5qdbP2mcn7CO/2ZGbMXPHo/EEKWabfF1k4qMke4FANJrLpL8cBtwfzH8DKqJlGSMdQ63bkUKmpqdGudmf/7+NDOTvivSyWco8Q0HR6LnjsTGIfynlHHAC8gZ4Z3GGZ1eBOPQ1ALQ1HEMB6lXqQJiW2jDDlZa0c0Vgxxfv6MW/xaAgaJfHdJTRmZzSGCCCQTQf3WhZBqJxzc/ayaPzWPtCyN1S5psXV91Mjd8lP4BbDoBvJp2P7Go3jzsBq91iyRcOtVOYAqJmSDAsnhsIcn2dnEOyM4gLKXXvrh7/Tqi35pT1UNpScROMyTIg3cJAihxPz4GePLizv6D6mUM9Ivo7xoK//ca/B2qvktYG0KtCONvhPheoXdasUHC/F5DXihol1MdAV2HVt2xORNTqR+PcrHvSu6ppaWkCyxP0CxMB/iMLyx+fTVdUr9CTJchJs+Cfnmwf3g2wSYAGZxjtq+OQofFLB15hQE2WjYx1msklFiI5FsI+MHMGxgE2AMQHEiTkGjAl5nxxTBBJHwKJuPWjpjDQDQ69YA1z3n
 AXq+AmvL
 +Rb8RRWgJzskj68lur/vzF/BzRFJyo5NQrTfKTyiZZsmsAHKkZIEBcq4Wp0e6aa0mpRR3IwDkj5c/KgONfj9gyg865au5YP6eE/CkTC2i96hBXE7ofSRqcgEj1MR/WuDqVLfsXXldAE0oSi0rmcza6QStVw5kiW1oyLXnUsZ8JeWrd0YJwSVDu5kwXT5i1AJKngNNGdmM0jU9UffAImHKd/RsqBX4LpBpHblF9wg6TWtcV8CwMsoL3M69FLB6Fc+u38+7K00uK6JkWubMPKYaGTTD1pabAEoZHTqdi5YY94Y7mhTdAbmrRr1JhP8Bwtc49E7FQTlutVR+Q8+10LGOEupyhX+QeFWScT3UL/ZABWwV4r1WG9t4eOdXQpr4f80jvlnVvFy/GO02LJbEgZYl8ahzsxvvmoJc1xvTgOkm7ioHDxhM3mBtGdZwVmukyA3c5bE+b8ESdpd4hzesDqefGZ3gZhipzC4YI6eKGyU2qnPJgj/ag21aLmW9gd8gGed/Cg3Q79TJEHBlHlitfdoLNEhOLQxqp1hk2HpnLsHGSqRpTJx+B4OOf5mDXkUXGBQwYrba+12dN6CUa+Co0UEWL1yLIk2uJ3LIhO8izI4rlejTt+KE7y3cFEU7gx31Ox6gvdiex0xQUxiuiviV/y7V5zJXfmc8Sq2o7/Zu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren 

On 2026/12/9 11:05, Suren Baghdasaryan wrote:
> On Tue, Dec 8, 2026 at 6:43 PM <sashiko-bot@kernel.org> wrote:
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
>>   module strings
>> --
>>
>> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
>> Author: Suren Baghdasaryan <surenb@google.com>
>>
>> mm/show_mem: avoid unsafe locking when reporting allocation profiling
>>
>> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with an
>> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in contexts
>> where unlocking the rwsem is unsafe.
>>
>>> diff --git a/mm/show_mem.c b/mm/show_mem.c
>>> index b938cbcd774a1..503c94faa0c00 100644
>>> --- a/mm/show_mem.c
>>> +++ b/mm/show_mem.c
>>> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
>>>       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
>>>  #endif
>>>  #ifdef CONFIG_MEM_ALLOC_PROFILING
>>> -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
>>> +     /*
>>> +      * Prevents concurrent reports from interleaving. Use an atomic instead
>>> +      * of a lock to keep it valid in any context, including hardirq, NMI,
>>> +      * and on PREEMPT_RT.
>>> +      */
>>> +     static atomic_t mem_alloc_profiling_busy;
>>>
>>> -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
>>> +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
>>>               struct codetag_bytes tags[10];
>>>               size_t i, nr;
>>>
>>> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
>>>                                                 ct->lineno, ct->function);
>>>                       }
>>>               }
>>> -             spin_unlock(&mem_alloc_profiling_spinlock);
>>> +             atomic_set_release(&mem_alloc_profiling_busy, 0);
>>>       }
>>>  #endif
>>>  }
>>
>> [Severity: Medium]
>> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
>> use-after-free of module codetag strings (ct->modname, ct->filename,
>> ct->function)?
>>
>> Previously, spin_trylock() held an RCU read-side critical section across
>> alloc_tag_top_users() and the pr_notice() loop (disabling preemption on
>> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_module()'s
>> synchronize_rcu() until printing finished.
>>
>> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
>> dump_header() has no RCU read-side protection once alloc_tag_top_users()
>> drops alloc_tag_cttype->mod_lock:
>>
>> CPU0 (OOM dump_header)            CPU1 (delete_module)
>> __show_mem()
>>   atomic_cmpxchg(..., 0, 1)
>>   alloc_tag_top_users()
>>     codetag_trylock_module_list()
>>     ... collect module ct ...
>>     codetag_unlock_module_list()
>>                                   free_module(mod)
>>                                     codetag_unload_module(mod)
>>                                     synchronize_rcu()
>>                                     free_mod_mem(mod)
>>   pr_notice(..., ct->filename,
>>             ct->modname,
>>             ct->function)         <-- use-after-free
>>
>> Because those pointers reference string literals in the module's
>> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
>> leaked allocations, causing a kernel paging fault when pr_notice() reads
>> them.
> 
> Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
> synchronization role here... Let me think how to fix this in a better
> way, so that synchronization is obvious and not hidden.

Yes, I actually have a similar case here as well. Maybe we can combine them
and find an elegant solution?
https://sashiko.dev/#/bug/linux-69756363-bd2b-478b-b5b3-fd6eef91a578

Thanks
Best Regards
Hao

> 
>>
>> --
>> Sashiko AI review · https://sashiko.dev/#/patchset/20261209020219.509452-1-surenb@google.com?part=3

