Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C60A606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 09:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZw/3n4G
Received: by kanga.kvack.org (Postfix)
	id E49616B05B0; Tue, 22 Dec 2026 04:14:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFA596B05B3; Tue, 22 Dec 2026 04:14:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE8D36B05B4; Tue, 22 Dec 2026 04:14:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F3416B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:14:35 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C15AC14024D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:14:34 +0000 (UTC)
X-FDA: 85571058468.06.B46602C
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	by imf10.hostedemail.com (Postfix) with ESMTP id CFCDAC0004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:14:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="mZw/3n4G";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797930872;
	b=Oft4t1VKKWHYODufBqYc0l3t2gQC2J6oQ8Gbgx34kIcEwISF7TSyfjcQRJSb4F+ecvI873
	B5HOVGU5JwFpdSfls+OJpfNkNzHG84MMUBcFONL2s6nrTeRhlVhaJFeG4ZwBaPfCBDNnbL
	l9gnxoLrzPvu4U/G2NCl9J4YS0kVmTk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797930872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sI77cBtrPV3fVNy+B+DTzFhno6npAGA42mbPpwHNK7E=;
	b=IfJi0CxRbP2y4eK71xFY6OPV/VXaY0iUBROcZvPvM8GWdDd9iL0jwkf8IEOGK+u/8uLauH
	e6/7TT5k5BN8pwtDcmIwd3MiP1GF4iOIVKcX4BJE8ffo9ASv6xbViFZfYxH4/yauo4rfyM
	YWoVFYZ8t5CR6Ib3JBXv/eDsLmWeln4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="mZw/3n4G";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f7779e325dso1098575ad.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930872; x=1798535672; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sI77cBtrPV3fVNy+B+DTzFhno6npAGA42mbPpwHNK7E=;
        b=mZw/3n4GZZ1w3EuJFuHHFq4KXqb1RpRg9uHYzlgGlkO8E5LfMLOaU99Y4xwSnyPF/u
         eUjR1pTSzdbkaucDD5tjFmTzLv6og3RxdaJgudv0VTTZesY/WpXjSKR/KEWCYo8RQNfZ
         EyCrNvYLzkrJfJzwtFIkpCElc2WFxjdnzCS2Fg010Y9EQep1YrSn0HGiPUQZTtDuaBnd
         012KuRB0eqsUCAfKejg8Omt6cEYkRgObO4N/fgOGeCYSQqzJdkovBhpGFgN64P558/os
         XhBYqNbJ/b23OuuMjCmfaWKPQyzF1TetW5gqMsNX7rbuomG5TeqVAX1WsLid+YYpTLpo
         jQhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930872; x=1798535672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sI77cBtrPV3fVNy+B+DTzFhno6npAGA42mbPpwHNK7E=;
        b=JIa3Mg2EwuLzRhXqArt6bRk6eThwH+G+bs+CdfWYjh3QNBvxpIOk4cWwW65oi7jpB7
         gX7CNE6DMYBRbeGAMgtCOde6EXpeQ7FNNQwNOnJUaRxJGOi4b4vFuW2ZdC0YnY2KP/LI
         6BTInIg7YT6twQ1l+vLaiILobS2wub+Tj3qMrAi2aNketKClTLhPNHvvz0XE80BNshMC
         OSQU4haVxCjPnU7/79y+5hey490+Qt0TZ35co8wgPo4Fa5+M+s9OXGggpOYpT7X54Plz
         k2lYVlrNHFEi4ah2hJl4YY2UHSqg9ai7hJXeJzqrS1tXcJgq1ofnBzLlVdGWYnY+ipEN
         In0Q==
X-Forwarded-Encrypted: i=1; AL+hErEy5nMzwHPDa/mQWV5S+FiDb7caKjKbFm6j+jLswPQ5xchNoKgjHPUirKp38C6TT5/ubef4G1RP2A==@kvack.org
X-Gm-Message-State: AB4q+uGbRdwmv0I3ahubqnzuoHWU860XBuxI5SKXZVOrgm2O/zs/n9ek
	vZfsraS1MQSqT2PXD7gSiIcJJibk0MattF1CeMR8knOyiyK0qZayTiGP
