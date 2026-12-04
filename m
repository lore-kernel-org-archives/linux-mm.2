Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D25B606A33A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6vVChX8
Received: by kanga.kvack.org (Postfix)
	id 3FDB86B05B4; Thu,  3 Dec 2026 21:46:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AE246B05B5; Thu,  3 Dec 2026 21:46:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EAF26B05B6; Thu,  3 Dec 2026 21:46:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA6D66B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:46:44 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 538831A0200
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:46:44 +0000 (UTC)
X-FDA: 85504762728.29.C1AAC95
Received: from mta1.migadu.com (out-120.mta1.migadu.com [95.215.58.120])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1F3FD100009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:46:41 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=c6vVChX8;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.120 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796352402;
	b=fe9W3SH5Z9wozGMVNgGYA9JIJLigwbZjwCzaZTwpOhhm8YrboJnNahnm5AEmXPbu8iNjIK
	ymFZiypEBg/3SFqaGOx+zCQBFKP9SlUT/wWLpcGtVID83iJ4XiSRrVAj0UdPOovl15y/Wb
	3DiAp5pA8txx80BbDVsJmhs9uBFiZAc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796352402;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ABuLmkjKD2Rukccnsn/NeuHSUjr+9Gz3RWqeXIzXZ3E=;
	b=iq2jXQATU+Jm2VDQcAO3+zqK7Cr5sdgN5FGZQUF8yCZnym6iC8pmmvxf//MbuRExzuspJh
	MAQZuq/QncA8QcIHK+TMXset7atkCxDBjmtlpUooxUSAa+3/4mcxaiv25mIakrekGXIjkp
	Xem+GNoGQMG/FXuaWKGQUJepIF4IYiI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=c6vVChX8;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.120 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cZ9icYB7v070N1nmfMpSItEkdow+Wl16uSZF/U8v+f8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796352400; v=1; x=1796957200;
 b=c6vVChX81R6+9EOmJ0B/3jjbbQiTB1rQNpn7o/TatRWEzggjlIO9epUdeaNRObtn4vGrfbQg
 GhNTTwtycvuv7XSnPdt7EDcBL6muqu2jBv+gMdy7deZdGSAbcmwYK5aqpMbm5ELNz1Jp26vXNKt
 wf+Hcty6VUWFl1EWBJRE4OI0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a49a3887af3df35d;
	Fri, 04 Dec 2026 02:46:40 +0000
X-Mizu-Trace-ID: a49a3887af3df35d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 RESEND] mm/hugetlb_cgroup: prevent use-after-free
 during cgroup offlining
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261106060347.637480-1-4ncienth@gmail.com>
Date: Fri, 4 Dec 2026 10:46:25 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 osalvador@suse.de,
 akpm@linux-foundation.org,
 david@kernel.org,
 tj@kernel.org,
 hongfu.li@linux.dev,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <0E846EB7-13E2-4F99-B1F7-77DAF4ACDCA9@linux.dev>
