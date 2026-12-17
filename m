Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B72C60A6F4F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GusF1924
Received: by kanga.kvack.org (Postfix)
	id 51BB56B05C4; Thu, 17 Dec 2026 12:11:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C59A6B05C5; Thu, 17 Dec 2026 12:11:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3DE3C6B05C6; Thu, 17 Dec 2026 12:11:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F240F6B05C4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:11:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E75181403AE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:11:52 +0000 (UTC)
X-FDA: 85554117264.19.4D97F91
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3DCCD2000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:11:51 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GusF1924;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 31RckawkKCPQpWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=31RckawkKCPQpWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527511;
	b=y5lyly8Wvi1+O0xxGozF2mqdmBPuyLAc90hpir/nUttdNteqnGnOiSKbyfrMClw3x+Mfwn
	bpo8WirU8U/uKG3aFcI4Rz0zOV9QJnmjs7ELD0okINx7EdvmiTmrWj+tJF9KaamGYJnOWU
	Fh200U8wA7fA1RPZUe3DmUxnO/3LBuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=;
	b=bH2ADam6DEg8b+9kKAWqpm/h0hL+X0dgEI/vO5EDQFtMsgg28F+3y+cpFUAUwjXGTaSxx8
	ZJab+mGtf1MXLHSVfiCNlQTca/2qM1wQKL9qcT8x6z98RndkosOTIJRfEwiiXLqzdPYcZo
	GVhHC3Ws3r3MaZKrObFeN2RjbADqVlA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GusF1924;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 31RckawkKCPQpWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=31RckawkKCPQpWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b8b0fffdb9so886624a12.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527510; x=1798132310; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=;
        b=GusF1924+2oPMWjvBljy3uuBGR62z8hvA6thRqSP/oNsh/YfitR+eW56f0CR/B8k2m
         pSZDkpycfXJ/YxES8NYBAyvXX/eR20ylc9opDnXfWkvRAhrN8bDMXE3yECW+/SxeTtlK
         IfIZIJDv0AwKN5V1gassdRt7GL+OUWY6n5Z0vgqekz4Xs03LARMRYt/qteFvxBbUpkuD
         HcNyWe/g9wiMXqjabcQc4b3V5MpqpTgeUgKUC08ndVCnzHbrRHvsO2dKWOdBpLTiwMLB
         1J6HguPs8vr+POkC14acT13X1LwYg7DMR8RkdibWZ4noYHkVd2mTTsv3EDVkKl52ozui
         5NxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527510; x=1798132310;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=;
        b=hZTpqaJU92ERiCzlt1ETBhF+1PVLFOFoEKp5EQ5e7GJF7lTQnfgRM9zRv2NOpWkkul
         laP2dS+cV8XFRTaZ+Sm9GlPqMTbWajSS1knr895C7uDs96pfSxstYQj6u0UTYpH+CE7T
         Vhc/WcNEy6gMPiqocNYuxvnpjnCdOGUEzW8+fKzNlupCkBY89/YD6rZw2vP7W8FpH2L0
         cYGcRRzQsqHejAYHetc1SPivV+Xm1G5ykFK+cx0JX7k36riZkbUo4Xeqazw+1Fo6M3ZE
         8eqsXcuRDx4rms7usgjXzQLgWgrn0FUnOuskiNGVPvRqUpMX6w1u6T3BwyXCQzuxJuEs
         Xhbg==
X-Gm-Message-State: AB4q+uEndedvQUfDbjscA8/6cpOt8DqZxV0MdX+yEVMHGmUjtC/DQb6a
	Bj/fXjk6xnBQMxb8JRoZiKyfJcdxmomD1O/9VXm/jeSNstrtxjMPy2KT84jYdvxv987sm/2A5ov
	datRQvaRLzCE7DdHOJw==
X-Received: from edr16.prod.google.com ([2002:a05:6402:44d0:b0:6b5:79ed:5cc7])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:2709:b0:6c8:385b:ce6e with SMTP id 4fb4d7f45d1cf-6cb31de2890mr1450354a12.4.1797527509372;
 Thu, 17 Dec 2026 09:11:49 -0800 (PST)