X-Gm-Gg: AZFdTZd9jK3cHOf2cYjCKXFLoVUT6sxfWR5KeAuu21cU7T9rXpUbt8BldymoJjPvZG9
	/coT61w2JvHIB+gG5s44GITkHEbg6sDQr3/Bs6LXQUC9juNof7SqQbG6Q1vK+uJEEI+nEUArcCh
	+6wvKNNPRetucw/0AbbFqB1BVHLy30poSkp81FpMqigXQkDw5FGPXHmA6FBUNiMbdcsKDxY5CF6
	+vWi5yTRkDvYS4TLGflKTHTQDvlrSZaYu6f80BDEi0Le/CLDQUn+g1agz/as3cxV/gPXaB6Xgco
	xHceDM9zMx3ZFDuKPgVTWRNc0if4DDflU6G4G2+kbyVSNnDC4OiQXLWfeXTEkSeXW+DI/NybwpF
	Zj0R7vP60rvkTkkhXVq3lV/57FfrRQaPc1NdE33T1i1hunXBwW8R2L/fKt2a0mI46tm+OJMmnL3
	Bt4Imdns93e7XwEV09gcv6KXIP4RQZwhdV8A3KoleNj77EgYm8hwMd/ZzRQ55XvZn1shYSnzAPW
	G3eR56ipfGFNDPwMTmP2GwmBL4uOiEtfLz9EKsz1XfvORsOAXkdwmg/7xK0FBAjM80QrLxNCxTV
	EZBOcJOJ6K6yen0PSuX5N2HPm/pBqF47MvTclqPkK8M+TjoM8mWs8kAqhA==
X-Received: by 2002:a17:902:e805:b0:2f5:358a:79b5 with SMTP id d9443c01a7336-2f7720fd60emr13826355ad.3.1797930871447;
        Tue, 22 Dec 2026 01:14:31 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f66asm65085715ad.45.2026.12.22.01.14.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:14:30 -0800 (PST)
Message-ID: <49ba5b7b-e8be-438f-8330-a72f3c3ca7b4@gmail.com>
Date: Tue, 22 Dec 2026 17:14:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, vbabka@kernel.org,
 rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com,
 Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, surenb@google.com, brendan.jackman@linux.dev,
 ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com,
 byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com,
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com,
 riel@surriel.com, harry@kernel.org, lance.yang@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org> <ayPyoqXi8Z_zhnge@gremlin>
 <aySY0jrZGreL6wat@PC-Lenovo> <ayUnQHCBBqsf8IdM@gremlin>
