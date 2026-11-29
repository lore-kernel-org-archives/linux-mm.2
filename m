Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF82F606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 11:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wavyXN9Q
Received: by kanga.kvack.org (Postfix)
	id B711E6B05B0; Sun, 29 Nov 2026 06:21:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B21D16B05B1; Sun, 29 Nov 2026 06:21:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A104C6B05B2; Sun, 29 Nov 2026 06:21:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7580A6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:21:12 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C6FF914061D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:21:11 +0000 (UTC)
X-FDA: 85487915142.12.8DC574F
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	by imf01.hostedemail.com (Postfix) with ESMTP id DE3AD40003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:21:09 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wavyXN9Q;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795951270;
	b=0gNWhkH3+eWSK4jBqIS+obqptbZqMP/hmHNX2Br5sN9n6+w3oETgRKYg10UpYqhaX20QB1
	H0pqx1mK64dF18wgNOLe+h2aX0NW75vjzljJZjIYbUN6Mr1EegKXVLoNNSl4k1qiQPCzuU
	e7/Pl92NTQJGF5rl0ddR8xedZA8eBeg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795951270;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
	b=1u0+cc8HbWNljgLUGv5DVnHhaqsJdxL+UWRORwOTesAukMnfJ9EbdD/0osZvoo93gZsBxu
	5E2Rx9vE+aIo6sC1mOQoZrQEMitGwFun/JIhHH6mNpcasuUWaSCuH//u19NhWwl02JZslO
	Q1GKbMwmmo7Ku//NCYw5ZpNs0BuY+Q4=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wavyXN9Q;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c51373ae637so572130766b.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:21:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795951268; cv=none;
        d=google.com; s=arc-20260327;
        b=cC561VNdb7BQ3Fosjo0WguVUFSNHR1aKB1GuQyS/YVG9edkkzW1pQ4vwaYhxUTynfU
         BkgjssJhosmc/MBYu1Hv6i1ZeCVNSY54Ah4fLSH+MTDkA/Hcl5cQLCQf3jhIGkTMBAtz
         iWTXQDINguNHau/ibgkxS2iNuNB9IUYgBonMQrKP3k6Fb3qoE8w45wMZyiaLFUGLWGw1
         Rg2Iz1TuwIkG4Y9H1HIz2fpUEDQaoiA7Ja48esZXRlWaqSQjqDgvk93kv7v6idWeOXFN
         WGei+HaOH+gj4bOyH/AMSkETXblTSxqzDpgy/QH8pNhWnXDk7xiyGyvbCTArvlXMn79g
         mswQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        fh=O/qOzuEOnWamjiaOsMyb5EEmQKWKQmh8XJIHJQmUtyk=;
        b=GNF4jh1yM/p5xftg8VY0aioufW2l1WTnqVmvZc+hTreH1S7k6bN9VQuXPSdcsySwYy
         mOOtQIhfhisutXgk/zwmoWOI1vEjtFJT6ljaq6pJxNyDaBNW5KoSCuvGIM4ldQDBpTOk
         6by1geqZxRZVXl6bn/cII/G975B1tF4orHvl5QsCIQwOQ7mbPSmIw9x9hG4GIjIZIGUk
         19jDKFTyHnqEU41Eo4RAr6FmqIFv6SpUX7lmfWRKk4R7YoJOHfMDEkxD8/sYoRYkryPx
         nqkKoXCiZ03z/ppMROgsNL6S5bfvU0ZK8h3XFoKEyH0kRDriUoeFvf5ML6zOvTrGXx/3
         i+5Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795951268; x=1796556068; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        b=wavyXN9QYD8XhGVpQtfjgA48Nzt+7rQOPt4lvD3Ysu4qMVOZMOE4MB10oNa0Nb1Rio
         paRIupdyJ7kXvDEyStLsHVZcToNXneJ7V/fdqroMpXMcWzu05PleX5UP2J/Ul5wHee69
         iR6wOSgLA1E3A0XkUOsf3X1ETbSjS+Chc3Wp3aK1s/C2H0B+XwLBV0KYTaYA8kCtT+8g
         6QqWTQ/gK7q8ZRSrjvSVvV8Sm2i/1UQb4iXbn5HjXijKVQVQS+r9w2FJXmkECFokg2Z9
         UcE7pETf67lDnxNNIlhXf1oQ3Jv5vEedK1CkIP7rYiWmeVcb0WYbLwtVoVY+EAnwFDpl
         xAyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795951268; x=1796556068;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        b=LzPRBQ0+pkZGxWZBSQSwFfdKytx7TShmd2ziWLEAqKxaORoI8dIK+wPr+K0fC2CwTR
         ZwY7G7YfQAjzzO4TAIIs6hfEMkLRZm17YebS1O1Pw7yPwUW+AzshGrdim6RQKZgcHy+l
         s4QVr1ZQ6bnIb8WM9mp5bi2LwpHRD/um9HmSD5DY+Jsiqt/H8wpbCjbo6qqK3gnZqfqM
         oNgCGy7aJ3v0XCZ6dSlt13c03uA362ZdLQKD5iELxTjlrOoBhQLx0RwfaMAuF2OT9k0W
         EoGpYOVJx3GULbJ578yVvExK3O1M3LRR7xJXYbV8XohFW8LTIeZBJpr2D8uLVov4TatV
         V4ag==
