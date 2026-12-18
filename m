Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2F42606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZkEc7Ku
Received: by kanga.kvack.org (Postfix)
	id 703D76B05B6; Fri, 18 Dec 2026 03:57:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B37F6B05B7; Fri, 18 Dec 2026 03:57:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A1E66B05B8; Fri, 18 Dec 2026 03:57:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 225736B05B6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:57:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 80FB0C065D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:57:22 +0000 (UTC)
X-FDA: 85556499924.19.0D96EC0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id BA3C7C0006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:57:20 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oZkEc7Ku;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797584240;
	b=Bfw7VF0/kcbeDeO89JeoLY/mK0hu4ko+nwlScoHte0WZz+fUETyywZYbfvIH6+XNwU6bML
	XhMnJ40B/+glJMgPZ3Dd70u8YO9suKOga/cdZ8Ozxt4EBiotxs6NOF6xHpQpEiMSga3l0w
	86RlxmIPnehpI6kKqGRvyR2znlQCzZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797584240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t1qim3p2zg0CEOA5NmjlTRiOyW6VUfAV1uF81KN70gY=;
	b=zWbjDC00FL1+6TWYZa56/pdrj/ihsI9/JdwqmLtEzpzPqOSD16IZ0VtF3RFsFZT3bHkyvb
	YSUWiH1m/qu29hE1QUgg8uYVoGQYoXegLYOqmRShQViPS16JjSaJ9Xlxlqt8IT0D7VSlUe
	Ojyae6ZqmKmW39ii+AGmbGFXJoRZcxA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oZkEc7Ku;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3784B6011E;
	Fri, 18 Dec 2026 08:57:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99AD81F000D9;
	Fri, 18 Dec 2026 08:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584239;
	bh=t1qim3p2zg0CEOA5NmjlTRiOyW6VUfAV1uF81KN70gY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oZkEc7KuWC5CocVj7apJB068LzFw7wFRxtBJMYoLzNhuQnigs1ps2XN9x7ebibEYI
	 0BgC2vu11uUESZB9Fogkf8auUCrkUOsE4CDjk01YUkkfQne/SQ1MLpGVudURYRAJj6
	 v6zATxihTpU2yC21/W5dfUziF8Gl4GkMpyFZvMWsoJkYSkCjIUuP7UlYwSj4BfnNdJ
	 2mpj6nsMCcBjwoeOIXoxFZX5cvLyOY5LeDkJ7inDWLrPHK4Rg5k+prfcEwLaVucsbH
	 stzfGKhicpTxvhFe1uWP08KsvVq1HabvGv0SteJqqc5BZep2+/vlD3SFXQETfIlWpe
	 7/0PKnkT1YrVA==
Message-ID: <11e83692-3742-4285-92a9-9d53238a5ce8@kernel.org>
Date: Fri, 18 Dec 2026 09:57:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
To: Wandun Chen <chenwandun1@gmail.com>
Cc: vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org,
 akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de,
 clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com,
 liam@infradead.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com,
 brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com,
 joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net,
 apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, riel@surriel.com, harry@kernel.org, lance.yang@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <aySOW6bAP9rbm1X_@PC-Lenovo>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aySOW6bAP9rbm1X_@PC-Lenovo>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BA3C7C0006