Content-Language: en-US
From: Wandun Chen <chenwandun1@gmail.com>
In-Reply-To: <ayUnQHCBBqsf8IdM@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CFCDAC0004
X-Stat-Signature: hd7b1bd1gyz6iouac195ahow9trfffyj
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797930872-402729
X-HE-Meta: U2FsdGVkX18I++zBONvAHL2Xak2AXXQR8wK5udOzvYvrMe4fFtao7/hQerYvVmY8RtgpLtYBFk3utlLCxn6lHewaROV3cdOqWznY7hXgHt7yejIJXwFSEECA65ACyKTR3O0zpPZVBgI7T4ZfUfVaq8nb6sAkCtaaCimd2Qbfwv+FxxKY8rFVpNj4/9a8sbbXk2awJlM3v+yo5qS5JqaVBz9G9t6695V6HYcw1nA+cyRzS4l1cKAlp91+M9qzuCQAyFPaF//fXlPtxLzjT3LtGsTM3oqvS7C11Zc4KVFmtheDHGr1CckY8wnjDWVjJdBinckK5UR71Bd/iQXwLVVoy2CNHjLmznn9aK8iP0jMNPW9YPm6x+OSfu79QLtUxTEseWVypupuMX0n8j3r4RRSwCQ7KEY4ApMMRobG7b3BzooGyNaLC+oDAZW0r3MF3sJzMXt9u3A4gJzKHigTBMM0ywUrVmHv3g6L8tstNlcvp9ZNoESlHB4Ds1tLW+1uLgExuaCVHvY+kNEaZGRns5zu8pbe8OW2pV+cM1TYz4iPbmlTAUIbx6noMdc28ZruTa0BoA/bDWoOX6VzcuSJO5HBQceUm4R3HZ9a0JLrVfwGk+GRXQI/lIALUl2peBLO1c2UYLxWNJqcIGyAGQNWkgAV+kSqdVkC3Po+CMyJVmPJui3RZkfVgMyRZyR6BRVXK+ji+rPPF5PJUhMaMkaL7/9KSw7KH0hUJVkX53Kd96sEu+IX96kdVTYstL2WvJW4DvkkEM3U5OiSUbWLG7ytmuVEL1vZ8TKSGSQXXN5cpxOv5gXZTbyXYP+r8fwSeS9pkweD+VeeGnoFaMSvEvlN+uplDFfYwreuWPg0BjuLm6cz0MO6pSFhmfq+DzAvhbhVsG/Dw2NJcnSz1VqvHDbqGimnWQnyEW8BUwnvv2heiP6EYTXf05mLE15U+rVBFY2vZRYj2JOSDicuBflkQprSz/e
 XtPQKX4S
 1tZNJXybUhoq+sWXBXI+vsc1Ynb+JNxXTFBILvyXukoM1Y+mYg/qfdBFmgT1S4RyrfsofylggNHxMTomfQoYMh+s7oeWAnO2YTuJSIlHtjr0f9ebTMJjhl/p0yo1iueJgUtn/kTrFFwcW2yNr4DPE4qfwZJcFVfEBvEVRBFJoB+PdH+89a5VxIXab3RA7UJbBYtEFWzzclLOnMbhDCOpEwJsWYYZv5Y0C4Gdon5NqlLZuS8IZlpLNEELx8XgcnhWUfqmjxIfOyDvqHqnzUFzUbgZ3GGTKbHjlmJK6dJMccnpdtGhB2ROkPwBaAwFs55WwEj+s8WGNNZWRQunOpIFFhciP34lZ3QZfoKpuCYCQSfWZYSj3WJrwxIAz0tTejuyhnBoF+Cw/YohEaVewR19vnBRADAnQ9qki4qG5JU2wW4GrmoF4hiHQ5wbeRd3jmfsBlmisa2eZ1+zToUGwpy5oHtYGwsvcfMlFLgCSZYqTXDBQZSaYo0lI26a+YjbLzb+frC2++WejG+/UxDzGVMw5os/oRcsq96sB2B7CnWaMyDz5bd/yol0AWhz8HdQtuBnB7jjb43V8MgG+6m4k9StHxvg9Rs0pX1PM3/mGOlT5ZgpCu5xliQGQiWjF9tosLp7KIu4hB2VuACtNb6k/LVV5Fg73R2uX514YbLsbdgcdIGkORs4W/q3KglyUai7wFN+Fsb1gI8e1F4kOV/VCUWuuKbi4jVI4d2annxokJjTD8TKxMRE2s8XdyEVrxg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 20:35, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 18, 2026 at 10:25:19AM +0800, Wandun Chen wrote:
>> I have no problem with you disagreeing with my design or even
>> rejecting my patches. But I don't think the sarcasm are necessary.
>>
>> Can we please stick to the technical discussion?
> 
> I'm sorry excuse me? There's no sarcasm here, what on earth are you talking
> about?
> 
> I maintain mlock.c, I and my co-maintainers specify the requirements for
> changes to this code. You do them or stuff doesn't get merged. Simple.
> 
> I did a technical review of your v2.
> 
> Several points I raised on that technical review were not addressed in v3.
> 
> So why should we bother to review your code if you don't actually listen to
> the review?

1. Your objection to using compact_unevictable_allowed in v3
---------------------------------------------------------

> For one you've kept the sysctl that I argued against strongly (...!)

In v2 2/4, you asked why mlock() should consult a compaction sysctl
when migration entries can have other causes. In v2 4/4, you
objected to using the same sysctl as an RT check for CMA migration.

I replied to both points [1] [2]. I used compact_unevictable_allowed=0
(the default on PREEMPT_RT) as an indication that the workload is
sensitive to migration stalls. With that setting, the mlock walk
waits for any migration entry it encounters.

Sebastian explained how waiting for migration on a later page fault
could cause an RT task to miss its deadline [3]. In the CMA discussion,
he also suggested moving pages out of CMA when locking a range,
regardless of the sysctl setting [4].