Date: Thu, 17 Dec 2026 17:11:48 +0000
In-Reply-To: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
Message-ID: <9huzh5gbu90r.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 3DCCD2000F
X-Stat-Signature: sf4cw487euyswazutik7z1jfqbn3ew1m
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797527511-603048
X-HE-Meta: U2FsdGVkX1+ZSpjJ3XaQFhJ1UC6MowFuUFIhv5OCrLei/2Q9EioIwQhC09Nw6PYnf5KOD9hB98lNWmqdVsLueJj1db2vMyFWOx7he5YFQ+Zsc/Vs5LhUblVLPkrpk/wyrvmPIxLWdvxtJMRSS4Tnhkl5m7crH14CawUZ2/OnjeONypvNuaqAfqGQxXhvARpYqRwdVRm89c62csCo2LpfnVNxMLFBYbp3xLNDMIy3d5sjgjuRTJyuOYR8fod2EvaFL4dovKvNBX/3AXXxvpLmuVw2ro3SeSif8Jjf7ZegEEugy1O6D5ZmNapUglNhqcngykASlLfM2dPBb3mWsUzxzlje8JEzwcb14cJstXE8sj/jVC4riEtXqcLyRyquFjVnAT20P/S0ckjd1vn6XGn7zScz/BByj2NHFV8aAjUw+5TeUZifdCmyGmM4IjMMCSwxlrCHXl1Z980N2v/8N+rjRRkC28LfVneMjUg47wkoK2NmOFxIsiI6QUp2SzVVa4cxjAmAa+kBoOn5TUIZHIuqWXLKbOcoguy7LnkRBE4ae7AAgZGlBcQ5Xo4Hp5ty/QKnU5mYrGtZbY5u4XCmW7Gins9VhS1B5Ae4PsQ7wVCRrbxEBPo/Fkj7WwIjINDUk1vTfdGpRSfQPUNu64Saob2sTydsLKoDX8rju0hv5InBx/257TevUA1C0vvKNHp8HEp3HiGDRtXMw0LZRAqxStJzcsGt3Zos9bhHuPXPG/mhXZu9q5vwHqfvcnZhnH8yeemDfwvzTOBZ2XP0dQYh+2589i7u4Vq0TUkfEzYoIYW4k9WkgmOnae+Agh/JtYUrFRJg3vzkop3BN2cTZO0L2F/ctRi3fDaew9kuucr/YQyqaEhdd//r+7CuK12vOBbDOHq/Q6b77i7gAlA8vCvF8M/euQknoQaGI7jS85t+JAfVGfINjuLqleAuv2ZWvi9iIdcKUgNf25qviXXn8Y5405v
 5umGaO+T
 PVZYy7gjaypaeqgXTvyrzGd2dIAX4W6t1AldM0XwLYSMZ9+VbMS4QgXmvt3MM/YusjJH2ceLGQqA3PAXqcuPYoty0bOM4I2h4TPsWHatkp9Cft2Sestn7M4jdQ3nFRzLXwulhD5V2B3eA4wVLx5lMzXmSpVdcB4k5vqnfDU7Btj1wPiBgJS032b5X4TLAb46SGSRqYHgQISiopj0OvaBntX+PrHzcbfOvjtTp4wPYPLB5fC48412JmOvd/vc15lOcIhkWryfgKZfh6zbbGp+jDXWB/XaHvbfhyU1apPaEEgsXnVUQFC7sPQLcwvGoCYJ6SDtqLuSUaA09r16mgx8rxFA8GMXSjFPRRCXbSkRPtZs7qBCcg2rxY37NZlQNqhpf11hwKb909DSWKnga22hO4RpQsFKbIcOZ4EARCALR08MN2HwO9jr6kw699Jlt9CqMkaKwX+50lURg9hhHRo8oBCEwX5jEVtmCDOWSdWcGFIREc9rsobd0JeIi8bmDdOXEtop/+tzpZBNo6BCDVYPDSh29ps2nEscwlZjcZtcB/w1PzJw/4bHbhbt9Qa4IVZw5MHIJYeIkWkcCEekryqu/P/d8XKtdwpW72BzRN9EjXDZan/DY/fMz4fAkxvrCXPyLz+pUcRUYtRg9vgBGn4xAEUU7Zn0kDAr+LDTdZIsRcLmmD44UApotzGLN+iZRzJ6o3JO3e+0eS20QohUEwf0k4JJwC51S4F/qfD2QHT1IEzaM2PN9NuXm+GBlNy7sl0xlm9xx24aghq9tCwzWZ4/fftSHZHX+WSIRxta9mx9uHfcJo2yKz5vuxjXOVU/CCsIqbuPyuOBsjHRYvcEZ3GN0vEbpAD4rfSrBQ9PR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tarun Sahu <tarunsahu@google.com> writes:

