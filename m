Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4325F606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JkNgE0/+
Received: by kanga.kvack.org (Postfix)
	id 68E746B0616; Wed,  2 Dec 2026 15:04:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6660A6B0619; Wed,  2 Dec 2026 15:04:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A2176B063F; Wed,  2 Dec 2026 15:04:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 315476B0616
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:04:40 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BF7F31404B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:04:39 +0000 (UTC)
X-FDA: 85500120678.20.C18581D
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0C1641A0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:04:37 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="JkNgE0/+";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 31HkQawkKCGkWLUNObHUNNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--penghuang.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=31HkQawkKCGkWLUNObHUNNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796241878;
	b=iLCWaAdwAy1K2orSoNfvHYlOYGepxbZSgYrPnF+W3DIB8gTYwtLQxv8ozIAcD3e02SWFo6
	EQeJQo2+Ux7MXzKf8DDgC/Whv9dB2l+n/10iCPGPJlpTWPwzbf9Y0vHlNM51DCWpFiymul
	vKLJSzs+B2n6d9dOTYoYNbQcGikaaz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241878;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AoGOJSQzkyikCQcPX2WlAIu3WzAqZ6ORKBLwlH63qyQ=;
	b=vcK+m6NLhGpQfS+iTzxBuHLmYuYBazf/OHZXFKiY4G+FCaSDd4dEw06de8uus8ETmEk6Id
	9HAwh9XxGX8H8qPyEmKaDCl1jFQWmy+x0llcmH/GYq6BOKKV8Le9KMY6G9qj+Ie1PnKOmk
	Eh9rPX/0Pb0OLlcEd3TL+tgJD61Xv4k=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="JkNgE0/+";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 31HkQawkKCGkWLUNObHUNNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--penghuang.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=31HkQawkKCGkWLUNObHUNNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--penghuang.bounces.google.com
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b55f4f3bb8so9085099c88.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 12:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241877; x=1796846677; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AoGOJSQzkyikCQcPX2WlAIu3WzAqZ6ORKBLwlH63qyQ=;
        b=JkNgE0/+p1YQmCbpO3Tm2vKaQ6mO2CZ9yTBxe/NLnIdQ3+nJI73wKZqeyD7O/a1W6T
         LIHIM3NSq/TaadOHGw+3ARcbWyV7VGfUDyC7tfL3gQsyePQGs21yfpODN7d82LnzKCFt
         somirsKOLuDg/nZAeZ4FGwLPixsRjLoEiYlWEFXLUOaLX04jzEKtuFac3oNk1rBmj1AY
         1u5qG8U12cAecnHhNitPYg6KG0gLQMKJ/w1OCQeP+27NJ3nuxKWI/UM0XM8g1ehVFucY
         Sgm9xbtDR72wl8ep5U6o9UNbth7aQ0vRQGxdElF0lFMys9HvejIRwCVdE7MP3NMqXjBM
         O3TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241877; x=1796846677;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AoGOJSQzkyikCQcPX2WlAIu3WzAqZ6ORKBLwlH63qyQ=;
        b=Be2HFMMLzVF5P4Oboct8Afex4aNtoXcKMnJgaswuYB8VmfSLA9fOEjNv1mH7HRFnne
         VAuuFtx3EEEdwFO8rIgt236on9rClL2LfuAXMGYS4z4167fnPaxlqYn1LqZMtyEUq0Tf
         wR0c3EkWnZpQRoA/xDq6ltb21KTtyFCK1yCscaYE4fy7B2ULaBuhuuHGvsRckNpEUum5
         /+J+HoI2bOy+Brs98aTlf7/fNYHUDl7UzQlxv2p/wMHcNvXUqAIg4VYIKD4/B4XvzTl5
         J/BNBQH+sYTzIkFeXROkkd4EqlP6uzcVOszDQADRfkPe4dry9mMHPFDhIhyHZfbtGaac
         kfwA==
X-Forwarded-Encrypted: i=1; AL+hErH9miG01vmDLHTkpJOsArTqnkL7glxpD1YTtWgtDmceaX9LxQbnfYTwvGDL9+ZdZWgH4LvvKCc39Q==@kvack.org
X-Gm-Message-State: APuU4Z9/NdVqkHmzJiEIOxPWJbEI0Y3yKhyDXOn0GHoqVrQxGWhahJw1
	jCAdRhI/EhvyDurwp9aOfOE60ANAdVsQX+lGcU8ToFA5F/6AUPRVraMKhJy0fRfe9NqhiBC0MSI
	gvYS0wkKJjPEuLOq1Bw==
X-Received: from dyib9.prod.google.com ([2002:a05:7300:79c9:b0:386:b9bf:ecab])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:6181:10b0:386:b2ac:1f17 with SMTP id 5a478bee46e88-386b2ac2832mr32150277eec.7.1796241876291;
 Wed, 02 Dec 2026 12:04:36 -0800 (PST)