X-Forwarded-Encrypted: i=1; AL+hErGBmLpK9OeFkB4zJfSzd9IV+3GH/YYBAUx0lp7WzA/hJJNRT8GkKuSDvFb7xYdfDjd+90st6PcXKQ==@kvack.org
X-Gm-Message-State: APuU4Z+f55Y4ChVysOT5Czt9mL2vc0kRjptB5fv65pSF/UCAELFZDMLi
	H3YfOtgjxgC3REcMNbsqXnhW/iu1keZdtGVxsQkEFyAHDmjH8QG/idH5TWzfcufqQNpKpEMTGDo
	rnZCubtIpO1n0TrzqsMXVF0Y0WffFgcA=
X-Gm-Gg: AZFdTZf+GY1sAp5UZJ/QUS5NpPqj1Hts8Px3XvJ/xp1Q1xVuXRJM+lcGQZpRxwp7eQW
	6XhFURFbe+oWb3+619ulib3sAv6RVRupVOGTVTwfo3gKDGVAvWvWbRmcRualWO8FyGUzSKxnlfa
	6O8rGN4wDIlYSDy5/yKLjTcf3UMXsw/F7I+UzQBXrV9PFqhyHipQiaJWBpWy2YwVDYgUcR35/yM
	3cWVxftZ6/Jdi0JQumzJ2S/mQt0jF0nOcPbIc70gzZJaF3MrnQ/UoePfeJ6NNWIJE9wwvluD2VX
	9tYW1TnCEkbdqH35ULVJX+FurxfVr74sjizxEtzxNg0ZbhrG8RiZk3JDIz9oxyM3UNPFhvs8qdk
	b65q1DOxpOjFQdBQRJyhCRgzmMJ4lClGeT0KQUC8qUKHTD+mifMdfxFz/woA/xdzi0cQXCsk=
X-Received: by 2002:a17:907:7b92:b0:c51:df9b:8836 with SMTP id
 a640c23a62f3a-c51df9b8986mr536105166b.8.1795951268110; Sun, 29 Nov 2026
 03:21:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org> <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