> Michal Hocko <mhocko@suse.com> writes:
>
> Hi Michal,
>
> I have tried responding to your both comments in one big comment below.
> Please take a look.
>
>> Sorry for cutting your message somehow aggressively but I suspect that
>> with the current CMA semantics there is not really much you can do about
>> your problem. You have reservations and expect you size them to your
>> known users. From that POV you are effectively creating a restricted
>> resource (similar to 32b low/high mem situation). You can (ab)use CMA
>> ranges for movable allocations as an optimization but at the end of the
>> day those need to be migrateable away to preserve the original intention
>> for the CMA.
>>
>> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
>>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>>>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>>>    swap-out makes progress), the zone is declared all_unreclaimable and
>>>    the OOM killer fires despite large free_cma.
>>
>> So what happens when you have your real CMA user to request the reserved
>> CMA and it is occupied by movable allocation that simply cannot be moved
>> because there is no target to move it.
>>
>> In other words isn't this just moving the problem around?
>
> Not necessarily.
>
> Ther is a CMA user that does not need CMA till the end of kernel
> life. They use it only just before kernel performs kexec. This is KHO.
> and KHO reserve CMA at the beginning of the boot and this CMA memory
> remains till the end of the kernel life.
>
> CMA area currently anyway are used for movable pages. It is just
> allocated based on some conditional rules. What I am proposing is to
> conditionally enable (which will also be configurable) [0] the migration of
> movable pages to CMA area. This will utilize the memory properly and
> avoid unnecessary OOM caused by non-movable pages when certain CMA area
> never going to be used till the end of the kernel lifetime.
>
> Incase KHO will need CMA just before kexec and can not find the memory
> in normal zone to move movable pages out of CMA, there are two cases
> that will lead to this and should be acceptable which IMHO are better
> than OOM:
> 1. Before kexec user perform preservation calls to preserve files, and
> these calls first pin the memory of these files, So pinning anyway
> trigger migration of any file's movable pages in CMA out of CMA, which
> might cause reclaim but not OOM [1], and preservation will fail if
> migration is not sucessful, then user can make decision on killing
> certain process to free memory that user find ok instead of kernel
> deciding to kill random process. And again retry preservation.
>
> 2. Just before kexec, KHO will try to free CMA area which it has
> reserved so it will again trigger the migration and this migration will
> trigger the reclaim but not OOM [1], So liveupdate will fail and user
> can again make the decision to free memory promptly instead of depedning
> on kernel by triggering the OOM on random processes.
>

2nd option is not correct, KHO does not try to free KHO_BOOTMEM CMA area
before kexec and does not care about the memory staying in KHO_BOOTMEM
(reserved CMA) area because system already has preserved and pinned
the needed memory. Rest is going to be thrown away anyway on kexec.
Sorry for missing this.

I am just correcting my above statement, But it does not affect reason
mentioned in this reply.

~Tarun

>
>
> [0] I am not yet sure what confugration we can add to control the
> migration, but I meant to not trigger migration everytime to occupy all
> available CMA instead limit the migration to certain size of CMA and
> this size can be configured based by each CMA user what they want, Like
> KHO can hint the migration to use its full size, but hugetlb_cma can not
> accept this so only 10-20% of its size.
> PS: I am yet to go through Frank's RFC to find his design.
>
> [1] Currently, it triggers OOM and I have patch that avoid it by passing
> a GFP flags, MAYFAIL. I respectfully invite KHO folks to discuss
> this if this change sounds good.

Posted the patch:
https://lore.kernel.org/all/20261210074617.442306-1-tarunsahu@google.com/

~Tarun

>
> ~Tarun
>
>> -- 
>> Michal Hocko
>> SUSE Labs