X-Stat-Signature: ifmukbhnhqwsuaxk9bg81959kza5djzg
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797584240-513323
X-HE-Meta: U2FsdGVkX18Yg0wIUBOk2T1iW5FtFL8wOfZuhrzD3fDwXqkhWbQOIWG2ljie5w0/CFMDYk5F3N9G0Wk73gkCLyF7BcUhRCmbQpIItpXr3s0bpCkN3Hzm2NOFCNhiviveRCAbi2vl3MILUuhEnfErnFe+mHHxnwcvZX+Yg2qLLq586zahbJdmlnMq3ID1MYd07NjHG/LUp3az2P9vI2Po4GPxO24Xl4cKX02RaPCZ3qHNC0gpSSvfDDky3PfN/+fQ25B1Emg/slN2netjQs6Iq4t6nw623+4cjiW8ENrWvwbayoMbWHoSe5iQvQgRlDdpgrfu+UQ+xcbtP8N3dK9JSAU/Nw2JRudd/LqpW8fod+ynR2VXz2jb5+5z330hmkPEuDox+1nVKsazwVZIPGjWugK2xXyEYrElx9gBledORlB6+gveDglO0aPV/m0Jge1a+mnY9/4RS4nqxRwVai5TURA8JYs2xZNddzAVmXeSVFxobkLmYFlOOl7rknJkk8dgVBCFyg8Zqjsl92emQTRn/+vebFD4F/BRBYEXd3/1WWOaY00QzgyPvUIM8K3qLyYxnRvHX/fuOIJfX2sqTvFOTejOdwUtdgaqVo0H4rqrlGBy0jk92kkequGSkt4FloUw5L+qMnmAS6VroS0nDWuYwNGPpSI/vRhGgKLlnnI4lXeluAnVy6Ke+CH2Y36fItEvtMXCLLTm9J09Y/MgXT/VwFJs8jOubNrPmJBo+xlsdDjL7vY/PN4dqPekzf4olJlGQHi7bZev0LGZFkE2rhR1hxDR5QOk22e7g2Jren/GNw3tlEk0YNKMMg80wPY4U7u0/teTCUbpi1kWOiSdxXmEbT8A6Du3L93X2kK2yM0lpTQkYhHymuAvoiB4HuFGdAdm52Zq4PkA+XwhwStFqr1nxgbPgq8AlmyWPFQZDZMXSsPRiRcnEMF3nfBj9W9k4MlTHugOZT1QTe5po5bMuR0
 ROWaQdKV
 sQao+d6DnND0re5yEM+5+g5yI4cRV2EerPR6a0XOz6Uh/xOCAf9B22oCzjA3aUhb5QjXPSe40dVjbGVJMmyNvKpWgGFcOa3xZLrHySp9u2lKYIXM+/YF7dMPwGM8UvpZWOaQxVzui1YCRF64u0rdpagmxTgoZMFtFGz5aDU1T7E/PpF9Alt9sb1Ao9Sz0IA1V9flurGSMj0rB24v9D16qQKPheXpDJG3tuRPW9ch6ObB2eridN/mevsIX48kUbhnuJyom5TOANDMnB3G2F3IeYlxP+S9CvAd+HBc9t+UXPFYyhD0SkZxE7niPEm6preKPWZw44/jVzrpgZqcLeG1QgN2JgM57CXoGCb0Npw1oQJNSzQXiDUnySZq7BXnKYZhr6KZND5ZkzbkiKyqXeV0DyFwyLecfZim7AWxuDs1xYE7flPMh3sKewUshccTHmGAsANXCEM0zdnTKVVADNeqrajYVFJj+lEYOQ80g91TEi6SkRTVzWXAr3wCneRtYw6kRns+v+JtJQXUImgGoCg3IHvwCKCp8nmYFQP3wX6GuuTYFUuUs9ZHC9avJ21nMHueZdj3bGEvL5b3rmz3sS3s/w3YAhSXCT1PCTBH6PPedfevah5Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 03:13, Wandun Chen wrote:
> On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/16/26 05:17, Wandun Chen wrote:
>>> From: Wandun Chen <chenwandun@lixiang.com>
>>>
>>> Real-time applications mlock memory to avoid page faults. If compaction
>>> installs a migration entry in a locked VMA, a task accessing the page
>>> can still fault and wait for migration without priority inheritance.
>>> Alexander Krabler reported stalls of up to 1.1 ms during compaction on
>>> PREEMPT_RT [1].
>>>
>>> Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
>>> compaction can still install migration entries in locked VMAs and
>>> cause latency spikes on RT kernels. This can happen in the following
>>> cases.
>>>
>>> 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
>>>    which checks only PG_unevictable, can select a folio in that window. 
>>> 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
>>>    still set it after the folio has been isolated.
>>> 3. A partial munlock() can clear PG_mlocked on a large folio while some
>>>    pages remain mapped in a locked VMA.
>>>
>>> The series is organized as follows:
>>> Patch 1: adds a per-task context so the migration code can detect
>>>          when the current task is running compaction.
>>>
>>> Patch 2: makes compaction skip mlocked folios and check for locked
>>>          VMAs under the page table lock before installing migration
>>> 	 entries.
>>>
>>> Patch 3: makes the mlock walk wait for migration entries it encounters
>>>          when compact_unevictable_allowed is 0.
>>
>> Why is this so complicated? For try_to_unmap() we already have we already have
>> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
>> restore a missed mlock while at it).
> 
> Thanks for the review, and happy holidays, David :)
> 
> If I understand you correctly, this is basically what I did in v2 [1].
> 
> I passed the migration reason to migrate_folio_unmap() to check
> whether the migration was initiated by compaction. If so, and
> compact_unevictable_allowed was set to 0, I passed TTU_RESPECT_MLOCK
> to try_to_migrate() to prevent installing migration entries in
> mlocked VMAs.
> 
> However, after some further analysis, I realized that this approach
> didn't cover the split path in migrate_pages_batch().
> 
> migrate_pages_batch() may call try_split_folio() to split a large
> folio. For a mapped anonymous folio, the split path also calls
> try_to_migrate() via unmap_folio(). At this point, we can still
> check whether the VMA is mlocked in try_to_migrate_one(), but we
> have no way to tell whether the split was initiated by compaction
> based on the existing arguments.
> 
> I was reluctant to pass the migration reason all the way down
> through the generic folio splitting APIs, as this would couple
> them to migration-specific details. That's why I introduced a
> per-task compaction context in patch 1 of this series (the
> approach I took in v3 may not be ideal either).

Then we should look into a way on how to do this cleanly I think. It should be a
migrate reason.

Maybe we can derive that from the context somehow, or forward it in a different way.

But IMHO handling it like try_to_unmap() is the clean approach.

-- 
Cheers,

David