In-Reply-To: <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Sun, 29 Nov 2026 19:20:31 +0800
X-Gm-Features: Aa3M54q8v7ICUJhCcRSKG6_3jMsRFeCif4JhCNwJEx3cOyCqTLNS0Fx9tF7H7sQ
Message-ID: <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zhang Peng <zippermonkey@icloud.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	=?UTF-8?B?Q2VuayBZxLFsbWF6?= <cenk@deepfinresearch.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>, 
	Sasha Levin <sasha.levin@oracle.com>, Rik van Riel <riel@redhat.com>, Ingo Molnar <mingo@kernel.org>, 
	Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrea Arcangeli <aarcange@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: DE3AD40003
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 69aqnsciabxkjrsthoqe4z4wjkobgtwi
X-HE-Tag: 1795951269-468092
X-HE-Meta: U2FsdGVkX18SaAbzh9YLi0PR7Is7ZCBb+cIMUG6ekLazg+OyBhsUbmytqm6jcgxiTM4r3BprJCKaNN7wLEP5ih1pZlzmExc4tEGFP5nb2f2d1PWdAlIPFgiMIWwj3slivCAbTZhrEQj2EbBIGaMCCtAE7QON5wBptmW6YyWe9/GqEHCsBXrQod9hL183vQWeVHyqaOTSPAY8sOLqsYS5rpQvW7S38WddqNienc7VT0KyEfHKoEXi8wevixdzZiMujdU0WRmQngU3J5YMbwNQ7ejeX+uVP1oE/rYsUgSzLBmPtUCpXpII6fVcdn8utvIDfulf1CFwpJuw62EMBx7Tmu12QqKtBkRNhhwEK+fnoxPgBVZd8zojUyoXjDfONY/i5fb6gPcsxF4UlKx2lxPbLeIZM8vyXAeNa/iIYJ+wUEBr2H34ilWX7+BrZFkQJBNjLhxge2j3ZATuaz9ODw2e1vLFpVirDqOV+0Q7Z8EL/vK6y95FIZ1AUQ79o4y4KWDi++tkOrWX4M54yNq/EMLHnPOWUVRRcUxbsorgTagrGYjG08KVN5FHyFbpp8PTimR4/Mzie0a5aGBxosbU8T+ZQzlOInYlSbIopslhiykx4yY4Xx6uqL0BYFe4Yc7oQkIwwSzsJqcyTm04IYXSSd1h7O/A3R+q0gSVYMHgrIK03ZH5EdWaDP4SJH19QWA/TCDLzAWQyFpUpXeblu6GpCNVe4LBFLxlgHLHSJTUS+0Vcjkoc+RDdiC1mRDXf7zAXrVj7F4rK6rMPcszrhIpaW3E6s+4IB2m4YkUT7bMyNij3mAneWsCAJfIq+l+LsJwmyWTc0D84lDYw9ITbXXpi6KvivVPxolbSCrHhvzXmeryBWvWbQ66l4lcVNRKC4OXb578PhTR7lMWxp3JKTDXdQ5eMBV0YQ3ap+G+GD/gqhp7IgeEyFRTgWbvxela8ytXzpmNLNss61e6UWJUEr7JyLZ
 9ZDBFcHB
 A4XDCNguHmCavON5k1T24z8ycju6MDoICUcV+GWWf51sh2amtV/rbfpX3QMZog0Cw+cb4csARrd9kC/ab4Xuj4LDK5APcsLb9jg0b1btqxBNiOnF+SmUxKirMXCHUf7n5apBjlvrKUAF6J7Ni4eKZ36kZfgbB9RlC0WBfwDaXbOcO0JTfrdLTWAKLZNhW6lmBoMq5cuE+gME8uarygNpNIhxJGAIux6F7D+ukRqJEMmkbmzxwmkdvutaJyvPsGYsnEmDY4L5vT6Rzb878kQpZUsGYW50XKs93mUlNtxIC1sPvGaEhkcx5DsHIyPiR0zMO5nGzJjdO4BT2u/sBxhQTTEsCgzIywD/S0EBf9htwlWUBidosQ3UobTh9zTG3T9IZy1IjPu2oaqIKlt65OJfBK8W39dM5gitqsuqMGQCbil417z7re4sfh2qQfOUGxWTlm7DBqcpmuOA5xCqDC7Cs+BGr/jkzDjSXR2axmyZQZZ4YqEqTqeGuN2Ly0BziQdbCwyFRaq4XXd+lPX7oyeqlQhhJW93LlvnNblLt3C8hfrDwt4PvHajVOvnAOWSXg7Svqp9JkgmIbwcRqL/ZQrYTsVe/gtkgU1P3QaQrd6/72apWXqLhqE83gwbx2jvna0f0u4oV7WUmUF+nn2qX3UMihrxwLG9Oxo6saajW/3vLHV3aP1xL9cV9gWJozde0gUdWu1HQW65N9nfaDtayPRR87hVmrRZNg3qmqKvlGUNF3SBoEBE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 5:22 PM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> try_to_unmap() with TTU_BATCH_FLUSH zaps the PTEs, transfers the PTE
> dirty bit to the folio and defers the TLB flush. Until the TLB is
> flushed, other CPUs might still access the folio through stale TLB
> entries.

Thanks for taking care of this!