Date: Wed,  2 Dec 2026 12:04:35 -0800
In-Reply-To: <axBeZylFHcLfAt1u@scheduler.schedules>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules> <20261201211018.41673-1-penghuang@google.com>
 <axA_8qPG-WBr9t0l@scheduler.schedules> <20261202174912.648822-1-penghuang@google.com>
 <axBeZylFHcLfAt1u@scheduler.schedules>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202200435.1156855-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Stat-Signature: 3hxx6hn48ubt9a5tkmtaqmezh6tmrkfu
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0C1641A0009
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796241877-999625
X-HE-Meta: U2FsdGVkX1//aW38DIncnqnDvvTGfhh87stUJfNdTl42sOuzQmB91hNWpL97LbeVyoq2mtIYWQtE3t7g2eyc8q4mg4fBhuV3n2KIAOR8Uu07mfQYbp7lheoKfZNRMIngEf2E7vxHk9TSQ+LwzbmF0uoqUzu3vmJ7l3pQ01EA4lLujUwYk/q4NDAdRpFtrozY5qi2sk2tekObLt4J7l4zuWUn8Ym9oDHWNj7EuWYVQOVL/kpnCUBKGaIj+OIgIjMmh+4OFowpiQu6j0959RFtZwnvwpPY8r4Fimv4tkUORLQb7IdB5vNe4Oe6nfX/y+TUwY5kr0DUShNGLg4yFpKwqXdYlqrBFdY+LgPJtkvCm2SwtpdonLybuD9Js75JTr23Zdj910ptYXAaddgFFd+5Co14HAmT8Y3VFmqu5G1dS2aqYN6M7wsVSvfgVaPJh+jlft615MfUeRUkp4892+j5FnzEHZeQ2SXYmBe7BBz9z7hjlQgz4PhULipy+uW62YZ7OVbRmOH/V6ZzUZhTWuzJJbd14PMFUD4m+HSGbLs0Q5Vi6RwPDERY4czXv4UDMkCQeljCo57NAEa6eLJ5uSZ4GDkXqh0OyUEb3o+DzeFNnDukjrGhfOzlrnQZE/gWxBqFA9Ow125TvvQAVkTrqsxrVwHIpWkv0SIf1WnRTD1a6BB1qNEtKFkhiYK0uc6SLow0Zwu+BLKwgomf9ntcbf9wMHQcNjyiqcVYoqUzgmidLZCGezBgqnwKKmaPX7LHN554sXh3yoRHjqJaQx+F3hXuuAgWMprKj7WT+elksHKr4jjUvB7hUrda7TyZX6V6/p4ZCvVbDarAS3fVrbi0ejGE+C+1yZis1jdPCTliH/EV9qm+rAN2PmxxRAHWhD/n0AkW6qxvXZ4u8e8XFcV4z90iavJx/xUFTllPlyfre4Y/1qXbD0lMiumZlcVVPtYwUSfciFsmvWR/BI7qK+OESOt
 retyy6Dy
 Sx3mQDAmonKYN3DkYK6qzqQWuSbrCSp9t78pAzBzXGGwEcvKnB7moHd/FKfMNVFurhSmZixT4Ta0fDk/3eplESuXwQt1S2IwOFEqG6+V2gnFXDSjAtRlPfi8feIwg8JrtwygA8ZSwgm9XBcd8p/aE0248zOGs60YeIS8noxmuEdRO0oS1FTqXT7uCdXjrQYxcE607KAqrwKm0FLpaI1E86N7JH0OXsTASqmlQK3jpOvhQSVzwr3YhiXNpLI3dvuldtXg4rFZ4ML6AYQuit8hp7oB1u2Q+0kuVTt2tz5AVFRyIhORUy5yEa2OAsb67zEl5rVO0i0ozAbln2ojDjOQ7BaWYZu2oXEzxwI/+2rlkJk5DCzIsqgJ6xi1wN28GAno++eNXXCqVGsfoCokbtNzCA1hK48ORAu1d1kmbqawqlv19BGglBSFFqIdmPd9vL4sdLFeyqtDlOpvgWHwHvlIiBR+ZsYzSQmeBtZhUCr2HZ7KUl0/FsORxPdUIOWzlFkZXWeUhwAUEqDsUvUygQ08R0MF7QJptrxi5gYBCAbRWPXJHDGQ5mpGeO5+jMz3LpPG30IDKVfH2jiNTTJ7V96qyTt2olJWA4TvslTl3TjZUBDUhwev+BfFkMbagdsHmdrKWhiKTvudwaexuGvCSdMbtomqnfNUORDGj3Gxmvcf7XtTG3qJYVRpvpW6VUsXorOSvUmpRig6jhOACup+Q3VLk3txLGRdMRwVLHdinwv/CmXJ6Bbo8BXhuVtNVxCx0LEFqGS+wTgp+lujuHvmOeA0/evqpQ0fRuQvAeo6pauV/KvjF6xU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:18:20PM +0300, Kayra Cizmeci wrote:
> TB runs on TA's donation (weight) but TA doesn't pay anything
> to make the donation. Normally on Proxy Exec, TA would pay the bill.
> While here, TB does. TB is running early because TA wanted to run early,
> and TA was waiting for it. If TA didn't waited TB there is no reason for
> TB to run early. IMO, it doesn't makes sense that TA is the only one
> demanding this, and TB is the one paying the bill.

Fair point, that's the main accounting difference from PE.

One way to look at it: in the kernel, rwsems protect shared metadata
(mmap_lock, i_rwsem, etc.) rather than RPCs, so the work inside the
critical section is almost always TB's own work (like a background
MADV_COLD or /proc read), not work done for TA.  For short holds
(within a slice), TB runs its own critical section early and pays back
the lag when rescale_entity() restores its weight, much like rt_mutex
PI bills the holder.  For longer holds, TB actually gets the higher
share during the hold and only pays back up to its residual lag on
unlock (bounded within its cgroup share under FAIR_GROUP_SCHED).

So TB isn't really penalized unfairly; the real trade-off is the flip
side, that TA doesn't pay anything for bumping TB ahead of other
runnable tasks.  If you have any ideas on how to account this back to TA
(or bound it better) without hurting down_read()/up_read(), I'd love to
hear them!

Thanks,
Peng