References: <20261106060347.637480-1-4ncienth@gmail.com>
To: Daehyeon Ko <4ncienth@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1F3FD100009
X-Stat-Signature: ms3c8ndka998t8wha4wz9ic3q6ch196y
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796352401-60097
X-HE-Meta: U2FsdGVkX19Un45mYB/YYDHGflCMPE2BL6/jg7hoHMfGcHvPDaW3+50zlflxxITPjBK4iF4Feul2M1lflJRMOB6r3hDEDvuZbA5MTgu9yjCQKMUXveKGcNss0aBpTVrOmJ4c6SW817BVRCK4RrRzb6/s27zO640HLALJMYpiZQk5NlzjHKPwfbl09RdfY/gpp0uc5ODHtVAbnO3+XZKUtkiDBvffGRB3Ct2EUWDfW6LF84VCXrmuhm/MzuCw7FB/YxQGPWfRACT9R+rqHZE8e6E8m85K1/3FSw6NTK25ZYIqCHKWI/6SH02T/hCC4lT6/eQOS8yx8OkLdJZWNQkLHGiBCamdjnOZjRbmSqPBvQWV2GbSzQJ4ahKy250eFNchp3tvvpk1VcWJXdIMVcoVXmKzTFXd/xDpIY6PAzaHZEjsGn1SMyciQk+MAp6wEdKNN7VZjoKdEgvVCutax+8Y8qHnJa/kipQXRx1PRzR0PDfId5FmEBmtfQOYDn8wZ8dn5WNGXRERTCNPIvNZOTzGjQSh43H9Xuc4cLY1bS5WZrbcPSX9z6U0mAbA3trB1UqRg5WbeiefL26kabQjh34vjqTnyNgVzxXXir6sxINZo/fedsO61uUeMU3DTQ0++MaIpY9AbEA2zI1IdgvGvlM9Ee3BNnS2uVIUPfzxHwwAGxO2o3r0HaY/bDKG8fMFXmyCXcDoM5vOpK826ZhrgY6mVTTlTTOi31W54pv1PyeyEtOSG6N8qmVKd5aiAyilzplhNnMqFGZJ+se1i6neMATxa9FECMAKW2MqrXH/hrVyTaAvbRo4QizrK2kuThZSNrKnX0LHtJqtIqfSpeYskAZnPsy0kTGWYYK7EpGziE2ncL02AoEQzFE9hKxI5zDzFPEm7WmdWcIzAMtyF7WTejbzsS09xk0U7Z9MYirPVmthB9Fd4IlFDC+n4HpcKvEe8xC+649ycbtryWt2pUvPSpg
 A6YjoAv9
 ksRQ9Mv7dgFYpYv2JOHAHWNGakrqoelmMwIdA5a+4pXiPGUjZaQta6nPTaMFIZjSX35s2/t7OdYVOFvuyaxvv8HcuIbjFSmRiDvOPq1D+QCwvh1icxUe/lX8Psdb9Sf74qg0K/HIOg632m4/O2zihIV+CrN0DkoU1qYNWSvUaxFAEXYiowahmtg42QOqfScKRvDgFs2+AlL535wVsulZXXNqYLprH1LAZJ7WkTlJk4kwZtwabX87+02EZXDQpWPMgd+xbLVA3zgJczX6dobs1yAW/CzwTse7bV4XJiKj5doYs/WioSinDqEokfVY+BpIkzklMhloBcQW7ICMLG1lwVOSLVPbvjtH8gPmmGepM6Q9tvMvnMLZxH0Bqng9Y0RIqYoWbSEUcBCeRLQlAhbmbcmdJ1q4KOunfaTQ/VejB9wshABaCUr6OeCujwyBCsQ9cFMtr+OrQ4JlPFMNw2Y+T7hjqXXNthcfqXWLTPqwMFfEol41Q4fK3jPToz/NCzCs/zDkQ/nu3Z+zcs5769aEdOEO0HDRgh8UZV6JVx1O5jFEcK+6vXkYo1UDyICDUggCW0uvV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Nov 6, 2026, at 14:03, Daehyeon Ko <4ncienth@gmail.com> wrote:
> 
> A normal hugetlb charge obtains the current task's hugetlb cgroup with
> css_tryget(), charges its page counter, and drops the CSS reference before
> the folio is committed under hugetlb_lock.
> 
> The task can be migrated while the allocation is in progress.  If the old
> CSS is then offlined, its final active-folio scan can finish before the
> charge becomes visible.  The allocation can subsequently charge that dying
> CSS and commit its pointer to the folio.  Once the CSS is freed, uncharging
> the folio accesses the freed hugetlb_cgroup, including its page counter and
> per-node usage.
> 
> Keep the reference acquired by the charge until commit or cancellation.  At
> commit time, while holding hugetlb_lock, move an uncommitted charge out of
> each dying CSS to the first live ancestor.  The hierarchical charge already
> includes every ancestor, so moving it only requires canceling each dying
> CSS's local count.
> 
> This orders commit against the offline active-folio scan: either the scan
> runs after commit and reparents the folio, or commit observes the dying CSS
> after the scan and selects a live ancestor.  The retained reference also
> keeps the originally selected hugetlb_cgroup alive through this decision.
> Reservation charges retain their existing CSS lifetime and are not
> reparented.
> 
> On an unmodified v7.3 kernel with a 128-page 2 MiB pool, a
> capability-free uid 1000 allocator racing administrator rmdir reproduced
> KASAN writes to a freed hugetlb_cgroup in three of three boots.  Controller
> disable reproduced the same fault.  With this change, 5,000 rmdir rounds
> with over 1 million successful faults and 2,000 controller-disable rounds
> with over 1.6 million successful faults completed without KASAN, LOCKDEP,
> page-counter, or refcount reports.
> 
> AI-assisted source review was used to identify the race and to help draft
> the reproducer and fix.  The interleaving and the resulting allocation,
> free, and use-after-free stacks were verified with tracefs and KASAN.
> 
> Fixes: da1def55919f ("hugetlb/cgroup: add support for cgroup removal")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daehyeon Ko <4ncienth@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