By the time I sent v3, I hadn't seen a follow-up from you on my
replies about the sysctl or on Sebastian's CMA suggestion.
(I personally prefer to keep the compact_unevictable_allowed check,
but I think Sebastian's suggestion is also reasonable.)

My understanding was that we hadn't reached agreement on whether
to use this sysctl to decide when mlock() should wait.

This doesn't mean I ignored your feedback.


2. Status of your v2 review comments
------------------------------------

As noted in the v3 cover letter, I reworked the first two patches
of v2, dropped the tracepoint and deferred the CMA changes.
(I hope I haven't missed anything. It was a really detailed review.)

v2 1/4 -> v3 1/3 and 2/3

1. [Done] Shorten the subject.

2. [Done] don't reference legacy VMA flags in the subject.

3. [Done] Use VMA_LOCKED_BIT instead of VM_LOCKED in the commit message.

4. [Done] Why did the Fixes tag point to 90d07210ab55?
   That commit was a folio conversion. In my v2 reply [5], I
   mentioned 2fbb0c10d1e8, which introduced mlock batching, and
   6923aa0d8c62, which set compact_unevictable_allowed to 0 by
   default on RT. On further review, I couldn't attribute all
   the cases to a single commit, so I dropped the tag, as noted
   in the v3 changelog.

5. [Done] Avoid mixing fixes and non-fixes in the same series.
   I dropped the tracepoint and deferred CMA to a separate series.

6. [Done] Drop the extern on compaction_allow_unevictable().

7. [No longer needed] Avoid VM_LOCKED in the TTU_RESPECT_MLOCK
   comment.
   The rework removed the flag and its comment.

8. [Unchanged] Fold folio_test_mlocked() into is_unevictable.
   I initially agreed, but the mapping_inaccessible() check also
   uses is_unevictable. Merging the checks would add a folio_trylock()
   for file folios with PG_mlocked set. A failed trylock would skip
   the folio, so I kept the checks separate.

9. [Done] Use compaction_allow_unevictable() helper in isolate_migratepages().

10. [No longer needed] Move ttu into the if block.
    The rework removed the variable.

11. [Done] Factor out the repeated checks.
    The migration, split and rmap paths now use should_skip_mlocked().

12. [Unchanged] Convert VM_BUG_ON_FOLIO() to VM_WARN_*().
    The reworked patch no longer touches that block.

13. [Done] Reuse the helper from item 11 for the second compaction check.
    In v3, I moved the second policy check to try_to_migrate_one().
    Both sites now use should_skip_mlocked()

14. [Reworked] Reconsider the name TTU_RESPECT_MLOCK.
    v3 drops the flag.

15. [Explained] Why isn't PG_mlocked sufficient?
    I described a race in my v2 reply [5].

16. [Done] use the modern API for VMA flags.
    vma_test_any_mask(vma, VMA_LOCKED_MASK) also covers the temporary
    VMA_LOCKONFAULT_BIT state during the mlock walk.

17. [No longer needed] replace VM_LOCKED with VMA_LOCKED_BIT in comment.
    I dropped TTU_RESPECT_MLOCK in v3 and left the original comment
    unchanged.

18. [Reworked] Refine the helper suggested in item 11.
    In v3, try_to_migrate_one() calls should_skip_mlocked() to check
    the compaction sysctl. I used a per-task context instead of
    TTU_MIGRATION because the anonymous folio split path can call
    try_to_migrate() without knowing migrate reason [6].

19. [Explained] Could we rely on PG_mlocked alone?
    I described a race in my v2 reply [5].

20. [Partial] Document the race between mlock() and compaction.
    I described one race in my v2 reply [5]. On further analysis,
    I found other races that could also lead compaction to install
    migration entries in locked VMAs. I documented all of these cases
    in the v3 cover letter and the commit message for patch 2/3.
    The commit message also links to [5] for the original race.
    I missed your request to explain in a code comment.


v2 2/4 -> v3 3/3

21. [Explained] Is the latency noticeable and measurable?
    In my v2 reply [1], I cited Alexander Krabler's report of
    latency spikes of up to 1.1 ms on PREEMPT_RT. Sebastian also
    explained how waiting for compaction could cause an RT thread
    to miss its deadline [3].

22. [Done] Use the sysctl name in the commit message.
    In v3, I replaced sysctl_compact_unevictable_allowed with
    compact_unevictable_allowed in the commit message for patch 3/3.

23. [Done] Why use 90d07210ab55 as the Fixes target for this patch?
    I removed the tag. As explained in the v3 cover letter, I
    couldn't attribute this longstanding issue to a single commit.

24. [Explained] Why keep this patch separate?
    Patch 2 checks for locked VMAs before compaction installs new
    entries. Patch 3 handles existing entries.

25. [Done] Remove #t from the Link tag.

26. [No longer needed] Use vma_test(vma, VMA_LOCKED_BIT) instead of
    (vma->vm_flags & VM_LOCKED).
    The new code no longer reads the VMA flags here.

27. [Done] Remove unlikely() in the PMD path.

28. [Reworked] Why test VMA_LOCKED_BIT during the mlock walk?
    As explained in [1], mlock() and munlock() share
    mlock_pte_range(), but munlock() does not need to wait for
    migration to complete.

    In v3, I reused the lock variable introduced by your commit
    aea83f2694ed.

29. [Explained] Why check compact_unevictable_allowed before waiting
    for migration entries during mlock()? Does it matter if we
    don't wait for these migration entries?

    As I explained in [1], I took this setting (the default on PREEMPT_RT)
    as an indication that the system is latency-sensitive.
    If the walk skips a migration entry, an RT task may have to
    wait for migration on a subsequent page fault. That wait lacks
    priority inheritance, which can lead to priority inversion
    and latency spikes [1] [3].

30. [Done] Use pmd_is_migration_entry() and pmdp_get().

31. [Reworked] Simplify the duplicated and nested wait logic.
    I factored out the common checks into wait_migration and
    simplified the PMD and PTE paths using pmd_is_migration_entry()
    and pte_is_migration_entry(), respectively.


3. Three important correctness fixes in v3
------------------------------------------

In addition to the changes I made in response to your review, v3
fixes three important issues that were present in v2.

Two issues in v2 could still allow compaction to install migration
entries in locked VMAs. Another could cause the mlock walk to count
the same mapping more than once.

a) Cover the anonymous folio split path

   When compaction splits a mapped anonymous folio, unmap_folio()
   can call try_to_migrate(), so the split path could still install
   migration entries in locked VMAs.

   In v3, the per-task compaction context lets both paths apply
   the same mlock policy.

b) Avoid incrementing folio->mlock_count twice for the same mapping

   In v2, mlock_pte_range() set ACTION_AGAIN after waiting for a
   PTE migration entry. This restarted the walk at the beginning
   of the current PMD range. As Sashiko also pointed out [7], this
   could cause the same mapping to be counted twice.

   In v3, the walk retries at the current address, so it doesn't
   revisit the PTEs it has already processed.

