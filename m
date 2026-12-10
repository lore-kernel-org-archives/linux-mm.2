Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5752606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EYaMzpf4
Received: by kanga.kvack.org (Postfix)
	id 174B86B05D3; Thu, 10 Dec 2026 00:37:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 126036B0660; Thu, 10 Dec 2026 00:37:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 062056B066D; Thu, 10 Dec 2026 00:37:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D3FC46B05D3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:37:17 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5D1EBC0671
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:37:17 +0000 (UTC)
X-FDA: 85526965314.04.D1E34F2
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	by imf14.hostedemail.com (Postfix) with ESMTP id 289E710000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:37:11 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EYaMzpf4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.185 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796881035;
	b=UKvtKTB4tcmTIQ6jI3nsOhXUFN1OzWzCnezcYoxEvodXhL6Nd14ymkrHMCxrUXpWZGGTkX
	WR7Km5YriqwszkmiQW6H8moJbZp+W2BACI5S9DQJBH3H8A0l1pNqiDCnqLC5983ldmQsFS
	/oSBvD9Gt3yHgbdT8kHlVZvV2CD1R2s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796881035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ubMt5skqBTEsiTlQS/2esgEsVGeIyWnpJpsWtuGYfoY=;
	b=GiMADwVT/SDs4QO2V/Y3XaGt57ES3ZF3auXlbXfuZ5I+J/51ilWHW+/yY3LFRpMHcVY3FW
	yAH0IBEwLk8GmY2FfeBzvgmXsEDuOW9MRLrU8RjUxDKJoK9gm2hynrhEQyVyfyp1yZC5zP
	XEr2IAa5K+oLHBEFXBMZBYdP6FYnXwY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EYaMzpf4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.185 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kKeLvKbwG4S4xbpa/VZiE3T3OYVYNb9hZaXH4NXX8Pk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796881030; v=1; x=1797485830;
 b=EYaMzpf45RLFaSfqJQdl9vKmutHTyADlN7E+gSrk4eofev0tXjfk/v++h88zwR/7IIONnGOl
 IagP9crKMYlUv85BShS/uf6gKVxayg6rHk+9NEE4vnlFnK5tmeQRORKa7t7+FusVQlLO/E5QHTx
 3qjCJXeQ8wEDWcv3xbkJqFCY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 674fcf154d1f6109;
	Thu, 10 Dec 2026 05:37:10 +0000
X-Mizu-Trace-ID: 674fcf154d1f6109
X-Migadu-Flow: FLOW_OUT
Message-ID: <f88f31fe-e405-4b58-9acf-b6b3e701c837@linux.dev>
Date: Thu, 10 Dec 2026 13:36:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 01/10] mm/vmalloc: allow the vmap unmap paths to run in
 atomic context
