Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 457B0606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 01:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKzyX23D
Received: by kanga.kvack.org (Postfix)
	id 4F0BF6B05B2; Sun, 20 Dec 2026 20:36:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47B196B05B3; Sun, 20 Dec 2026 20:36:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 342816B05B4; Sun, 20 Dec 2026 20:36:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B67216B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 20:36:23 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2C3B2141391
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:36:23 +0000 (UTC)
X-FDA: 85566275046.27.3A9EE3B
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5EDC020005
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:36:21 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XKzyX23D;
	spf=pass (imf03.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797816981;
	b=hUTE89Gpe68AXEbhFw419vZLansGRw+c61HAiBu4rLyiZHvHH74ykf1ZCJxtLcBDQEaI9n
	SCbnPYO7q2CbXMx3JeCRuXOz8U7WCJaN5wziiQsSS9TPewJih/WZTpANupQLIyBjB9pt73
	bjPMPw4vosfOf1cIFX5lzCQgyFPQvGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797816981;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
	b=lETpixf/aziEJI9hM/b6GZj5uZf52xCQbgawi1+oKhSEfwPWB9N9wWoS9OO+EPvMpFMe1R
	JOsCD2AD5e/eGlw92/uPDxTyZGoCsjrzFx577AwxNBnyo10blDDEnIvX5IFjphJsvVOwCf
	8pSQSbJyzOqji7h3D5rtqdTaUTgNxQg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XKzyX23D;
	spf=pass (imf03.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f56504183eso3082995ad.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816980; x=1798421780; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
        b=XKzyX23DZwsGZVyPFEj1GQsa0nVePTjAMsyo7RvGZ3Q+VPQvhqSBNbJk4/iFxSbMQW
         nHx6/ge4r/TgC8+fvW3QC1BjYS9kI2JFgmGO/g2WcCplzexeE7pwy62FPUdjkOx/UsjX
         kzHKVASZTSfZEU39GdzlP0SAhIOev+3m6SYbp7906tbB39yxRIico7B4N2tVNttshWm8
         X/8Y/umjUoTji4PmiC5UnrkOM7wsKK5txPn9rwCtWVhALMu5OP56Jac5NvVWmxZ8sNuc
         tbrL8zngURNcVLgORRIet29lRwaR+dugJWP0ESYGapugjo8OKfE9oE4MfeYUg6adl/Jq
         975g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816980; x=1798421780;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
        b=F5893bbTHg4wabQr/FiofFjaJAgUjPFFC34MwXZ9lB3qUfaYbKIH95xDFYLSk5Mfe/
         N8MQi/sHhlGxUfdkpznSchK/mbQ2OI8AZFp4cIgh+pXMlr3UwQyjrH8o0a+00wOThC9E
         MmVVev6fe9+WygCSRIt9yO44REUSJ7qtitmix3h0VNqqdaBDNN775PqrmG805xCIy/Bi
         F+lc+UBMEhe08iFFvtmlF3ihbcdJJtbkr38xbygNFfWnZcNxte5746gogRAadfPbkdlF
         806OZz4kVQpuuCyNJ1rR54W42epmiXzIDCJ63ga8Hk3qLyfVMJGAeLD5DQLND2zs0s5G
         05Ww==
X-Forwarded-Encrypted: i=1; AL+hErFigiMpIbokopzaUyFTl3OsvlLZxJxV/4KcXlHM7ZQ+gEjabbojNKM6psSMgAFH8yneIL/9j4YSrA==@kvack.org
X-Gm-Message-State: AB4q+uE6KHf/+x9DxracfsHWUom3/vfcPK5x0AshutVmy/ZJCTb0xYzm
	gGPWVkdKTxcnKAfUQTad8NE+S0kc2BkJj3Q3U/L8qIX7eQ7bBzetzxg7
X-Gm-Gg: AZFdTZc6bZzm9pkKDJ55Kc6k4mi26GZ6zZ40guiX7fXsHS2dk/UXtphTNnG5KA3Admb
	wAUc6ky7ajICEYc1sVsyr9jvoLZDjp5g+LA9KWePXSuHa20N/B+21W5uIgO5zc9JRtzk5vY5bfA
	CWM3wXvX3ZWQphSlFLrafmRxir8XLPZrs2AvA9ctM0Dzy4MQf2uYD0zeDsXHR9S2gP1Kih4nCHE
	LCRUxY4Qd1MwzKcxPLjcj5J0zKOqf/Jw+LCql7t22QgavbTZsw4TfKb1Y8a6CrF2/Xgl7S8zA69
	iMNbMHC5Ig55HyIkd+RTBmIxbxeJUkV0J/pTs7C2NxrtFseEpdxTAonqTcaR0adFQCKjnHf6m+I
	4sO6SXq0+vSI5dyCBzwO/WfVFQd5JXvLxbVvD2in4Pf0mc06DWU9W2kmmvurycd6vJnSpq1+Wv/
	T8DKSoQqoAMOaW3y9nxXIPgrm5bFDV49zhetb1f0owzpFeXtskUSc0qhb/VXkuSHqmuqq5jlCW+
	6jis0q7wbihpcI45sri096py/MRRWQaHn5UgJWnHP1UK34EszXWfUeVSXCoyAh4VArq4vuWHYNW
	b3uuvAdMfyWFFnVpXZ7+1k3CiWlgkisxVlCU08If8XQVumm6yA==
X-Received: by 2002:a17:902:f548:b0:2f7:41c2:9dd9 with SMTP id d9443c01a7336-2f741c2a08cmr4760375ad.6.1797816979943;
        Sun, 20 Dec 2026 17:36:19 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dc6bsm32702055ad.10.2026.12.20.17.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:36:18 -0800 (PST)
Date: Mon, 21 Dec 2026 09:36:01 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org, 
	akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, 
	mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayh_-CoSEzNRYvkN@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <aySOW6bAP9rbm1X_@PC-Lenovo>
 <11e83692-3742-4285-92a9-9d53238a5ce8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <11e83692-3742-4285-92a9-9d53238a5ce8@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5EDC020005
X-Stat-Signature: i5xiz5am99fufq1w7axyx7gj5n3fzcn1
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797816981-393260
X-HE-Meta: U2FsdGVkX19EByr7zZv38RxZ4kc5PlrIlmtwqJSHjcIzkIfsBgOpH9UFG9px4TYEqZaCFZrJyXfLFLiEibLD/nDdFFJzhZigGpG+HQ9S6Nr7RvdygUvYx/cA5pnGQ3jCL5kLCJETPJFY1eUCbE9Nj4daDgqwLe/Z5HNLvrWbBIoTzEb+/gr/oRa5pHilfUC7quWfaAJnrkYG0cSOt/yORR6d8M/7v0ourEarP1OVozPQ6M0hIv8KZ7wJmr5yXduVYXsKXLH3plOhQV25W8viTSgEDdNMyqbcQggmR2Eb1pxSeSsOY23tY7qg8oGLGVVumKASpIcoU5NQSmSBzQ5qHGMyeqBb7ICRI/VR95vTiWYuQ1QL8bY1K9P0nrJ88wBZc87C1H3A03H8eKsIVGjWcRnxnk74/Ad5SaVVnkFqRJTnOois5UkJRRlGcYCzOAXS6vV9Vr5h4gYmVtR+Pr3qY07hJXVkIU+dRjVu7BqQtWh30pyyqb5xwZlHMeJcSg5gRl8T+rlOnY5askhaJOWaffk5mCFuxdrI0ZD3KI7OVp24zLwqg3wIEnXooRpiMOycDrDWL6KhcvbQ4IeReAPAeG6f4dXOI7t7XceL89xqZbLN0+3//K2Uz4UiiyU85uUYeybdFbStmO5T8I7XLSsl5zCAq55akRgJ3Q/H79lC68on6Sm1C8NK9xmbaNT6BnR7mShax2OA7p0G7fYpSVuT11bqwm0uGV/meO/xh3Ioz1gcauGDGCwkleHOb9RcTew7TbckL7GS5upBOiHqXutkXkTNBJBnBTCSusekQtdeyklCbMVfqhsn40LLXcageUEIKyczIsRmjpp4EMgMtF3bUBLL/vv4o4htBumV0Q5ROKno90Rg15wAPUO1a0dl3t3JXDbK5oE6XfD8cG5/d3z1zTk/gegRX5V2SRb5h1KnS6BmlwltGXnqQQKteqopcOLc2IKIQgUXQdL1Cbivx3m
 cW+Ja3Iq
 Wb61Cy6Z4D4TxLiq3heoLJpp+YFQMQfPoXTPKhVN/DW0WTF6R3ozINUJDm3FEO2UlV5t+MJhH9ItTUB8XbpXoGIQPjshXhQhNyIUaGmsXmEGpx2bVwPIkn5U9WVW+NmlwpkI6BnwNSgm67FvKQl5Q66tshq/P7git7XFpBzHz2rddRLIW3NwDE+KwOMgsUWL4dlbDz//5idjONQWovQIMvOw9BdpAaRlV92ZLdohuNGsx7nut1V0U8svs9Re+bhHEJ0nqXkXEV3jL28VD1/X35loSnxcQG12klTkIRYu7PVK1tsa7gnGve933tyjrI9WGJzvioAx7MCOTT464IPlZLdlkl1i9txwoCNo6dEOzyw4dJCOYF1XiD/2UXEQWcFL1EhW9RixidOMbVoxGNO4FXahedDTyP2A+8FBCYgQv5KYOccKzBkaXWYX2bpT6mMKAvd3BH7RhcIQqhG42oUdCJU9Ca60zfmUfUPSCBgCbK9JcuJqCrhD0Uk/Eg6WEn6Q2m3A9J581M7EZtoySbs4hJO6chhvlTV1uKc+DGslKQDyMkA92xaiC0PBFNRySdlUb7PkxOqjm2Rbxn2U5p132HwZKn2T9Bd0MUc3L39AZeflb6gjp2f+E/Z4mv8phGcq1lLhdeFQ0WFlQqKls71V5yyYbaTqPsmg4CgfrXEHnFbF5YZ0XFcV74vq/TY9XQ37khfGrXj7AgpxyUYC5xmIbVsQ10qDWLNPSGcPQhQ1U5UeAWl3zWRNMg77dhaxQyvsV0iv0x5mTkWdmhk28D6cfydmlUtsqvHZw0nuE3U9mX1Sn9ytvJAIf5Da9RRXx+XmjUwr4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:57:07AM +0100, David Hildenbrand (Arm) wrote:
> On 12/18/26 03:13, Wandun Chen wrote:
> > On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/16/26 05:17, Wandun Chen wrote:
> >>> From: Wandun Chen <chenwandun@lixiang.com>
> >>>
> >>> Real-time applications mlock memory to avoid page faults. If compaction
> >>> installs a migration entry in a locked VMA, a task accessing the page
> >>> can still fault and wait for migration without priority inheritance.
> >>> Alexander Krabler reported stalls of up to 1.1 ms during compaction on
> >>> PREEMPT_RT [1].
> >>>
> >>> Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
> >>> compaction can still install migration entries in locked VMAs and
> >>> cause latency spikes on RT kernels. This can happen in the following
> >>> cases.
> >>>
> >>> 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
> >>>    which checks only PG_unevictable, can select a folio in that window. 
> >>> 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
> >>>    still set it after the folio has been isolated.
> >>> 3. A partial munlock() can clear PG_mlocked on a large folio while some
> >>>    pages remain mapped in a locked VMA.
> >>>
> >>> The series is organized as follows:
> >>> Patch 1: adds a per-task context so the migration code can detect
> >>>          when the current task is running compaction.
> >>>
> >>> Patch 2: makes compaction skip mlocked folios and check for locked
> >>>          VMAs under the page table lock before installing migration
> >>> 	 entries.
> >>>
> >>> Patch 3: makes the mlock walk wait for migration entries it encounters
> >>>          when compact_unevictable_allowed is 0.
> >>
> >> Why is this so complicated? For try_to_unmap() we already have we already have
> >> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> >> restore a missed mlock while at it).
> > 
> > Thanks for the review, and happy holidays, David :)
> > 
> > If I understand you correctly, this is basically what I did in v2 [1].
> > 
> > I passed the migration reason to migrate_folio_unmap() to check
> > whether the migration was initiated by compaction. If so, and
> > compact_unevictable_allowed was set to 0, I passed TTU_RESPECT_MLOCK
> > to try_to_migrate() to prevent installing migration entries in
> > mlocked VMAs.
> > 
> > However, after some further analysis, I realized that this approach
> > didn't cover the split path in migrate_pages_batch().
> > 
> > migrate_pages_batch() may call try_split_folio() to split a large
> > folio. For a mapped anonymous folio, the split path also calls
> > try_to_migrate() via unmap_folio(). At this point, we can still
> > check whether the VMA is mlocked in try_to_migrate_one(), but we
> > have no way to tell whether the split was initiated by compaction
> > based on the existing arguments.
> > 
> > I was reluctant to pass the migration reason all the way down
> > through the generic folio splitting APIs, as this would couple
> > them to migration-specific details. That's why I introduced a
> > per-task compaction context in patch 1 of this series (the
> > approach I took in v3 may not be ideal either).
> 
> Then we should look into a way on how to do this cleanly I think. It should be a
> migrate reason.
> 
> Maybe we can derive that from the context somehow, or forward it in a different way.
> 
> But IMHO handling it like try_to_unmap() is the clean approach.

I agree. It would be cleaner if try_to_unmap() and try_to_migrate() could
share some of the mlock handling logic. Thanks for pointing it out.

As for the implementation, I don't have a concrete proposal yet for how
to make the migration reason available in the split path. I'll look into
it further and follow up here to discuss the details.

Sorry to bother you again just before the holidays, David.
Merry Christmas and enjoy your break!

Best regards,
Wandun
> 
> -- 
> Cheers,
> 
> David