> Fix it by reclaiming folios in batches of up to 64 folios:
>
>  (a) Lock each folio, check whether we want to reclaim it, and unmap it.
>      Keep the folio locked if any deferred TLB flush is pending after
>      unmapping it, otherwise unlock it right away.

I'm not sure locking that many folios at once is safe under pressure.
Our first TLB batch flush series internally kept every folio locked,
but we found that unlock them improved performance further for
some workloads so we switched to the posted version from Peng.
But to fix the flush issue we do have to keep them locked though.

There is no deadlock, but seems fragile. e.g. shmem_get_folio_gfp()
takes a plain folio_lock(), so a thread faulting a parked folio waits for
the whole batch while holding mmap_lock, and the batch can be
blocked by any non-trylock part of rmap/splitting. The per-folio hold
time is much longer too. Maybe we can optimize other parts later
instead if there is any actual regression.

> Allocating swap space can otherwise only sleep when allocating memory
> for the swap table, which cannot enter direct reclaim or compaction,
> as reclaim runs with PF_MEMALLOC.

I'm trying to make the swap table allocation sleepless, so we no longer
need to worry about that :-D Lian and Chris are pushing on the swap
queue series and it should come after that.

> +               if (!may_sync_discard)
> +                       return -EBUSY;
>                 if (swap_sync_discard())
>                         goto again;

Hopefully the swap side can get rid of this too. The discard attempt is a
historical thing to avoid OOM on super slow discarding devices, reclaim
throttling (which is being unified for MGLRU) can handle that instead.

> +struct staged_folios {
> +       /* Locked folios, waiting for the TLB flush. */
> +       struct list_head unflushed;
> +       /* Unlocked folios, after the TLB flush (if required). */
> +       struct list_head flushed;
> +       /* Number of folios in the current batch. */
> +       unsigned int nr_folios;
> +};

Using a list is usually bad for performance IMO, Peng used a folio_batch,
which I'm also a bit concerned about stack usage-wise.. The overhead
could be trivial though, I tested this series and it's working

Ultimately I think we want just one or two unified batches for the whole
reclaim loop: from the very begiing of the call stack,
SWAP_CLUSTER_MAX is 32 which is the typical starting budget
under pressure, close to the folio_batch limit 31 already, and
we have a few of them already too.

> +       /* Collect more folios until we have enough or there are no more. */
> +       if (staged->nr_folios < MAX_STAGED_FOLIOS && !list_empty(folio_list))
> +               return NULL;
> +
> +       /* Flush the TLB and unlock the folios that waited for the flush. */
> +       staged_folios_flush(staged);

folio_list can get repopulated from shmem (pageout() passes it to
shmem_writeout()), so the loop can leave N already-flushed folios behind and
get NULL from it. Should be fine, but it blurs the two stages.

> +       while (!list_empty(folio_list) || !staged_folios_empty(&staged)) {
...
> +               folio = staged_folios_next(&staged, folio_list);
> +               if (folio) {
> +                       nr_pages = folio_nr_pages(folio);
> +                       goto reclaim_staged;
> +               }

This looks... really weird; it will be much cleaner with Peng's cleanup I
guess.

> +reclaim_staged:
> +               if (!folio_trylock(folio))
> +                       goto keep;
> +
> +               /*
> +                * We failed to unmap the folio, or it was mapped again while it
> +                * was unlocked.
> +                */
> +               if (folio_mapped(folio))
> +                       goto activate_locked;
> +               /*
> +                * While the folio was unlocked, writeback might have started, or
> +                * it might have been poisoned.
> +                */
> +               if (folio_test_writeback(folio) ||
> +                   folio_contain_hwpoisoned_page(folio))
> +                       goto keep_locked;

The writeback part may better at least have a folio_set_reclaim() so they
don't miss a rotation? Better if we can reuse the pre-stage checks by
splitting that part out properly.

I tested this on x86 under pressure (40 GiB in one process with
swap, 4 processes concurrently, and 4 memcg-limited cgroups reclaiming
concurrently): TLB shootdown IPIs dropped by 90%, wall time by 30%.
Clean page cache seems unchanged, and on arm64 nothing changes
either. Really nice result!

So it looks good to me, just a few nits and a lot of cleanup to be done.

Reviewed-by: Kairui Song <kasong@tencent.com>