To: Alexander Potapenko <glider@google.com>
Cc: Suren Baghdasaryan <surenb@google.com>,
 Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-2-hao.ge@linux.dev>
 <CAG_fn=VE4OEzL=qVa4xBzrDmOVxWcGSV8SUep0cobND1eBtmTA@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAG_fn=VE4OEzL=qVa4xBzrDmOVxWcGSV8SUep0cobND1eBtmTA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mhmcmmdiox3dpjfc9556p3fuskyuxax1
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 289E710000C
X-HE-Tag: 1796881031-177269
X-HE-Meta: U2FsdGVkX1+EM37XjfMH2Imz8QFNIHyJ2mhJG9wjqcbOO7dRmr7mGALaKQcvZTRxOo/u7HkUWOmlu0XFtXzBoHaS2XbUJaN331ZRW6vcwVS8wOOTIG4lz9+5U7m01ASz5Qo0PxfLPljzfNFzJgql4d1PO7jJw5ytpsJF8rxO+F4GMYKdoulsJ5b81OciGrbjHEaNH98UPB7WtkTmruoKv/7i7xBHDHjW9YBpq1h5/cGvOCHXnWFfcjsxQvBW+O3gz/TVGLgLx061yln6TvNi8mER9Bs4KaIsp3rsWI8syDd2jR1FUGp/4ETN0RIzL+lbiPAStXqq2nUIMdUOyBKUVojUHielIhK5H98vjcCfR+MireJwtrKdwjWXv3peFSSd2GN6QyjRYlXw6TP9ujCUyVXYyM1ZuP/bzXoQHSt4zCCDS30UzBhrnqEhMjUYfoMFWT4JRwB2t5atN4oY6aamyD/veTiE9uKEcgsWm3JD7xhJKrH9yy0lzLkC0us+fjzkBvlVX6DDr2WlrViHP+RA028ODVmM2sXa6vbwuHpDB36z/wx4AOcHbPxiIN1af4LfxLtRPgMsE1c+1kN/dXZPT8SC346NcgqFR1PwM8f+jGmzJHtIMAtugzmAog6oTbyF2ICwfTGEaTZCX56jYi0cv/EC0hii6eRwAPad+LpVSmXncw+a6SZOrK3qkjX8l8z5IJKC0kRLb8Q/tB9rjVfeNuiA/fbi8fhHzZC+8v+TaaRF0AXItfVHj6DJnxulOB/YvV2uYWdTATHb374OT1w3kgD/6J262wkH/2hck6pa/scfcqz+ZdPrcGlUF5FToXCgzJWmunSeAeJin7cO7dS4ugh/+35IeZnOEKIUEAO50miEEhcWcw2LxTQFZL41QT4FnkQm+96JIknQLQG0TnlLLr/IpkVwqJtbrzfQ3+fHZedCRkRSyUEtYk1cFaFyMPfchBw8bbS4VtiCyO4drqY
 NUAKTAsC
 NIGqKGu75n6aiVDPg8TJsh4Z5pXkIOImykOUOqaLL0jwMuXEBTnm61GBtFw0h8ae8JojVNmW6uUH0S97E8d9gL95RR+Qdo7eEy1S1l/bPuJAkNX5qU4ZMhF1yOMLw2LAKdgJXys8T/ihNm5PxTzUgbdlP4wNwcQAnMQQBaWhdJT/RHA/K9xUmK79C68d0JesseqTWndRvLMLVzJe5P2eqm7oPB7MSGL+QJIqXLreltFJE3MxPoEypFNU5XkUW8XX7rpEAudb0PGuetWLjPyZNisazwJUbWULEnx2v75OLS145srVJaC/I1QIinAaxQhhIgB2rGHZA5wiQ9+AvLCD5SDl5HPHeLjwHBobL8piT6jN1eM4HWw/N74a1e6P84/xEr4HH9NrAn9KAhejs0/df6j1MVisS4e1I540TL/FED2zqqBOAnrOfoZnmpQq5UtsJgChdMrVhVCJoM4/GHYRCGOJSG8+yJBFWHFmUQhnkL5y0LniUKCj4wwfHWATjIakL24uBzveKeJk/DyYRyweDuYtTofE/VkMqTrKT+ipConS1uLWDCbBshwgTwDiaor/prfe7rhlaOljbIOekG6mpjMIm647sR5g9NKxt3jl2hTyttgNGiT5VhF/xrLua/RHMNzBJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander

Thanks for your review.

On 2026/12/9 21:58, Alexander Potapenko wrote:
> On Thu, Dec 3, 2026 at 10:27 AM Hao Ge <hao.ge@linux.dev> wrote:
>>
>> The vmap failure paths can be reached with GFP_ATOMIC or GFP_NOWAIT
>> since commit b186a94227b7 ("kmsan: remove hard-coded GFP_KERNEL
>> flags") and commit 8da89ba18ed4 ("mm/vmalloc: handle non-blocking
>> GFP in __vmalloc_area_node()"). An undo of a partially installed
>> mapping has to run in atomic context there, and the cond_resched()
>> in vunmap_pmd_range() cannot schedule.
>>
>> Give __vunmap_range_noflush() and kmsan_vunmap_range_noflush() a
>> can_resched argument and skip the cond_resched() when it is false.
>> The existing callers are on sleepable paths and pass true, so nothing
>> changes for them.
>>
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> 
> I agree with Sashiko, we need to CC/not CC stable consistently here
> and in patch 02.
>

Sounds fair. I will remove the Cc: stable@vger.kernel.org tag from patch 02.


> For the KMSAN parts (but see two nits below)
> 
> Acked-by: Alexander Potapenko <glider@google.com>
> 
>> @@ -152,11 +152,14 @@ int __must_check kmsan_vmap_pages_range_noflush(unsigned long start,
>>   * kmsan_vunmap_kernel_range_noflush() - Notify KMSAN about a vunmap.
> 
> While you're at it, can you please correct the stale function names in
> the kernel-doc?
> (kmsan_vunmap_kernel_range_noflush -> kmsan_vunmap_range_noflush,
> kmsan_map_kernel_range_noflush -> kmsan_vmap_pages_range_noflush)
>

Ack.

>>   * @start: start of vunmapped range.
>>   * @end:   end of vunmapped range.
>> + * @can_resched: whether the unmap walk may call cond_resched(); pass
>> + * false from atomic context.
> 
> Optional: please indent "false" below "whether".

Ack.

Thanks
Best Regards
Hao