c) Close the race between the VMA check and migration entry installation

   In v2, try_to_migrate_one() checked VM_LOCKED before taking the
   page table lock (PTL). A concurrent mlock() walk could process
   the mapping after that check but before compaction installed a
   migration entry.

   In v3, try_to_migrate_one() checks VMA_LOCKED_MASK inside the
   page_vma_mapped_walk() loop while holding the PTL. This keeps
   the mlock walk from processing the same entry between the check
   and the page table update.

[1] https://lore.kernel.org/lkml/66a0b183-825d-43e8-8a03-8ab98728c153@gmail.com/
[2] https://lore.kernel.org/lkml/11416999-ee51-4775-b346-c9b9d5ee42d4@gmail.com/
[3] https://lore.kernel.org/lkml/20260709084247.HJNrqVk8@linutronix.de/
[4] https://lore.kernel.org/lkml/20260709091316.TFgtBZlE@linutronix.de/
[5] https://lore.kernel.org/lkml/c372e68f-2bfc-45b6-a431-01bf55717247@gmail.com/
[6] https://lore.kernel.org/linux-mm/aySOW6bAP9rbm1X_@PC-Lenovo/
[7] https://lore.kernel.org/lkml/20260707131353.104F51F000E9@smtp.kernel.org/

> 
> Sending a new revision in -rc7 is already annoying, but even more so given
> the cycle we just had [0].
> 
> Have a re-think, an empathy check, and try to respect the time of
> over-stretched kernel reviewers, please.

I had missed David's email. When you first pointed this out,
I realized that I had made a mistake by sending v3 at that point
in the release cycle, especially so close to the holidays.

That's why I suggested in my reply that we continue the technical
discussion after the holidays, as I didn't want to bother you again
during your break.

I had originally planned to send this email after the holidays
as well.

Thanks,
Wandun
> 
> --
> Cheers, Lorenzo
> 
> [0]: https://lore.kernel.org/linux-mm/78c81b25-b867-4825-babe-329090390415@kernel.org/


